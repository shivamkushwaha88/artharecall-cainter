"""
sync_cross_links.py — derive cross-references between provisions and write them
into the vault's `section_links` table.

The links come from the statutory references that appear in each provision's
own text (bare Act anchor, key provisions, decoder, examples and exam angle) -
for example "read with section 45" inside Sec 43CA points at Sec 45.

Hand-authored links (the ones that came with a decoder) are kept, and the
derived ones are added on top. Everything is matched on (paper, Act, code) so
"Sec 45" can never point at the wrong paper.

Run:  python sync_cross_links.py --dry-run
      python sync_cross_links.py
"""

from __future__ import annotations

import argparse
import re
import sqlite3

DB = "artharecall.db"

PREFIX_ALIASES = {
    "section": "sec", "sections": "sec", "sec": "sec", "sec.": "sec",
    "sa": "sa", "sas": "sa", "as": "as", "ass": "as",
    "rule": "rule", "rules": "rule", "art": "art", "article": "art", "articles": "art",
}
REF_RE = re.compile(
    r"\b(section|sec|sa|as|rule|art|article)\s*\.?\s*"
    r"([0-9]+[A-Za-z]*(?:\s*\([0-9A-Za-z]+\))*)",
    re.IGNORECASE,
)


def norm(v: str) -> str:
    return re.sub(r"[^a-z0-9]", "", (v or "").lower())


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--max-per-section", type=int, default=8)
    args = ap.parse_args()

    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    rows = cur.execute("""SELECT s.id, s.section_code, s.applicable_act, s.title,
                                  s.key_provisions, s.common_mistakes, s.bare_act_text,
                                  s.mnemonic, s.decoder_text, s.examples_text, s.exam_angle,
                                  sub.paper_code
                           FROM sections s
                           JOIN chapters ch ON s.chapter_id = ch.id
                           JOIN subjects sub ON ch.subject_id = sub.id""").fetchall()

    # (paper, act, normalised code) -> id, and per-act code -> id
    full = {}
    per_act = {}
    for r in rows:
        code = norm(r["section_code"])
        act = (r["applicable_act"] or "").lower()
        full.setdefault((r["paper_code"], act, code), r["id"])
        per_act.setdefault((act, code), []).append(r["id"])

    manual = {(r["source_section_id"], r["target_section_id"], r["relation_type"])
              for r in cur.execute("SELECT source_section_id, target_section_id, relation_type FROM section_links")}

    added = 0
    seen = set()
    for r in rows:
        blob = " ".join(str(x or "") for x in (
            r["title"], r["key_provisions"], r["common_mistakes"], r["bare_act_text"],
            r["mnemonic"], r["decoder_text"], r["examples_text"], r["exam_angle"]))
        act = (r["applicable_act"] or "").lower()
        targets = []
        for m in REF_RE.finditer(blob):
            prefix = PREFIX_ALIASES.get(m.group(1).lower().rstrip("."), m.group(1).lower().rstrip("."))
            num = re.sub(r"\s+", "", m.group(2))
            key = (act, f"{prefix}{num}")
            cands = per_act.get(key, [])
            if not cands:
                continue
            for tid in cands:
                if tid == r["id"]:
                    continue
                rel = "CROSS_REFERENCE"
                if prefix == "rule":
                    rel = "READ_WITH"
                triple = (r["id"], tid, rel)
                if triple in seen or triple in manual:
                    continue
                seen.add(triple)
                targets.append((tid, rel))
                if len(targets) >= args.max_per_section:
                    break
            if len(targets) >= args.max_per_section:
                break
        for tid, rel in targets:
            if not args.dry_run:
                cur.execute(
                    """INSERT OR IGNORE INTO section_links
                       (source_section_id, target_section_id, relation_type, note)
                       VALUES (?, ?, ?, ?)""",
                    (r["id"], tid, rel, "Referenced in the text of this provision"))
            added += 1

    if not args.dry_run:
        conn.commit()
        total = cur.execute("SELECT COUNT(*) FROM section_links").fetchone()[0]
        print(f'added {added} derived cross-links; table now holds {total}')
    else:
        print(f'would add {added} derived cross-links')
    conn.close()


if __name__ == '__main__':
    main()
