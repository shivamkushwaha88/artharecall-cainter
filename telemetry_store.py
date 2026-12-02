"""
telemetry_store.py — Zero-PII First-Party Analytics & Universal Feedback Store.

CRITICAL PRIVACY & ZERO-RETENTION GUARANTEES:
- NEVER touches `artharecall.db` for writes (only reads static syllabus metadata).
- Stores ZERO PII: no IP addresses, no User-Agent strings, no emails, no names,
  no persistent cross-day user IDs, no student answers, and no Gemini API keys.
- Stores traffic, impressions, dwell time, scroll depth, search terms, recall/audio/game
  outcomes strictly as daily aggregate counters (keyed by IST date YYYY-MM-DD).
- Uses MongoDB (`MONGODB_URI`) when configured for cloud persistence across restarts;
  automatically falls back to an isolated SQLite database (`admin_telemetry.db`).
"""

from __future__ import annotations

import csv
import io
import json
import logging
import os
import re
import sqlite3
import threading
import time
import uuid
from collections import defaultdict
from datetime import datetime, timedelta, timezone
from functools import lru_cache
from typing import Any, Dict, Iterable, List, Optional, Tuple

try:
    from pymongo import MongoClient
except ImportError:  # pragma: no cover
    MongoClient = None  # type: ignore

try:
    import certifi
except ImportError:  # pragma: no cover
    certifi = None  # type: ignore

import init_db
import security
import vault_service

IST = timezone(timedelta(hours=5, minutes=30))
DEFAULT_SQLITE_PATH = os.path.join(os.path.dirname(os.path.abspath(__file__)), "admin_telemetry.db")
logger = logging.getLogger("artharecall.telemetry")

_MONGO_LOCK = threading.Lock()
_MONGO_CLIENT: Optional[Any] = None
_MONGO_INDEXED: bool = False
_MONGO_DISABLED_UNTIL: float = 0.0
_LAST_MONGO_ERROR: str = ""
_SQLITE_LOCK = threading.Lock()
_SQLITE_INIT_PATHS: set[str] = set()

VALID_EVENT_TYPES = frozenset({
    "page_view",
    "impression",
    "dwell",
    "scroll",
    "section_action",
    "audio_event",
    "tool_action",
    "search_event",
})

VALID_FEEDBACK_KINDS = frozenset({"feedback", "report", "game_feedback", "reaction"})
VALID_FEEDBACK_STATUSES = frozenset({"new", "triaged", "fixed", "wontfix"})
VALID_SENTIMENTS = frozenset({"positive", "neutral", "negative", ""})
VALID_ROUTE_GROUPS = frozenset({
    "home", "syllabus", "paper", "chapter", "section", "amendments",
    "recall", "law_arcade", "cram_sheets", "voice_notes", "search", "trust", "other",
})
VALID_REFERRERS = frozenset({"google", "direct", "heyartha", "social", "other"})
VALID_DEVICES = frozenset({"mobile", "desktop", "pwa"})

DAILY_INT_FIELDS = (
    "page_views",
    "unique_daily_visitors",
    "returning_visitors",
    "sessions",
    "multi_page_sessions",
    "impressions",
    "engaged_reads",
    "total_dwell_ms",
    "dwell_samples",
    "device_mobile",
    "device_desktop",
    "device_pwa",
    "ref_google",
    "ref_direct",
    "ref_heyartha",
    "ref_social",
    "ref_other",
    "audio_plays",
    "audio_completions",
    "audio_downloads",
    "audio_neerja",
    "audio_prabhat",
    "recall_flip_reveals",
    "recall_flip_mastered",
    "recall_flip_missed",
    "recall_exam_attempts",
    "recall_exam_passes",
    "recall_exam_score_sum",
    "recall_exam_gemini",
    "tutor_asks",
    "tutor_gemini",
    "voice_mic_uses",
    "voice_notes_extracts",
    "voice_notes_gemini",
    "cram_exports",
    "simulator_runs",
)

PAGE_INT_FIELDS = (
    "views",
    "impressions",
    "engaged_views",
    "total_dwell_ms",
    "dwell_samples",
    "scroll_50_hits",
    "scroll_90_hits",
    "actions",
)

SECTION_INT_FIELDS = (
    "views",
    "impressions",
    "blind_toggles",
    "audio_plays",
    "audio_downloads",
    "tutor_asks",
    "recall_attempts",
    "recall_passes",
    "recall_score_sum",
    "bookmarks",
    "revisions",
    "simulator_runs",
    "reactions_up",
    "reactions_down",
    "reports_count",
)

GAME_DAILY_INT_FIELDS = (
    "runs_started",
    "runs_completed",
    "runs_game_over",
    "daily_blitz_runs",
    "zen_runs",
    "arcade_runs",
    "rounds_played",
    "rounds_correct",
    "clues_revealed",
    "shield_saves",
    "total_elapsed_ms",
)

GAME_MODE_INT_FIELDS = (
    "rounds_played",
    "rounds_correct",
    "clues_revealed",
    "total_elapsed_ms",
    "shield_saves",
)


def ist_now() -> datetime:
    return datetime.now(IST)


def ist_today_str() -> str:
    return ist_now().strftime("%Y-%m-%d")


def _utc_now_iso() -> str:
    return datetime.now(timezone.utc).isoformat()


def _telemetry_sqlite_path() -> str:
    explicit = os.getenv("ARTHARECALL_TELEMETRY_DB_PATH", "").strip()
    if explicit:
        return explicit
    prog = os.getenv("LEXFORGE_PROGRESS_DB_PATH", "").strip()
    if prog:
        return os.path.join(os.path.dirname(os.path.abspath(prog)), "admin_telemetry.db")
    return DEFAULT_SQLITE_PATH


def is_mongodb_enabled() -> bool:
    return bool(os.getenv("MONGODB_URI", "").strip() and MongoClient is not None)


def backend_name() -> str:
    return "mongodb" if _get_mongo_db() is not None else "sqlite"


def _format_mongo_error(exc: Exception) -> str:
    msg = re.sub(r"mongodb(?:\+srv)?://[^\s@]+@", "mongodb://***@", str(exc))
    return f"{type(exc).__name__}: {msg[:180]}"


def _get_mongo_db():
    global _MONGO_CLIENT, _MONGO_INDEXED, _MONGO_DISABLED_UNTIL, _LAST_MONGO_ERROR
    uri = os.getenv("MONGODB_URI", "").strip()
    if not uri or MongoClient is None:
        return None
    now = time.time()
    if now < _MONGO_DISABLED_UNTIL:
        return None
    with _MONGO_LOCK:
        if _MONGO_CLIENT is None:
            try:
                kwargs: Dict[str, Any] = {
                    "serverSelectionTimeoutMS": 5000,
                    "connectTimeoutMS": 5000,
                }
                if certifi is not None and (uri.startswith("mongodb+srv://") or "tls=true" in uri.lower() or "ssl=true" in uri.lower()):
                    kwargs["tlsCAFile"] = certifi.where()
                _MONGO_CLIENT = MongoClient(uri, **kwargs)
                _MONGO_INDEXED = False
            except Exception as exc:
                _LAST_MONGO_ERROR = _format_mongo_error(exc)
                logger.warning("MongoDB client init failed (%s); using SQLite fallback", _LAST_MONGO_ERROR)
                _MONGO_DISABLED_UNTIL = now + 30.0
                return None
        try:
            db_name = (os.getenv("MONGODB_DB") or "artharecall").strip() or "artharecall"
            db = _MONGO_CLIENT[db_name]
            if not _MONGO_INDEXED:
                db["telemetry_daily"].create_index("ist_date", unique=True)
                db["telemetry_pages"].create_index([("ist_date", 1), ("path", 1)], unique=True)
                db["telemetry_sections"].create_index([("ist_date", 1), ("section_id", 1)], unique=True)
                db["telemetry_searches"].create_index([("ist_date", 1), ("query_norm", 1)], unique=True)
                db["telemetry_hours"].create_index([("ist_date", 1), ("hour_ist", 1)], unique=True)
                db["telemetry_game_daily"].create_index("ist_date", unique=True)
                db["telemetry_game_modes"].create_index([("ist_date", 1), ("mode", 1)], unique=True)
                db["telemetry_game_sections"].create_index([("ist_date", 1), ("section_id", 1)], unique=True)
                db["feedback_reports"].create_index("id", unique=True)
                db["feedback_reports"].create_index([("status", 1), ("created_at", -1)])
                _MONGO_INDEXED = True
            _LAST_MONGO_ERROR = ""
            return db
        except Exception as exc:
            _LAST_MONGO_ERROR = _format_mongo_error(exc)
            logger.warning("MongoDB operation failed (%s); using SQLite fallback", _LAST_MONGO_ERROR)
            try:
                _MONGO_CLIENT.close()
            except Exception:
                pass
            _MONGO_CLIENT = None
            _MONGO_INDEXED = False
            _MONGO_DISABLED_UNTIL = now + 30.0
            return None


