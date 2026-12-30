"""
security.py — Three-Layer API & Zero-Retention Protection Engine for ArthaRecall

Layer 1 (Client Vault — paired with static/app.js):
    Browser holds optional Gemini keys inside a persistent AES-256-GCM encrypted
    vault (non-extractable Web Crypto key in IndexedDB + encrypted ciphertext in
    localStorage, or optional tab-only ephemeral sessionStorage mode), never in
    plaintext localStorage or DOM inputs.

Layer 2 (Transport, Origin & Gateway Shield):
    - Header-only key transit (`X-Gemini-Key`); URL query keys rejected (400).
    - Strict Origin / Referer / Sec-Fetch-Site / Content-Type CSRF guard.
    - Hardened HTTP response headers (CSP, X-Frame-Options: DENY, CORP, COOP,
      Permissions-Policy, no-store on AI/key endpoints, HSTS over HTTPS).
    - Payload byte cap (32 KB) and strict Gemini key format validation.

Layer 3 (Stateless Zero-Retention Runtime & Abuse Shield):
    - No server disk/DB persistence of user answers, notes, or API keys.
    - Ephemeral per-request Gemini client execution (never cached in RAM).
    - Secret scrubbing on all errors/logs (`AIza...` / Bearer tokens masked).
    - Thread-safe sliding-window rate limiting + bad-key brute-force cooldown.
    - Audio singleflight lock to prevent TTS amplification DoS.
"""

from __future__ import annotations

import hashlib
import hmac
import ipaddress
import os
import re
import secrets
import threading
import time
from collections import deque
from typing import Any, Deque, Dict, Iterable, Optional, Tuple
from urllib.parse import urlparse

from fastapi import HTTPException, Request, Response

import config_manager

# Valid Google AI Studio / Gemini API keys start with AIza... or AQ....
GEMINI_KEY_RE = re.compile(r"^(?:AIza[0-9A-Za-z_\-]{25,140}|AQ\.[0-9A-Za-z_\-\.]{20,160})$")
_SECRET_SCRUB_RE = re.compile(
    r"(AIza[0-9A-Za-z_\-]{8,}|AQ\.[0-9A-Za-z_\-\.]{8,}|Bearer\s+[A-Za-z0-9\-._~+/]+=*)",
    re.IGNORECASE,
)
_CONTROL_CHARS_RE = re.compile(r"[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]")

QUERY_KEY_PARAMS = frozenset({"api_key", "apikey", "key", "gemini_key", "token"})

MAX_JSON_BODY_BYTES = 32 * 1024  # 32 KB ceiling for recall/voice JSON posts


def scrub_secrets(text: Any) -> str:
    """Redact any API keys or bearer tokens before logging or surfacing errors."""
    raw = str(text or "")
    return _SECRET_SCRUB_RE.sub("[REDACTED_KEY]", raw)


def sanitize_text_input(text: str, max_len: int) -> str:
    """Strip unsafe control bytes and bound length without altering legal text."""
    cleaned = _CONTROL_CHARS_RE.sub(" ", str(text or "")).strip()
    if len(cleaned) > max_len:
        cleaned = cleaned[:max_len]
    return cleaned


def validate_gemini_api_key(raw_key: Optional[str]) -> str:
    """Return stripped validated Gemini key or empty string if absent.

    Raises HTTP 400 on malformed keys without echoing the key back.
    """
    if raw_key is None:
        return ""
    key = str(raw_key).strip()
    if key.startswith("GEMINI_API_KEY="):
        key = key.split("=", 1)[1].strip()
    key = key.strip('"').strip("'").strip()
    if not key:
        return ""
    if any(ch.isspace() for ch in key) or not GEMINI_KEY_RE.match(key):
        raise HTTPException(
            status_code=400,
            detail="Invalid Gemini API key format. Expected a Google Gemini key (AIza... or AQ....).",
        )
    return key


def extract_client_ip(request: Request) -> str:
    """Extract client IP safely, resisting leftmost X-Forwarded-For spoofing."""
    cf_ip = (request.headers.get("cf-connecting-ip") or "").strip()
    if cf_ip:
        try:
            ipaddress.ip_address(cf_ip)
            return cf_ip
        except ValueError:
            pass

    xff = request.headers.get("x-forwarded-for") or ""
    if xff:
        candidates = [p.strip() for p in xff.split(",") if p.strip()]
        # Rightmost valid public/external IP appended by edge proxy is harder to spoof.
        for candidate in reversed(candidates):
            try:
                ip_obj = ipaddress.ip_address(candidate)
                if not ip_obj.is_private and not ip_obj.is_loopback:
                    return candidate
            except ValueError:
                continue
        if candidates:
            return candidates[-1][:64]

    if request.client and request.client.host:
        return str(request.client.host)[:64]
    return "unknown"


