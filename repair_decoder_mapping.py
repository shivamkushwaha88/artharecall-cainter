"""
repair_decoder_mapping.py — repair the vault after the section-code collision
bug in the decoder importer.

The importer first resolved a provision by section_code alone, which collides
across papers (the Companies Act "Sec 4" vs the Income-tax Act "Sec 4") and
inside a paper (the Companies Act "Sec 30" vs the LLP Act "Sec 30"). Some
decoders were written onto the wrong provision.

This script:
  1. replays the old (buggy) resolution against the current one for every
     authored file and lists the rows that were written wrongly;
  2. restores key_provisions on those rows from the git version of the vault
     (falling back to the pre-session backup);
  3. clears every decoder / examples / exam-angle value and the links made in
     this session;
  4. (the importer is then re-run with the corrected, Act-aware resolution)

Run:  python repair_decoder_mapping.py --dry-run
      python repair_decoder_mapping.py
"""

from __future__ import annotations

import argparse
import json
import pathlib
import sqlite3
import subprocess

ROOT = pathlib.Path(__file__).resolve().parent
DB = ROOT / "artharecall.db"
BACKUP = ROOT / "artharecall.db.bak-2026-11-21"
OUT_DIR = ROOT / "_decoder_out"
BRIEF_DIR = ROOT / "_decoder_briefs"
GIT_SNAPSHOT = ROOT / "_git_vault_snapshot.db"


def git_snapshot():
    """Write the committed version of the vault to a scratch file."""
    if GIT_SNAPSHOT.exists():
        return GIT_SNAPSHOT
    try:
        blob = subprocess.run(
            ["git", "show", "HEAD:artharecall.db"],
            cwd=ROOT, capture_output=True, timeout=120, check=True).stdout
    except Exception as e:
        print("git snapshot unavailable:", e)
        return None
    GIT_SNAPSHOT.write_bytes(blob)
    return GIT_SNAPSHOT


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    rows = cur.execute("""SELECT s.id, s.section_code, s.title, s.applicable_act,
                                  s.key_provisions, s.decoder_text, sub.paper_code
                           FROM sections s
                           JOIN chapters ch ON s.chapter_id = ch.id
                           JOIN subjects sub ON ch.subject_id = sub.id""").fetchall()
    by_any = {}
    for r in rows:
        by_any.setdefault(r["section_code"].strip().lower(), r)
    by_full = {}
    for r in rows:
        key = (r["paper_code"], (r["applicable_act"] or "").strip().lower(),
               r["section_code"].strip().lower())
        by_full.setdefault(key, r)

    # 1. replay the old (code-only) resolution against the correct one
    wrong_targets = {}
    for f in sorted(OUT_DIR.glob("*.json")):
        brief_path = BRIEF_DIR / (f.stem + ".json")
        if not brief_path.exists():
            continue
        brief = json.loads(brief_path.read_text(encoding="utf-8"))
        paper = brief.get("paper_code")
        for sec in brief.get("sections", []):
            code = (sec.get("section_code") or "").strip().lower()
            act = (sec.get("applicable_act") or "").strip().lower()
            old = by_any.get(code)
            new = by_full.get((paper, act, code))
            if old is not None and new is not None and old["id"] != new["id"]:
                wrong_targets.setdefault(old["id"], []).append((f.name, sec.get("section_code")))

    print(f'rows written by the old code-only resolution: {len(wrong_targets)}')
    for sid, hits in sorted(wrong_targets.items()):
        r = next(x for x in rows if x["id"] == sid)
        print(f'  id {sid:>4} {r["paper_code"]:<8} {r["section_code"]:<14} '
              f'{(r["applicable_act"] or "")[:32]:<32} <- {hits[:2]}')

    if args.dry_run:
        conn.close()
        return

    # 2. restore key_provisions for wrongly written rows
    snapshot = git_snapshot()
    sources = []
    if snapshot and snapshot.exists():
        sources.append(sqlite3.connect(snapshot))
    if BACKUP.exists():
        sources.append(sqlite3.connect(BACKUP))

    restored = 0
    for sid in wrong_targets:
        for src in sources:
            src.row_factory = sqlite3.Row
            brow = src.execute("SELECT key_provisions FROM sections WHERE id = ?", (sid,)).fetchone()
            if brow is not None:
                cur.execute("UPDATE sections SET key_provisions = ? WHERE id = ?",
                            (brow["key_provisions"], sid))
                restored += 1
                break
    for src in sources:
        src.close()
    print(f'key_provisions restored for {restored} row(s)')

    # 3. clear every decoder value and the links made in this session
    cur.execute("""UPDATE sections
                   SET decoder_text = NULL, examples_text = NULL, exam_angle = NULL""")
    cleared = cur.rowcount
    cur.execute("DELETE FROM section_links WHERE id > 264")
    links_dropped = cur.rowcount
    conn.commit()
    print(f'cleared {cleared} decoder rows, dropped {links_dropped} session links')

    if GIT_SNAPSHOT.exists():
        GIT_SNAPSHOT.unlink()
    conn.close()


if __name__ == "__main__":
    main()
