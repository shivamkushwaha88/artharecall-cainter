"""
vault_decoder_migrate.py — add the "decoder" layer to the ArthaRecall vault.

What it adds to `sections`:
  decoder_text   TEXT  — the provision decoded in plain English (what it says,
                          who it binds, when it bites, what the numbers mean)
  examples_text  TEXT  — worked examples, one per line ("Example 1 — ...")
  exam_angle     TEXT  — how ICAI typically frames this in a question

It also rebuilds the standalone FTS5 index so the decoder text is searchable,
and refreshes the FTS triggers so future writes stay in sync.

Idempotent: safe to run repeatedly.

Run:  python vault_decoder_migrate.py
"""

from __future__ import annotations

import pathlib
import sqlite3

ROOT = pathlib.Path(__file__).resolve().parent
DB = ROOT / "artharecall.db"

FTS_COLS = [
    "section_code",
    "title",
    "applicable_act",
    "key_provisions",
    "legacy_1961_ref",
    "common_mistakes",
    "decoder_text",
    "examples_text",
    "exam_angle",
]


def column_names(conn) -> set:
    return {r[1] for r in conn.execute("PRAGMA table_info(sections)")}


def main() -> None:
    conn = sqlite3.connect(DB, timeout=30)
    conn.execute("PRAGMA journal_mode = WAL;")
    conn.execute("PRAGMA busy_timeout = 15000;")
    cur = conn.cursor()

    # ---------------------------------------------------------------- columns
    existing = column_names(conn)
    added = []
    for col, ddl in (
        ("decoder_text", "ALTER TABLE sections ADD COLUMN decoder_text TEXT"),
        ("examples_text", "ALTER TABLE sections ADD COLUMN examples_text TEXT"),
        ("exam_angle", "ALTER TABLE sections ADD COLUMN exam_angle TEXT"),
    ):
        if col not in existing:
            cur.execute(ddl)
            added.append(col)
    if added:
        conn.commit()
    print("added columns:", added or "(none — already migrated)")

    # ---------------------------------------------------------------- FTS
    cur.execute("SELECT name FROM sqlite_master WHERE type='table' AND name='vault_fts'")
    fts_exists = cur.fetchone() is not None

    if fts_exists:
        cur.execute("SELECT * FROM vault_fts LIMIT 0")
        fts_cols = [d[0] for d in cur.description]
        if fts_cols == FTS_COLS:
            print("vault_fts already carries the decoder columns")
        else:
            print(f"rebuilding vault_fts (old cols: {fts_cols})")
            cur.execute("DROP TABLE IF EXISTS vault_fts;")
            fts_exists = False
    if not fts_exists:
        cur.execute(
            "CREATE VIRTUAL TABLE vault_fts USING fts5(" + ", ".join(FTS_COLS) + ")"
        )

    # triggers that keep the index in sync
    col_list = ", ".join(FTS_COLS)
    new_vals = ", ".join(
        f"new.{c}" if c in ("section_code", "title", "applicable_act", "key_provisions")
        else f"coalesce(new.{c}, '')" for c in FTS_COLS
    )
    old_vals = ", ".join(
        f"old.{c}" if c in ("section_code", "title", "applicable_act", "key_provisions")
        else f"coalesce(old.{c}, '')" for c in FTS_COLS
    )
    cur.executescript(f"""
    DROP TRIGGER IF EXISTS sections_ai;
    DROP TRIGGER IF EXISTS sections_ad;
    DROP TRIGGER IF EXISTS sections_au;
    CREATE TRIGGER sections_ai AFTER INSERT ON sections BEGIN
        INSERT INTO vault_fts(rowid, {col_list}) VALUES (new.id, {new_vals});
    END;
    CREATE TRIGGER sections_ad AFTER DELETE ON sections BEGIN
        DELETE FROM vault_fts WHERE rowid = old.id;
    END;
    CREATE TRIGGER sections_au AFTER UPDATE ON sections BEGIN
        DELETE FROM vault_fts WHERE rowid = old.id;
        INSERT INTO vault_fts(rowid, {col_list}) VALUES (new.id, {new_vals});
    END;
    """)

    # repopulate
    cur.execute("DELETE FROM vault_fts;")
    sel = ", ".join(
        f"s.{c}" if c in ("section_code", "title", "applicable_act", "key_provisions")
        else f"coalesce(s.{c}, '')" for c in FTS_COLS
    )
    cur.execute(
        f"INSERT INTO vault_fts(rowid, {col_list}) SELECT s.id, {sel} FROM sections s"
    )
    conn.commit()

    n_sec = cur.execute("SELECT COUNT(*) FROM sections").fetchone()[0]
    n_fts = cur.execute("SELECT COUNT(*) FROM vault_fts").fetchone()[0]
    n_dec = cur.execute(
        "SELECT COUNT(*) FROM sections WHERE decoder_text IS NOT NULL AND decoder_text <> ''"
    ).fetchone()[0]
    print(f"sections={n_sec}  fts_rows={n_fts}  sections_with_decoder={n_dec}")
    conn.close()


if __name__ == "__main__":
    main()