def _origin_is_trusted(origin_val: str, request: Request, allowed_origins: Iterable[str]) -> bool:
    origin_clean = origin_val.strip().rstrip("/")
    if origin_clean in {o.rstrip("/") for o in allowed_origins}:
        return True
    try:
        parsed = urlparse(origin_clean)
    except Exception:
        return False
    if parsed.scheme not in ("http", "https") or not parsed.netloc:
        return False
    req_host = (request.headers.get("x-forwarded-host") or request.headers.get("host") or "").strip().lower()
    if req_host and parsed.netloc.lower() == req_host:
        return True
    if parsed.hostname in ("localhost", "127.0.0.1"):
        return True
    return False


def enforce_trusted_origin(request: Request, allowed_origins: Iterable[str]) -> None:
    """Layer 2 origin & Fetch-Metadata CSRF check on state/compute POST endpoints."""
    sec_fetch = (request.headers.get("sec-fetch-site") or "").strip().lower()
    if sec_fetch == "cross-site":
        raise HTTPException(status_code=403, detail="Cross-site API requests are blocked by Layer 2 Origin Shield.")

    origin = request.headers.get("origin")
    if origin:
        if not _origin_is_trusted(origin, request, allowed_origins):
            raise HTTPException(status_code=403, detail="Untrusted request origin blocked.")
        return

    referer = request.headers.get("referer")
    if referer:
        try:
            p = urlparse(referer)
            ref_origin = f"{p.scheme}://{p.netloc}" if p.scheme and p.netloc else ""
        except Exception:
            ref_origin = ""
        if ref_origin and not _origin_is_trusted(ref_origin, request, allowed_origins):
            raise HTTPException(status_code=403, detail="Untrusted referer origin blocked.")


def check_query_key_leak(request: Request) -> None:
    """Reject API keys passed in URL query strings so they never enter server/proxy logs."""
    if not request.url.path.startswith("/api/"):
        return
    for param in request.query_params.keys():
        if param.lower() in QUERY_KEY_PARAMS:
            raise HTTPException(
                status_code=400,
                detail="Security Policy: Never pass API keys in URL query parameters. Use the X-Gemini-Key header.",
            )


async def enforce_body_size_limit(request: Request, max_bytes: int = MAX_JSON_BODY_BYTES) -> None:
    """Reject oversized payloads before JSON parsing to block memory-exhaustion attacks."""
    cl_header = request.headers.get("content-length")
    if cl_header:
        try:
            if int(cl_header) > max_bytes:
                raise HTTPException(status_code=413, detail="Request payload exceeds 32 KB security limit.")
        except ValueError:
            raise HTTPException(status_code=400, detail="Invalid Content-Length header.")


# ---------------------------------------------------------------------------
# Layer 3: Sliding-Window Rate Limiter & Bad-Key Brute-Force Shield
# ---------------------------------------------------------------------------

RATE_LIMITS: Dict[str, Tuple[int, int]] = {
    "public_read": (120, 60), # 120 public read requests / 60s per IP
    "ai_compute": (20, 60),   # 20 requests / 60s per IP
    "audio": (30, 60),        # 30 requests / 60s per IP
    "search": (60, 60),       # 60 requests / 60s per IP
    "sync": (15, 60),         # 15 encrypted sync operations / 60s per IP
    "lexforge": (90, 60),     # 90 game actions / 60s per IP
    "telemetry": (120, 60),   # 120 batched telemetry posts / 60s per IP
    "feedback": (12, 60),     # 12 feedback/report submissions / 60s per IP
    "admin_auth": (10, 300),  # 10 login attempts / 5 min per IP
    "admin": (120, 60),       # 120 dashboard API calls / 60s per IP
}

BAD_KEY_MAX_FAILS = 5
BAD_KEY_WINDOW_SEC = 300
BAD_KEY_COOLDOWN_SEC = 180


