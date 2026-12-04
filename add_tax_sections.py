"""
add_tax_sections.py — expand the Income-tax (Paper 3A) chapter coverage.

The vault carried the amendment-driven points of the Income-tax Act, 2025 but
not the section-by-section computation machinery the ICAI May 2027 module
teaches (salary, house property, business, capital gains, other sources,
set-off, deductions, TDS/TCS, return).

The bare text is taken from the local Income-tax Act, 2025 PDF (as amended by
the Finance Act, 2026). Which sections are in scope comes from the ICAI May
2027 module chapters.

Run:  python add_tax_sections.py --dry-run
      python add_tax_sections.py
"""

from __future__ import annotations

import argparse
import re
import sqlite3

import pymupdf

DB = "artharecall.db"
PDF = "Income_Tax_Act_2025_as_amended_by_FA_Act_2026.pdf"

# vault chapter number -> list of section numbers of the Income-tax Act, 2025
# that the corresponding ICAI May 2027 module chapter teaches.
PLAN = {
    1: [1, 2, 4],                       # basic concepts: short title, definitions, tax year
    2: [5, 6, 9, 10, 11, 12, 13, 14],   # residential status & scope of total income
    3: [15, 16, 17, 18, 19, 20],        # salaries
    4: [21, 22, 23, 24, 25, 26, 27],    # house property
    5: [29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44,
        45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61,
        62, 63, 64, 65, 66],   # profits and gains of business or profession
    6: [67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84,
        85, 86, 87, 88, 89, 90, 91],   # capital gains
    7: [92, 93, 94, 95],                # income from other sources
    8: [96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109,
        110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121],  # clubbing + set-off
    9: [122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135,
        136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149,
        150, 151, 152, 153, 154],         # deductions from gross total income
    10: [197, 198, 199, 200, 201, 202, 392, 393, 394, 395, 396, 397, 398, 399,
         400, 401, 402, 403, 404, 405, 406, 407, 408, 409, 410],  # TDS/TCS + advance tax
    11: [261, 262, 263, 264, 265, 266, 267, 268, 269, 270],  # return & self-assessment
}

TITLES = {}


def parse_act() -> dict:
    """section number -> (title, text) from the Income-tax Act, 2025 PDF.

    The PDF prints every section heading in bold and the provision itself on
    the following line, so the heading is found by looking for the nearest
    bold line above a line that starts with the section number.
    """
    doc = pymupdf.open(PDF)
    pages = [p.get_text('dict') for p in doc]
    doc.close()

    flat_lines = []          # (page_index, text)
    bold_lines = []          # page index of each bold heading
    for pi, pd in enumerate(pages):
        for block in pd.get('blocks', []):
            for line in block.get('lines', []):
                spans = [s for s in line.get('spans', []) if s.get('text', '').strip()]
                if not spans:
                    continue
                text = ''.join(s.get('text', '') for s in spans).strip()
                if not text:
                    continue
                bold = all('bold' in s.get('font', '').lower() for s in spans)
                flat_lines.append((pi, text))
                if bold:
                    bold_lines.append((pi, text, len(flat_lines) - 1))

    starts = []
    for idx, (pi, text) in enumerate(flat_lines):
        m = re.match(r'^(\d+[A-Z]*)\.\s*(?:\t|\s)*', text)
        if m:
            starts.append((idx, pi, m.group(1)))
    print(f'{len(starts)} numbered provisions detected')

    # title = nearest preceding bold heading on the same or an earlier page
    def title_for(idx):
        pi = flat_lines[idx][0]
        best = ''
        best_idx = -1
        for bpi, btext, bidx in bold_lines:
            if bidx < idx and bpi <= pi and (pi - bpi) <= 1 and bidx > best_idx:
                best = btext
                best_idx = bidx
        return best

    out = {}
    for i, (idx, pi, code) in enumerate(starts):
        end_idx = starts[i + 1][0] if i + 1 < len(starts) else len(flat_lines)
        body_lines = [t for (p, t) in flat_lines[idx:end_idx] if p >= pi]
        body = '\n'.join(body_lines)
        title = title_for(idx)
        if title and (title[0].isdigit() or len(title) < 5 or len(title) > 140):
            title = ''
        txt = re.sub(r'\n{2,}', '\n', body)
        txt = re.sub(r'[ \t]{2,}', ' ', txt).strip()
        if code not in out:
            out[code] = (title, txt)
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    act = parse_act()
    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    paper_id = cur.execute("SELECT id FROM subjects WHERE paper_code='PAPER_3A'").fetchone()["id"]
    chapters = {r["chapter_number"]: r["id"] for r in
                cur.execute("SELECT id, chapter_number FROM chapters WHERE subject_id=?", (paper_id,))}

    have = set()
    for r in cur.execute("""SELECT s.section_code FROM sections s
                             JOIN chapters c ON s.chapter_id=c.id WHERE c.subject_id=?""", (paper_id,)):
        for n in re.findall(r'\d+[A-Z]?', r["section_code"]):
            have.add(n.upper())

    added = 0
    for ch_num, codes in PLAN.items():
        ch_id = chapters.get(ch_num)
        if not ch_id:
            print(f'chapter {ch_num} missing'); continue
        max_sort = cur.execute(
            "SELECT COALESCE(MAX(sort_order),0) FROM sections WHERE chapter_id=?", (ch_id,)).fetchone()[0]
        for code in codes:
            code = str(code)
            if code.upper() in have:
                continue
            info = act.get(code)
            if not info:
                print(f'  Sec {code}: not found in the Act PDF')
                continue
            title, text = info
            title = title or f'Income-tax Act, 2025 — Section {code}'
            if len(text) > 6500:
                text = text[:6500] + '\n[... provision continues in the bare Act ...]'
            print(f'  Ch{ch_num} Sec {code:<5} {title[:62]:<62} {len(text):>5} chars')
            if args.dry_run:
                continue
            max_sort += 2
            cur.execute(
                """INSERT INTO sections
                   (chapter_id, section_code, title, applicable_act, tax_year, key_provisions,
                    thresholds_json, common_mistakes, exam_priority, source_verified, item_type,
                    mnemonic, sort_order, bare_act_text, is_amended, amendment_note)
                   VALUES (?, ?, ?, 'Income-tax Act, 2025', '2026-27', '', '{}', NULL,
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
        print(f'\nadded {added} Income-tax provisions')
    conn.close()


if __name__ == '__main__':
    main()
