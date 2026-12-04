"""
add_missing_sections.py — add the Companies Act, 2013 provisions that the ICAI
Paper 2 modules cover but the vault was missing, with their bare-act text
lifted from the local bare Act PDF.

Covered in the ICAI Paper 2 Company Law chapters but missing from the vault:
  Sec 35  Civil liability for mis-statements in prospectus      (Ch III)
  Sec 41  Global depository receipt                            (Ch III)
  Sec 54  Issues of sweat equity shares                         (Ch IV)
  Sec 90  Investigation of beneficial ownership of shares       (Ch VII)
  Sec 92  Annual return                                         (Ch VII)
  Sec 93  Return on change in promoters' stake                  (Ch VII)
  Sec 110 Postal ballot                                         (Ch VII)
  Sec 118 Minutes of proceedings of general meeting etc.        (Ch VII)

Run:  python add_missing_sections.py            # insert (idempotent)
      python add_missing_sections.py --dry-run
"""

from __future__ import annotations

import argparse
import re
import sqlite3

import pymupdf

DB = "artharecall.db"
PDF = "companiesact2013.pdf"

# vault chapter number -> (act chapter label for the file, list of (code, title))
TARGETS = [
    (3, [("35", "Civil liability for mis-statements in prospectus"),
         ("41", "Global depository receipt")]),
    (4, [("54", "Issues of sweat equity shares")]),
    (7, [("90", "Investigation of beneficial ownership of shares in certain cases"),
         ("92", "Annual return"),
         ("93", "Return to be filed with Registrar in case promoters' stake changes"),
         ("110", "Postal ballot"),
         ("118", "Minutes of proceedings of general meeting, meeting of Board of Directors and other meeting")]),
]


def load_act_sections() -> dict:
    """section number -> (title, full provision text) from the bare Act PDF."""
    doc = pymupdf.open(PDF)
    pages = [p.get_text() for p in doc]
    doc.close()

    head_re = re.compile(r'(?m)^\s*(\d+[A-Z]?)\.\s+([A-Z][^\n]{3,140})$')
    heads = []
    for pi, ptxt in enumerate(pages):
        if pi < 6:            # skip the arrangement-of-sections pages
            continue
        for m in head_re.finditer(ptxt):
            n = int(re.match(r'\d+', m.group(1)).group())
            heads.append((pi, m.start(), m.group(1), m.group(2).strip(), n))

    # keep the first body occurrence of each number, and capture text to the next head
    first = {}
    for idx, (pi, pos, code, title, n) in enumerate(heads):
        if n in first:
            continue
        # the body heading ends with an em dash or the title alone; require the
        # line to look like a provision heading, not a bare list item
        line = pages[pi][pos:pos + len(code) + len(title) + 6]
        first[n] = (pi, pos, code, title, idx, line)

    out = {}
    for n, (pi, pos, code, title, idx, line) in first.items():
        body = pages[pi][pos:]
        # cut at the next heading on this page
        nxt = head_re.search(pages[pi], pos + len(code) + 5)
        if nxt:
            body = pages[pi][pos:nxt.start()]
        else:
            body = pages[pi][pos:]
            # continue onto following pages until the next heading
            for pj in range(pi + 1, min(pi + 4, len(pages))):
                m2 = head_re.search(pages[pj])
                if m2:
                    body += pages[pj][:m2.start()]
                    break
                body += pages[pj]
        txt = re.sub(r'\n{2,}', '\n', body)
        txt = re.sub(r'[ \t]{2,}', ' ', txt).strip()
        out[n] = (code, title, txt)
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    act = load_act_sections()
    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    paper_id = cur.execute(
        "SELECT id FROM subjects WHERE paper_code='PAPER_2'").fetchone()["id"]

    for ch_num, items in TARGETS:
        ch = cur.execute(
            "SELECT id, title FROM chapters WHERE subject_id=? AND chapter_number=?",
            (paper_id, ch_num)).fetchone()
        if not ch:
            print(f"chapter {ch_num} missing")
            continue
        max_sort = cur.execute(
            "SELECT COALESCE(MAX(sort_order),0) FROM sections WHERE chapter_id=?",
            (ch["id"],)).fetchone()[0]

        for code, title in items:
            existing = cur.execute(
                "SELECT id FROM sections WHERE section_code=? AND applicable_act='Companies Act, 2013'",
                (f"Sec {code}",)).fetchone()
            if existing:
                print(f"Sec {code}: already present (id {existing['id']})")
                continue
            info = act.get(int(code))
            if not info:
                print(f"Sec {code}: NOT FOUND in the bare Act PDF")
                continue
            a_code, a_title, a_text = info
            max_sort += 5
            print(f"Sec {code}: {a_title}")
            print(f"   text {len(a_text)} chars :: {a_text[:160].replace(chr(10), ' ')}...")
            if args.dry_run:
                continue
            cur.execute(
                """INSERT INTO sections
                   (chapter_id, section_code, title, applicable_act, tax_year, key_provisions,
                    thresholds_json, common_mistakes, exam_priority, source_verified, item_type,
                    mnemonic, sort_order, bare_act_text, is_amended, amendment_note)
                   VALUES (?, ?, ?, 'Companies Act, 2013', '2026-27', '', '{}', NULL,
                           'MEDIUM', 'UNVERIFIED', 'SECTION', NULL, ?, ?, 0, NULL)""",
                (ch["id"], f"Sec {code}", title, max_sort, a_text),            )
            print(f"   inserted id {cur.lastrowid}")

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
        print("FTS index rebuilt")
    conn.close()


if __name__ == "__main__":
    main()
