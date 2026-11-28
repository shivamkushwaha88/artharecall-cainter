"""
sync_store.py — Optional Zero-Knowledge Encrypted Progress Sync (MongoDB Ready)

Allows a student to back up and restore ONLY their non-PII study progress
(Leitner buckets, revised sections, bookmarks, XP, custom voice cards) using an
anonymous Sync Code. All encryption happens client-side via AES-256-GCM before
data leaves the browser; the server stores ONLY {code_hash, salt, iv, ct}.

Gemini API keys are STRICTLY rejected from sync payloads so user API keys never
touch any database.
"""

from __future__ import annotations

import os
import re
import threading
from datetime import datetime, timezone
from typing import Any, Dict, Optional

_CLIENT_LOCK = threading.Lock()
_MONGO_CLIENT: Any = None
_TTL_INITIALIZED = False

_HASH_RE = re.compile(r"^[a-f0-9]{64}$")


def is_mongodb_configured() -> bool:
    return bool(os.environ.get("MONGODB_URI", "").strip())


def _get_collection():
    global _MONGO_CLIENT, _TTL_INITIALIZED
    uri = os.environ.get("MONGODB_URI", "").strip()
    if not uri:
        return None
    try:
        from pymongo import MongoClient
    except ImportError:
        return None

    with _CLIENT_LOCK:
        if _MONGO_CLIENT is None:
            _MONGO_CLIENT = MongoClient(uri, serverSelectionTimeoutMS=4000, connectTimeoutMS=4000)
        db_name = os.environ.get("MONGODB_DB", "artharecall").strip() or "artharecall"
        col = _MONGO_CLIENT[db_name]["study_sync_vault"]
        if not _TTL_INITIALIZED:
            try:
                col.create_index("code_hash", unique=True)
                col.create_index("updated_at", expireAfterSeconds=365 * 24 * 3600)
                _TTL_INITIALIZED = True
            except Exception:
                pass
        return col


def validate_sync_hash(code_hash: str) -> str:
    h = (code_hash or "").strip().lower()
    if not _HASH_RE.match(h):
        raise ValueError("Invalid sync code hash format")
    return h


def save_encrypted_blob(code_hash: str, salt: str, iv: str, ct: str) -> Dict[str, Any]:
    col = _get_collection()
    if col is None:
        return {"ok": False, "configured": False}
    clean_hash = validate_sync_hash(code_hash)
    now = datetime.now(timezone.utc)
    col.update_one(
        {"code_hash": clean_hash},
        {
            "$set": {
                "code_hash": clean_hash,
                "salt": salt,
                "iv": iv,
                "ct": ct,
                "updated_at": now,
            }
        },
        upsert=True,
    )
    return {"ok": True, "configured": True, "updated_at": now.isoformat()}


def load_encrypted_blob(code_hash: str) -> Optional[Dict[str, Any]]:
    col = _get_collection()
    if col is None:
        return None
    clean_hash = validate_sync_hash(code_hash)
    doc = col.find_one({"code_hash": clean_hash}, {"_id": 0, "salt": 1, "iv": 1, "ct": 1, "updated_at": 1})
    if not doc:
        return {}
    if isinstance(doc.get("updated_at"), datetime):
        doc["updated_at"] = doc["updated_at"].isoformat()
    return doc