class SlidingWindowRateLimiter:
    """Thread-safe bounded sliding-window rate limiter & bad-key cooldown tracker."""

    def __init__(self, max_keys: int = 10000) -> None:
        self._max_keys = max_keys
        self._lock = threading.Lock()
        self._hits: Dict[str, Deque[float]] = {}
        self._bad_key_fails: Dict[str, Deque[float]] = {}
        self._cooldown_until: Dict[str, float] = {}

    def reset(self) -> None:
        with self._lock:
            self._hits.clear()
            self._bad_key_fails.clear()
            self._cooldown_until.clear()

    def _prune_map(self, store: Dict[str, Deque[float]], now: float, window: int) -> None:
        if len(store) < self._max_keys:
            return
        stale = [k for k, dq in store.items() if not dq or (now - dq[-1]) > window]
        for k in stale:
            store.pop(k, None)
        while len(store) >= self._max_keys:
            store.pop(next(iter(store)))

    def check_cooldown(self, ip: str) -> None:
        now = time.monotonic()
        with self._lock:
            until = self._cooldown_until.get(ip, 0.0)
            if until > now:
                retry = max(1, int(until - now))
                raise HTTPException(
                    status_code=429,
                    detail="Too many invalid API key attempts. Cooling down temporarily.",
                    headers={"Retry-After": str(retry)},
                )
            elif ip in self._cooldown_until:
                self._cooldown_until.pop(ip, None)

    def record_bad_key(self, ip: str) -> None:
        now = time.monotonic()
        with self._lock:
            self._prune_map(self._bad_key_fails, now, BAD_KEY_WINDOW_SEC)
            dq = self._bad_key_fails.setdefault(ip, deque())
            cutoff = now - BAD_KEY_WINDOW_SEC
            while dq and dq[0] < cutoff:
                dq.popleft()
            dq.append(now)
            if len(dq) >= BAD_KEY_MAX_FAILS:
                self._cooldown_until[ip] = now + BAD_KEY_COOLDOWN_SEC
                dq.clear()

    def check(self, scope: str, ip: str) -> int:
        """Record one hit for (scope, ip) and return remaining quota, or raise 429."""
        limit, window = RATE_LIMITS.get(scope, (60, 60))
        key = f"{scope}:{ip}"
        now = time.monotonic()
        with self._lock:
            self._prune_map(self._hits, now, window)
            dq = self._hits.setdefault(key, deque())
            cutoff = now - window
            while dq and dq[0] < cutoff:
                dq.popleft()
            if len(dq) >= limit:
                retry = max(1, int(window - (now - dq[0])))
                raise HTTPException(
                    status_code=429,
                    detail="Rate limit exceeded. Please pause briefly and try again.",
                    headers={"Retry-After": str(retry), "X-RateLimit-Remaining": "0"},
                )
            dq.append(now)
            return max(0, limit - len(dq))


RATE_LIMITER = SlidingWindowRateLimiter()


def apply_rate_limit(request: Request, scope: str, ip: Optional[str] = None) -> int:
    """Enforce sliding-window rate limit and stash RFC RateLimit headers on request state."""
    client_ip = ip or extract_client_ip(request)
    limit, window = RATE_LIMITS.get(scope, (60, 60))
    remaining = RATE_LIMITER.check(scope, client_ip)
    request.state.rate_limit_headers = {
        "RateLimit-Limit": str(limit),
        "RateLimit-Remaining": str(remaining),
        "RateLimit-Policy": f"{limit};w={window}",
        "X-RateLimit-Limit": str(limit),
        "X-RateLimit-Remaining": str(remaining),
    }
    return remaining


class AudioSingleflight:
    """Deduplicate concurrent edge-TTS builds for the same cached audio key."""

    def __init__(self, max_locks: int = 512) -> None:
        self._guard = threading.Lock()
        self._locks: Dict[str, threading.Lock] = {}
        self._max_locks = max_locks

    def lock_for(self, key: str) -> threading.Lock:
        with self._guard:
            lk = self._locks.get(key)
            if lk is None:
                if len(self._locks) >= self._max_locks:
                    self._locks.pop(next(iter(self._locks)))
                lk = threading.Lock()
                self._locks[key] = lk
            return lk


AUDIO_FLIGHT = AudioSingleflight()


# ---------------------------------------------------------------------------
# Layer 2: Response Security Headers & CSP
# ---------------------------------------------------------------------------

_CSP_POLICY = (
    "default-src 'self'; "
    "script-src 'self' 'unsafe-inline' https://www.googletagmanager.com https://*.clarity.ms; "
    "style-src 'self' 'unsafe-inline' https://fonts.googleapis.com; "
    "font-src 'self' https://fonts.gstatic.com data:; "
    "img-src 'self' data: https://www.google-analytics.com https://*.google-analytics.com https://*.clarity.ms https://*.bing.com; "
    "media-src 'self' blob:; "
    "connect-src 'self' https://www.google-analytics.com https://*.google-analytics.com https://analytics.google.com https://*.analytics.google.com https://*.googletagmanager.com https://*.clarity.ms; "
    "object-src 'none'; "
    "base-uri 'self'; "
    "form-action 'self'; "
    "frame-ancestors 'none'"
)


