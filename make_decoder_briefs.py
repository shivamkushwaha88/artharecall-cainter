"""
make_decoder_briefs.py — dump vault sections into authoring briefs for the
decoder layer.

Each brief is a JSON file with the exact material an author needs to decode a
provision: the statutory anchor (bare_act_text), the analyst's key provisions,
the mnemonic and the exam trap — plus the syllabus scope note for the paper.

Run:  python make_decoder_briefs.py --paper PAPER_2 --chunk 12
       python make_decoder_briefs.py --paper ALL --chunk 12
"""

from __future__ import annotations

import argparse
import json
import pathlib
import sqlite3

ROOT = pathlib.Path(__file__).resolve().parent
DB = ROOT / "artharecall.db"
OUT_DIR = ROOT / "_decoder_briefs"

PAPER_SCOPE = {
    "PAPER_1": {
        "name": "Advanced Accounting",
        "syllabus": "Process of formulation of AS; Framework for Preparation and Presentation of Financial Statements; "
                    "Applicability of AS to various entities; AS 1 to AS 29 (except AS 6 and AS 8); Company Accounts — "
                    "Schedule III Division I, preparation of financial statements, buy-back of securities, reconstruction "
                    "of companies; Accounting for branches including foreign branches.",
        "focus": "Accounting Standards (AS) and company accounts. Decode the standard, not textbook theory.",
    },
    "PAPER_2": {
        "name": "Corporate and Other Laws",
        "syllabus": "Part I (70 marks) — The Companies Act, 2013 including important rules, notices and resolutions: "
                    "Preliminary; Incorporation and Matters Incidental thereto; Prospectus and Allotment of Securities; "
                    "Share Capital and Debentures; Acceptance of Deposits; Registration of Charges; Management and "
                    "Administration; Declaration and Payment of Dividend; Accounts of Companies; Audit and Auditors; "
                    "Companies Incorporated Outside India; The Limited Liability Partnership Act, 2008 including important "
                    "Rules. Part II (30 marks) — The General Clauses Act, 1897; Interpretation of Statutes; The Foreign "
                    "Exchange Management Act, 1999 (significant definitions; Current and Capital Account Transactions).",
        "focus": "Companies Act 2013, LLP Act 2008, General Clauses Act 1897, Interpretation of Statutes, FEMA 1999. "
                 "Decode the statutory position; keep to the bare Act and the ICAI module scope.",
    },
    "PAPER_3A": {
        "name": "Taxation — Income-tax Law (Income-tax Act, 2025)",
        "syllabus": "Basic concepts; Residential status and scope of total income; the five heads of income; clubbing of "
                    "income, set-off and carry forward; deductions from gross total income; advance tax, TDS and TCS; "
                    "filing of return and self-assessment; computation under the alternative tax regimes.",
        "focus": "Income-tax Act, 2025 as amended by the Finance Act, 2026, read with the Income-tax Rules, 2026.",
    },
    "PAPER_3B": {
        "name": "Taxation — Goods and Services Tax (CGST & IGST)",
        "syllabus": "Constitutional framework; levy and collection of CGST/IGST, concept of supply, charge of tax including "
                    "reverse charge, exemptions, composition levy; classification, place of supply, time of supply, value of "
                    "supply, input tax credit; computation of GST liability; registration; tax invoice, credit and debit "
                    "notes, e-way bill; accounts and records; returns; payment of tax.",
        "focus": "CGST Act 2017, IGST Act 2017 and the GST Rules, including the Finance Act 2026 changes.",
    },
    "PAPER_4": {
        "name": "Cost and Management Accounting",
        "syllabus": "Overview of cost and management accounting; elements of cost and cost sheets; material cost, "
                    "employee cost, direct expenses, overheads, activity based costing, integration of cost and financial "
                    "data; methods of costing (unit, job, batch, process, joint products and by-products, service); "
                    "standard costing, marginal costing and CVP, budgets and budgetary control.",
        "focus": "Cost and management accounting technique and method. Decode the method, the formula and the working.",
    },
    "PAPER_5": {
        "name": "Auditing and Ethics",
        "syllabus": "Nature, objective and scope of audit; audit strategy, planning and programme; risk assessment and "
                    "internal control; audit evidence and sampling; audit of items of financial statements; audit "
                    "documentation; completion and review; audit report and opinions; special features of audit of different "
                    "entities; audit of banks; ethics and terms of audit engagements.",
        "focus": "Standards on Auditing (SA 200-720), SQC 1, the Code of Ethics, CARO and the Companies Act audit "
                 "provisions. Decode the standard's requirement.",
    },
    "PAPER_6A": {
        "name": "Financial Management",
        "syllabus": "Financial management function and financial analysis through ratios; sources of finance and cost of "
                    "capital; capital structure decisions and leverages; capital investment decisions (payback, ARR, NPV, "
                    "IRR, MIRR, PI); dividend decisions; management of working capital.",
        "focus": "Financial management technique and formula. Decode the concept, show the computation.",
    },
    "PAPER_6B": {
        "name": "Strategic Management",
        "syllabus": "Introduction to strategic management; external analysis (PESTLE, value chain, PLC, Porter's five "
                    "forces); internal analysis (stakeholders, strategic drivers, resources and capabilities, SWOT, generic "
                    "strategies); strategic choices (Ansoff, ADL, BCG, GE and the integration/turnaround/divesture set); "
                    "strategy implementation, change and evaluation.",
        "focus": "Strategic management frameworks and their application. Decode the framework and how to use it.",
    },
}

