"""
Server-side persistent progress & session store for LexForge (Paper 2 Law Arcade).

CRITICAL PRIVACY & ZERO-RETENTION RULE:
- NEVER touches `artharecall.db` (the read-only statutory vault & recall DB).
- Stores ONLY anonymous random `player_id` ("lf_...") + user-copyable recovery code
  ("LF-XXXX-XXXX"), section mastery tiers, XP, streaks, and active game sessions.
- ZERO PII (no email, phone, IP, name) and ZERO LLM/API keys.
- Uses MongoDB (`MONGODB_URI`) when configured so progress survives container restarts
  and syncs across devices; falls back cleanly to a separate `player_progress.db` SQLite DB.
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import secrets
import sqlite3
import time
from datetime import datetime, timedelta, timezone
from typing import Any, Dict, Optional

try:
    from pymongo import MongoClient
except ImportError:  # pragma: no cover
    MongoClient = None  # type: ignore


DEFAULT_SQLITE_PATH = os.path.join(os.path.dirname(__file__), "player_progress.db")
_SAFE_CODE_ALPHABET = "23456789ABCDEFGHJKLMNPQRSTUVWXYZ"
_VALID_PLAYER_ID_RE = re.compile(r"^[a-zA-Z0-9_-]{12,64}$")
_VALID_RECOVERY_RE = re.compile(r"^LF-[23456789A-HJ-NP-Z]{4}-[23456789A-HJ-NP-Z]{4}$")

_mongo_client: Optional[Any] = None
_mongo_disabled_until: float = 0.0
_db_initialized_paths: set[str] = set()


def _sqlite_path() -> str:
    return os.getenv("LEXFORGE_PROGRESS_DB_PATH") or DEFAULT_SQLITE_PATH


def is_server_cloud_tracker_enabled() -> bool:
    return bool(os.getenv("MONGODB_URI") and MongoClient is not None)


def tracker_backend_name() -> str:
    return "mongodb" if is_server_cloud_tracker_enabled() else "sqlite"


def ist_today_str() -> str:
    ist = timezone(timedelta(hours=5, minutes=30))
    return datetime.now(ist).strftime("%Y-%m-%d")


def _utc_now_iso() -> str:
    return datetime.now(timezone.utc).isoformat()


def _hash_recovery_code(code: str) -> str:
    normalized = code.strip().upper()
    return hashlib.sha256(f"lexforge:{normalized}".encode("utf-8")).hexdigest()


def generate_player_id() -> str:
    return f"lf_{secrets.token_hex(12)}"


def generate_recovery_code() -> str:
    p1 = "".join(secrets.choice(_SAFE_CODE_ALPHABET) for _ in range(4))
    p2 = "".join(secrets.choice(_SAFE_CODE_ALPHABET) for _ in range(4))
    return f"LF-{p1}-{p2}"


def is_valid_player_id(player_id: Optional[str]) -> bool:
    return bool(player_id and _VALID_PLAYER_ID_RE.match(player_id.strip()))


def normalize_recovery_code(raw: str) -> Optional[str]:
    clean = re.sub(r"[^A-Za-z0-9]", "", (raw or "").strip().upper())
    if clean.startswith("LF") and len(clean) == 10:
        formatted = f"LF-{clean[2:6]}-{clean[6:10]}"
    elif len(clean) == 8:
        formatted = f"LF-{clean[0:4]}-{clean[4:8]}"
    else:
        return None
    return formatted if _VALID_RECOVERY_RE.match(formatted) else None


def _get_sqlite_conn() -> sqlite3.Connection:
    path = _sqlite_path()
    conn = sqlite3.connect(path, timeout=10.0)
    conn.row_factory = sqlite3.Row
    if path not in _db_initialized_paths:
        conn.execute("PRAGMA journal_mode=WAL;")
        conn.execute("PRAGMA busy_timeout=5000;")
        conn.execute(
            """
            CREATE TABLE IF NOT EXISTS lexforge_players (
                player_id TEXT PRIMARY KEY,
                recovery_code TEXT NOT NULL,
                recovery_hash TEXT NOT NULL UNIQUE,
                profile_json TEXT NOT NULL,
                updated_at TEXT NOT NULL
            )
            """
        )
        conn.execute(
            """
            CREATE TABLE IF NOT EXISTS lexforge_sessions (
                session_id TEXT PRIMARY KEY,
                player_id TEXT NOT NULL,
                state_json TEXT NOT NULL,
                created_at REAL NOT NULL,
                expires_at REAL NOT NULL
            )
            """
        )
        conn.execute(
            "CREATE INDEX IF NOT EXISTS idx_lexforge_recovery_hash ON lexforge_players(recovery_hash)"
        )
        conn.execute(
            "CREATE INDEX IF NOT EXISTS idx_lexforge_sessions_exp ON lexforge_sessions(expires_at)"
        )
        conn.commit()
        _db_initialized_paths.add(path)
    return conn


def _get_mongo_collections():
    global _mongo_client, _mongo_disabled_until
    uri = os.getenv("MONGODB_URI")
    if not uri or MongoClient is None:
        return None, None
    now = time.time()
    if now < _mongo_disabled_until:
        return None, None
    try:
        if _mongo_client is None:
            _mongo_client = MongoClient(uri, serverSelectionTimeoutMS=2500, connectTimeoutMS=2500)
        db_name = (os.getenv("MONGODB_DB") or "artharecall").strip() or "artharecall"
        db = _mongo_client[db_name]
        players_col = db["lexforge_players"]
        sessions_col = db["lexforge_sessions"]
        players_col.create_index("player_id", unique=True)
        players_col.create_index("recovery_hash", unique=True)
        sessions_col.create_index("session_id", unique=True)
        sessions_col.create_index("expires_at_dt", expireAfterSeconds=0)
        return players_col, sessions_col
    except Exception:
        # Back off briefly if Mongo host is momentarily unreachable so API keeps working on SQLite
        _mongo_disabled_until = now + 30.0
        return None, None


def _default_profile(player_id: str, recovery_code: str) -> Dict[str, Any]:
    return {
        "player_id": player_id,
        "recovery_code": recovery_code,
        "xp": 0,
        "streak": 0,
        "last_play_date": None,
        "best_combo": 0,
        "games_played": 0,
        "rounds_solved": 0,
        "rounds_correct": 0,
        "mastery": {},       # str(section_id) -> 1 (seen/practiced) | 2 (sharp) | 3 (gold mastered)
        "weak_ids": [],      # list[int] of section IDs missed recently
        "daily_best": {},    # {"YYYY-MM-DD": {"score": int, "correct": int, "total": int}}
        "updated_at": _utc_now_iso(),
    }


def _normalize_profile(raw: Dict[str, Any]) -> Dict[str, Any]:
    pid = str(raw.get("player_id") or generate_player_id())
    rcode = normalize_recovery_code(str(raw.get("recovery_code") or "")) or generate_recovery_code()
    base = _default_profile(pid, rcode)
    for k in ("xp", "streak", "best_combo", "games_played", "rounds_solved", "rounds_correct"):
        try:
            base[k] = max(0, int(raw.get(k) or 0))
        except (TypeError, ValueError):
            pass
    if isinstance(raw.get("last_play_date"), str):
        base["last_play_date"] = raw["last_play_date"][:10]
    if isinstance(raw.get("mastery"), dict):
        clean_m: Dict[str, int] = {}
        for sk, tv in raw["mastery"].items():
            try:
                tier = min(3, max(0, int(tv)))
                if tier > 0:
                    clean_m[str(int(sk))] = tier
            except (TypeError, ValueError):
                continue
        base["mastery"] = clean_m
    if isinstance(raw.get("weak_ids"), list):
        clean_w: list[int] = []
        for wid in raw["weak_ids"]:
            try:
                iv = int(wid)
                if iv > 0 and iv not in clean_w:
                    clean_w.append(iv)
            except (TypeError, ValueError):
                continue
        base["weak_ids"] = clean_w[:250]
    if isinstance(raw.get("daily_best"), dict):
        # Keep only most recent 14 days
        items = sorted(raw["daily_best"].items(), reverse=True)[:14]
        clean_d: Dict[str, Dict[str, int]] = {}
        for dk, dv in items:
            if isinstance(dv, dict):
                clean_d[str(dk)[:10]] = {
                    "score": max(0, int(dv.get("score") or 0)),
                    "correct": max(0, int(dv.get("correct") or 0)),
                    "total": max(0, int(dv.get("total") or 0)),
                }
        base["daily_best"] = clean_d
    base["updated_at"] = str(raw.get("updated_at") or _utc_now_iso())
    return base


def _load_player_raw(player_id: str) -> Optional[Dict[str, Any]]:
    players_col, _ = _get_mongo_collections()
    if players_col is not None:
        try:
            doc = players_col.find_one({"player_id": player_id}, {"_id": 0, "profile": 1})
            if doc and isinstance(doc.get("profile"), dict):
                return _normalize_profile(doc["profile"])
        except Exception:
            pass

    conn = _get_sqlite_conn()
    try:
        row = conn.execute(
            "SELECT profile_json FROM lexforge_players WHERE player_id = ?",
            (player_id,),
        ).fetchone()
        if row:
            return _normalize_profile(json.loads(row["profile_json"]))
    finally:
        conn.close()
    return None


def save_player_profile(profile: Dict[str, Any]) -> Dict[str, Any]:
    clean = _normalize_profile(profile)
    clean["updated_at"] = _utc_now_iso()
    pid = clean["player_id"]
    rcode = clean["recovery_code"]
    rhash = _hash_recovery_code(rcode)
    serialized = json.dumps(clean, ensure_ascii=False)

    conn = _get_sqlite_conn()
    try:
        conn.execute(
            """
            INSERT INTO lexforge_players (player_id, recovery_code, recovery_hash, profile_json, updated_at)
            VALUES (?, ?, ?, ?, ?)
            ON CONFLICT(player_id) DO UPDATE SET
                recovery_code = excluded.recovery_code,
                recovery_hash = excluded.recovery_hash,
                profile_json = excluded.profile_json,
                updated_at = excluded.updated_at
            """,
            (pid, rcode, rhash, serialized, clean["updated_at"]),
        )
        conn.commit()
    finally:
        conn.close()

    players_col, _ = _get_mongo_collections()
    if players_col is not None:
        try:
            players_col.update_one(
                {"player_id": pid},
                {
                    "$set": {
                        "player_id": pid,
                        "recovery_hash": rhash,
                        "profile": clean,
                        "updated_at": clean["updated_at"],
                    }
                },
                upsert=True,
            )
        except Exception:
            pass

    return clean


def get_or_create_player(player_id: Optional[str]) -> Dict[str, Any]:
    """Load an existing player profile or provision a fresh anonymous tracking profile."""
    clean_id = player_id.strip() if is_valid_player_id(player_id) else None
    if clean_id:
        existing = _load_player_raw(clean_id)
        if existing is not None:
            return existing
        profile = _default_profile(clean_id, generate_recovery_code())
        return save_player_profile(profile)

    new_id = generate_player_id()
    profile = _default_profile(new_id, generate_recovery_code())
    return save_player_profile(profile)


def restore_player_by_recovery_code(raw_code: str) -> Optional[Dict[str, Any]]:
    """Lookup persisted server progress using user's LF-XXXX-XXXX recovery code."""
    normalized = normalize_recovery_code(raw_code)
    if not normalized:
        return None
    rhash = _hash_recovery_code(normalized)

    players_col, _ = _get_mongo_collections()
    if players_col is not None:
        try:
            doc = players_col.find_one({"recovery_hash": rhash}, {"_id": 0, "profile": 1})
            if doc and isinstance(doc.get("profile"), dict):
                return save_player_profile(doc["profile"])
        except Exception:
            pass

    conn = _get_sqlite_conn()
    try:
        row = conn.execute(
            "SELECT profile_json FROM lexforge_players WHERE recovery_hash = ?",
            (rhash,),
        ).fetchone()
        if row:
            return _normalize_profile(json.loads(row["profile_json"]))
    finally:
        conn.close()
    return None


