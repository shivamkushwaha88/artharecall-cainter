"""
add_p1_amalgamation.py — add the missing ICAI May 2027 Paper 1 chapter.

The ICAI May 2027 module for Paper 1 has 15 chapters. The vault had 11, and
"Accounting for Amalgamation of Companies" (module Chapter 13) was missing as a
chapter of its own - the vault only carried one AS 14 row inside the
"Specialized Accounting Standards" chapter.

This adds the chapter with the seven sections the module teaches:
  13.1 Introduction, 13.2 Meaning, 13.3 Types, 13.4 Purchase Consideration,
  13.5 Methods of Accounting, 13.6 Vendor company entries,
  13.7 Purchasing company entries.

Run:  python add_p1_amalgamation.py --dry-run
      python add_p1_amalgamation.py
"""

from __future__ import annotations

import argparse
import sqlite3

DB = "artharecall.db"

CHAPTER_TITLE = "Chapter 12: Amalgamation of Companies (AS 14 - ICAI Module Ch 13)"

SECTIONS = [
    ("AS 14.1", "Introduction to Amalgamation - Why Companies Combine", 3),
    ("AS 14.2", "Meaning of Amalgamation as Defined in AS 14", 4),
    ("AS 14.3", "Types of Amalgamation - Merger vs Purchase, Absorption vs Amalgamation", 6),
    ("AS 14.4", "Purchase Consideration - Meaning and Calculation under Each Method", 8),
    ("AS 14.5", "Methods of Accounting for Amalgamations - Pooling of Interests and Purchase", 19),
    ("AS 14.6", "Journal Entries to Close the Books of the Vendor Company", 22),
    ("AS 14.7", "Entries in the Books of the Purchasing Company (Transferee Company)", 30),
]


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    paper_id = cur.execute("SELECT id FROM subjects WHERE paper_code='PAPER_1'").fetchone()["id"]
    existing = cur.execute(
        "SELECT id, title FROM chapters WHERE subject_id=? AND chapter_number=12", (paper_id,)).fetchone()
    if existing:
        print(f'chapter 12 already exists: {existing["title"]}')
        conn.close()
        return

    max_ch = cur.execute(
        "SELECT COALESCE(MAX(chapter_number),0) FROM chapters WHERE subject_id=?", (paper_id,)).fetchone()[0]
    ch_num = max_ch + 1
    print(f'adding chapter {ch_num}: {CHAPTER_TITLE}')

    if args.dry_run:
        for code, title, _ in SECTIONS:
            print(f'   {code:<10} {title}')
        conn.close()
        return

    cur.execute(
        "INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)",
        (paper_id, ch_num, CHAPTER_TITLE))
    ch_id = cur.lastrowid

    for order, (code, title, src_page) in enumerate(SECTIONS, start=1):
        cur.execute(
            """INSERT INTO sections
               (chapter_id, section_code, title, applicable_act, tax_year, key_provisions,
                thresholds_json, common_mistakes, exam_priority, source_verified, item_type,
                mnemonic, sort_order, bare_act_text, is_amended, amendment_note)
               VALUES (?, ?, ?, 'Accounting Standards (AS)', '2026-27', '', '{}', NULL,
                       'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', NULL, ?, NULL, 0, NULL)""",
            (ch_id, code, title, order * 5))
        print(f'   inserted {code} (id {cur.lastrowid}) — module page ~{src_page}')

    conn.commit()
    conn.execute("DELETE FROM vault_fts")
    conn.execute(
        """INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions,
                                 legacy_1961_ref, common_mistakes, decoder_text, examples_text, exam_angle)
           SELECT id, section_code, title, applicable_act, key_provisions,
                  coalesce(legacy_1961_ref,''), coalesce(common_mistakes,''),
                  coalesce(decoder_text,''), coalesce(examples_text,''), coalesce(exam_angle,'')
           FROM sections""")
    conn.commit()
    print('FTS index rebuilt')
    conn.close()


if __name__ == '__main__':
    main()