def _get_sqlite_conn() -> sqlite3.Connection:
    path = _telemetry_sqlite_path()
    os.makedirs(os.path.dirname(os.path.abspath(path)), exist_ok=True)
    with _SQLITE_LOCK:
        conn = sqlite3.connect(path, timeout=10.0)
        conn.row_factory = sqlite3.Row
        if path not in _SQLITE_INIT_PATHS:
            conn.execute("PRAGMA journal_mode=WAL;")
            conn.execute("PRAGMA busy_timeout=5000;")
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS daily_overview (
                    ist_date TEXT PRIMARY KEY,
                    page_views INTEGER NOT NULL DEFAULT 0,
                    unique_daily_visitors INTEGER NOT NULL DEFAULT 0,
                    returning_visitors INTEGER NOT NULL DEFAULT 0,
                    sessions INTEGER NOT NULL DEFAULT 0,
                    multi_page_sessions INTEGER NOT NULL DEFAULT 0,
                    impressions INTEGER NOT NULL DEFAULT 0,
                    engaged_reads INTEGER NOT NULL DEFAULT 0,
                    total_dwell_ms INTEGER NOT NULL DEFAULT 0,
                    dwell_samples INTEGER NOT NULL DEFAULT 0,
                    device_mobile INTEGER NOT NULL DEFAULT 0,
                    device_desktop INTEGER NOT NULL DEFAULT 0,
                    device_pwa INTEGER NOT NULL DEFAULT 0,
                    ref_google INTEGER NOT NULL DEFAULT 0,
                    ref_direct INTEGER NOT NULL DEFAULT 0,
                    ref_heyartha INTEGER NOT NULL DEFAULT 0,
                    ref_social INTEGER NOT NULL DEFAULT 0,
                    ref_other INTEGER NOT NULL DEFAULT 0,
                    audio_plays INTEGER NOT NULL DEFAULT 0,
                    audio_completions INTEGER NOT NULL DEFAULT 0,
                    audio_downloads INTEGER NOT NULL DEFAULT 0,
                    audio_neerja INTEGER NOT NULL DEFAULT 0,
                    audio_prabhat INTEGER NOT NULL DEFAULT 0,
                    recall_flip_reveals INTEGER NOT NULL DEFAULT 0,
                    recall_flip_mastered INTEGER NOT NULL DEFAULT 0,
                    recall_flip_missed INTEGER NOT NULL DEFAULT 0,
                    recall_exam_attempts INTEGER NOT NULL DEFAULT 0,
                    recall_exam_passes INTEGER NOT NULL DEFAULT 0,
                    recall_exam_score_sum INTEGER NOT NULL DEFAULT 0,
                    recall_exam_gemini INTEGER NOT NULL DEFAULT 0,
                    tutor_asks INTEGER NOT NULL DEFAULT 0,
                    tutor_gemini INTEGER NOT NULL DEFAULT 0,
                    voice_mic_uses INTEGER NOT NULL DEFAULT 0,
                    voice_notes_extracts INTEGER NOT NULL DEFAULT 0,
                    voice_notes_gemini INTEGER NOT NULL DEFAULT 0,
                    cram_exports INTEGER NOT NULL DEFAULT 0,
                    simulator_runs INTEGER NOT NULL DEFAULT 0
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS page_daily_stats (
                    ist_date TEXT NOT NULL,
                    path TEXT NOT NULL,
                    route_group TEXT NOT NULL DEFAULT 'other',
                    title TEXT NOT NULL DEFAULT '',
                    paper_code TEXT NOT NULL DEFAULT '',
                    views INTEGER NOT NULL DEFAULT 0,
                    impressions INTEGER NOT NULL DEFAULT 0,
                    engaged_views INTEGER NOT NULL DEFAULT 0,
                    total_dwell_ms INTEGER NOT NULL DEFAULT 0,
                    dwell_samples INTEGER NOT NULL DEFAULT 0,
                    scroll_50_hits INTEGER NOT NULL DEFAULT 0,
                    scroll_90_hits INTEGER NOT NULL DEFAULT 0,
                    actions INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (ist_date, path)
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS section_daily_stats (
                    ist_date TEXT NOT NULL,
                    section_id INTEGER NOT NULL,
                    paper_code TEXT NOT NULL DEFAULT '',
                    chapter_number INTEGER NOT NULL DEFAULT 0,
                    section_code TEXT NOT NULL DEFAULT '',
                    title TEXT NOT NULL DEFAULT '',
                    views INTEGER NOT NULL DEFAULT 0,
                    impressions INTEGER NOT NULL DEFAULT 0,
                    blind_toggles INTEGER NOT NULL DEFAULT 0,
                    audio_plays INTEGER NOT NULL DEFAULT 0,
                    audio_downloads INTEGER NOT NULL DEFAULT 0,
                    tutor_asks INTEGER NOT NULL DEFAULT 0,
                    recall_attempts INTEGER NOT NULL DEFAULT 0,
                    recall_passes INTEGER NOT NULL DEFAULT 0,
                    recall_score_sum INTEGER NOT NULL DEFAULT 0,
                    bookmarks INTEGER NOT NULL DEFAULT 0,
                    revisions INTEGER NOT NULL DEFAULT 0,
                    simulator_runs INTEGER NOT NULL DEFAULT 0,
                    reactions_up INTEGER NOT NULL DEFAULT 0,
                    reactions_down INTEGER NOT NULL DEFAULT 0,
                    reports_count INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (ist_date, section_id)
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS search_daily_stats (
                    ist_date TEXT NOT NULL,
                    query_norm TEXT NOT NULL,
                    search_count INTEGER NOT NULL DEFAULT 0,
                    zero_result_count INTEGER NOT NULL DEFAULT 0,
                    last_result_count INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (ist_date, query_norm)
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS hourly_daily_stats (
                    ist_date TEXT NOT NULL,
                    hour_ist INTEGER NOT NULL,
                    events_count INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (ist_date, hour_ist)
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS game_daily_stats (
                    ist_date TEXT PRIMARY KEY,
                    runs_started INTEGER NOT NULL DEFAULT 0,
                    runs_completed INTEGER NOT NULL DEFAULT 0,
                    runs_game_over INTEGER NOT NULL DEFAULT 0,
                    daily_blitz_runs INTEGER NOT NULL DEFAULT 0,
                    zen_runs INTEGER NOT NULL DEFAULT 0,
                    arcade_runs INTEGER NOT NULL DEFAULT 0,
                    rounds_played INTEGER NOT NULL DEFAULT 0,
                    rounds_correct INTEGER NOT NULL DEFAULT 0,
                    clues_revealed INTEGER NOT NULL DEFAULT 0,
                    shield_saves INTEGER NOT NULL DEFAULT 0,
                    total_elapsed_ms INTEGER NOT NULL DEFAULT 0
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS game_mode_daily_stats (
                    ist_date TEXT NOT NULL,
                    mode TEXT NOT NULL,
                    rounds_played INTEGER NOT NULL DEFAULT 0,
                    rounds_correct INTEGER NOT NULL DEFAULT 0,
                    clues_revealed INTEGER NOT NULL DEFAULT 0,
                    total_elapsed_ms INTEGER NOT NULL DEFAULT 0,
                    shield_saves INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (ist_date, mode)
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS game_section_daily_stats (
                    ist_date TEXT NOT NULL,
                    section_id INTEGER NOT NULL,
                    section_code TEXT NOT NULL DEFAULT '',
                    title TEXT NOT NULL DEFAULT '',
                    chapter_number INTEGER NOT NULL DEFAULT 0,
                    attempts INTEGER NOT NULL DEFAULT 0,
                    correct INTEGER NOT NULL DEFAULT 0,
                    misses INTEGER NOT NULL DEFAULT 0,
                    clues_used INTEGER NOT NULL DEFAULT 0,
                    PRIMARY KEY (ist_date, section_id)
                )
                """
            )
            conn.execute(
                """
                CREATE TABLE IF NOT EXISTS feedback_reports (
                    id TEXT PRIMARY KEY,
                    created_at TEXT NOT NULL,
                    ist_date TEXT NOT NULL,
                    kind TEXT NOT NULL,
                    surface TEXT NOT NULL,
                    sentiment TEXT NOT NULL DEFAULT '',
                    rating INTEGER NOT NULL DEFAULT 0,
                    category TEXT NOT NULL DEFAULT '',
                    tags_json TEXT NOT NULL DEFAULT '[]',
                    message TEXT NOT NULL DEFAULT '',
                    page_path TEXT NOT NULL DEFAULT '',
                    paper_code TEXT NOT NULL DEFAULT '',
                    chapter_number INTEGER NOT NULL DEFAULT 0,
                    section_id INTEGER NOT NULL DEFAULT 0,
                    section_code TEXT NOT NULL DEFAULT '',
                    card_id INTEGER NOT NULL DEFAULT 0,
                    meta_json TEXT NOT NULL DEFAULT '{}',
                    status TEXT NOT NULL DEFAULT 'new',
                    admin_note TEXT NOT NULL DEFAULT '',
                    resolved_at TEXT NOT NULL DEFAULT ''
                )
                """
            )
            conn.execute("CREATE INDEX IF NOT EXISTS idx_fb_status_created ON feedback_reports(status, created_at DESC)")
            conn.execute("CREATE INDEX IF NOT EXISTS idx_fb_ist_date ON feedback_reports(ist_date)")
            conn.commit()
            _SQLITE_INIT_PATHS.add(path)
        return conn


@lru_cache(maxsize=1)
def _vault_metadata() -> Dict[str, Any]:
    """Read-only static metadata from artharecall.db for enriching section/paper reports."""
    sections: Dict[int, Dict[str, Any]] = {}
    paper_totals: Dict[str, Dict[str, Any]] = {}
    for code, meta in vault_service.PAPER_META.items():
        paper_totals[code] = {
            "paper_code": code,
            "short": meta["short"],
            "name": meta["name"],
            "accent": meta["accent"],
            "group": meta["group"],
            "total_sections": 0,
            "total_cards": 0,
            "amended_count": 0,
            "url": f"/paper/{meta['slug']}",
        }

    conn = init_db.get_db()
    try:
        rows = conn.execute(
            """
            SELECT s.id, s.section_code, s.title, s.exam_priority, s.is_amended,
                   c.chapter_number, sub.paper_code,
                   (SELECT COUNT(*) FROM active_recall_cards ac WHERE ac.section_id = s.id) AS card_cnt
            FROM sections s
            JOIN chapters c ON s.chapter_id = c.id
            JOIN subjects sub ON c.subject_id = sub.id
            """
        ).fetchall()
        for r in rows:
            sid = int(r["id"])
            pcode = str(r["paper_code"])
            title = str(r["title"])
            slug = re.sub(r"[^a-z0-9]+", "-", title.lower()).strip("-")[:72] or "section"
            sections[sid] = {
                "section_id": sid,
                "section_code": str(r["section_code"]),
                "title": title,
                "paper_code": pcode,
                "chapter_number": int(r["chapter_number"]),
                "exam_priority": str(r["exam_priority"] or "MEDIUM"),
                "is_amended": bool(r["is_amended"]),
                "url": f"/section/{sid}/{slug}",
            }
            if pcode in paper_totals:
                paper_totals[pcode]["total_sections"] += 1
                paper_totals[pcode]["total_cards"] += int(r["card_cnt"] or 0)
                if r["is_amended"]:
                    paper_totals[pcode]["amended_count"] += 1
    finally:
        conn.close()

    return {"sections": sections, "papers": paper_totals}


def _section_info(section_id: Optional[int]) -> Dict[str, Any]:
    if not section_id:
        return {}
    return _vault_metadata()["sections"].get(int(section_id), {})


def _clean_path(path: Optional[str]) -> str:
    raw = str(path or "/").strip().split("?", 1)[0].split("#", 1)[0]
    if not raw.startswith("/"):
        raw = "/" + raw
    return raw[:180] or "/"


def _infer_route_group(path: str, explicit_group: Optional[str] = None) -> str:
    if explicit_group and explicit_group in VALID_ROUTE_GROUPS:
        return explicit_group
    if path == "/":
        return "home"
    if path.startswith("/syllabus"):
        return "syllabus"
    if path.startswith("/paper/"):
        return "paper"
    if path.startswith("/chapter/"):
        return "chapter"
    if path.startswith("/section/"):
        return "section"
    if path.startswith("/amendments"):
        return "amendments"
    if path.startswith("/recall"):
        return "recall"
    if path.startswith("/law-arcade"):
        return "law_arcade"
    if path.startswith("/revision-sheets"):
        return "cram_sheets"
    if path.startswith("/voice-notes"):
        return "voice_notes"
    if path.startswith("/search"):
        return "search"
    if path in ("/about", "/security", "/methodology", "/sources", "/editorial-standards", "/changelog", "/privacy", "/terms", "/contact"):
        return "trust"
    return "other"


def _infer_paper_from_path(path: str) -> str:
    if path.startswith("/paper/"):
        slug = path.split("/paper/", 1)[1].split("/", 1)[0]
        return vault_service.SLUG_TO_PAPER.get(slug, "")
    if path.startswith("/chapter/"):
        slug = path.split("/chapter/", 1)[1].split("/", 1)[0]
        return vault_service.SLUG_TO_PAPER.get(slug, "")
    if path.startswith("/section/"):
        parts = path.split("/")
        if len(parts) >= 3 and parts[2].isdigit():
            return _section_info(int(parts[2])).get("paper_code", "")
    if path.startswith("/law-arcade"):
        return "PAPER_2"
    return ""


# ---------------------------------------------------------------------------
# Dual-Backend Atomic Increment & Persistence Helpers
# ---------------------------------------------------------------------------

def _incr_daily(ist_date: str, deltas: Dict[str, int]) -> None:
    clean = {k: int(v) for k, v in deltas.items() if k in DAILY_INT_FIELDS and int(v) != 0}
    if not clean:
        return
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            mdb["telemetry_daily"].update_one(
                {"ist_date": ist_date},
                {"$setOnInsert": {"ist_date": ist_date}, "$inc": clean},
                upsert=True,
            )
            return
        except Exception:
            pass

    cols = list(clean.keys())
    placeholders = ", ".join(["?"] * (1 + len(cols)))
    col_names = ", ".join(["ist_date"] + cols)
    updates = ", ".join(f"{c} = {c} + excluded.{c}" for c in cols)
    vals = [ist_date] + [clean[c] for c in cols]
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            f"INSERT INTO daily_overview ({col_names}) VALUES ({placeholders}) "
            f"ON CONFLICT(ist_date) DO UPDATE SET {updates}",
            vals,
        )
        conn.commit()
    finally:
        conn.close()


def _incr_hour(ist_date: str, hour_ist: int, count: int = 1) -> None:
    h = max(0, min(23, int(hour_ist)))
    c = max(1, int(count))
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            mdb["telemetry_hours"].update_one(
                {"ist_date": ist_date, "hour_ist": h},
                {"$setOnInsert": {"ist_date": ist_date, "hour_ist": h}, "$inc": {"events_count": c}},
                upsert=True,
            )
            return
        except Exception:
            pass
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            "INSERT INTO hourly_daily_stats (ist_date, hour_ist, events_count) VALUES (?, ?, ?) "
            "ON CONFLICT(ist_date, hour_ist) DO UPDATE SET events_count = events_count + excluded.events_count",
            (ist_date, h, c),
        )
        conn.commit()
    finally:
        conn.close()


def _incr_page(
    ist_date: str,
    path: str,
    route_group: str,
    title: str,
    paper_code: str,
    deltas: Dict[str, int],
) -> None:
    clean = {k: int(v) for k, v in deltas.items() if k in PAGE_INT_FIELDS and int(v) != 0}
    if not clean:
        return
    clean_path = _clean_path(path)
    clean_title = security.sanitize_text_input(title, 140)
    clean_paper = (paper_code or _infer_paper_from_path(clean_path))[:24]
    clean_group = _infer_route_group(clean_path, route_group)

    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            set_fields: Dict[str, Any] = {"route_group": clean_group}
            if clean_title:
                set_fields["title"] = clean_title
            if clean_paper:
                set_fields["paper_code"] = clean_paper
            mdb["telemetry_pages"].update_one(
                {"ist_date": ist_date, "path": clean_path},
                {"$setOnInsert": {"ist_date": ist_date, "path": clean_path}, "$set": set_fields, "$inc": clean},
                upsert=True,
            )
            return
        except Exception:
            pass

    cols = list(clean.keys())
    col_names = ", ".join(["ist_date", "path", "route_group", "title", "paper_code"] + cols)
    placeholders = ", ".join(["?"] * (5 + len(cols)))
    updates = ", ".join(
        [
            "route_group = COALESCE(NULLIF(excluded.route_group, ''), route_group)",
            "title = COALESCE(NULLIF(excluded.title, ''), title)",
            "paper_code = COALESCE(NULLIF(excluded.paper_code, ''), paper_code)",
        ] + [f"{c} = {c} + excluded.{c}" for c in cols]
    )
    vals: List[Any] = [ist_date, clean_path, clean_group, clean_title, clean_paper] + [clean[c] for c in cols]
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            f"INSERT INTO page_daily_stats ({col_names}) VALUES ({placeholders}) "
            f"ON CONFLICT(ist_date, path) DO UPDATE SET {updates}",
            vals,
        )
        conn.commit()
    finally:
        conn.close()


def _incr_section(
    ist_date: str,
    section_id: int,
    deltas: Dict[str, int],
    paper_code: str = "",
    chapter_number: int = 0,
    section_code: str = "",
    title: str = "",
) -> None:
    if not section_id or int(section_id) <= 0:
        return
    clean = {k: int(v) for k, v in deltas.items() if k in SECTION_INT_FIELDS and int(v) != 0}
    if not clean:
        return

    sid = int(section_id)
    meta = _section_info(sid)
    pcode = (meta.get("paper_code") or paper_code or "")[:24]
    chnum = int(meta.get("chapter_number") or chapter_number or 0)
    scode = (meta.get("section_code") or section_code or "")[:64]
    stitle = (meta.get("title") or title or "")[:160]

    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            set_fields = {
                "paper_code": pcode,
                "chapter_number": chnum,
                "section_code": scode,
                "title": stitle,
            }
            mdb["telemetry_sections"].update_one(
                {"ist_date": ist_date, "section_id": sid},
                {"$setOnInsert": {"ist_date": ist_date, "section_id": sid}, "$set": set_fields, "$inc": clean},
                upsert=True,
            )
            return
        except Exception:
            pass

    cols = list(clean.keys())
    col_names = ", ".join(["ist_date", "section_id", "paper_code", "chapter_number", "section_code", "title"] + cols)
    placeholders = ", ".join(["?"] * (6 + len(cols)))
    updates = ", ".join(
        [
            "paper_code = COALESCE(NULLIF(excluded.paper_code, ''), paper_code)",
            "chapter_number = CASE WHEN excluded.chapter_number > 0 THEN excluded.chapter_number ELSE chapter_number END",
            "section_code = COALESCE(NULLIF(excluded.section_code, ''), section_code)",
            "title = COALESCE(NULLIF(excluded.title, ''), title)",
        ] + [f"{c} = {c} + excluded.{c}" for c in cols]
    )
    vals: List[Any] = [ist_date, sid, pcode, chnum, scode, stitle] + [clean[c] for c in cols]
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            f"INSERT INTO section_daily_stats ({col_names}) VALUES ({placeholders}) "
            f"ON CONFLICT(ist_date, section_id) DO UPDATE SET {updates}",
            vals,
        )
        conn.commit()
    finally:
        conn.close()


def record_search_query(query: str, result_count: int) -> None:
    clean = security.scrub_secrets(security.sanitize_text_input(query, 80)).strip().lower()
    if len(clean) < 2:
        return
    # Skip recording obvious API keys if pasted by mistake
    if "[redacted_key]" in clean:
        return
    ist_date = ist_today_str()
    rc = max(0, int(result_count))
    zero_inc = 1 if rc == 0 else 0

    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            mdb["telemetry_searches"].update_one(
                {"ist_date": ist_date, "query_norm": clean},
                {
                    "$setOnInsert": {"ist_date": ist_date, "query_norm": clean},
                    "$set": {"last_result_count": rc},
                    "$inc": {"search_count": 1, "zero_result_count": zero_inc},
                },
                upsert=True,
            )
            return
        except Exception:
            pass

    conn = _get_sqlite_conn()
    try:
        conn.execute(
            """
            INSERT INTO search_daily_stats (ist_date, query_norm, search_count, zero_result_count, last_result_count)
            VALUES (?, ?, 1, ?, ?)
            ON CONFLICT(ist_date, query_norm) DO UPDATE SET
                search_count = search_count + 1,
                zero_result_count = zero_result_count + excluded.zero_result_count,
                last_result_count = excluded.last_result_count
            """,
            (ist_date, clean, zero_inc, rc),
        )
        conn.commit()
    finally:
        conn.close()


# ---------------------------------------------------------------------------
# Server-Side Outcome Hooks (Audio, Recall, Tutor, Voice Notes, LexForge)
# ---------------------------------------------------------------------------

def record_audio_serve(
    section_id: Optional[int],
    paper_code: Optional[str],
    chapter_number: Optional[int],
    voice: str = "neerja",
    is_download: bool = False,
) -> None:
    ist_date = ist_today_str()
    v = (voice or "neerja").strip().lower()
    deltas: Dict[str, int] = {"audio_downloads": 1} if is_download else {"audio_plays": 1}
    if not is_download:
        deltas["audio_prabhat" if v == "prabhat" else "audio_neerja"] = 1
    _incr_daily(ist_date, deltas)
    if section_id:
        sec_deltas = {"audio_downloads": 1} if is_download else {"audio_plays": 1}
        _incr_section(ist_date, int(section_id), sec_deltas)


def record_recall_outcome(section_id: Optional[int], score: int, used_gemini: bool) -> None:
    ist_date = ist_today_str()
    s = max(0, min(5, int(score)))
    passed = 1 if s >= 3 else 0
    _incr_daily(
        ist_date,
        {
            "recall_exam_attempts": 1,
            "recall_exam_passes": passed,
            "recall_exam_score_sum": s,
            "recall_exam_gemini": 1 if used_gemini else 0,
        },
    )
    if section_id:
        _incr_section(
            ist_date,
            int(section_id),
            {"recall_attempts": 1, "recall_passes": passed, "recall_score_sum": s},
        )


def record_tutor_ask(section_id: Optional[int], used_gemini: bool) -> None:
    ist_date = ist_today_str()
    _incr_daily(ist_date, {"tutor_asks": 1, "tutor_gemini": 1 if used_gemini else 0})
    if section_id:
        _incr_section(ist_date, int(section_id), {"tutor_asks": 1})


def record_voice_extract(used_gemini: bool) -> None:
    ist_date = ist_today_str()
    _incr_daily(ist_date, {"voice_notes_extracts": 1, "voice_notes_gemini": 1 if used_gemini else 0})


def record_lexforge_start(scope: str, style: str) -> None:
    ist_date = ist_today_str()
    deltas = {
        "runs_started": 1,
        "daily_blitz_runs": 1 if scope == "daily" else 0,
        "zen_runs": 1 if style == "zen" else 0,
        "arcade_runs": 1 if style != "zen" else 0,
    }
    _incr_game_daily(ist_date, deltas)


def record_lexforge_clue(mode: str, section_id: Optional[int]) -> None:
    ist_date = ist_today_str()
    _incr_game_daily(ist_date, {"clues_revealed": 1})
    if mode:
        _incr_game_mode(ist_date, mode, {"clues_revealed": 1})
    if section_id:
        _incr_game_section(ist_date, int(section_id), {"clues_used": 1})


def record_lexforge_round(
    mode: str,
    section_id: Optional[int],
    is_correct: bool,
    elapsed_ms: int,
    shield_used: bool,
    finished: bool,
    game_over: bool,
) -> None:
    ist_date = ist_today_str()
    ms = max(0, min(600000, int(elapsed_ms or 0)))
    ok = 1 if is_correct else 0
    sh = 1 if shield_used else 0
    _incr_game_daily(
        ist_date,
        {
            "rounds_played": 1,
            "rounds_correct": ok,
            "shield_saves": sh,
            "total_elapsed_ms": ms,
            "runs_completed": 1 if (finished and not game_over) else 0,
            "runs_game_over": 1 if game_over else 0,
        },
    )
    if mode:
        _incr_game_mode(
            ist_date,
            mode,
            {
                "rounds_played": 1,
                "rounds_correct": ok,
                "total_elapsed_ms": ms,
                "shield_saves": sh,
            },
        )
    if section_id:
        _incr_game_section(
            ist_date,
            int(section_id),
            {"attempts": 1, "correct": ok, "misses": 0 if is_correct else 1},
        )


def _incr_game_daily(ist_date: str, deltas: Dict[str, int]) -> None:
    clean = {k: int(v) for k, v in deltas.items() if k in GAME_DAILY_INT_FIELDS and int(v) != 0}
    if not clean:
        return
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            mdb["telemetry_game_daily"].update_one(
                {"ist_date": ist_date},
                {"$setOnInsert": {"ist_date": ist_date}, "$inc": clean},
                upsert=True,
            )
            return
        except Exception:
            pass
    cols = list(clean.keys())
    col_names = ", ".join(["ist_date"] + cols)
    placeholders = ", ".join(["?"] * (1 + len(cols)))
    updates = ", ".join(f"{c} = {c} + excluded.{c}" for c in cols)
    vals: List[Any] = [ist_date] + [clean[c] for c in cols]
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            f"INSERT INTO game_daily_stats ({col_names}) VALUES ({placeholders}) "
            f"ON CONFLICT(ist_date) DO UPDATE SET {updates}",
            vals,
        )
        conn.commit()
    finally:
        conn.close()


def _incr_game_mode(ist_date: str, mode: str, deltas: Dict[str, int]) -> None:
    clean = {k: int(v) for k, v in deltas.items() if k in GAME_MODE_INT_FIELDS and int(v) != 0}
    if not clean:
        return
    m = mode.strip().lower()[:24]
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            mdb["telemetry_game_modes"].update_one(
                {"ist_date": ist_date, "mode": m},
                {"$setOnInsert": {"ist_date": ist_date, "mode": m}, "$inc": clean},
                upsert=True,
            )
            return
        except Exception:
            pass
    cols = list(clean.keys())
    col_names = ", ".join(["ist_date", "mode"] + cols)
    placeholders = ", ".join(["?"] * (2 + len(cols)))
    updates = ", ".join(f"{c} = {c} + excluded.{c}" for c in cols)
    vals: List[Any] = [ist_date, m] + [clean[c] for c in cols]
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            f"INSERT INTO game_mode_daily_stats ({col_names}) VALUES ({placeholders}) "
            f"ON CONFLICT(ist_date, mode) DO UPDATE SET {updates}",
            vals,
        )
        conn.commit()
    finally:
        conn.close()


def _incr_game_section(ist_date: str, section_id: int, deltas: Dict[str, int]) -> None:
    clean = {k: int(v) for k, v in deltas.items() if k in ("attempts", "correct", "misses", "clues_used") and int(v) != 0}
    if not clean or section_id <= 0:
        return
    meta = _section_info(section_id)
    scode = str(meta.get("section_code") or "")[:64]
    stitle = str(meta.get("title") or "")[:160]
    chnum = int(meta.get("chapter_number") or 0)
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            mdb["telemetry_game_sections"].update_one(
                {"ist_date": ist_date, "section_id": int(section_id)},
                {
                    "$setOnInsert": {"ist_date": ist_date, "section_id": int(section_id)},
                    "$set": {"section_code": scode, "title": stitle, "chapter_number": chnum},
                    "$inc": clean,
                },
                upsert=True,
            )
            return
        except Exception:
            pass
    cols = list(clean.keys())
    col_names = ", ".join(["ist_date", "section_id", "section_code", "title", "chapter_number"] + cols)
    placeholders = ", ".join(["?"] * (5 + len(cols)))
    updates = ", ".join(
        [
            "section_code = COALESCE(NULLIF(excluded.section_code, ''), section_code)",
            "title = COALESCE(NULLIF(excluded.title, ''), title)",
            "chapter_number = CASE WHEN excluded.chapter_number > 0 THEN excluded.chapter_number ELSE chapter_number END",
        ] + [f"{c} = {c} + excluded.{c}" for c in cols]
    )
    vals: List[Any] = [ist_date, int(section_id), scode, stitle, chnum] + [clean[c] for c in cols]
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            f"INSERT INTO game_section_daily_stats ({col_names}) VALUES ({placeholders}) "
            f"ON CONFLICT(ist_date, section_id) DO UPDATE SET {updates}",
            vals,
        )
        conn.commit()
    finally:
        conn.close()


# ---------------------------------------------------------------------------
# Client Batched Telemetry Ingestion (Zero PII)
# ---------------------------------------------------------------------------

def ingest_batch(events: List[Dict[str, Any]]) -> int:
    """Process a batch of anonymized client engagement events into daily aggregates."""
    now_ist = ist_now()
    ist_date = now_ist.strftime("%Y-%m-%d")
    hour_ist = now_ist.hour
    accepted = 0

    daily_deltas: Dict[str, int] = defaultdict(int)
    page_deltas: Dict[Tuple[str, str, str, str], Dict[str, int]] = defaultdict(lambda: defaultdict(int))
    sec_deltas: Dict[int, Dict[str, int]] = defaultdict(lambda: defaultdict(int))

    for ev in events[:25]:
        if not isinstance(ev, dict):
            continue
        etype = str(ev.get("type") or "").strip().lower()
        if etype not in VALID_EVENT_TYPES:
            continue

        path = _clean_path(ev.get("path") or "/")
        if path.startswith("/admin"):
            continue
        rgroup = _infer_route_group(path, ev.get("route_group"))
        title = security.sanitize_text_input(str(ev.get("title") or ""), 120)
        pcode = str(ev.get("paper_code") or _infer_paper_from_path(path) or "")[:24]
        sid = int(ev.get("section_id") or 0) if str(ev.get("section_id") or "").isdigit() else 0
        count = max(1, min(100, int(ev.get("count") or 1)))
        pkey = (path, rgroup, title, pcode)

        if etype == "page_view":
            daily_deltas["page_views"] += 1
            if ev.get("is_daily_new"):
                daily_deltas["unique_daily_visitors"] += 1
                if ev.get("is_returning"):
                    daily_deltas["returning_visitors"] += 1
            if ev.get("is_session_start"):
                daily_deltas["sessions"] += 1
            if ev.get("is_multi_page"):
                daily_deltas["multi_page_sessions"] += 1

            dev = str(ev.get("device") or "desktop").lower()
            if dev in VALID_DEVICES:
                daily_deltas[f"device_{dev}"] += 1

            ref = str(ev.get("ref") or "direct").lower()
            if ref in VALID_REFERRERS:
                daily_deltas[f"ref_{ref}"] += 1

            page_deltas[pkey]["views"] += 1
            if sid > 0:
                sec_deltas[sid]["views"] += 1
            accepted += 1

        elif etype == "impression":
            daily_deltas["impressions"] += count
            page_deltas[pkey]["impressions"] += count
            section_ids = ev.get("section_ids")
            if isinstance(section_ids, list):
                for raw_id in section_ids[:25]:
                    if str(raw_id).isdigit() and int(raw_id) > 0:
                        sec_deltas[int(raw_id)]["impressions"] += 1
            elif sid > 0:
                sec_deltas[sid]["impressions"] += count
            accepted += 1

        elif etype == "dwell":
            ms = max(0, min(1800000, int(ev.get("dwell_ms") or 0)))
            if ms >= 1000:
                daily_deltas["total_dwell_ms"] += ms
                daily_deltas["dwell_samples"] += 1
                page_deltas[pkey]["total_dwell_ms"] += ms
                page_deltas[pkey]["dwell_samples"] += 1
                if ms >= 30000 or ev.get("engaged"):
                    daily_deltas["engaged_reads"] += 1
                    page_deltas[pkey]["engaged_views"] += 1
                accepted += 1

        elif etype == "scroll":
            depth = int(ev.get("depth") or 0)
            if depth >= 90:
                page_deltas[pkey]["scroll_90_hits"] += 1
            elif depth >= 50:
                page_deltas[pkey]["scroll_50_hits"] += 1
                daily_deltas["engaged_reads"] += 1
                page_deltas[pkey]["engaged_views"] += 1
            accepted += 1

        elif etype == "section_action":
            action = str(ev.get("action") or "").strip().lower()
            page_deltas[pkey]["actions"] += 1
            if action == "blind_toggle":
                if sid > 0:
                    sec_deltas[sid]["blind_toggles"] += 1
            elif action == "bookmark":
                if sid > 0:
                    sec_deltas[sid]["bookmarks"] += 1
            elif action == "revise":
                if sid > 0:
                    sec_deltas[sid]["revisions"] += 1
            elif action == "simulator_run":
                daily_deltas["simulator_runs"] += 1
                if sid > 0:
                    sec_deltas[sid]["simulator_runs"] += 1
            accepted += 1

        elif etype == "audio_event":
            ev_name = str(ev.get("action") or "").strip().lower()
            if ev_name == "ended":
                daily_deltas["audio_completions"] += 1
            accepted += 1

        elif etype == "tool_action":
            action = str(ev.get("action") or "").strip().lower()
            page_deltas[pkey]["actions"] += 1
            if action == "flip_reveal":
                daily_deltas["recall_flip_reveals"] += 1
            elif action == "flip_mastered":
                daily_deltas["recall_flip_mastered"] += 1
            elif action == "flip_missed":
                daily_deltas["recall_flip_missed"] += 1
            elif action == "voice_mic":
                daily_deltas["voice_mic_uses"] += 1
            elif action == "cram_export":
                daily_deltas["cram_exports"] += 1
            accepted += 1

    if daily_deltas:
        _incr_daily(ist_date, dict(daily_deltas))
    if accepted > 0:
        _incr_hour(ist_date, hour_ist, accepted)
    for (p, rg, t, pc), d in page_deltas.items():
        _incr_page(ist_date, p, rg, t, pc, dict(d))
    for s_id, d in sec_deltas.items():
        _incr_section(ist_date, s_id, dict(d))

    return accepted


# ---------------------------------------------------------------------------
# Universal Feedback & Error Report CRUD
# ---------------------------------------------------------------------------

def save_feedback(payload: Dict[str, Any]) -> Dict[str, Any]:
    ist_date = ist_today_str()
    created_at = _utc_now_iso()
    item_id = uuid.uuid4().hex[:16]

    kind = str(payload.get("kind") or "feedback").strip().lower()
    if kind not in VALID_FEEDBACK_KINDS:
        kind = "feedback"

    surface = security.sanitize_text_input(str(payload.get("surface") or "general").strip().lower(), 40) or "general"
    sentiment = str(payload.get("sentiment") or "").strip().lower()
    if sentiment not in VALID_SENTIMENTS:
        sentiment = ""

    try:
        rating = max(0, min(5, int(payload.get("rating") or 0)))
    except (TypeError, ValueError):
        rating = 0

    category = security.sanitize_text_input(str(payload.get("category") or "").strip().lower(), 48)
    raw_tags = payload.get("tags") if isinstance(payload.get("tags"), list) else []
    tags = [security.scrub_secrets(security.sanitize_text_input(str(t), 40)) for t in raw_tags[:8] if str(t).strip()]

    message = security.scrub_secrets(security.sanitize_text_input(str(payload.get("message") or ""), 1500))
    page_path = _clean_path(payload.get("page_path") or "/")
    section_id = int(payload.get("section_id") or 0) if str(payload.get("section_id") or "").isdigit() else 0
    sec_meta = _section_info(section_id)

    paper_code = str(sec_meta.get("paper_code") or payload.get("paper_code") or _infer_paper_from_path(page_path) or "")[:24]
    chapter_number = int(sec_meta.get("chapter_number") or payload.get("chapter_number") or 0)
    section_code = security.sanitize_text_input(str(sec_meta.get("section_code") or payload.get("section_code") or ""), 64)
    card_id = int(payload.get("card_id") or 0) if str(payload.get("card_id") or "").isdigit() else 0

    raw_meta = payload.get("meta") if isinstance(payload.get("meta"), dict) else {}
    safe_meta: Dict[str, Any] = {}
    for mk, mv in list(raw_meta.items())[:10]:
        clean_k = security.sanitize_text_input(str(mk), 32)
        if clean_k:
            safe_meta[clean_k] = security.scrub_secrets(security.sanitize_text_input(str(mv), 120))

    doc = {
        "id": item_id,
        "created_at": created_at,
        "ist_date": ist_date,
        "kind": kind,
        "surface": surface,
        "sentiment": sentiment,
        "rating": rating,
        "category": category,
        "tags_json": json.dumps(tags, ensure_ascii=False),
        "message": message,
        "page_path": page_path,
        "paper_code": paper_code,
        "chapter_number": chapter_number,
        "section_id": section_id,
        "section_code": section_code,
        "card_id": card_id,
        "meta_json": json.dumps(safe_meta, ensure_ascii=False),
        "status": "new",
        "admin_note": "",
        "resolved_at": "",
    }

    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            mdb["feedback_reports"].insert_one(dict(doc))
        except Exception:
            _insert_feedback_sqlite(doc)
    else:
        _insert_feedback_sqlite(doc)

    # Reflect into section_daily_stats so Opportunity Matrix stays live
    if section_id > 0:
        sec_inc: Dict[str, int] = {}
        if kind == "report":
            sec_inc["reports_count"] = 1
        if sentiment == "positive":
            sec_inc["reactions_up"] = 1
        elif sentiment == "negative":
            sec_inc["reactions_down"] = 1
        if sec_inc:
            _incr_section(ist_date, section_id, sec_inc, paper_code=paper_code, chapter_number=chapter_number, section_code=section_code)

    return {
        "id": item_id,
        "created_at": created_at,
        "kind": kind,
        "surface": surface,
        "status": "new",
    }


def _insert_feedback_sqlite(doc: Dict[str, Any]) -> None:
    conn = _get_sqlite_conn()
    try:
        conn.execute(
            """
            INSERT INTO feedback_reports (
                id, created_at, ist_date, kind, surface, sentiment, rating, category,
                tags_json, message, page_path, paper_code, chapter_number,
                section_id, section_code, card_id, meta_json, status, admin_note, resolved_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """,
            (
                doc["id"], doc["created_at"], doc["ist_date"], doc["kind"], doc["surface"],
                doc["sentiment"], doc["rating"], doc["category"], doc["tags_json"], doc["message"],
                doc["page_path"], doc["paper_code"], doc["chapter_number"], doc["section_id"],
                doc["section_code"], doc["card_id"], doc["meta_json"], doc["status"],
                doc["admin_note"], doc["resolved_at"],
            ),
        )
        conn.commit()
    finally:
        conn.close()


def _format_feedback_row(raw: Dict[str, Any]) -> Dict[str, Any]:
    tags = []
    meta = {}
    try:
        tags = json.loads(raw.get("tags_json") or "[]")
    except Exception:
        tags = []
    try:
        meta = json.loads(raw.get("meta_json") or "{}")
    except Exception:
        meta = {}
    sid = int(raw.get("section_id") or 0)
    sec = _section_info(sid) if sid > 0 else {}
    return {
        "id": str(raw.get("id") or ""),
        "created_at": str(raw.get("created_at") or ""),
        "ist_date": str(raw.get("ist_date") or ""),
        "kind": str(raw.get("kind") or "feedback"),
        "surface": str(raw.get("surface") or "general"),
        "sentiment": str(raw.get("sentiment") or ""),
        "rating": int(raw.get("rating") or 0),
        "category": str(raw.get("category") or ""),
        "tags": tags if isinstance(tags, list) else [],
        "message": str(raw.get("message") or ""),
        "page_path": str(raw.get("page_path") or "/"),
        "paper_code": str(raw.get("paper_code") or ""),
        "chapter_number": int(raw.get("chapter_number") or 0),
        "section_id": sid,
        "section_code": str(raw.get("section_code") or sec.get("section_code") or ""),
        "section_title": str(sec.get("title") or ""),
        "section_url": str(sec.get("url") or raw.get("page_path") or "/"),
        "card_id": int(raw.get("card_id") or 0),
        "meta": meta if isinstance(meta, dict) else {},
        "status": str(raw.get("status") or "new"),
        "admin_note": str(raw.get("admin_note") or ""),
        "resolved_at": str(raw.get("resolved_at") or ""),
    }


def list_feedback(
    status: str = "ALL",
    kind: str = "ALL",
    surface: str = "ALL",
    paper_code: str = "ALL",
    q: str = "",
    limit: int = 100,
    offset: int = 0,
) -> Dict[str, Any]:
    rows = _fetch_all_feedback_rows()
    counts = {"total": len(rows), "new": 0, "triaged": 0, "fixed": 0, "wontfix": 0, "reports_open": 0, "game_feedback": 0}
    rating_sum = 0
    rating_cnt = 0

    for r in rows:
        st = r.get("status") or "new"
        if st in counts:
            counts[st] += 1
        if r.get("kind") == "report" and st in ("new", "triaged"):
            counts["reports_open"] += 1
        if r.get("kind") == "game_feedback":
            counts["game_feedback"] += 1
        rt = int(r.get("rating") or 0)
        if rt > 0:
            rating_sum += rt
            rating_cnt += 1

    counts["avg_rating"] = round(rating_sum / rating_cnt, 2) if rating_cnt else 0.0
    counts["rating_count"] = rating_cnt

    q_low = (q or "").strip().lower()
    filtered: List[Dict[str, Any]] = []
    for raw in rows:
        if status != "ALL" and (raw.get("status") or "new") != status:
            continue
        if kind != "ALL" and raw.get("kind") != kind:
            continue
        if surface != "ALL" and raw.get("surface") != surface:
            continue
        if paper_code != "ALL" and (raw.get("paper_code") or "") != paper_code:
            continue
        fmt = _format_feedback_row(raw)
        if q_low:
            hay = f"{fmt['message']} {fmt['section_code']} {fmt['section_title']} {fmt['category']} {' '.join(fmt['tags'])}".lower()
            if q_low not in hay:
                continue
        filtered.append(fmt)

    total_filtered = len(filtered)
    sliced = filtered[max(0, offset): max(0, offset) + max(1, min(250, limit))]
    return {"counts": counts, "total_filtered": total_filtered, "items": sliced}


def update_feedback_status(item_id: str, status: str, admin_note: str = "") -> Optional[Dict[str, Any]]:
    st = status.strip().lower()
    if st not in VALID_FEEDBACK_STATUSES:
        raise ValueError("Invalid status")
    note = security.sanitize_text_input(admin_note, 500)
    resolved_at = _utc_now_iso() if st in ("fixed", "wontfix") else ""

    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            res = mdb["feedback_reports"].find_one_and_update(
                {"id": item_id},
                {"$set": {"status": st, "admin_note": note, "resolved_at": resolved_at}},
                return_document=True,
                projection={"_id": 0},
            )
            if res:
                return _format_feedback_row(res)
            return None
        except Exception:
            pass

    conn = _get_sqlite_conn()
    try:
        cur = conn.execute(
            "UPDATE feedback_reports SET status = ?, admin_note = ?, resolved_at = ? WHERE id = ?",
            (st, note, resolved_at, item_id),
        )
        conn.commit()
        if cur.rowcount == 0:
            return None
        row = conn.execute("SELECT * FROM feedback_reports WHERE id = ?", (item_id,)).fetchone()
        return _format_feedback_row(dict(row)) if row else None
    finally:
        conn.close()


def delete_feedback(item_id: str) -> bool:
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            res = mdb["feedback_reports"].delete_one({"id": item_id})
            return res.deleted_count > 0
        except Exception:
            pass
    conn = _get_sqlite_conn()
    try:
        cur = conn.execute("DELETE FROM feedback_reports WHERE id = ?", (item_id,))
        conn.commit()
        return cur.rowcount > 0
    finally:
        conn.close()


# ---------------------------------------------------------------------------
# Internal Dual-Backend Readers & Analytics Aggregation
# ---------------------------------------------------------------------------

def _date_bounds(days: int) -> Tuple[Optional[str], Optional[str], Optional[str], Optional[str]]:
    """Return (curr_start, curr_end, prev_start, prev_end) in IST YYYY-MM-DD."""
    today = ist_now().date()
    if days <= 0:
        return None, None, None, None
    curr_end = today
    curr_start = today - timedelta(days=days - 1)
    prev_end = curr_start - timedelta(days=1)
    prev_start = prev_end - timedelta(days=days - 1)
    return (
        curr_start.strftime("%Y-%m-%d"),
        curr_end.strftime("%Y-%m-%d"),
        prev_start.strftime("%Y-%m-%d"),
        prev_end.strftime("%Y-%m-%d"),
    )


def _date_range_list(start_str: Optional[str], end_str: Optional[str], fallback_rows: Iterable[str]) -> List[str]:
    if start_str and end_str:
        s = datetime.strptime(start_str, "%Y-%m-%d").date()
        e = datetime.strptime(end_str, "%Y-%m-%d").date()
        out = []
        cur = s
        while cur <= e:
            out.append(cur.strftime("%Y-%m-%d"))
            cur += timedelta(days=1)
        return out
    dates = sorted({d for d in fallback_rows if d})
    if not dates:
        return [ist_today_str()]
    return dates[-60:]


def _fetch_table_rows(table_name: str, mongo_col: str, start_date: Optional[str] = None, end_date: Optional[str] = None) -> List[Dict[str, Any]]:
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            query: Dict[str, Any] = {}
            if start_date and end_date:
                query["ist_date"] = {"$gte": start_date, "$lte": end_date}
            return list(mdb[mongo_col].find(query, {"_id": 0}))
        except Exception:
            pass

    conn = _get_sqlite_conn()
    try:
        if start_date and end_date:
            rows = conn.execute(
                f"SELECT * FROM {table_name} WHERE ist_date >= ? AND ist_date <= ?",
                (start_date, end_date),
            ).fetchall()
        else:
            rows = conn.execute(f"SELECT * FROM {table_name}").fetchall()
        return [dict(r) for r in rows]
    finally:
        conn.close()


def _fetch_all_feedback_rows() -> List[Dict[str, Any]]:
    mdb = _get_mongo_db()
    if mdb is not None:
        try:
            return list(mdb["feedback_reports"].find({}, {"_id": 0}).sort("created_at", -1))
        except Exception:
            pass
    conn = _get_sqlite_conn()
    try:
        rows = conn.execute("SELECT * FROM feedback_reports ORDER BY created_at DESC").fetchall()
        return [dict(r) for r in rows]
    finally:
        conn.close()


def _pct_delta(curr: float, prev: float) -> Optional[float]:
    if prev <= 0:
        return 100.0 if curr > 0 else 0.0
    return round(((curr - prev) / prev) * 100.0, 1)


def _sum_daily_rows(rows: List[Dict[str, Any]]) -> Dict[str, int]:
    totals = {f: 0 for f in DAILY_INT_FIELDS}
    for r in rows:
        for f in DAILY_INT_FIELDS:
            totals[f] += int(r.get(f) or 0)
    return totals


def get_admin_overview(days: int = 30, paper_code: str = "ALL") -> Dict[str, Any]:
    curr_s, curr_e, prev_s, prev_e = _date_bounds(days)
    curr_daily = _fetch_table_rows("daily_overview", "telemetry_daily", curr_s, curr_e)
    prev_daily = _fetch_table_rows("daily_overview", "telemetry_daily", prev_s, prev_e) if prev_s and prev_e else []

    c_tot = _sum_daily_rows(curr_daily)
    p_tot = _sum_daily_rows(prev_daily)

    page_rows = _fetch_table_rows("page_daily_stats", "telemetry_pages", curr_s, curr_e)
    sec_rows = _fetch_table_rows("section_daily_stats", "telemetry_sections", curr_s, curr_e)
    hour_rows = _fetch_table_rows("hourly_daily_stats", "telemetry_hours", curr_s, curr_e)
    game_rows = _fetch_table_rows("game_daily_stats", "telemetry_game_daily", curr_s, curr_e)
    fb_rows = _fetch_all_feedback_rows()

    if curr_s and curr_e:
        fb_in_window = [r for r in fb_rows if curr_s <= str(r.get("ist_date") or "") <= curr_e]
    else:
        fb_in_window = fb_rows

    if paper_code != "ALL":
        page_rows = [r for r in page_rows if r.get("paper_code") == paper_code]
        sec_rows = [r for r in sec_rows if r.get("paper_code") == paper_code]
        fb_in_window = [r for r in fb_in_window if r.get("paper_code") == paper_code]

    # Active learning actions across all tools
    c_game_rounds = sum(int(r.get("rounds_played") or 0) for r in game_rows)
    c_actions = (
        c_tot["audio_plays"]
        + c_tot["recall_flip_reveals"]
        + c_tot["recall_exam_attempts"]
        + c_tot["tutor_asks"]
        + c_tot["simulator_runs"]
        + c_tot["voice_notes_extracts"]
        + c_game_rounds
    )
    prev_game_rows = _fetch_table_rows("game_daily_stats", "telemetry_game_daily", prev_s, prev_e) if prev_s and prev_e else []
    p_actions = (
        p_tot["audio_plays"]
        + p_tot["recall_flip_reveals"]
        + p_tot["recall_exam_attempts"]
        + p_tot["tutor_asks"]
        + p_tot["simulator_runs"]
        + p_tot["voice_notes_extracts"]
        + sum(int(r.get("rounds_played") or 0) for r in prev_game_rows)
    )

    avg_dwell_sec = round((c_tot["total_dwell_ms"] / c_tot["dwell_samples"]) / 1000.0, 1) if c_tot["dwell_samples"] else 0.0
    prev_dwell_sec = round((p_tot["total_dwell_ms"] / p_tot["dwell_samples"]) / 1000.0, 1) if p_tot["dwell_samples"] else 0.0
    engaged_rate = round((c_tot["engaged_reads"] / c_tot["page_views"]) * 100.0, 1) if c_tot["page_views"] else 0.0
    pages_per_session = round(c_tot["page_views"] / c_tot["sessions"], 2) if c_tot["sessions"] else 0.0
    bounce_est = round(max(0.0, (1.0 - (c_tot["multi_page_sessions"] / c_tot["sessions"])) * 100.0), 1) if c_tot["sessions"] else 0.0
    ctr_pct = round((c_tot["page_views"] / c_tot["impressions"]) * 100.0, 1) if c_tot["impressions"] else 0.0
    returning_pct = round((c_tot["returning_visitors"] / c_tot["unique_daily_visitors"]) * 100.0, 1) if c_tot["unique_daily_visitors"] else 0.0

    # Feedback & open reports summary
    open_reports = sum(1 for r in fb_rows if r.get("kind") == "report" and (r.get("status") or "new") in ("new", "triaged"))
    fixed_reports = sum(1 for r in fb_rows if (r.get("status") or "") == "fixed")
    ratings = [int(r.get("rating") or 0) for r in fb_in_window if int(r.get("rating") or 0) > 0]
    avg_rating = round(sum(ratings) / len(ratings), 2) if ratings else 0.0

    # Daily time series (continuous dates)
    by_date = {str(r["ist_date"]): r for r in curr_daily}
    game_by_date = {str(r["ist_date"]): r for r in game_rows}
    dates = _date_range_list(curr_s, curr_e, by_date.keys())
    series = []
    for d in dates:
        row = by_date.get(d, {})
        gr = game_by_date.get(d, {})
        day_actions = (
            int(row.get("audio_plays") or 0)
            + int(row.get("recall_flip_reveals") or 0)
            + int(row.get("recall_exam_attempts") or 0)
            + int(row.get("tutor_asks") or 0)
            + int(gr.get("rounds_played") or 0)
        )
        series.append({
            "date": d,
            "label": d[5:],
            "views": int(row.get("page_views") or 0),
            "visitors": int(row.get("unique_daily_visitors") or 0),
            "impressions": int(row.get("impressions") or 0),
            "engaged": int(row.get("engaged_reads") or 0),
            "actions": day_actions,
        })

    # Study peak hours (IST 00..23)
    hourly = [0] * 24
    for hr in hour_rows:
        h = int(hr.get("hour_ist") or 0)
        if 0 <= h <= 23:
            hourly[h] += int(hr.get("events_count") or 0)

    # Paper distribution & syllabus discovery %
    meta = _vault_metadata()
    papers_map = {k: dict(v, views=0, impressions=0, audio_plays=0, tutor_asks=0, recall_attempts=0, revisions=0, visited_sections=set(), reports=0) for k, v in meta["papers"].items()}
    for sr in sec_rows:
        pc = sr.get("paper_code") or ""
        if pc not in papers_map:
            continue
        pm = papers_map[pc]
        pm["views"] += int(sr.get("views") or 0)
        pm["impressions"] += int(sr.get("impressions") or 0)
        pm["audio_plays"] += int(sr.get("audio_plays") or 0)
        pm["tutor_asks"] += int(sr.get("tutor_asks") or 0)
        pm["recall_attempts"] += int(sr.get("recall_attempts") or 0)
        pm["revisions"] += int(sr.get("revisions") or 0)
        pm["reports"] += int(sr.get("reports_count") or 0)
        if int(sr.get("views") or 0) > 0:
            pm["visited_sections"].add(int(sr["section_id"]))

    # Include paper hub & chapter page views into paper engagement
    for pr in page_rows:
        pc = pr.get("paper_code") or ""
        if pc in papers_map and pr.get("route_group") in ("paper", "chapter", "law_arcade"):
            papers_map[pc]["views"] += int(pr.get("views") or 0)
            papers_map[pc]["impressions"] += int(pr.get("impressions") or 0)

    papers_out = []
    for pc in vault_service.PAPER_META.keys():
        pm = papers_map[pc]
        total_sec = max(1, pm["total_sections"])
        visited_cnt = len(pm["visited_sections"])
        papers_out.append({
            "paper_code": pc,
            "short": pm["short"],
            "name": pm["name"],
            "accent": pm["accent"],
            "group": pm["group"],
            "total_sections": pm["total_sections"],
            "visited_sections": visited_cnt,
            "discovery_pct": round((visited_cnt / total_sec) * 100.0, 1),
            "views": pm["views"],
            "impressions": pm["impressions"],
            "audio_plays": pm["audio_plays"],
            "tutor_asks": pm["tutor_asks"],
            "recall_attempts": pm["recall_attempts"],
            "revisions": pm["revisions"],
            "reports": pm["reports"],
            "url": pm["url"],
        })

    # Top sections quick preview
    sec_agg: Dict[int, Dict[str, Any]] = {}
    for sr in sec_rows:
        sid = int(sr["section_id"])
        cur = sec_agg.setdefault(sid, {
            "section_id": sid,
            "section_code": sr.get("section_code") or "",
            "title": sr.get("title") or "",
            "paper_code": sr.get("paper_code") or "",
            "url": _section_info(sid).get("url", f"/section/{sid}"),
            "views": 0,
            "impressions": 0,
            "actions": 0,
        })
        cur["views"] += int(sr.get("views") or 0)
        cur["impressions"] += int(sr.get("impressions") or 0)
        cur["actions"] += (
            int(sr.get("audio_plays") or 0)
            + int(sr.get("recall_attempts") or 0)
            + int(sr.get("tutor_asks") or 0)
            + int(sr.get("revisions") or 0)
            + int(sr.get("blind_toggles") or 0)
        )
    top_sections = sorted(sec_agg.values(), key=lambda x: (x["views"], x["actions"]), reverse=True)[:10]

    # Product Coach factual insights (strictly derived from real numbers)
    insights: List[Dict[str, str]] = []
    if c_tot["page_views"] == 0 and c_actions == 0 and len(fb_rows) == 0:
        insights.append({
            "tone": "info",
            "title": "Telemetry is live and listening",
            "detail": "Zero user visits recorded in this timeframe yet. Browse sections, recall cards, search, or LexForge to see real-time metrics populate here.",
        })
    else:
        top_paper = max(papers_out, key=lambda x: x["views"], default=None)
        if top_paper and top_paper["views"] > 0:
            v_word = "view" if top_paper["views"] == 1 else "views"
            insights.append({
                "tone": "positive",
                "title": f"{top_paper['short']} leads student demand ({top_paper['views']} {v_word})",
                "detail": f"Students explored {top_paper['visited_sections']}/{top_paper['total_sections']} sections ({top_paper['discovery_pct']}% syllabus coverage) in {top_paper['name']}.",
            })
        if open_reports > 0:
            rep_word = "report" if open_reports == 1 else "reports"
            insights.append({
                "tone": "warn",
                "title": f"{open_reports} open error {rep_word} waiting in Feedback Inbox",
                "detail": "Triaging student-reported limits or traps quickly boosts trust and improves accuracy.",
            })
        if c_tot["recall_exam_attempts"] > 0:
            pass_pct = round((c_tot["recall_exam_passes"] / c_tot["recall_exam_attempts"]) * 100.0, 1)
            insights.append({
                "tone": "positive" if pass_pct >= 60 else "warn",
                "title": f"Recall Arena pass rate is {pass_pct}% across {c_tot['recall_exam_attempts']} graded attempts",
                "detail": "Check the 'Improve Most' tab to pinpoint sections where students score lowest.",
            })

    vault_ov = vault_service.get_vault_overview()
    return {
        "window_days": days,
        "paper_filter": paper_code,
        "storage_backend": backend_name(),
        "storage_detail": _LAST_MONGO_ERROR,
        "vault_totals": {
            "sections": vault_ov["total_sections"],
            "chapters": vault_ov["total_chapters"],
            "cards": vault_ov["total_cards"],
            "amended": vault_ov["total_amended"],
            "days_to_exam": vault_ov["days_to_exam"],
        },
        "kpis": {
            "unique_visitors": c_tot["unique_daily_visitors"],
            "unique_visitors_delta": _pct_delta(c_tot["unique_daily_visitors"], p_tot["unique_daily_visitors"]) if days > 0 else None,
            "returning_pct": returning_pct,
            "page_views": c_tot["page_views"],
            "page_views_delta": _pct_delta(c_tot["page_views"], p_tot["page_views"]) if days > 0 else None,
            "sessions": c_tot["sessions"],
            "pages_per_session": pages_per_session,
            "bounce_est_pct": bounce_est,
            "impressions": c_tot["impressions"],
            "impressions_delta": _pct_delta(c_tot["impressions"], p_tot["impressions"]) if days > 0 else None,
            "ctr_pct": ctr_pct,
            "engaged_reads": c_tot["engaged_reads"],
            "engaged_rate_pct": engaged_rate,
            "avg_dwell_sec": avg_dwell_sec,
            "avg_dwell_delta": _pct_delta(avg_dwell_sec, prev_dwell_sec) if days > 0 else None,
            "active_actions": c_actions,
            "active_actions_delta": _pct_delta(c_actions, p_actions) if days > 0 else None,
            "avg_rating": avg_rating,
            "rating_count": len(ratings),
            "open_reports": open_reports,
            "fixed_reports": fixed_reports,
            "total_feedback": len(fb_rows),
        },
        "series": series,
        "hourly_ist": hourly,
        "funnel": [
            {"label": "Content Impressions", "value": c_tot["impressions"]},
            {"label": "Human Page Views", "value": c_tot["page_views"]},
            {"label": "Engaged Study Reads", "value": c_tot["engaged_reads"]},
            {"label": "Interactive Actions", "value": c_actions},
            {"label": "Feedback / Reports", "value": len(fb_in_window)},
        ],
        "devices": {
            "mobile": c_tot["device_mobile"],
            "desktop": c_tot["device_desktop"],
            "pwa": c_tot["device_pwa"],
        },
        "referrers": {
            "google": c_tot["ref_google"],
            "direct": c_tot["ref_direct"],
            "heyartha": c_tot["ref_heyartha"],
            "social": c_tot["ref_social"],
            "other": c_tot["ref_other"],
        },
        "papers": papers_out,
        "top_sections": top_sections,
        "insights": insights,
    }


def get_pages_report(days: int = 30, route_group: str = "ALL", sort_by: str = "views") -> Dict[str, Any]:
    curr_s, curr_e, _, _ = _date_bounds(days)
    rows = _fetch_table_rows("page_daily_stats", "telemetry_pages", curr_s, curr_e)

    agg: Dict[str, Dict[str, Any]] = {}
    group_totals: Dict[str, int] = defaultdict(int)
    for r in rows:
        rg = r.get("route_group") or "other"
        views = int(r.get("views") or 0)
        group_totals[rg] += views
        if route_group != "ALL" and rg != route_group:
            continue
        p = str(r["path"])
        cur = agg.setdefault(p, {
            "path": p,
            "route_group": rg,
            "title": r.get("title") or p,
            "paper_code": r.get("paper_code") or "",
            "views": 0,
            "impressions": 0,
            "engaged_views": 0,
            "total_dwell_ms": 0,
            "dwell_samples": 0,
            "scroll_50_hits": 0,
            "scroll_90_hits": 0,
            "actions": 0,
        })
        if r.get("title"):
            cur["title"] = r["title"]
        if r.get("paper_code"):
            cur["paper_code"] = r["paper_code"]
        for f in PAGE_INT_FIELDS:
            cur[f] += int(r.get(f) or 0)

    items = []
    for cur in agg.values():
        v = cur["views"]
        imp = cur["impressions"]
        ds = cur["dwell_samples"]
        items.append({
            "path": cur["path"],
            "route_group": cur["route_group"],
            "title": cur["title"],
            "paper_code": cur["paper_code"],
            "views": v,
            "impressions": imp,
            "ctr_pct": round((v / imp) * 100.0, 1) if imp > 0 else 0.0,
            "engaged_views": cur["engaged_views"],
            "engaged_pct": round((cur["engaged_views"] / v) * 100.0, 1) if v > 0 else 0.0,
            "avg_dwell_sec": round((cur["total_dwell_ms"] / ds) / 1000.0, 1) if ds > 0 else 0.0,
            "scroll_50_pct": round((cur["scroll_50_hits"] / v) * 100.0, 1) if v > 0 else 0.0,
            "scroll_90_pct": round((cur["scroll_90_hits"] / v) * 100.0, 1) if v > 0 else 0.0,
            "actions": cur["actions"],
        })

    sort_key = sort_by if sort_by in ("views", "impressions", "avg_dwell_sec", "engaged_views", "actions", "ctr_pct") else "views"
    items.sort(key=lambda x: (x[sort_key], x["views"]), reverse=True)
    return {
        "route_groups": dict(sorted(group_totals.items(), key=lambda kv: kv[1], reverse=True)),
        "items": items[:150],
    }


def get_improvement_opportunities(days: int = 30, paper_code: str = "ALL") -> Dict[str, Any]:
    curr_s, curr_e, _, _ = _date_bounds(days)
    sec_rows = _fetch_table_rows("section_daily_stats", "telemetry_sections", curr_s, curr_e)
    search_rows = _fetch_table_rows("search_daily_stats", "telemetry_searches", curr_s, curr_e)
    page_rows = _fetch_table_rows("page_daily_stats", "telemetry_pages", curr_s, curr_e)
    fb_rows = _fetch_all_feedback_rows()

    open_reports_by_sec: Dict[int, int] = defaultdict(int)
    for fb in fb_rows:
        if fb.get("kind") == "report" and (fb.get("status") or "new") in ("new", "triaged"):
            sid = int(fb.get("section_id") or 0)
            if sid > 0:
                open_reports_by_sec[sid] += 1

    sec_agg: Dict[int, Dict[str, Any]] = {}
    for sr in sec_rows:
        sid = int(sr["section_id"])
        pcode = sr.get("paper_code") or ""
        if paper_code != "ALL" and pcode != paper_code:
            continue
        cur = sec_agg.setdefault(sid, {
            "section_id": sid,
            "paper_code": pcode,
            "chapter_number": int(sr.get("chapter_number") or 0),
            "section_code": sr.get("section_code") or "",
            "title": sr.get("title") or "",
            "url": _section_info(sid).get("url", f"/section/{sid}"),
            **{f: 0 for f in SECTION_INT_FIELDS},
        })
        for f in SECTION_INT_FIELDS:
            cur[f] += int(sr.get(f) or 0)

    # Ensure sections with open reports appear even if section_daily_stats had no view in window
    for sid, r_cnt in open_reports_by_sec.items():
        if sid not in sec_agg:
            meta = _section_info(sid)
            if paper_code != "ALL" and meta.get("paper_code") != paper_code:
                continue
            sec_agg[sid] = {
                "section_id": sid,
                "paper_code": meta.get("paper_code", ""),
                "chapter_number": meta.get("chapter_number", 0),
                "section_code": meta.get("section_code", f"Sec #{sid}"),
                "title": meta.get("title", ""),
                "url": meta.get("url", f"/section/{sid}"),
                **{f: 0 for f in SECTION_INT_FIELDS},
            }

    opportunities = []
    for sid, s in sec_agg.items():
        open_rep = open_reports_by_sec.get(sid, 0)
        r_att = s["recall_attempts"]
        r_pass_pct = round((s["recall_passes"] / r_att) * 100.0, 1) if r_att > 0 else None
        avg_score = round(s["recall_score_sum"] / r_att, 2) if r_att > 0 else None

        score = (
            (s["views"] * 0.25)
            + (open_rep * 35.0)
            + (s["reactions_down"] * 15.0)
            + (max(0.0, 70.0 - (r_pass_pct or 70.0)) * 0.8 if r_att >= 2 else 0.0)
            + (s["tutor_asks"] * 2.0)
        )
        reasons = []
        if open_rep > 0:
            reasons.append(f"{open_rep} open error report(s)")
        if s["reactions_down"] > 0:
            reasons.append(f"{s['reactions_down']} negative reaction(s)")
        if r_att >= 2 and r_pass_pct is not None and r_pass_pct < 65.0:
            reasons.append(f"Low recall pass ({r_pass_pct}% of {r_att})")
        if s["tutor_asks"] >= 2:
            reasons.append(f"{s['tutor_asks']} AI Tutor doubts")
        if s["views"] >= 10 and not reasons:
            reasons.append(f"High student traffic ({s['views']} views)")
        if reasons or score >= 2.0:
            opportunities.append({
                "section_id": sid,
                "paper_code": s["paper_code"],
                "chapter_number": s["chapter_number"],
                "section_code": s["section_code"],
                "title": s["title"],
                "url": s["url"],
                "priority_score": round(score, 1),
                "views": s["views"],
                "impressions": s["impressions"],
                "open_reports": open_rep,
                "reactions_up": s["reactions_up"],
                "reactions_down": s["reactions_down"],
                "recall_attempts": r_att,
                "recall_pass_pct": r_pass_pct,
                "avg_score": avg_score,
                "tutor_asks": s["tutor_asks"],
                "reasons": reasons or ["Monitor performance"],
            })

    opportunities.sort(key=lambda x: x["priority_score"], reverse=True)

    # Search gap intelligence
    search_agg: Dict[str, Dict[str, Any]] = {}
    for sr in search_rows:
        qn = str(sr["query_norm"])
        cur = search_agg.setdefault(qn, {"query": qn, "searches": 0, "zero_hits": 0, "last_result_count": 0})
        cur["searches"] += int(sr.get("search_count") or 0)
        cur["zero_hits"] += int(sr.get("zero_result_count") or 0)
        cur["last_result_count"] = int(sr.get("last_result_count") or 0)

    zero_result_searches = sorted(
        [v for v in search_agg.values() if v["zero_hits"] > 0],
        key=lambda x: (x["zero_hits"], x["searches"]),
        reverse=True,
    )[:30]
    top_searches = sorted(search_agg.values(), key=lambda x: x["searches"], reverse=True)[:30]

    # Low-dwell pages with meaningful views
    page_agg: Dict[str, Dict[str, Any]] = {}
    for pr in page_rows:
        if paper_code != "ALL" and pr.get("paper_code") != paper_code:
            continue
        p = str(pr["path"])
        cur = page_agg.setdefault(p, {"path": p, "title": pr.get("title") or p, "views": 0, "total_dwell_ms": 0, "dwell_samples": 0, "impressions": 0})
        cur["views"] += int(pr.get("views") or 0)
        cur["impressions"] += int(pr.get("impressions") or 0)
        cur["total_dwell_ms"] += int(pr.get("total_dwell_ms") or 0)
        cur["dwell_samples"] += int(pr.get("dwell_samples") or 0)
    low_dwell_pages = []
    for p in page_agg.values():
        if p["views"] >= 3 and p["dwell_samples"] > 0:
            avg_s = round((p["total_dwell_ms"] / p["dwell_samples"]) / 1000.0, 1)
            if avg_s < 20.0:
                low_dwell_pages.append({**p, "avg_dwell_sec": avg_s})
    low_dwell_pages.sort(key=lambda x: x["views"], reverse=True)

    return {
        "opportunities": opportunities[:40],
        "zero_result_searches": zero_result_searches,
        "top_searches": top_searches,
        "low_dwell_pages": low_dwell_pages[:20],
    }


def get_tools_and_game_analytics(days: int = 30) -> Dict[str, Any]:
    curr_s, curr_e, _, _ = _date_bounds(days)
    daily_rows = _fetch_table_rows("daily_overview", "telemetry_daily", curr_s, curr_e)
    d_tot = _sum_daily_rows(daily_rows)
    sec_rows = _fetch_table_rows("section_daily_stats", "telemetry_sections", curr_s, curr_e)
    game_rows = _fetch_table_rows("game_daily_stats", "telemetry_game_daily", curr_s, curr_e)
    mode_rows = _fetch_table_rows("game_mode_daily_stats", "telemetry_game_modes", curr_s, curr_e)
    gsec_rows = _fetch_table_rows("game_section_daily_stats", "telemetry_game_sections", curr_s, curr_e)
    fb_rows = _fetch_all_feedback_rows()

    if curr_s and curr_e:
        fb_rows = [r for r in fb_rows if curr_s <= str(r.get("ist_date") or "") <= curr_e]

    # Audio top sections
    audio_sec: Dict[int, Dict[str, Any]] = {}
    tutor_by_paper: Dict[str, int] = defaultdict(int)
    for sr in sec_rows:
        sid = int(sr["section_id"])
        ap = int(sr.get("audio_plays") or 0)
        ad = int(sr.get("audio_downloads") or 0)
        if ap > 0 or ad > 0:
            cur = audio_sec.setdefault(sid, {
                "section_id": sid,
                "section_code": sr.get("section_code") or "",
                "title": sr.get("title") or "",
                "paper_code": sr.get("paper_code") or "",
                "url": _section_info(sid).get("url", f"/section/{sid}"),
                "plays": 0,
                "downloads": 0,
            })
            cur["plays"] += ap
            cur["downloads"] += ad
        ta = int(sr.get("tutor_asks") or 0)
        if ta > 0 and sr.get("paper_code"):
            tutor_by_paper[str(sr["paper_code"])] += ta

    top_audio_sections = sorted(audio_sec.values(), key=lambda x: (x["plays"], x["downloads"]), reverse=True)[:12]

    # Game funnel
    g_tot = {f: 0 for f in GAME_DAILY_INT_FIELDS}
    for gr in game_rows:
        for f in GAME_DAILY_INT_FIELDS:
            g_tot[f] += int(gr.get(f) or 0)

    started = g_tot["runs_started"]
    completed = g_tot["runs_completed"]
    game_over = g_tot["runs_game_over"]
    abandoned = max(0, started - completed - game_over)

    modes_agg: Dict[str, Dict[str, int]] = {}
    for mr in mode_rows:
        m = str(mr.get("mode") or "mix")
        cur = modes_agg.setdefault(m, {f: 0 for f in GAME_MODE_INT_FIELDS})
        for f in GAME_MODE_INT_FIELDS:
            cur[f] += int(mr.get(f) or 0)

    modes_out = []
    for m in ("detective", "chain", "surgery", "sniper"):
        mv = modes_agg.get(m, {f: 0 for f in GAME_MODE_INT_FIELDS})
        rp = mv["rounds_played"]
        modes_out.append({
            "mode": m,
            "rounds_played": rp,
            "rounds_correct": mv["rounds_correct"],
            "accuracy_pct": round((mv["rounds_correct"] / rp) * 100.0, 1) if rp > 0 else 0.0,
            "avg_elapsed_sec": round((mv["total_elapsed_ms"] / rp) / 1000.0, 1) if rp > 0 else 0.0,
            "clues_revealed": mv["clues_revealed"],
            "shield_saves": mv["shield_saves"],
        })

    # Hardest Paper 2 sections in LexForge
    gsec_agg: Dict[int, Dict[str, Any]] = {}
    for gs in gsec_rows:
        sid = int(gs["section_id"])
        cur = gsec_agg.setdefault(sid, {
            "section_id": sid,
            "section_code": gs.get("section_code") or "",
            "title": gs.get("title") or "",
            "chapter_number": int(gs.get("chapter_number") or 0),
            "url": _section_info(sid).get("url", f"/section/{sid}"),
            "attempts": 0,
            "correct": 0,
            "misses": 0,
            "clues_used": 0,
        })
        cur["attempts"] += int(gs.get("attempts") or 0)
        cur["correct"] += int(gs.get("correct") or 0)
        cur["misses"] += int(gs.get("misses") or 0)
        cur["clues_used"] += int(gs.get("clues_used") or 0)

    hardest_game_sections = []
    for v in gsec_agg.values():
        if v["attempts"] > 0:
            v["accuracy_pct"] = round((v["correct"] / v["attempts"]) * 100.0, 1)
            hardest_game_sections.append(v)
    hardest_game_sections.sort(key=lambda x: (x["misses"], -x["accuracy_pct"]), reverse=True)

    # Post-game feedback pulse
    game_fbs = [r for r in fb_rows if r.get("kind") == "game_feedback" or str(r.get("surface") or "").startswith("lexforge")]
    g_ratings = [int(r.get("rating") or 0) for r in game_fbs if int(r.get("rating") or 0) > 0]
    tag_counts: Dict[str, int] = defaultdict(int)
    for gf in game_fbs:
        try:
            for t in json.loads(gf.get("tags_json") or "[]"):
                if str(t).strip():
                    tag_counts[str(t)] += 1
        except Exception:
            pass

    return {
        "recall": {
            "flip_reveals": d_tot["recall_flip_reveals"],
            "flip_mastered": d_tot["recall_flip_mastered"],
            "flip_missed": d_tot["recall_flip_missed"],
            "exam_attempts": d_tot["recall_exam_attempts"],
            "exam_passes": d_tot["recall_exam_passes"],
            "exam_pass_pct": round((d_tot["recall_exam_passes"] / d_tot["recall_exam_attempts"]) * 100.0, 1) if d_tot["recall_exam_attempts"] else 0.0,
            "exam_avg_score": round(d_tot["recall_exam_score_sum"] / d_tot["recall_exam_attempts"], 2) if d_tot["recall_exam_attempts"] else 0.0,
            "exam_gemini_count": d_tot["recall_exam_gemini"],
            "voice_mic_uses": d_tot["voice_mic_uses"],
        },
        "audio": {
            "plays": d_tot["audio_plays"],
            "completions": d_tot["audio_completions"],
            "completion_pct": round((d_tot["audio_completions"] / d_tot["audio_plays"]) * 100.0, 1) if d_tot["audio_plays"] else 0.0,
            "downloads": d_tot["audio_downloads"],
            "neerja_plays": d_tot["audio_neerja"],
            "prabhat_plays": d_tot["audio_prabhat"],
            "top_sections": top_audio_sections,
        },
        "tutor_and_tools": {
            "tutor_asks": d_tot["tutor_asks"],
            "tutor_gemini": d_tot["tutor_gemini"],
            "tutor_by_paper": dict(sorted(tutor_by_paper.items(), key=lambda kv: kv[1], reverse=True)),
            "voice_notes_extracts": d_tot["voice_notes_extracts"],
            "voice_notes_gemini": d_tot["voice_notes_gemini"],
            "cram_exports": d_tot["cram_exports"],
            "simulator_runs": d_tot["simulator_runs"],
        },
        "lexforge": {
            "runs_started": started,
            "runs_completed": completed,
            "runs_game_over": game_over,
            "runs_abandoned": abandoned,
            "completion_rate_pct": round(((completed + game_over) / started) * 100.0, 1) if started else 0.0,
            "daily_blitz_runs": g_tot["daily_blitz_runs"],
            "zen_runs": g_tot["zen_runs"],
            "arcade_runs": g_tot["arcade_runs"],
            "rounds_played": g_tot["rounds_played"],
            "rounds_correct": g_tot["rounds_correct"],
            "overall_accuracy_pct": round((g_tot["rounds_correct"] / g_tot["rounds_played"]) * 100.0, 1) if g_tot["rounds_played"] else 0.0,
            "avg_round_sec": round((g_tot["total_elapsed_ms"] / g_tot["rounds_played"]) / 1000.0, 1) if g_tot["rounds_played"] else 0.0,
            "clues_revealed": g_tot["clues_revealed"],
            "shield_saves": g_tot["shield_saves"],
            "modes": modes_out,
            "hardest_sections": hardest_game_sections[:15],
            "feedback_count": len(game_fbs),
            "avg_rating": round(sum(g_ratings) / len(g_ratings), 2) if g_ratings else 0.0,
            "top_tags": [{"tag": k, "count": v} for k, v in sorted(tag_counts.items(), key=lambda kv: kv[1], reverse=True)[:10]],
            "recent_comments": [_format_feedback_row(r) for r in game_fbs[:10]],
        },
    }


def export_feedback_csv() -> str:
    rows = [_format_feedback_row(r) for r in _fetch_all_feedback_rows()]
    buf = io.StringIO()
    writer = csv.writer(buf)
    writer.writerow([
        "id", "created_at", "ist_date", "kind", "surface", "status", "rating",
        "sentiment", "category", "tags", "paper_code", "chapter_number",
        "section_code", "page_path", "message", "admin_note", "resolved_at",
    ])
    for r in rows:
        writer.writerow([
            r["id"], r["created_at"], r["ist_date"], r["kind"], r["surface"],
            r["status"], r["rating"], r["sentiment"], r["category"],
            "|".join(r["tags"]), r["paper_code"], r["chapter_number"],
            r["section_code"], r["page_path"], r["message"], r["admin_note"], r["resolved_at"],
        ])
    return buf.getvalue()


def export_analytics_snapshot(days: int = 30) -> Dict[str, Any]:
    return {
        "generated_at": _utc_now_iso(),
        "ist_date": ist_today_str(),
        "zero_pii_guarantee": True,
        "overview": get_admin_overview(days=days),
        "pages": get_pages_report(days=days),
        "opportunities": get_improvement_opportunities(days=days),
        "tools_and_game": get_tools_and_game_analytics(days=days),
        "feedback_summary": list_feedback(limit=250),
    }