def save_game_session(session_id: str, player_id: str, state: Dict[str, Any], ttl_seconds: int = 86400) -> None:
    now = time.time()
    expires = now + ttl_seconds
    serialized = json.dumps(state, ensure_ascii=False)

    conn = _get_sqlite_conn()
    try:
        # Lazily prune expired sessions
        conn.execute("DELETE FROM lexforge_sessions WHERE expires_at < ?", (now,))
        conn.execute(
            """
            INSERT INTO lexforge_sessions (session_id, player_id, state_json, created_at, expires_at)
            VALUES (?, ?, ?, ?, ?)
            ON CONFLICT(session_id) DO UPDATE SET
                state_json = excluded.state_json,
                expires_at = excluded.expires_at
            """,
            (session_id, player_id, serialized, now, expires),
        )
        conn.commit()
    finally:
        conn.close()

    _, sessions_col = _get_mongo_collections()
    if sessions_col is not None:
        try:
            sessions_col.update_one(
                {"session_id": session_id},
                {
                    "$set": {
                        "session_id": session_id,
                        "player_id": player_id,
                        "state_json": serialized,
                        "expires_at_dt": datetime.fromtimestamp(expires, tz=timezone.utc),
                    }
                },
                upsert=True,
            )
        except Exception:
            pass


def load_game_session(session_id: str, player_id: str) -> Optional[Dict[str, Any]]:
    """Fetch authoritative session state if valid, unexpired, and owned by player_id."""
    if not session_id or not player_id:
        return None
    now = time.time()

    conn = _get_sqlite_conn()
    try:
        row = conn.execute(
            "SELECT state_json, expires_at FROM lexforge_sessions WHERE session_id = ? AND player_id = ?",
            (session_id, player_id),
        ).fetchone()
        if row and float(row["expires_at"]) >= now:
            return json.loads(row["state_json"])
    finally:
        conn.close()

    _, sessions_col = _get_mongo_collections()
    if sessions_col is not None:
        try:
            doc = sessions_col.find_one(
                {"session_id": session_id, "player_id": player_id},
                {"_id": 0, "state_json": 1, "expires_at_dt": 1},
            )
            if doc and isinstance(doc.get("state_json"), str):
                exp = doc.get("expires_at_dt")
                if exp is None or exp.replace(tzinfo=timezone.utc).timestamp() >= now:
                    return json.loads(doc["state_json"])
        except Exception:
            pass

    return None