def apply_security_headers(request: Request, response: Response) -> None:
    """Attach hardened security & caching headers across HTML and API routes."""
    path = request.url.path
    response.headers.setdefault("X-Content-Type-Options", "nosniff")
    response.headers.setdefault("X-Frame-Options", "DENY")
    response.headers.setdefault(
        "Permissions-Policy",
        "camera=(), geolocation=(), payment=(), usb=(), interest-cohort=(), microphone=(self)",
    )
    response.headers.setdefault("Cross-Origin-Opener-Policy", "same-origin")
    if path.startswith("/og/") or path.startswith("/static/"):
        response.headers.setdefault("Cross-Origin-Resource-Policy", "cross-origin")
    else:
        response.headers.setdefault("Cross-Origin-Resource-Policy", "same-origin")

    if path.startswith("/api/"):
        response.headers.setdefault("Referrer-Policy", "no-referrer")
        if (
            path.startswith("/api/recall/evaluate")
            or path.startswith("/api/voice/extract")
            or path.startswith("/api/tutor/")
            or path.startswith("/api/sync/")
            or path.startswith("/api/security/")
            or path.startswith("/api/lexforge/")
            or path.startswith("/api/admin/")
            or path.startswith("/api/feedback/")
            or path.startswith("/api/telemetry/")
        ):
            response.headers["Cache-Control"] = "no-store, no-cache, must-revalidate, private"
            response.headers["Pragma"] = "no-cache"
            response.headers["Expires"] = "0"
    else:
        response.headers.setdefault("Referrer-Policy", "strict-origin-when-cross-origin")
        if not path.startswith("/static/") and not path.startswith("/og/"):
            response.headers.setdefault("Content-Security-Policy", _CSP_POLICY)
        if path == "/admin" or path.startswith("/admin/"):
            response.headers["Cache-Control"] = "no-store, no-cache, must-revalidate, private"
            response.headers["Pragma"] = "no-cache"
            response.headers["Expires"] = "0"

    if path == "/admin" or path.startswith("/admin/") or path.startswith("/api/admin"):
        response.headers["X-Robots-Tag"] = "noindex, nofollow"

    is_https = (
        request.url.scheme == "https"
        or (request.headers.get("x-forwarded-proto") or "").strip().lower() == "https"
    )
    if is_https:
        response.headers.setdefault("Strict-Transport-Security", "max-age=31536000; includeSubDomains")

    if path.startswith("/static/"):
        if request.query_params.get("v"):
            response.headers.setdefault("Cache-Control", "public, max-age=31536000, immutable")
        else:
            response.headers.setdefault("Cache-Control", "public, max-age=86400")
    elif path in (
        "/sitemap.xml",
        "/robots.txt",
        "/llms.txt",
        "/llms-full.txt",
        "/.well-known/api-catalog",
        "/.well-known/ai-catalog.json",
        "/openapi.json",
    ):
        response.headers.setdefault("Cache-Control", "public, max-age=3600")

    rl_headers = getattr(request.state, "rate_limit_headers", None)
    if rl_headers:
        for hdr_name, hdr_val in rl_headers.items():
            response.headers.setdefault(hdr_name, hdr_val)


def get_security_posture() -> Dict[str, Any]:
    """Non-sensitive summary of active 3-layer security controls for /api/security/status."""
    return {
        "status": "hardened",
        "zero_user_data_retention": True,
        "server_key_persistence": False,
        "layers": [
            {
                "layer": 1,
                "name": "Zero-Knowledge Browser Vault",
                "controls": [
                    "AES-256-GCM encrypted browser vault (non-extractable Web Crypto key in IndexedDB)",
                    "Optional tab-only ephemeral mode for shared/public computers",
                    "Automatic purge of legacy plaintext localStorage keys",
                    "Never repopulates plaintext API keys into DOM inputs",
                ],
            },
            {
                "layer": 2,
                "name": "Transport, Origin & API Gateway Shield",
                "controls": [
                    "Header-only X-Gemini-Key transit (URL query keys rejected HTTP 400)",
                    "Origin, Referer & Sec-Fetch-Site cross-site CSRF blocking",
                    "Strict CSP, X-Frame-Options: DENY, Referrer-Policy: no-referrer on APIs",
                    "Cache-Control: no-store on compute endpoints & 32 KB payload cap",
                ],
            },
            {
                "layer": 3,
                "name": "Stateless Ephemeral Runtime & Abuse Shield",
                "controls": [
                    "Ephemeral per-request Gemini client (no server RAM caching of user keys)",
                    "Zero database writes of student answers, voice dumps, or API keys",
                    "Prompt-injection isolation delimiters & automatic key scrubbing on errors",
                    "Sliding-window rate limits + invalid-key brute-force cooldown",
                ],
            },
        ],
    }


