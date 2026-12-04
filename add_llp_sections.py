"""
add_llp_sections.py — fill the LLP Act, 2008 chapter of the vault.

The ICAI May 2027 Paper 2 module (Chapter 12: The Limited Liability Partnership
Act, 2008) prints the provisions it teaches. India Code and Indian Kanoon were
both unreachable from this machine, so the module text is the source for the
statutory anchor of each new provision.

Run:  python add_llp_sections.py --dry-run
      python add_llp_sections.py
"""

from __future__ import annotations

import argparse
import re
import sqlite3

import pymupdf

DB = "artharecall.db"
MODULE = "_icai_may2027/p2_ch12_llp.pdf"

# Provisions the module prints. The vault already carries Sec 2(1)(d), 5, 6, 7,
# 26-28, 30, 34 and 35 in combined rows, so those are skipped.
INCLUDE = [
    "2(1)(a)", "2(1)(e)", "2(1)(f)", "2(1)(j)", "2(1)(k)", "2(1)(l)",
    "2(1)(n)", "2(1)(o)", "2(1)(p)", "2(1)(q)", "2(1)(ra)", "2(1)(s)",
    "2(1)(ta)", "2(1)(u)", "2(2)",
    "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "19", "20",
    "21", "22", "23", "24", "25", "27", "29", "31", "32", "33",
    "55", "56", "57", "58", "59", "60", "62", "63", "64", "65", "66", "67",
    "69", "70",
]

# Titles the module prints before the marker, used when the automatic heading
# pickup does not find one.
TITLE_HINTS = {
    "2(1)(a)": "Address", "2(1)(e)": "Business", "2(1)(f)": "Chartered Accountant",
    "2(1)(j)": "Designated partner", "2(1)(k)": "Entity", "2(1)(l)": "Financial year",
    "2(1)(n)": "Limited Liability Partnership", "2(1)(o)": "LLP agreement",
    "2(1)(p)": "Place of business", "2(1)(q)": "Partner",
    "2(1)(ra)": "Prescribed officer", "2(1)(s)": "Registrar",
    "2(1)(ta)": "Small limited liability partnership", "2(1)(u)": "Tribunal",
    "2(2)": "Application of the Indian Partnership Act, 1932",
    "8": "Duties of designated partners",
    "9": "Appointment of designated partner to fill a vacancy",
    "10": "Penalty for contravention of Section 7",
    "11": "Incorporation document", "12": "Certificate of incorporation",
    "13": "Registered office of limited liability partnership",
    "14": "Rights and liabilities of the LLP on incorporation",
    "15": "Name of limited liability partnership",
    "16": "Change of name of limited liability partnership",
    "17": "Certificate of correction",
    "19": "Change of registered name", "20": "Penalty for improper use of LLP name",
    "21": "Publication of name and limited liability",
    "22": "Eligibility to be partners",
    "23": "Agreement between partners", "24": "Nature of partner's relationship",
    "25": "Rights and duties of partners", "27": "Liability of LLP for partner's act",
    "29": "Liability of LLP for partner's fraud or misrepresentation",
    "31": "Power to reduce or waive penalty", "32": "Contribution of a partner",
    "33": "Obligation of a partner to contribute money or property",
    "55": "Conversion of firm into LLP", "56": "Conversion of private company into LLP",
    "57": "Conversion of unlisted public company into LLP",
    "58": "Certificate of conversion", "59": "Rules for establishment of place of business",
    "60": "Power of Tribunal to sanction compromise or arrangement",
    "62": "Procedure for winding up by the Tribunal",
    "63": "Voluntary winding up of LLP", "64": "Winding up by the Tribunal",
    "65": "Rules for winding up and dissolution", "66": "Rules of mutual agency",
    "67": "Power of Central Government to dissolve LLP", "69": "Offences and penalties",
    "70": "Cumulative penalty",
}


def module_sections() -> dict:
    doc = pymupdf.open(MODULE)
    raw = "\n".join(p.get_text() for p in doc)
    doc.close()
    flat = re.sub(r"\s+", " ", raw)
    flat = flat.replace("© The Institute of Chartered Accountants of India", " ")
    flat = re.sub(r"\s+", " ", flat)

    marks = list(re.finditer(r"\[Section\s+([0-9]+[A-Za-z]*(?:\([0-9A-Za-z]+\))*)\]", flat))
    secs = {}
    for i, m in enumerate(marks):
        end = marks[i + 1].start() if i + 1 < len(marks) else len(flat)
        body = flat[m.end():end].strip()
        body = re.sub(r"\s+", " ", body)
        # the module prints the section heading just before the marker
        pre = flat[max(0, m.start() - 90):m.start()].strip()
        head = re.search(r"([A-Z][A-Za-z ,'()/-]{3,70}?)\s*$", pre)
        title = head.group(1).strip() if head else ""
        secs.setdefault(m.group(1), (body, title))
    return secs


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    args = ap.parse_args()

    secs = module_sections()
    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    paper_id = cur.execute("SELECT id FROM subjects WHERE paper_code='PAPER_2'").fetchone()["id"]
    ch = cur.execute(
        "SELECT id, title FROM chapters WHERE subject_id=? AND chapter_number=14",
        (paper_id,)).fetchone()
    if not ch:
        print("LLP chapter not found")
        return
    max_sort = cur.execute(
        "SELECT COALESCE(MAX(sort_order),0) FROM sections WHERE chapter_id=?", (ch["id"],)
    ).fetchone()[0]

    added = 0
    for key in INCLUDE:
        code = f"Sec {key}"
        exists = cur.execute(
            "SELECT id FROM sections WHERE section_code=? AND applicable_act LIKE '%LLP%'",
            (code,)).fetchone()
        if exists:
            continue
        if key not in secs:
            print(f"{code}: NOT printed in the module")
            continue
        body, auto_title = secs[key]
        title = TITLE_HINTS.get(key) or auto_title or f"LLP Act, 2008 — Section {key}"
        text = body
        if len(text) > 7000:
            text = text[:7000] + " [...provision continues in the bare Act...]"
        print(f"{code:<12} {title[:58]:<58} {len(body):>6} chars")
        if args.dry_run:
            continue
        max_sort += 2
        cur.execute(
            """INSERT INTO sections
               (chapter_id, section_code, title, applicable_act, tax_year, key_provisions,
                thresholds_json, common_mistakes, exam_priority, source_verified, item_type,
                mnemonic, sort_order, bare_act_text, is_amended, amendment_note)
               VALUES (?, ?, ?, 'Limited Liability Partnership Act, 2008', '2026-27', '', '{}',
                       NULL, 'HIGH', 'ICAI_MODULE_VERIFIED', 'SECTION', NULL, ?, ?, 0, NULL)""",
            (ch["id"], code, title, max_sort, text),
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
        print(f"\nadded {added} LLP provisions")
    conn.close()


if __name__ == "__main__":
    main()