FIELDS = [
    "id", "section_code", "title", "applicable_act", "tax_year", "legacy_1961_ref",
    "key_provisions", "thresholds_json", "common_mistakes", "exam_priority",
    "source_verified", "item_type", "mnemonic", "bare_act_text", "is_amended", "amendment_note",
]


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--paper", default="ALL")
    ap.add_argument("--chunk", type=int, default=12)
    ap.add_argument("--only-missing", action="store_true",
                    help="only sections that do not have a decoder yet")
    ap.add_argument("--prefix", default=None,
                    help="file-name prefix for the briefs (default: the paper code)")
    ap.add_argument("--start-index", type=int, default=1,
                    help="index of the first brief file (use to avoid clashing with existing briefs)")
    ap.add_argument("--ids", default=None,
                    help="comma separated section ids to brief (overrides the paper filter)")
    args = ap.parse_args()

    conn = sqlite3.connect(DB, timeout=30)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    sql = """
    SELECT s.id, s.section_code, s.title, s.applicable_act, s.tax_year, s.legacy_1961_ref,
           s.key_provisions, s.thresholds_json, s.common_mistakes, s.exam_priority,
           s.source_verified, s.item_type, s.mnemonic, s.bare_act_text, s.is_amended,
           s.amendment_note, ch.chapter_number, ch.title AS chapter_title,
           sub.paper_code, sub.name AS subject_name
    FROM sections s
    JOIN chapters ch ON s.chapter_id = ch.id
    JOIN subjects sub ON ch.subject_id = sub.id
    """
    if args.only_missing:
        sql += " WHERE (s.decoder_text IS NULL OR s.decoder_text = '') "
    if args.ids:
        ids = ",".join(a.strip() for a in args.ids.split(",") if a.strip())
        sql += f" AND s.id IN ({ids})"
    elif args.paper != "ALL":
        sql += f" AND sub.paper_code = '{args.paper}'"
    sql += " ORDER BY sub.id, ch.chapter_number, s.sort_order, s.id"

    rows = cur.execute(sql).fetchall()
    conn.close()

    if not rows:
        print("nothing to brief")
        return

    OUT_DIR.mkdir(exist_ok=True)
    prefix = args.prefix or (rows[0]["paper_code"] if args.paper == "ALL" else args.paper)
    written = []
    for start in range(0, len(rows), args.chunk):
        part = rows[start:start + args.chunk]
        paper = part[0]["paper_code"]
        scope = PAPER_SCOPE.get(paper, {})
        idx = args.start_index + start // args.chunk
        brief = {
            "brief_id": f"{prefix}_{idx:03d}",
            "paper_code": paper,
            "paper_name": part[0]["subject_name"],
            "syllabus_scope": scope.get("syllabus", ""),
            "authoring_focus": scope.get("focus", ""),
            "style_guide": "Read STYLE_GUIDE.md in this folder before writing. Follow it exactly.",
            "output_path": f"_decoder_out/{prefix}_{idx:03d}.json",
            "sections": [],
        }
        for r in part:
            item = {k: r[k] for k in FIELDS}
            item["chapter_number"] = r["chapter_number"]
            item["chapter_title"] = r["chapter_title"]
            # a provision that has no analyst summary yet must be given one
            item["needs_key_provisions"] = not (item.get("key_provisions") or "").strip()
            # keep the statutory anchor readable: 6000 chars is plenty for a
            # provision, and it keeps the brief inside a worker's context.
            bat = item.get("bare_act_text") or ""
            if len(bat) > 6000:
                item["bare_act_text"] = bat[:6000] + "\n[... statutory anchor truncated for length ...]"
            brief["sections"].append(item)

        path = OUT_DIR / f"{prefix}_{idx:03d}.json"
        path.write_text(json.dumps(brief, indent=1, ensure_ascii=False), encoding="utf-8")
        written.append((path.name, len(brief["sections"])))

    print(f"{len(rows)} sections -> {len(written)} briefs (chunk={args.chunk})")
    for name, n in written:
        print(f"  {name:<28} {n} sections")


if __name__ == "__main__":
    main()