# ---------------------------------------------------------------------------
# Admin Tab Authentication (Stateless HMAC-SHA256 HttpOnly Cookie)
# ---------------------------------------------------------------------------

ADMIN_COOKIE_NAME = "artha_admin_session"
ADMIN_SESSION_TTL_SEC = 12 * 3600


def is_admin_configured() -> bool:
    return bool(config_manager.load_admin_key())


def can_setup_local_admin(request: Request) -> bool:
    """Allow one-time passcode creation in browser ONLY on localhost non-shared dev runs."""
    if config_manager.is_shared_deploy() or is_admin_configured():
        return False
    host = (request.url.hostname or "").lower()
    client_host = (request.client.host if request.client else "").lower()
    return host in ("localhost", "127.0.0.1") or client_host in ("127.0.0.1", "::1", "testclient")


def _admin_signing_secret() -> bytes:
    explicit = os.environ.get("ARTHARECALL_ADMIN_SESSION_SECRET", "").strip()
    if explicit:
        return hashlib.sha256(explicit.encode("utf-8")).digest()
    admin_key = config_manager.load_admin_key()
    return hashlib.sha256(f"artha-admin-cookie-v1:{admin_key}".encode("utf-8")).digest()


def verify_admin_passcode(candidate: Optional[str]) -> bool:
    expected = config_manager.load_admin_key()
    if not expected or candidate is None:
        return False
    cand = str(candidate).strip()
    if not cand:
        return False
    return hmac.compare_digest(cand.encode("utf-8"), expected.encode("utf-8"))


def create_admin_session_token(ttl_seconds: int = ADMIN_SESSION_TTL_SEC) -> str:
    if not is_admin_configured():
        raise HTTPException(status_code=503, detail="Admin passcode is not configured.")
    exp = int(time.time()) + max(300, int(ttl_seconds))
    nonce = secrets.token_hex(12)
    payload = f"{exp}.{nonce}"
    sig = hmac.new(_admin_signing_secret(), payload.encode("utf-8"), hashlib.sha256).hexdigest()
    return f"{payload}.{sig}"


def verify_admin_session_token(token: Optional[str]) -> bool:
    if not token or not is_admin_configured():
        return False
    parts = str(token).strip().split(".")
    if len(parts) != 3:
        return False
    exp_s, nonce, sig = parts
    if not exp_s.isdigit() or not nonce or not sig:
        return False
    if int(exp_s) < int(time.time()):
        return False
    payload = f"{exp_s}.{nonce}"
    expected_sig = hmac.new(_admin_signing_secret(), payload.encode("utf-8"), hashlib.sha256).hexdigest()
    return hmac.compare_digest(sig, expected_sig)


def is_admin_authenticated(request: Request) -> bool:
    token = request.cookies.get(ADMIN_COOKIE_NAME)
    return verify_admin_session_token(token)


def require_admin(request: Request) -> None:
    if not is_admin_configured():
        raise HTTPException(status_code=503, detail="Admin dashboard is locked until ARTHARECALL_ADMIN_KEY is configured.")
    if not is_admin_authenticated(request):
        raise HTTPException(status_code=401, detail="Admin authentication required.")


def set_admin_session_cookie(request: Request, response: Response, token: str, ttl_seconds: int = ADMIN_SESSION_TTL_SEC) -> None:
    is_https = (
        request.url.scheme == "https"
        or (request.headers.get("x-forwarded-proto") or "").strip().lower() == "https"
    )
    response.set_cookie(
        key=ADMIN_COOKIE_NAME,
        value=token,
        max_age=ttl_seconds,
        httponly=True,
        samesite="strict",
        secure=is_https,
        path="/",
    )


def clear_admin_session_cookie(response: Response) -> None:
    response.delete_cookie(key=ADMIN_COOKIE_NAME, path="/")

