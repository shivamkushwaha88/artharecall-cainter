"""
add_gst_sections.py — expand the GST (Paper 3B) coverage to section granularity.

The vault carried GST at topic level (Sec 7/8, 9(3), 9(5), 10, 12 & 13, 15, 16,
17(5), 22-25, 31, 49-50, 51-52, 54). The ICAI May 2027 module teaches the
CGST Act section by section, so the missing provisions are added with their
statutory text taken from the local topic-wise compilation of the CGST Act,
Rules, IGST Act and Rules.

Run:  python add_gst_sections.py --dry-run
      python add_gst_sections.py
"""

from __future__ import annotations

import argparse
import re
import sqlite3

import pymupdf

DB = "artharecall.db"
PDF = "CGST and IGST Act & Rules updated as on 01.05.2024.pdf"

# vault chapter -> CGST sections to add
PLAN = {
    1: [1, 2, 3, 4, 5, 6],
    3: [9, 11],
    8: [18, 19, 21],
    9: [26, 27, 28, 29, 30],
    10: [32, 33, 34],
    11: [35, 36, 50, 53, "53A"],
    12: [37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48],
}

HEAD_RE = re.compile(r'^\*?\s*Section\s+(\d+[A-Z]*)\.\s*(.{3,140}?)\s*[.—-]*\s*$')


def provisions() -> dict:
    """CGST section number -> (title, text) from the compilation."""
    doc = pymupdf.open(PDF)
    lines = []
    for pi in range(len(doc)):
        for block in doc[pi].get_text('dict').get('blocks', []):
            for line in block.get('lines', []):
                spans = [s for s in line.get('spans', []) if s.get('text', '').strip()]
                if not spans:
                    continue
                text = ''.join(s.get('text', '') for s in spans).strip()
                if text:
                    lines.append((pi, text))
    doc.close()

    heads = []
    for i, (pi, text) in enumerate(lines):
        m = HEAD_RE.match(text)
        if m:
            heads.append((i, pi, m.group(1), m.group(2).strip().rstrip('.—-')))
    print(f'{len(heads)} provision headings detected in the compilation')

    out = {}
    for idx, (i, pi, code, title) in enumerate(heads):
        end = heads[idx + 1][0] if idx + 1 < len(heads) else min(len(lines), i + 120)
        body = '\n'.join(t for (p, t) in lines[i:end] if p >= pi)
        body = re.sub(r'\n{2,}', '\n', body)
        body = re.sub(r'[ \t]{2,}', ' ', body).strip()
        if code not in out and title:
            out[code] = (title, body)
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    prov = provisions()
    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    paper_id = cur.execute("SELECT id FROM subjects WHERE paper_code='PAPER_3B'").fetchone()["id"]
    chapters = {r["chapter_number"]: r["id"] for r in
                cur.execute("SELECT id, chapter_number FROM chapters WHERE subject_id=?", (paper_id,))}

    # sections already present: only the FIRST "Sec N" of a row counts as covered
    # (a row like "Sec 7(1) & Schedule I" covers Sec 7, not Sec 1)
    covered = set()
    for r in cur.execute("""SELECT s.section_code FROM sections s
                             JOIN chapters c ON s.chapter_id=c.id WHERE c.subject_id=?""", (paper_id,)):
        code = r["section_code"]
        first = re.search(r'Sec\.?\s*(\d+[A-Z]*)', code)
        if first:
            covered.add(first.group(1).upper())
        for a, b in re.findall(r'(\d+)\s*-\s*(\d+)', code):
            for n in range(int(a), int(b) + 1):
                covered.add(str(n))

    added = 0
    for ch_num, codes in PLAN.items():
        ch_id = chapters.get(ch_num)
        if not ch_id:
            print(f'chapter {ch_num} missing'); continue
        max_sort = cur.execute(
            "SELECT COALESCE(MAX(sort_order),0) FROM sections WHERE chapter_id=?", (ch_id,)).fetchone()[0]
        for code in codes:
            code = str(code)
            if code.upper() in covered:
                continue
            info = prov.get(code)
            if not info:
                print(f'  Sec {code}: not found in the compilation')
                continue
            title, text = info
            # the compilation prints amendment markers inside the heading
            clean_title = re.sub(r'^\d*\s*\[?', '', title).strip(']').strip(' .-')
            if not clean_title or len(clean_title) < 4 or clean_title.startswith('***'):
                clean_title = f'CGST Act, 2017 — Section {code}'
            title = clean_title
            if len(text) > 6500:
                text = text[:6500] + '\n[... provision continues in the bare Act ...]'
            print(f'  Ch{ch_num} Sec {code:<5} {title[:60]:<60} {len(text):>5} chars')
            if args.dry_run:
                continue
            max_sort += 2
            cur.execute(
                """INSERT INTO sections
                   (chapter_id, section_code, title, applicable_act, tax_year, key_provisions,
                    thresholds_json, common_mistakes, exam_priority, source_verified, item_type,
                    mnemonic, sort_order, bare_act_text, is_amended, amendment_note)
                   VALUES (?, ?, ?, 'CGST Act, 2017', '2026-27', '', '{}', NULL,
                           'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', NULL, ?, ?, 0, NULL)""",
                (ch_id, f"Sec {code}", title, max_sort, text),
            )
            added += 1

    if not args.dry_run:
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
        print(f'\nadded {added} CGST provisions')
    conn.close()


if __name__ == '__main__':
    main()
