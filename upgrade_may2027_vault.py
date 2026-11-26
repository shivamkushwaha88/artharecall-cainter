"""
upgrade_may2027_vault.py — Complete May 2027 ICAI Syllabus Expansion & Standardization
Aligns artharecall.db across ALL 6 CA Intermediate Papers (8 Subject Modules) for May 2027:
  - Paper 1: Advanced Accounting (AS 1-29 + Schedule III + Buy-back + Reconstruction + Branch)
  - Paper 2: Corporate & Other Laws (already 218 sections; verifies May 2027 amendments)
  - Paper 3A: Income-tax Act, 2025 (as amended by Finance Act, 2026) with 1961 bridge
  - Paper 3B: CGST/IGST Act (with Finance Act, 2026 Sec 15(3)(b), 34, 54 & Notif 15/18-2025)
  - Paper 4: Cost & Management Accounting (all 15 ICAI Study Material chapters)
  - Paper 5: Auditing and Ethics (all 11 ICAI Study Material chapters, SAs, CARO 2020, Bank, Entities)
  - Paper 6A: Financial Management (all 9 ICAI Study Material chapters)
  - Paper 6B: Strategic Management (all 5 ICAI Study Material chapters)
"""

import json
import sqlite3
from init_db import get_db, migrate_database


def upsert_chapter(cur, subject_id: int, ch_num: int, title: str) -> int:
    row = cur.execute(
        "SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?",
        (subject_id, ch_num),
    ).fetchone()
    if row:
        cur.execute("UPDATE chapters SET title = ? WHERE id = ?", (title, row[0]))
        return row[0]
    cur.execute(
        "INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)",
        (subject_id, ch_num, title),
    )
    return cur.lastrowid


def upsert_section(cur, chapter_id: int, item: dict) -> int:
    th_json = json.dumps(item.get("thresholds", {}), ensure_ascii=False)
    cur.execute(
        """
        INSERT INTO sections (
            chapter_id, section_code, title, applicable_act, tax_year,
            legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
            exam_priority, source_verified, item_type, mnemonic, sort_order,
            bare_act_text, is_amended, amendment_note, created_at, updated_at
        ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'ICAI_MODULE_VERIFIED', ?, ?, ?, ?, ?, ?, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
        ON CONFLICT(applicable_act, section_code) DO UPDATE SET
            chapter_id = excluded.chapter_id,
            title = excluded.title,
            tax_year = excluded.tax_year,
            legacy_1961_ref = excluded.legacy_1961_ref,
            key_provisions = excluded.key_provisions,
            thresholds_json = excluded.thresholds_json,
            common_mistakes = excluded.common_mistakes,
            exam_priority = excluded.exam_priority,
            source_verified = excluded.source_verified,
            item_type = excluded.item_type,
            mnemonic = excluded.mnemonic,
            sort_order = excluded.sort_order,
            bare_act_text = COALESCE(NULLIF(excluded.bare_act_text, ''), sections.bare_act_text),
            is_amended = excluded.is_amended,
            amendment_note = excluded.amendment_note,
            updated_at = CURRENT_TIMESTAMP
        """,
        (
            chapter_id,
            item["section_code"],
            item["title"],
            item["applicable_act"],
            item.get("tax_year", "May 2027"),
            item.get("legacy_1961_ref", ""),
            item["key_provisions"],
            th_json,
            item.get("common_mistakes", ""),
            item.get("exam_priority", "HIGH"),
            item.get("item_type", "SECTION"),
            item.get("mnemonic", ""),
            item.get("sort_order", 50),
            item.get("bare_act_text", item["key_provisions"]),
            1 if item.get("is_amended") else 0,
            item.get("amendment_note", ""),
        ),
    )
    sec_id = cur.execute(
        "SELECT id FROM sections WHERE applicable_act = ? AND section_code = ?",
        (item["applicable_act"], item["section_code"]),
    ).fetchone()[0]

    # Ensure exactly one active recall card exists if scenario_question provided
    existing_card = cur.execute(
        "SELECT id FROM active_recall_cards WHERE section_id = ?", (sec_id,)
    ).fetchone()
    if item.get("scenario_question"):
        if existing_card:
            cur.execute(
                """
                UPDATE active_recall_cards
                SET scenario_question = ?, model_answer = ?, required_keywords = ?
                WHERE id = ?
                """,
                (
                    item["scenario_question"],
                    item["model_answer"],
                    item["required_keywords"],
                    existing_card[0],
                ),
            )
        else:
            cur.execute(
                """
                INSERT INTO active_recall_cards (
                    section_id, scenario_question, model_answer, required_keywords,
                    current_bucket, next_review_date, last_score, total_reviews
                ) VALUES (?, ?, ?, ?, 1, DATE('now'), 0, 0)
                """,
                (
                    sec_id,
                    item["scenario_question"],
                    item["model_answer"],
                    item["required_keywords"],
                ),
            )
    return sec_id


def run_upgrade():
    conn = get_db()
    cur = conn.cursor()

    subj_ids = {
        r["paper_code"]: r["id"]
        for r in cur.execute("SELECT id, paper_code FROM subjects").fetchall()
    }

    # -------------------------------------------------------------------------
    # 1. FIX & STANDARDIZE PAPER 3A (INCOME-TAX ACT, 2025 — MAY 2027 EDITION)
    # -------------------------------------------------------------------------
    p3a_id = subj_ids["PAPER_3A"]
    p3a_ch = {
        1: upsert_chapter(cur, p3a_id, 1, "Chapter 1: Basic Concepts & Tax Rates (Sec 202 Default Regime)"),
        2: upsert_chapter(cur, p3a_id, 2, "Chapter 2: Residential Status & Scope of Total Income (Sec 5 & 6)"),
        3: upsert_chapter(cur, p3a_id, 3, "Chapter 3: Salaries & Allowances / Perquisites (Sec 15 to 19)"),
        4: upsert_chapter(cur, p3a_id, 4, "Chapter 4: Income from House Property (Sec 20 to 25)"),
        5: upsert_chapter(cur, p3a_id, 5, "Chapter 5: Profits & Gains of Business or Profession (Sec 26 to 66)"),
        6: upsert_chapter(cur, p3a_id, 6, "Chapter 6: Capital Gains & Exemptions (Sec 67 to 91 & 196-198)"),
        7: upsert_chapter(cur, p3a_id, 7, "Chapter 7: Income from Other Sources (Sec 92 to 95)"),
        8: upsert_chapter(cur, p3a_id, 8, "Chapter 8: Clubbing & Set-Off / Carry Forward of Losses (Sec 96 to 121)"),
        9: upsert_chapter(cur, p3a_id, 9, "Chapter 9: Deductions from Gross Total Income (Chapter VIII: Sec 122-154)"),
        10: upsert_chapter(cur, p3a_id, 10, "Chapter 10: Advance Tax, TDS & TCS (Sec 392-394 & 403-424)"),
        11: upsert_chapter(cur, p3a_id, 11, "Chapter 11: Return of Income, PAN & Self-Assessment (Sec 263)"),
        12: upsert_chapter(cur, p3a_id, 12, "Chapter 12: TDS / TCS Master Thresholds & Rates (Sec 393 & 394)"),
    }

    # Remap outdated/misplaced PAPER_3A rows cleanly into enacted IT Act 2025 codes
    remap_3a = [
        (111, "Sec 202", "Sec 115BAC", p3a_ch[1]),
        (210, "Sec 156", "Sec 87A", p3a_ch[1]),
        (112, "Sec 6", "Sec 6", p3a_ch[2]),
        (212, "Sec 19(1) Sl. 2", "Sec 16(ia)", p3a_ch[3]),
        (117, "Sec 17(1)(c) & Rule 3C", "Sec 17(2)(iii)", p3a_ch[3]),
        (118, "Sec 17(1) Medical & Rule 3D", "Sec 17(2) Proviso (iv)", p3a_ch[3]),
        (67, "Sec 19 & Sch III (HRA)", "Sec 10(13A)", p3a_ch[3]),
        (68, "Sec 19(1) Sl. 5-6 (Gratuity)", "Sec 10(10)", p3a_ch[3]),
        (213, "Sec 20 & 21", "Sec 22 & 23", p3a_ch[4]),
        (113, "Sec 22", "Sec 24", p3a_ch[4]),
        (214, "Sec 33 & 36", "Sec 32 & 40A(3)", p3a_ch[5]),
        (7, "Sec 37(2)(g)", "Sec 43B(h)", p3a_ch[5]),
        (8, "Sec 53", "Sec 43CA", p3a_ch[5]),
        (6, "Sec 58", "Sec 44AD / 44ADA / 44AE", p3a_ch[5]),
        (215, "Sec 78, 196 & 198", "Sec 50C, 111A, 112A", p3a_ch[6]),
        (5, "Sec 82", "Sec 54", p3a_ch[6]),
        (1, "Sec 85", "Sec 54EC", p3a_ch[6]),
        (246, "Sec 82 & 86 Cap", "Sec 54 & 54F Cap", p3a_ch[6]),
        (216, "Sec 92(2)(m)", "Sec 56(2)(x)", p3a_ch[7]),
        (247, "Sec 194 & 393(3) Sl. 2", "Sec 115BBJ & 194BA", p3a_ch[7]),
        (217, "Sec 99, 108 & 109", "Sec 64(1A), 70 & 71", p3a_ch[8]),
        (120, "Sec 124(3A) & Sch II", "Sec 80CCD(3A) & 10(12AA)", p3a_ch[9]),
        (10, "Sec 393(1) Sl. 6(i)", "Sec 194C", p3a_ch[10]),
        (69, "Sec 393(1) Sl. 6(iii)", "Sec 194J", p3a_ch[10]),
        (70, "Sec 393(1) Sl. 2", "Sec 194I & 194IB", p3a_ch[10]),
        (71, "Sec 393(1) Sl. 8(ii)", "Sec 194Q", p3a_ch[10]),
        (115, "Sec 393(1) Sl. 3(i)", "Sec 194IA", p3a_ch[10]),
        (218, "Sec 263", "Sec 139(1), (4), (5), (8A)", p3a_ch[11]),
        (121, "Circular 9/2025 (Sec 262)", "Sec 139AA, 206AA & 206CC", p3a_ch[11]),
        (219, "Sec 393 & 394 Master", "Sec 194A, 194H, 194N, 206C", p3a_ch[12]),
    ]
    # Clean legacy duplicate codes if any before updating
    for sec_id, new_code, leg_ref, new_ch_id in remap_3a:
        row = cur.execute("SELECT id, applicable_act FROM sections WHERE id = ?", (sec_id,)).fetchone()
        if not row:
            continue
        conflict = cur.execute(
            "SELECT id FROM sections WHERE applicable_act = ? AND section_code = ? AND id != ?",
            (row["applicable_act"], new_code, sec_id),
        ).fetchone()
        if not conflict:
            cur.execute(
                """
                UPDATE sections
                SET section_code = ?, legacy_1961_ref = ?, chapter_id = ?,
                    applicable_act = 'Income-tax Act, 2025', tax_year = 'Tax Year 2026-27 (May 2027)'
                WHERE id = ?
                """,
                (new_code, leg_ref, new_ch_id, sec_id),
            )

    # Also fix sections 192, 80C, 80CCD(1B), 80JJAA, 80G, 115BBH, 206AB, 125
    legacy_to_2025 = [
        ("Sec 192", "Sec 392", "Sec 192", p3a_ch[10]),
        ("Sec 80C", "Sec 123", "Sec 80C", p3a_ch[9]),
        ("Sec 80CCD(1B)", "Sec 124", "Sec 80CCD", p3a_ch[9]),
        ("Sec 80JJAA", "Sec 146", "Sec 80JJAA", p3a_ch[9]),
        ("Sec 80G", "Sec 133", "Sec 80G", p3a_ch[9]),
        ("Sec 125", "Sec 125", "Sec 80CCH", p3a_ch[9]),
        ("Sec 115BBH & 194S", "Sec 194 & 393(1) Sl. 8(vi)", "Sec 115BBH & 194S", p3a_ch[6]),
        ("Sec 206AB & 206CCA", "Sec 398", "Sec 206AB & 206CCA", p3a_ch[10]),
    ]
    for old_c, new_c, leg_c, ch_target in legacy_to_2025:
        r = cur.execute(
            "SELECT id FROM sections WHERE section_code = ? AND chapter_id IN (SELECT id FROM chapters WHERE subject_id = ?)",
            (old_c, p3a_id),
        ).fetchone()
        if r:
            conf = cur.execute(
                "SELECT id FROM sections WHERE applicable_act = 'Income-tax Act, 2025' AND section_code = ? AND id != ?",
                (new_c, r["id"]),
            ).fetchone()
            if not conf:
                cur.execute(
                    """
                    UPDATE sections
                    SET section_code = ?, legacy_1961_ref = ?, chapter_id = ?,
                        applicable_act = 'Income-tax Act, 2025', tax_year = 'Tax Year 2026-27 (May 2027)'
                    WHERE id = ?
                    """,
                    (new_c, leg_c, ch_target, r["id"]),
                )

    p3a_sections = [
        {
            "chapter": 1,
            "section_code": "Sec 202",
            "legacy_1961_ref": "Sec 115BAC",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Default New Tax Regime Slabs & Rates (Tax Year 2026-27)",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Income-tax Act, 2025 (effective 1-4-2026) makes Section 202(1) the default regime for May 2027 with 0-4L Nil up to >24L 30%.",
            "sort_order": 1,
            "key_provisions": "Section 202(1) is the DEFAULT tax regime for Individuals, HUFs, AOPs (non-co-op), BOIs, and AJPs for Tax Year 2026-27 (May 2027). Slabs: Up to Rs. 4,00,000: Nil | Rs. 4L–8L: 5% | Rs. 8L–12L: 10% | Rs. 12L–16L: 15% | Rs. 16L–20L: 20% | Rs. 20L–24L: 25% | Above Rs. 24L: 30%. Opt-out under Sec 202(4) requires filing option before Sec 263(1) due date (allowed once & switch back once if having business income). Most Chapter VIII deductions (except Sec 124(1)/(2) employer NPS/UPS, Sec 125(2) Agniveer, Sec 146 80JJAA) and Sec 22(1)(b) self-occupied HP interest are disallowed under Sec 202(1).",
            "bare_act_text": "Sec 202(1): Income-tax payable by an individual, HUF, AOP, BOI or AJP for a tax year shall be computed at slab rates: Upto Rs. 4,00,000 Nil; Rs. 4,00,001 to 8,00,000 5%; Rs. 8,00,001 to 12,00,000 10%; Rs. 12,00,001 to 16,00,000 15%; Rs. 16,00,001 to 20,00,000 20%; Rs. 20,00,001 to 24,00,000 25%; Above Rs. 24,00,000 30%.",
            "thresholds": {"Basic Exemption": "Rs. 4,00,000", "4L-8L": "5%", "8L-12L": "10%", "12L-16L": "15%", "16L-20L": "20%", "20L-24L": "25%", "Above 24L": "30%"},
            "common_mistakes": "Using 115BAC instead of Sec 202, or applying the old 3L-7L-10L-12L-15L slabs instead of the 4L-step slabs up to 24L.",
            "mnemonic": "4-8-12-16-20-24 (Steps of 4 Lakh, +5% every step up to 30%)",
            "scenario_question": "Mr. Aarav, a resident individual aged 34, has total income of Rs. 18,50,000 under the default tax regime for Tax Year 2026-27 (May 2027). Cite the relevant section of the Income-tax Act, 2025 and compute his basic tax before cess.",
            "model_answer": "Under Section 202(1) of the Income-tax Act, 2025 (legacy Sec 115BAC): 0-4L Nil; 4L-8L @5% = 20,000; 8L-12L @10% = 40,000; 12L-16L @15% = 60,000; 16L-18.5L (2.5L) @20% = 50,000. Total basic tax = Rs. 1,70,000 (plus 4% Health & Education Cess).",
            "required_keywords": "202, 4,00,000, 1,70,000, default regime",
        },
        {
            "chapter": 1,
            "section_code": "Sec 156",
            "legacy_1961_ref": "Sec 87A",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Rebate of Income-tax for Resident Individuals (Rs. 12 Lakh Limit & Marginal Relief)",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Under Sec 156(2) for May 2027, resident individuals under Sec 202(1) get 100% rebate up to Rs. 60,000 if normal taxable income <= Rs. 12,00,000, with marginal relief above Rs. 12,00,000.",
            "sort_order": 2,
            "key_provisions": "Section 156(2): Where a resident individual's total income is chargeable under Section 202(1) and does not exceed Rs. 12,00,000, rebate = 100% of tax payable or Rs. 60,000, whichever is less. If total income exceeds Rs. 12,00,000, Marginal Relief applies so tax payable does not exceed (Total Income - Rs. 12,00,000). Under Sec 156(1) (old regime): income <= Rs. 5,00,000 gets rebate up to Rs. 12,500. Note: Sec 198(7) (legacy 112A) bars Sec 156 rebate against equity LTCG tax.",
            "bare_act_text": "Sec 156(2): Resident individual under Sec 202(1): (a) income <= Rs. 12,00,000: rebate = 100% of tax or Rs. 60,000 whichever is less; (b) marginal relief where tax exceeds income above Rs. 12,00,000.",
            "thresholds": {"Default Regime Cap": "Rs. 12,00,000", "Max Rebate (Sec 202)": "Rs. 60,000", "Old Regime Cap": "Rs. 5,00,000", "Max Rebate (Old)": "Rs. 12,500"},
            "common_mistakes": "Forgetting Marginal Relief just above Rs. 12,00,000 (e.g., at Rs. 12,10,000, normal slab tax is Rs. 61,500, but excess over 12L is only Rs. 10,000 -> Marginal Relief = Rs. 51,500, tax payable = Rs. 10,000 + 4% cess) or claiming rebate on Sec 198 equity LTCG.",
            "mnemonic": "156 = 12L Free, 60K Rebate, Marginal Relief protects every Rupee!",
            "scenario_question": "Ms. Meera (resident, aged 30) has salary income after standard deduction of Rs. 12,15,000 under Section 202(1) for Tax Year 2026-27. Compute her tax payable before cess under Section 156.",
            "model_answer": "Under Section 202(1), slab tax on Rs. 12,15,000 = 0 (4L) + 20,000 (4-8L) + 40,000 (8-12L) + 2,250 (15% on 15,000) = Rs. 62,250. Since income exceeds Rs. 12,00,000 by Rs. 15,000, under Section 156(2)(b) marginal relief = 62,250 - 15,000 = Rs. 47,250. Net tax before cess = Rs. 15,000.",
            "required_keywords": "156, 12,00,000, 60,000, marginal relief, 15,000",
        },
        {
            "chapter": 1,
            "section_code": "Sec 3(18) & 196-201",
            "legacy_1961_ref": "Sec 2(45), 111A, 112, 112A",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Concept of Tax Year, Partial Integration of Agricultural Income & Surcharge",
            "item_type": "CONCEPT",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Dual concepts of Previous Year & Assessment Year are abolished and unified into 'Tax Year' (Sec 3) effective 1-4-2026.",
            "sort_order": 3,
            "key_provisions": "Under the Income-tax Act, 2025, 'Previous Year' and 'Assessment Year' are replaced by a single 'Tax Year' (12-month financial year starting 1st April; for new business, from date of setting up to 31st March). Agricultural income is exempt under Sch II but partially integrated if: (i) Net agricultural income > Rs. 5,000 AND (ii) Non-agricultural total income > Basic Exemption Limit (Rs. 4L under Sec 202(1) / Rs. 2.5L old). Surcharge under Sec 202(1) is capped at 25% (10% >50L-1Cr, 15% >1Cr-2Cr, 25% >2Cr).",
            "thresholds": {"Tax Year Start": "1st April 2026", "Agri Integration Limit": "> Rs. 5,000", "Sec 202 Max Surcharge": "25% (above 2 Cr)"},
            "common_mistakes": "Writing 'A.Y. 2027-28' or 'P.Y. 2026-27' instead of 'Tax Year 2026-27', or applying 37% surcharge under Sec 202(1) (37% applies only to old regime >5 Cr).",
            "mnemonic": "One Year = Tax Year; Agri >5K + Non-Agri >BEL = Integrate!",
            "scenario_question": "State the two conditions for partial integration of agricultural income in Tax Year 2026-27 and state the maximum surcharge rate under Section 202(1).",
            "model_answer": "Partial integration applies if (1) net agricultural income exceeds Rs. 5,000 and (2) non-agricultural total income exceeds the basic exemption limit (Rs. 4,00,000 under Sec 202(1)). Maximum surcharge under Sec 202(1) is capped at 25% for income above Rs. 2 Crore.",
            "required_keywords": "Tax Year, 5,000, 4,00,000, 25%",
        },
        {
            "chapter": 3,
            "section_code": "Sec 19(1) Sl. 2",
            "legacy_1961_ref": "Sec 16(ia), 16(ii), 16(iii)",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Deductions from Salary — Standard Deduction Rs. 75,000, Entertainment & Prof. Tax",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "sort_order": 1,
            "key_provisions": "Under Section 19(1) of the Income-tax Act, 2025: (1) Standard Deduction (Sl. No. 2): Rs. 75,000 or salary whichever is less when tax is computed under Section 202(1) default regime; Rs. 50,000 otherwise. (2) Tax on Employment / Professional Tax under Art 276(2) (Sl. No. 1): entire amount paid by employee (allowed ONLY in old regime; disallowed under Sec 202(2)(a)(iv)). (3) Entertainment Allowance (Government employees only): least of actual allowance, 20% of basic salary, or Rs. 5,000 (allowed ONLY in old regime).",
            "thresholds": {"Std Ded (Sec 202)": "Rs. 75,000", "Std Ded (Old)": "Rs. 50,000", "Ent. Allowance (Govt)": "Min(Actual, 20% Basic, Rs. 5,000)"},
            "common_mistakes": "Allowing Professional Tax or HRA/Leave Travel Concession under Section 202(1) default regime.",
            "mnemonic": "75K Default, 50K Old; Prof Tax & Govt Ent need Old Regime!",
            "scenario_question": "Rohan receives gross salary of Rs. 9,00,000 and pays Rs. 2,500 professional tax during Tax Year 2026-27. What deductions are allowed from salary under Section 19 if he stays in the default Section 202(1) regime?",
            "model_answer": "Under Section 19(1) Table Sl. No. 2, Standard Deduction of Rs. 75,000 is allowed under the Section 202(1) default regime. However, under Section 202(2)(a)(iv), Professional Tax (Sl. No. 1 of Sec 19(1)) is NOT allowed in the default regime. Net taxable salary = Rs. 8,25,000.",
            "required_keywords": "19, 75,000, 202, professional tax, disallowed",
        },
        {
            "chapter": 4,
            "section_code": "Sec 20 & 21",
            "legacy_1961_ref": "Sec 22 & 23",
            "applicable_act": "Income-tax Act, 2025",
            "title": "House Property — GAV, 2 Self-Occupied Houses & 2-Year Stock-in-Trade (FA 2026)",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Finance Act, 2026 amended Sec 21(5) w.e.f. 1-4-2026 to clarify annual value of unsold stock-in-trade is nil 'up to' 2 years from end of FY of completion certificate.",
            "sort_order": 1,
            "key_provisions": "Sec 20: Annual value of buildings/land appurtenant owned by assessee (not occupied for own business) is taxable under House Property. Sec 21(1): GAV = higher of Expected Rent [higher of Municipal Value and Fair Rent, capped at Standard Rent] OR Actual Rent received/receivable (excluding unrealized rent under Rule). Vacancy exception Sec 21(2): if actual rent < expected rent solely due to vacancy, GAV = actual rent. Sec 21(3): Municipal taxes paid by owner during tax year are deducted to get NAV. Sec 21(6)-(7): Up to 2 self-occupied houses (or not occupied due to any reason) have Nil NAV. Sec 21(5) (FA 2026): Unsold stock-in-trade held by builders has Nil NAV up to 2 years from end of FY of completion certificate.",
            "thresholds": {"Self-Occupied Nil NAV": "Up to 2 houses", "Builder Stock-in-Trade Nil": "Up to 2 years", "Municipal Tax": "Actual payment by owner"},
            "common_mistakes": "Applying Sec 21(2) vacancy benefit when actual rent is already higher than expected rent, or deducting municipal taxes on accrual basis.",
            "mnemonic": "Higher(MV, FR) capped at SR = ER; Compare ER vs AR; 2 SOP Nil!",
            "scenario_question": "State the rules under Section 21 of the Income-tax Act, 2025 for self-occupied properties and unsold stock-in-trade held by a real estate developer as amended by Finance Act, 2026.",
            "model_answer": "Under Section 21(6)-(7), an owner can claim Nil annual value for up to two houses occupied for own residence or unoccupiable for any reason. Under Section 21(5) as amended by Finance Act, 2026 (w.e.f. 1-4-2026), property held as stock-in-trade and not let out has Nil annual value up to 2 years from the end of the FY in which completion certificate is obtained.",
            "required_keywords": "21, two, stock-in-trade, 2 years, completion certificate",
        },
        {
            "chapter": 5,
            "section_code": "Sec 58",
            "legacy_1961_ref": "Sec 44AD, 44ADA, 44AE",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Presumptive Taxation Consolidated — Business (6%/8%), Professionals (50%) & Goods Carriages",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "sort_order": 5,
            "key_provisions": "Section 58 consolidates 44AD, 44ADA, and 44AE into a single table for residents: (1) Eligible Business (Ind/HUF/Firm excluding LLP): turnover <= Rs. 2 Crore (Rs. 3 Crore if cash receipts <= 5% of total gross receipts); deemed profit = 8% (6% on digital/banking receipts received before Sec 263(1) due date). (2) Specified Profession (Ind/Firm excluding LLP): gross receipts <= Rs. 50 Lakh (Rs. 75 Lakh if cash receipts <= 5%); deemed profit = 50%. (3) Goods Carriages (<= 10 vehicles): Heavy goods (>12 MT gross weight) Rs. 1,000 per ton per month; Others Rs. 7,500 per vehicle per month. Advance tax for 44AD/44ADA equivalents is payable 100% by 15th March in one instalment.",
            "thresholds": {"Business Limit": "Rs. 2 Cr / Rs. 3 Cr (<=5% cash)", "Business Profit": "8% (6% digital)", "Profession Limit": "Rs. 50L / Rs. 75L (<=5% cash)", "Profession Profit": "50%", "Goods Carriage": "Rs. 1,000/MT (Heavy) or Rs. 7,500/mo"},
            "common_mistakes": "Allowing LLP to opt for presumptive business/profession under Sec 58 (LLPs are barred; only eligible for goods carriage), or applying 5-year lock-in to professionals (lock-in applies only to business).",
            "mnemonic": "Sec 58 = 3-in-1 Presumptive: 2Cr/3Cr (6%/8%), 50L/75L (50%), 10 Trucks!",
            "scenario_question": "A resident partnership firm (not an LLP) has gross turnover of Rs. 2.60 Crore in Tax Year 2026-27, of which Rs. 10 Lakh is received in cash and the balance via UPI/NEFT before the return due date. Compute its presumptive income under Section 58.",
            "model_answer": "Cash receipts = 10L / 260L = 3.85% (<= 5%), so the enhanced threshold of Rs. 3 Crore applies under Section 58. Presumptive profit = 6% on Rs. 2.50 Crore digital receipts (Rs. 15,00,000) + 8% on Rs. 10 Lakh cash receipts (Rs. 80,000) = Rs. 15,80,000.",
            "required_keywords": "58, 3 Crore, 5%, 6%, 15,80,000",
        },
        {
            "chapter": 6,
            "section_code": "Sec 196, 197 & 198",
            "legacy_1961_ref": "Sec 111A, 112, 112A",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Special Capital Gains Tax Rates — 20% STCG, 12.5% LTCG & Rs. 1.25L Equity Exemption",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "sort_order": 2,
            "key_provisions": "Sec 196 (legacy 111A): STCG on STT-paid listed equity shares / equity-oriented MF / business trust taxed at 20%. Sec 197 (legacy 112): General LTCG taxed at 12.5% (no indexation, EXCEPT resident Individuals/HUFs selling land/building acquired BEFORE 23rd July 2024 pay lower of 12.5% without indexation OR 20% with indexation under Sec 197(3)). Sec 198 (legacy 112A): LTCG on STT-paid equity shares / equity MF taxed at 12.5% ONLY on gains EXCEEDING Rs. 1,25,000. Chapter VIII deductions are NOT allowed from Sec 196/197/198 CG, and Sec 156 rebate is barred on Sec 198.",
            "thresholds": {"STCG (Sec 196)": "20%", "General LTCG (Sec 197)": "12.5%", "Equity LTCG (Sec 198)": "12.5% above Rs. 1,25,000", "Pre-23 Jul 2024 Property": "Lower of 12.5% or 20% indexed"},
            "common_mistakes": "Using old 15%/10%/1L rates instead of 20%/12.5%/1.25L, or forgetting the pre-23 July 2024 resident immovable property grandfathering option under Sec 197(3).",
            "mnemonic": "196 = 20% Short; 197 = 12.5% Long (23-Jul-24 Shield); 198 = 1.25L Free + 12.5%",
            "scenario_question": "In Tax Year 2026-27, Mr. Vikram sells listed equity shares (held 18 months, STT paid) earning LTCG of Rs. 3,25,000 and listed equity shares (held 4 months, STT paid) earning STCG of Rs. 1,00,000. Assuming other income exceeds BEL, compute tax on capital gains before cess.",
            "model_answer": "Under Section 198 (legacy 112A), LTCG above Rs. 1,25,000 = Rs. 2,00,000 taxed at 12.5% = Rs. 25,000. Under Section 196 (legacy 111A), STCG of Rs. 1,00,000 is taxed at 20% = Rs. 20,000. Total CG tax before cess = Rs. 45,000.",
            "required_keywords": "198, 1,25,000, 12.5%, 196, 20%, 45,000",
        },
        {
            "chapter": 9,
            "section_code": "Sec 126 & 153",
            "legacy_1961_ref": "Sec 80D, 80TTA, 80TTB",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Health Insurance (Sec 126) & Consolidated Savings/Deposit Interest Deduction (Sec 153)",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "sort_order": 3,
            "key_provisions": "Available ONLY when opting out of Sec 202(1): Sec 126 (legacy 80D): Health insurance premium (non-cash) + preventive health check-up (Rs. 5,000 cash allowed within overall cap) up to Rs. 25,000 (Rs. 50,000 if senior citizen) for self/spouse/dependent children + separate Rs. 25,000 (Rs. 50,000 if senior citizen) for parents; medical expenditure up to Rs. 50,000 for uninsured senior citizens. Sec 153 (merges 80TTA & 80TTB): Non-senior Individual/HUF gets deduction up to Rs. 10,000 on savings account interest; Resident Senior Citizen (>=60 yrs) gets up to Rs. 50,000 on BOTH savings & time/FD deposits with banks, co-op banks, or post office.",
            "thresholds": {"Sec 126 Self/Family": "Rs. 25,000 (Sr: 50,000)", "Sec 126 Parents": "Rs. 25,000 (Sr: 50,000)", "Preventive Checkup": "Rs. 5,000 (overall sub-limit)", "Sec 153 Non-Sr": "Rs. 10,000 (Savings)", "Sec 153 Senior": "Rs. 50,000 (All Bank/PO Interest)"},
            "common_mistakes": "Allowing Sec 126 or Sec 153 under the default Section 202(1) regime, or treating Rs. 5,000 preventive check-up as over and above Rs. 25,000.",
            "mnemonic": "126 = 25K+25K (50K Sr) Medical; 153 = 10K Savings / 50K Senior FD+Savings",
            "scenario_question": "State the difference in eligibility and deduction ceiling between a resident aged 45 and a resident senior citizen aged 65 under Section 153 of the Income-tax Act, 2025 (old regime).",
            "model_answer": "Under Section 153 (merging legacy 80TTA and 80TTB), an individual aged 45 can claim up to Rs. 10,000 ONLY on savings account interest, whereas a resident senior citizen aged 65 can claim up to Rs. 50,000 covering BOTH savings and fixed/time deposit interest with banks, co-operative banks, or post office. Neither is allowed under Sec 202(1).",
            "required_keywords": "153, 10,000, 50,000, savings, senior citizen",
        },
        {
            "chapter": 10,
            "section_code": "Sec 403-408 & 424",
            "legacy_1961_ref": "Sec 208, 211, 234B, 234C",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Advance Tax Liability (Rs. 10,000), 4 Instalments & Default Interest (234B/234C Eq)",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "sort_order": 7,
            "key_provisions": "Sec 404: Advance tax is payable if estimated tax liability (after TDS/TCS) >= Rs. 10,000 (Exempt: resident senior citizen >=60 years having NO PGBP income). Sec 408 Instalments: 15 June >= 15%; 15 Sept >= 45%; 15 Dec >= 75%; 15 March = 100% (No interest if >=12% by Jun 15 & >=36% by Sep 15). Presumptive taxpayers under Sec 58 pay 100% by 15th March. Sec 424/425 (legacy 234B/234C): 1% p.m. simple interest on shortfall (<90% of assessed tax for Sec 424; 3 months per quarter & 1 month for Mar 15 for Sec 425).",
            "thresholds": {"Min Liability": "Rs. 10,000", "Jun 15 / Sep 15": "15% (12% safe) / 45% (36% safe)", "Dec 15 / Mar 15": "75% / 100%", "Interest Rate": "1% per month"},
            "common_mistakes": "Forgetting the 12%/36% tolerance buffer for June/September instalments or taxing a senior citizen without business income for advance tax.",
            "mnemonic": "15-45-75-100 (12-36 buffer); >=10K pay; Senior non-PGBP exempt!",
            "scenario_question": "When is a resident senior citizen exempt from advance tax under the Income-tax Act, 2025, and what are the cumulative instalment percentages for a regular non-presumptive taxpayer?",
            "model_answer": "A resident individual aged 60 years or more who does NOT have any income under the head Profits and Gains of Business or Profession (PGBP) is exempt from paying advance tax. Regular taxpayers pay cumulatively: 15% by 15 June (12% safe harbor), 45% by 15 Sept (36% safe harbor), 75% by 15 Dec, and 100% by 15 March.",
            "required_keywords": "10,000, senior citizen, PGBP, 15%, 45%, 75%, 100%",
        },
        {
            "chapter": 11,
            "section_code": "Sec 263",
            "legacy_1961_ref": "Sec 139(1), 139(4), 139(5), 139(8A)",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Return Filing Due Dates (New 31st August FA 2026), Belated, Revised & Updated Return",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Finance Act, 2026 amended Sec 263(1) Table Sl. 3 w.e.f. 1-4-2026: Non-audit PGBP assessees & non-audit firm partners now have a dedicated due date of 31st August (separate from 31st July!).",
            "sort_order": 1,
            "key_provisions": "Sec 263(1) Due Dates (FA 2026): (1) Transfer Pricing report u/s 172: 30th November; (2) Companies & Audit cases (including audited firm partners): 31st October; (3) Non-audit PGBP assessees & partners of non-audit firms: 31st AUGUST (New FA 2026!); (4) Any other assessee (Salary/HP/CG/IFOS): 31st July. Belated Return (Sec 263(4)) & Revised Return (Sec 263(5)): up to 31st December of the succeeding tax year (late fee u/s 428 Rs. 5,000; Rs. 1,000 if total income <= Rs. 5L). Updated Return (Sec 263(6)/(8A) eq): within 48 months from end of relevant year with additional tax 25%/50%/60%/70%.",
            "thresholds": {"Salaried/Others": "31st July", "Non-Audit Business (NEW)": "31st August", "Audit/Company": "31st October", "Transfer Pricing": "30th November", "Belated/Revised": "31st December"},
            "common_mistakes": "Putting 31st July for a non-audit presumptive business owner (Sec 58)—Finance Act 2026 moved non-audit business returns to 31st August!",
            "mnemonic": "31 Jul (Salary) -> 31 Aug (Non-Audit Biz NEW!) -> 31 Oct (Audit) -> 30 Nov (TP)",
            "scenario_question": "A resident doctor opting for presumptive taxation under Section 58 (no tax audit required) wants to file her return for Tax Year 2026-27. What is her due date under Section 263(1) as amended by Finance Act, 2026?",
            "model_answer": "Under Section 263(1) Table Sl. No. 3 as amended by Finance Act, 2026 (verified in ICAI Corrigendum), an assessee having PGBP income whose accounts are not required to be audited has a due date of 31st August (i.e., 31st August 2027 for TY 2026-27).",
            "required_keywords": "263, 31st August, non-audit, Finance Act 2026",
        },
        {
            "chapter": 12,
            "section_code": "Sec 393 & 394 Master",
            "legacy_1961_ref": "Sec 194A, 194C, 194H, 194I, 194J, 194N, 206C",
            "applicable_act": "Income-tax Act, 2025",
            "title": "Master TDS & TCS Thresholds Table (IT Act 2025 Unified Rates & Limits)",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "IT Act 2025 Sec 393 updates thresholds: Rent Rs. 50,000/month; Professional/Technical fees Rs. 50,000; Commission/Brokerage Rs. 20,000 @ 2%; Bank Interest Rs. 50,000 (Rs. 1,00,000 Senior Citizen); Securities Interest Rs. 10,000.",
            "sort_order": 1,
            "key_provisions": "Unified Resident TDS under Section 393(1): • Sl. 1 Commission/Brokerage: 2%, threshold Rs. 20,000 • Sl. 2 Rent: 2% (Plant/Machinery) / 10% (Land/Building/Furniture), threshold Rs. 50,000 per month or part of a month (non-specified Ind/HUF: 2% for last month) • Sl. 3 Immovable Property: 1% if >= Rs. 50,00,000 • Sl. 5 Bank/Post Office Interest: threshold Rs. 1,00,000 (Senior Citizen) / Rs. 50,000 (Others); Securities interest Rs. 10,000 • Sl. 6 Contractors: 1% (Ind/HUF) / 2% (Others), threshold Rs. 30,000 single / Rs. 1,00,000 aggregate • Sl. 6(iii) Prof/Tech Fees: 2% (FTS/Call Centre/Film Royalty) / 10% (Prof Fees/Other Royalty), threshold Rs. 50,000 • Sl. 8(ii) Purchase of Goods: 0.1% > Rs. 50L • Sl. 8(iv) Benefit/Perquisite: 10% > Rs. 20,000 • Sl. 8(vi) VDA: 1% (Nil threshold for specified).",
            "thresholds": {"Rent (Sl. 2)": "Rs. 50,000/month (2%/10%)", "Prof/Tech Fees": "Rs. 50,000 (10%/2%)", "Commission": "Rs. 20,000 (2%)", "Bank Interest": "Rs. 50K / Rs. 1L (Senior)", "Contractors": "Rs. 30K single / Rs. 1L agg"},
            "common_mistakes": "Applying old 1961 limits like Rs. 30,000 for 194J, Rs. 15,000 for 194H, or Rs. 2,40,000/yr for 194I—IT Act 2025 Sec 393 raised them to Rs. 50K, Rs. 20K, and Rs. 50K/month!",
            "mnemonic": "393 Unified Table: 50K/mo Rent, 50K Prof, 20K Comm, 50K/1L Bank Int!",
            "scenario_question": "State the revised threshold limits under Section 393(1) of the Income-tax Act, 2025 for: (a) Fees for professional services, (b) Commission/brokerage, (c) Rent of office building, and (d) Bank FD interest of a senior citizen.",
            "model_answer": "Under Section 393(1) Table: (a) Professional fees: Rs. 50,000 (10%); (b) Commission/brokerage: Rs. 20,000 (2%); (c) Rent of building: Rs. 50,000 per month or part of a month (10%); (d) Bank FD interest of a senior citizen: Rs. 1,00,000.",
            "required_keywords": "393, 50,000, 20,000, 1,00,000, per month",
        },
    ]
    for item in p3a_sections:
        upsert_section(cur, p3a_ch[item["chapter"]], item)

    # -------------------------------------------------------------------------
    # 2. EXPAND PAPER 3B (GST — MAY 2027 WITH FINANCE ACT 2026 & NOTIFS)
    # -------------------------------------------------------------------------
    p3b_id = subj_ids["PAPER_3B"]
    p3b_ch = {
        1: upsert_chapter(cur, p3b_id, 1, "Chapter 1: GST in India — Constitutional Framework & Concepts"),
        2: upsert_chapter(cur, p3b_id, 2, "Chapter 2: Supply under GST (Sec 7 & 8, Schedules I, II, III)"),
        3: upsert_chapter(cur, p3b_id, 3, "Chapter 3: Charge of GST, RCM, ECO & Composition Levy (Sec 9 & 10)"),
        4: upsert_chapter(cur, p3b_id, 4, "Chapter 4: Place of Supply (IGST Act Sec 10 & 12)"),
        5: upsert_chapter(cur, p3b_id, 5, "Chapter 5: Exemptions from GST (Notification No. 12/2017-CT(R))"),
        6: upsert_chapter(cur, p3b_id, 6, "Chapter 6: Time of Supply (Sec 12 & 13 CGST Act)"),
        7: upsert_chapter(cur, p3b_id, 7, "Chapter 7: Value of Supply & Post-Supply Discounts (Sec 15, FA 2026)"),
        8: upsert_chapter(cur, p3b_id, 8, "Chapter 8: Input Tax Credit, Blocked Credit & ISD (Sec 16-20, Rule 86B)"),
        9: upsert_chapter(cur, p3b_id, 9, "Chapter 9: Registration & Automated Rule 9A / 14A (Sec 22-30)"),
        10: upsert_chapter(cur, p3b_id, 10, "Chapter 10: Tax Invoice, Credit/Debit Notes & E-Way Bill (Sec 31-34)"),
        11: upsert_chapter(cur, p3b_id, 11, "Chapter 11: Accounts, Payment of Tax & Refunds (Sec 35, 49, 50, 54)"),
        12: upsert_chapter(cur, p3b_id, 12, "Chapter 12: TDS, TCS & Returns (Sec 37-44, 51, 52 & GSTR-9)"),
    }
    # Move misplaced Sec 16, Sec 17(5), Sec 44(1), Sec 129 & 130 into proper chapters
    cur.execute("UPDATE sections SET chapter_id = ? WHERE section_code IN ('Sec 16', 'Sec 17(5)') AND applicable_act LIKE '%CGST%'", (p3b_ch[8],))
    cur.execute("UPDATE sections SET chapter_id = ? WHERE section_code = 'Rule 138, 138A & 138E'", (p3b_ch[10],))
    cur.execute("UPDATE sections SET chapter_id = ? WHERE section_code = 'Sec 49, 49A, 49B & Sec 50'", (p3b_ch[11],))
    cur.execute("UPDATE sections SET chapter_id = ? WHERE section_code IN ('Sec 44(1) GSTR-9 Exemption', 'Sec 129 & Sec 130')", (p3b_ch[12],))

    p3b_sections = [
        {
            "chapter": 3,
            "section_code": "Sec 9(5) ECO & 2025 Updates",
            "legacy_1961_ref": "Notif 17/2017-CT(R)",
            "applicable_act": "CGST Act, 2017",
            "title": "ECO Tax Liability (Local Delivery, Omnibus, Specified Premises & 18% Cab Renting)",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Local delivery services through ECO added under Sec 9(5); omnibus by a company excluded from ECO (company pays); Renting of passenger motor vehicle with full ITC raised from 12% to 18% (Notif 15/2025).",
            "sort_order": 2,
            "key_provisions": "Under Sec 9(5), ECO pays GST as deemed supplier on notified services: (a) Passenger transport via radio-taxi/motorcab/maxicab/motorcycle/omnibus EXCEPT omnibus provided by a COMPANY (company pays itself); (b) Hotel accommodation UNLESS supplier is liable u/s 22(1); (c) Housekeeping (plumbing/carpentry) UNLESS supplier liable u/s 22(1); (d) Restaurant service OTHER THAN at 'Specified Premises' (hotel with declared/preceding-FY tariff > Rs. 7,500/unit/day; July 2026 Corrigendum clarifies premises & amendment of registration); (e) Local delivery services through ECO UNLESS supplier is liable u/s 22(1). Renting passenger motor vehicle with fuel: 5% (limited same-line ITC) or 18% (full ITC, increased from 12%).",
            "thresholds": {"Specified Premises Tariff": "> Rs. 7,500/day", "Local Delivery ECO": "Covered u/s 9(5) if unregistered", "Motor Renting (Full ITC)": "18% (was 12%)"},
            "common_mistakes": "Making ECO pay GST on omnibus operated by a company, or treating local delivery through ECO as exempt GTA service.",
            "mnemonic": "9(5) ECO = Ride (not Co. Bus), Hotel, Plumber, Restro (not >7.5K), Local Delivery!",
            "scenario_question": "An unregistered delivery partner provides local delivery services via QuickDrop (an ECO), while StarBus Pvt. Ltd. provides omnibus transport via QuickRide (an ECO). Who is liable to pay GST on each under Section 9(5)?",
            "model_answer": "For local delivery by an unregistered person through QuickDrop, ECO QuickDrop is liable to pay GST under Sec 9(5) (Notif 17/2017 as amended). For omnibus passenger transport provided by a company (StarBus Pvt. Ltd.), ECO liability does NOT apply—StarBus Pvt. Ltd. itself must pay GST.",
            "required_keywords": "9(5), local delivery, QuickDrop, company, omnibus, StarBus",
        },
        {
            "chapter": 5,
            "section_code": "Notif 12/2017 Entries 36C-36E",
            "legacy_1961_ref": "Notif 12/2017-CT(R)",
            "applicable_act": "CGST Act, 2017",
            "title": "New GST Exemptions — Individual/Family Life & Health Insurance (Eff. 22.09.2025)",
            "item_type": "AMENDMENT",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Effective 22.09.2025, Entries 36C, 36D & 36E exempt individual & family life insurance, health insurance, and their reinsurance from GST.",
            "sort_order": 2,
            "key_provisions": "New Exemptions under Notification 12/2017-CT(R) w.e.f. 22.09.2025: • Entry 36C: Life insurance services provided to an individual or individual + family (where insured is NOT a group). • Entry 36D: Health insurance services (medical, sickness, personal accident) provided to an individual or individual + family (NOT a group). • Entry 36E: Reinsurance of services in 36C or 36D. Note: Employer-employee group policies and non-employer affinity groups remain TAXABLE.",
            "thresholds": {"Individual/Family Life Ins": "Exempt (36C)", "Individual/Family Health Ins": "Exempt (36D)", "Reinsurance": "Exempt (36E)", "Group Insurance": "Taxable"},
            "common_mistakes": "Exempting employer-sponsored group medical insurance (only non-group individual/family policies are exempt under 36C/36D!).",
            "mnemonic": "36C-36D-36E = Individual/Family Life, Health & Reinsurance Tax-Free!",
            "scenario_question": "ABC Corp takes a group health insurance policy for 200 employees, while Mr. Rohan buys a family floater health policy for himself, spouse, and children. State GST applicability under Notification 12/2017.",
            "model_answer": "Under Entry 36D (effective 22.09.2025), Mr. Rohan's individual/family health policy is 100% EXEMPT from GST. ABC Corp's employer-employee group policy falls outside Entry 36D ('where insured is not a group') and remains TAXABLE.",
            "required_keywords": "36D, exempt, individual, family, group, taxable",
        },
        {
            "chapter": 7,
            "section_code": "Sec 15(3)(b) & Sec 34 (FA 2026)",
            "legacy_1961_ref": "Sec 15(3)(b) & 34(1)",
            "applicable_act": "CGST Act, 2017",
            "title": "Post-Supply Discounts & Credit Notes (Finance Act 2026 Prior-Agreement Removal)",
            "item_type": "AMENDMENT",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Finance Act, 2026 substituted Sec 15(3)(b) and amended Sec 34(1): post-supply discounts no longer require an agreement before/at time of supply—only a GST Credit Note + recipient ITC reversal!",
            "sort_order": 1,
            "key_provisions": "Under Finance Act, 2026 amended Section 15(3)(b) & Section 34(1): Value of supply shall NOT include any discount given AFTER supply if: (1) a GST Credit Note under Sec 34 is issued by the supplier for such discount, AND (2) input tax credit attributable to such discount has been reversed by the recipient. Pre-existing prior agreement and invoice-level linking requirement in Sec 15(3)(b) have been removed! Distinguish from commercial/financial credit notes (Circular 251/08/2025): if supplier issues commercial credit note WITHOUT reducing GST, recipient keeps full ITC.",
            "thresholds": {"Prior Agreement": "NOT required (FA 2026)", "Supplier Condition": "Issue Sec 34 Credit Note", "Recipient Condition": "Reverse attributable ITC"},
            "common_mistakes": "Testing old law that post-supply discounts without a prior agreement can never be excluded under Sec 15(3)(b)—Finance Act 2026 removed that condition!",
            "mnemonic": "FA26 15(3)(b): Drop Old Agreement -> Issue GST CN + Recipient Reverses ITC!",
            "scenario_question": "After supplying goods worth Rs. 10,00,000 + 18% GST, Seller grants a 5% year-end volume discount despite having NO prior discount agreement at supply time. Explain how value can be reduced under Section 15(3)(b) as amended by Finance Act, 2026.",
            "model_answer": "Under Section 15(3)(b) and Section 34(1) as amended by Finance Act, 2026, prior agreement is no longer mandatory. Seller can exclude the 5% post-supply discount from taxable value by issuing a GST Credit Note under Section 34, provided the recipient reverses the proportionate ITC.",
            "required_keywords": "15(3)(b), Finance Act 2026, credit note, 34, reverses ITC",
        },
        {
            "chapter": 8,
            "section_code": "Sec 20 ISD & Rule 39",
            "legacy_1961_ref": "Sec 2(61), Sec 20",
            "applicable_act": "CGST Act, 2017",
            "title": "Mandatory Input Service Distributor (ISD) for Common Input Services Across Branches",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Mandatory ISD mechanism for common input services (including RCM services) attributable to distinct persons (branches with same PAN) eff. 1-4-2025.",
            "sort_order": 4,
            "key_provisions": "Under amended Section 2(61) and Section 20 of CGST Act: Where a Head Office receives invoices for common input services (including services taxable under RCM u/s 9(3)/9(4)) that are attributable to distinct persons (other GSTIN branches under same PAN), the Head Office MUST compulsorily register as an ISD and distribute the ITC via ISD Invoice in proportion to turnover of each recipient unit in the relevant period. Internally generated services by HO employees still use cross-charge.",
            "thresholds": {"ISD Registration": "Compulsory (separate GSTIN)", "Distribution Basis": "Preceding FY/Qtr Turnover", "Deadline": "GSTR-6 by 13th of next month"},
            "common_mistakes": "Using normal tax invoice cross-charge for third-party common vendor bills instead of mandatory ISD distribution.",
            "mnemonic": "Third-Party Common Service -> Mandatory ISD; Internal Staff -> Cross-Charge!",
            "scenario_question": "Zenith Ltd. HO in Mumbai pays Rs. 5,00,000 + GST to a national software vendor for ERP licenses used by its Delhi, Mumbai, and Bengaluru GSTIN branches. Must Mumbai HO obtain ISD registration?",
            "model_answer": "Yes. Under amended Section 2(61) and Section 20 of the CGST Act, where third-party common input services are attributable to distinct persons under the same PAN, ISD registration and distribution of ITC in the ratio of branch turnover is mandatory.",
            "required_keywords": "ISD, 20, distinct persons, turnover, mandatory",
        },
        {
            "chapter": 9,
            "section_code": "Sec 22-25 & Rule 14A",
            "legacy_1961_ref": "Sec 22, 23, 24, Rule 9A/14A",
            "applicable_act": "CGST Act, 2017",
            "title": "GST Registration Thresholds, Compulsory Cases (Sec 24) & Rule 14A Fast-Track",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Notif 18/2025 CT introduced Rule 14A (eff. 01.11.2025): 3-working-day Aadhaar-based electronic registration for suppliers whose B2B output tax liability <= Rs. 2.5 Lakh/month.",
            "sort_order": 2,
            "key_provisions": "Sec 22 Aggregate Turnover limits: • Exclusive Goods: Rs. 40 Lakh (Rs. 20L in Arunachal, Manipur, Meghalaya, Mizoram, Nagaland, Puducherry, Sikkim, Telangana, Tripura, Uttarakhand) • Services / Mixed: Rs. 20 Lakh (Rs. 10L in Manipur, Mizoram, Nagaland, Tripura). Sec 24 Compulsory Registration (no threshold): Inter-state supply of taxable goods (services up to 20L/10L exempt!), Casual/NRTP, RCM recipient, ECO u/s 52, persons supplying goods through ECO (unless turnover <= threshold & intra-state simplified exemption). Rule 9A & 14A: Electronic grant within 3 working days via Aadhaar auth (Rule 14A if B2B output tax <= Rs. 2.5L/month; single registration per State).",
            "thresholds": {"Goods Threshold": "Rs. 40L (20L Spl)", "Services Threshold": "Rs. 20L (10L Spl)", "Effective Reg Application": "Within 30 days", "Rule 14A Cap": "Rs. 2.5L/month B2B tax", "Fast Approval": "3 working days"},
            "common_mistakes": "Applying compulsory Sec 24 registration to inter-state supply of SERVICES (inter-state services enjoy the Rs. 20L/10L threshold!) or missing Manipur/Mizoram/Nagaland/Tripura at Rs. 10L.",
            "mnemonic": "40L Goods / 20L Services (MMNT 10L); Rule 14A = 2.5L/mo in 3 Days!",
            "scenario_question": "Mr. Kunal (a consultant in Pune) provides inter-state consulting services worth Rs. 16 Lakh in a financial year. Is he compulsorily required to register under Section 24?",
            "model_answer": "No. While inter-state taxable supply of GOODS triggers compulsory registration under Section 24(i), inter-state suppliers of SERVICES enjoy the Rs. 20 Lakh threshold exemption (Notification 10/2017-IT). Since Rs. 16 Lakh <= Rs. 20 Lakh, registration is not mandatory.",
            "required_keywords": "24, 20 Lakh, services, inter-state, exempt",
        },
        {
            "chapter": 10,
            "section_code": "Sec 31 & E-Invoicing",
            "legacy_1961_ref": "Sec 31, Rule 46, 48(4)",
            "applicable_act": "CGST Act, 2017",
            "title": "Tax Invoice Time Limits, E-Invoicing (Rs. 5 Cr) & Revised Invoice Rules",
            "item_type": "SECTION",
            "exam_priority": "HIGH",
            "sort_order": 1,
            "key_provisions": "Sec 31 Time limits for Tax Invoice: • Goods involving movement: Before/at time of removal • Other goods: Before/at delivery • Continuous supply of goods: Before/at each successive statement or payment • Services: Within 30 days from supply (45 days for Banks/NBFCs/Insurers). E-Invoicing (Rule 48(4)): Mandatory for B2B/Exports if aggregate turnover in ANY preceding FY from 2017-18 onwards exceeded Rs. 5 Crore (Exempt: Govt Dept, Local Authority, SEZ Unit, Banking/Insurance, GTA, Passenger Transport, Multiplex). Dynamic QR Code for B2C if turnover > Rs. 500 Cr.",
            "thresholds": {"Services Invoice": "30 days (45d Bank/Insurer)", "E-Invoice Limit": "> Rs. 5 Crore", "B2C Dynamic QR": "> Rs. 500 Crore", "Bill of Supply": "Exempt / Composition"},
            "common_mistakes": "Checking only immediately preceding FY for the Rs. 5 Crore e-invoicing threshold—if turnover exceeded Rs. 5 Cr in ANY year since 2017-18, e-invoicing applies!",
            "mnemonic": "Goods = Removal/Delivery; Service = 30d (45d Bank); E-Invoice = 5 Cr Any Year!",
            "scenario_question": "What is the time limit to issue a tax invoice for banking/insurance services under Section 31, and what is the aggregate turnover threshold for mandatory B2B e-invoicing?",
            "model_answer": "Banks, NBFCs, and insurers must issue tax invoices within 45 days from the date of supply of service (vs. 30 days for regular services). Mandatory B2B e-invoicing applies if aggregate turnover in ANY preceding financial year from 2017-18 onwards exceeded Rs. 5 Crore (though banks/insurers themselves are exempt from e-invoicing).",
            "required_keywords": "45 days, 30 days, 5 Crore, any preceding",
        },
        {
            "chapter": 11,
            "section_code": "Sec 54(6) & 54(14) (FA 2026)",
            "legacy_1961_ref": "Sec 54",
            "applicable_act": "CGST Act, 2017",
            "title": "Refunds — 90% Provisional Refund for Inverted Duty & Zero-Rated Export Threshold Removal",
            "item_type": "AMENDMENT",
            "exam_priority": "HIGH",
            "is_amended": True,
            "amendment_note": "Finance Act, 2026 amended Sec 54(6) to grant 90% provisional refund on inverted duty structure claims and amended Sec 54(14) to remove the Rs. 1,000 minimum refund bar for exports with payment of tax.",
            "sort_order": 2,
            "key_provisions": "Under Finance Act, 2026 amendments to Section 54: (1) Sec 54(6): 90% provisional refund within 7 days (on prima facie basis) is now available NOT ONLY for zero-rated exports/SEZ supplies, but ALSO for unutilised ITC refunds under Inverted Duty Structure (first proviso clause (ii) to Sec 54(3))! (2) Sec 54(14): Minimum refund bar of Rs. 1,000 will NOT apply to refunds claimed on goods exported out of India with payment of tax. General refund time limit: 2 years from relevant date.",
            "thresholds": {"Provisional Refund": "90% (Zero-rated + Inverted Duty)", "Time Limit": "2 years from relevant date", "Export Refund Min Bar": "Removed for goods exported with tax"},
            "common_mistakes": "Stating that 90% provisional refund u/s 54(6) is available only for zero-rated exports—Finance Act 2026 extended it to Inverted Duty Structure!",
            "mnemonic": "FA26 Sec 54: 90% Quick Refund for Inverted Duty Too + No 1000 Bar on Tax-Paid Exports!",
            "scenario_question": "State the two key changes introduced by Finance Act, 2026 in Section 54(6) and Section 54(14) of the CGST Act regarding GST refunds.",
            "model_answer": "Finance Act, 2026 amended Section 54(6) to allow 90% provisional refund for unutilised ITC claims arising from Inverted Duty Structure (in addition to zero-rated supplies), and amended Section 54(14) so the minimum Rs. 1,000 refund threshold does not apply to goods exported out of India with payment of tax.",
            "required_keywords": "54(6), 90%, inverted duty, 54(14), 1,000, export",
        },
        {
            "chapter": 12,
            "section_code": "Sec 51 & Sec 52",
            "legacy_1961_ref": "Sec 51, 52",
            "applicable_act": "CGST Act, 2017",
            "title": "GST TDS (2% above Rs. 2.5 Lakh) & ECO TCS (0.5%)",
            "item_type": "SECTION",
            "exam_priority": "MEDIUM",
            "sort_order": 2,
            "key_provisions": "Sec 51 (GST TDS): Deducted at 2% (1% CGST + 1% SGST or 2% IGST) by Government, Local Authority, Govt Agencies, PSUs when total contract value (excluding GST) exceeds Rs. 2,50,000. Deposited via GSTR-7 by 10th of next month (No TDS if location of supplier and POS are in a different State from recipient registration). Sec 52 (GST TCS): Collected by Electronic Commerce Operators at 0.5% (0.25% CGST + 0.25% SGST or 0.5% IGST) on net value of taxable supplies made through it where consideration is collected by ECO (does not apply to Sec 9(5) supplies). Filed via GSTR-8 by 10th of next month.",
            "thresholds": {"TDS Rate": "2% (1%+1%)", "TDS Contract Limit": "> Rs. 2,50,000 (excl GST)", "TCS Rate (ECO)": "0.5% (0.25%+0.25%)", "GSTR-7 / GSTR-8 Due": "10th of next month"},
            "common_mistakes": "Including GST in the Rs. 2,50,000 contract threshold for Sec 51, or deducting TCS on Sec 9(5) services (ECO pays full tax on 9(5), so no TCS!), or quoting old 1% TCS rate instead of 0.5%.",
            "mnemonic": "TDS 51 = 2% above 2.5L (10th); TCS 52 = 0.5% Net Supply (not 9(5))!",
            "scenario_question": "An ECO collects Rs. 4,00,000 (excl. GST) for intra-State sale of shoes by a registered seller, and Rs. 1,00,000 for restaurant food u/s 9(5). Compute TCS under Section 52.",
            "model_answer": "Under Section 52, TCS @ 0.5% (0.25% CGST + 0.25% SGST) applies ONLY to regular taxable supplies where the seller pays GST = 0.5% of Rs. 4,00,000 = Rs. 2,000. No TCS applies to the Rs. 1,00,000 restaurant supply u/s 9(5) because ECO itself pays full GST.",
            "required_keywords": "52, 0.5%, 2,000, 9(5), not applicable",
        },
    ]
    for item in p3b_sections:
        upsert_section(cur, p3b_ch[item["chapter"]], item)

    # -------------------------------------------------------------------------
    # 3. STANDARDIZE & EXPAND PAPER 4 (COST & MANAGEMENT ACCOUNTING — ALL 15 CHAPTERS)
    # -------------------------------------------------------------------------
    p4_id = subj_ids["PAPER_4"]
    p4_ch_titles = {
        1: "Chapter 1: Introduction to Cost and Management Accounting",
        2: "Chapter 2: Material Cost (EOQ, Stock Levels & Valuation)",
        3: "Chapter 3: Employee Cost and Direct Expenses (Halsey, Rowan & Turnover)",
        4: "Chapter 4: Overheads — Absorption Costing Method",
        5: "Chapter 5: Activity Based Costing (ABC)",
        6: "Chapter 6: Cost Sheet (CAS-4 Structure)",
        7: "Chapter 7: Cost Accounting Systems (Integrated & Reconciliation)",
        8: "Chapter 8: Unit & Batch Costing (EBQ)",
        9: "Chapter 9: Job Costing & Contract Costing",
        10: "Chapter 10: Process & Operation Costing (Equivalent Units)",
        11: "Chapter 11: Joint Products and By-Products",
        12: "Chapter 12: Service Costing (Operating Costing)",
        13: "Chapter 13: Standard Costing & Variance Analysis",
        14: "Chapter 14: Marginal Costing & CVP Decisions",
        15: "Chapter 15: Budgets and Budgetary Control",
    }
    p4_ch = {num: upsert_chapter(cur, p4_id, num, title) for num, title in p4_ch_titles.items()}

    # Relocate existing Paper 4 rows to exact Study Material chapters
    p4_moves = [
        ("COST-EOQ", p4_ch[2]),
        ("COST-OVERHEADS", p4_ch[4]),
        ("COST-ABC", p4_ch[5]),
        ("COST-SHEET-CAS", p4_ch[6]),
        ("COST-PROCESS-JOINT", p4_ch[10]),
        ("COST-REVERSE-BYPRODUCT", p4_ch[11]),
        ("COST-SERVICE-TON-KM", p4_ch[12]),
        ("COST-VAR-MAT", p4_ch[13]),
        ("COST-VAR-LAB", p4_ch[13]),
        ("COST-VARIANCES", p4_ch[13]),
        ("COST-MARG-CORE", p4_ch[14]),
        ("COST-MARGINAL", p4_ch[14]),
    ]
    for code, target_ch in p4_moves:
        cur.execute(
            "UPDATE sections SET chapter_id = ? WHERE section_code = ? AND chapter_id IN (SELECT id FROM chapters WHERE subject_id = ?)",
            (target_ch, code, p4_id),
        )

    p4_sections = [
        {
            "chapter": 1, "section_code": "COST-CLASS-CORE", "applicable_act": "Cost Accounting Standards",
            "title": "Cost Classification: Sunk, Opportunity, Imputed, Relevant & Responsibility Centres",
            "item_type": "CONCEPT", "exam_priority": "MEDIUM", "sort_order": 1,
            "key_provisions": "Cost Classification for decision-making: • Relevant Costs: Future incremental cash flows (differential cost & opportunity cost). • Irrelevant Costs: Sunk costs (past historical expenditure) & committed fixed costs. • Imputed (Notional) Costs: Hypothetical cost involving no cash outflow (rent on own premises, interest on own capital). • Responsibility Centres: Cost Centre (cost control), Revenue Centre (sales), Profit Centre (profit = rev - cost), Investment Centre (ROI & Residual Income). • Controllable vs Uncontrollable Costs (depends on management level & time horizon).",
            "thresholds": {"Relevant Cost": "Future + Incremental + Cash", "Sunk Cost": "Past -> Always Ignore", "Investment Centre KPI": "ROI & Residual Income"},
            "common_mistakes": "Including historical book value/sunk cost of existing machinery in replacement decisions instead of salvage value (opportunity inflow).",
            "mnemonic": "FIC = Relevant (Future, Incremental, Cash); Sunk = Dead/Ignore!",
            "scenario_question": "Distinguish between Sunk Cost, Opportunity Cost, and Imputed Cost with one example relevant to a short-term managerial decision.",
            "model_answer": "Sunk Cost is historical cost already incurred (e.g., WDV of old machine) and is irrelevant to future decisions. Opportunity Cost is the net contribution foregone from the next best alternative use of a scarce resource (relevant). Imputed Cost is notional cost without cash outflow (e.g., notional rent of owned factory) included in cost accounts for comparability.",
            "required_keywords": "sunk, irrelevant, opportunity, foregone, imputed",
        },
        {
            "chapter": 2, "section_code": "COST-STOCK-LEVELS", "applicable_act": "Cost Accounting Standards",
            "title": "Inventory Stock Levels (ROL, Max, Min, Danger) & ABC / VED / JIT Controls",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Key Stock Level Formulas: • Re-Order Level (ROL) = Max Consumption × Max Re-order Period (or Min Stock + Avg Consumption × Avg Lead Time). • Minimum Stock Level = ROL - (Normal Consumption × Normal Re-order Period). • Maximum Stock Level = ROL + ROQ (or EOQ) - (Min Consumption × Min Re-order Period). • Average Stock = (Min + Max)/2 OR Min + 0.5×ROQ. • Danger Level = Avg/Min Consumption × Emergency Lead Time. • Inventory Turnover Ratio = Cost of Material Consumed / Avg Stock.",
            "thresholds": {"ROL": "Max Usage x Max Lead Time", "Min Level": "ROL - (Avg Usage x Avg Lead)", "Max Level": "ROL + ROQ - (Min x Min)", "ABC Rule": "A: 70% val/10% qty; C: 10% val/70% qty"},
            "common_mistakes": "Subtracting Max×Max instead of Min×Min in Maximum Stock Level, or using Normal instead of Max in ROL.",
            "mnemonic": "ROL = Max×Max; Min = ROL - Avg×Avg; Max = ROL + EOQ - Min×Min!",
            "scenario_question": "Normal usage is 50 units/day, Min 25, Max 75 units/day. Re-order period is 10 to 16 days and EOQ is 1,000 units. Compute ROL, Minimum Stock, and Maximum Stock.",
            "model_answer": "ROL = Max Usage × Max Lead = 75 × 16 = 1,200 units. Avg lead = (10+16)/2 = 13 days; Min Stock = 1,200 - (50 × 13) = 550 units. Max Stock = 1,200 + 1,000 - (25 × 10) = 1,950 units.",
            "required_keywords": "1,200, 550, 1,950",
        },
        {
            "chapter": 3, "section_code": "COST-LABOUR-INCENTIVE", "applicable_act": "Cost Accounting Standards",
            "title": "Halsey (50%) vs Rowan Bonus Plans & Labour Turnover Ratios (Separation/Replacement/Flux)",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Incentive Earnings (T = Time Taken, S = Time Allowed, R = Rate/hr, Time Saved = S - T): • Halsey Plan (50%): Earnings = (T × R) + 50% × (S - T) × R. • Rowan Plan: Earnings = (T × R) + (T / S) × (S - T) × R. Notice Rowan bonus > Halsey when T < 0.5×S; equal at T = 0.5×S; Halsey > Rowan when T > 0.5×S! • Labour Turnover (on Avg Workers): Separation = Separations/Avg; Replacement = Replacements (excl. expansion)/Avg; Flux = (Sep + Repl)/Avg (or Sep + Accessions/Avg).",
            "thresholds": {"Halsey Bonus": "50% of (S-T) x R", "Rowan Bonus": "(T/S) x (S-T) x R", "Crossover Point": "T = 50% of S (Equal)", "Replacement Exclude": "New expansion hiring"},
            "common_mistakes": "Including new workers hired for business expansion in Replacement Rate (only workers replacing separated workers count!).",
            "mnemonic": "Halsey = Half Saved; Rowan = Ratio (T/S) × Saved; Expansion != Replacement!",
            "scenario_question": "Standard time allowed = 10 hours, Time taken = 6 hours, Wage rate = Rs. 100/hr. Compute total earnings and effective hourly rate under both Halsey (50%) and Rowan plans.",
            "model_answer": "Time saved = 4 hrs. Halsey: (6×100) + 50%(4×100) = Rs. 800 (Rs. 133.33/hr). Rowan: (6×100) + (6/10)(4×100) = 600 + 240 = Rs. 840 (Rs. 140/hr). Since T > 50% of S, Rowan yields higher pay.",
            "required_keywords": "800, 840, 240",
        },
        {
            "chapter": 4, "section_code": "COST-OH-REDISTRIBUTION", "applicable_act": "Cost Accounting Standards",
            "title": "Secondary Distribution (Repeated vs Simultaneous Equation) & Machine Hour Rate",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Service Dept Redistribution: • Non-Reciprocal: Direct or Step-Ladder (start with dept serving max others). • Reciprocal: Simultaneous Equation (solve X = OH_x + %Y, Y = OH_y + %X BEFORE distributing to Production), Repeated Distribution (iterate until negligible), or Trial & Error. Machine Hour Rate (MHR) = (Standing/Fixed Charges per period + Running/Variable Expenses per hour) / Effective Machine Hours (exclude normal idle/setup if non-productive, include if treated productive per question).",
            "thresholds": {"Reciprocal Methods": "Simultaneous / Repeated / Trial", "Under/Over Absorption": "Absorbed OH - Actual OH", "MHR Denominator": "Effective Productive Machine Hours"},
            "common_mistakes": "Charging normal setup time in MHR without checking whether the problem treats setup time as productive or unproductive, or forgetting abnormal under-absorption goes to Costing P&L.",
            "mnemonic": "Solve Reciprocal First (X = a + bY) -> Absorb -> Compare Actual vs Absorbed!",
            "scenario_question": "If Absorbed Overheads are Rs. 4,20,000 and Actual Overheads are Rs. 4,50,000 (where Rs. 10,000 is abnormal breakdown and Rs. 20,000 is due to price rise), how is the Rs. 30,000 under-absorption treated?",
            "model_answer": "Under-absorption = Rs. 30,000. Rs. 10,000 abnormal breakdown cost is debited directly to Costing P&L. Rs. 20,000 due to normal price rise is recovered via Supplementary Overhead Rate across Cost of Sales, Finished Goods, and WIP.",
            "required_keywords": "under-absorption, 30,000, Costing P&L, supplementary rate",
        },
        {
            "chapter": 7, "section_code": "COST-RECONCILE-INT", "applicable_act": "Cost Accounting Standards",
            "title": "Non-Integrated Cost Ledger Control Accounts & Cost-Financial Profit Reconciliation",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Non-Integrated System uses Cost Ledger Control A/c (General Ledger Adjustment A/c) instead of personal/cash accounts. Integrated System maintains one common ledger (no reconciliation needed). Reconciliation Rule (Starting with Costing Profit): ADD items that reduced Costing Profit more / increased Financial Profit (Over-absorption of OH, Opening Stock overvalued in Cost, Closing Stock undervalued in Cost, Pure Financial Incomes like dividend/rent). DEDUCT Under-absorption of OH, Pure Financial Expenses (goodwill written off, penalties, interest on debentures), Opening Stock undervalued / Closing Stock overvalued in Cost.",
            "thresholds": {"Integrated System": "No reconciliation needed", "Opening Stock Rule": "Cost > Fin -> ADD to Cost Profit", "Closing Stock Rule": "Cost > Fin -> DEDUCT from Cost Profit"},
            "common_mistakes": "Reversing stock valuation signs: remember Higher Closing Stock INCREASES profit, so if Cost Closing Stock is higher, Cost Profit is overstated -> DEDUCT!",
            "mnemonic": "Cost Profit Base: Add (Over-Absorbed OH, Fin Income, High Open, Low Close)!",
            "scenario_question": "Costing Profit is Rs. 1,50,000. Factory overhead was under-absorbed by Rs. 12,000, closing stock in financial books is Rs. 8,000 higher, and dividend received is Rs. 5,000. Find Financial Profit.",
            "model_answer": "Start: Cost Profit Rs. 1,50,000. Less: Under-absorbed OH Rs. 12,000. Add: Higher closing stock in Financial books Rs. 8,000 + Dividend received Rs. 5,000. Financial Profit = 1,50,000 - 12,000 + 8,000 + 5,000 = Rs. 1,51,000.",
            "required_keywords": "1,51,000, 12,000, 8,000, 5,000",
        },
        {
            "chapter": 8, "section_code": "COST-EBQ-BATCH", "applicable_act": "Cost Accounting Standards",
            "title": "Economic Batch Quantity (EBQ) & Unit Costing Fundamentals",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Batch Costing treats a homogenous lot/batch as the cost unit (pharma, garments, fasteners). Economic Batch Quantity (EBQ) = sqrt((2 × D × S) / C), where D = Annual Demand, S = Setup cost per batch, C = Carrying cost per unit per annum. Note: If production is gradual (production rate P > demand rate d), adjusted carrying cost uses C × (1 - d/P). Optimal number of batches = D / EBQ; Cycle time between setups = 365 / (D/EBQ).",
            "thresholds": {"EBQ Formula": "sqrt(2DS / C)", "Gradual Production C": "C x (1 - d/P)", "No. of Batches": "Annual Demand / EBQ"},
            "common_mistakes": "Using monthly demand with annual carrying cost—both D and C must match the exact same time period (per annum).",
            "mnemonic": "EBQ = EOQ twin: replace Ordering Cost (O) with Setup Cost (S)!",
            "scenario_question": "Annual demand is 24,000 units, machine setup cost per batch is Rs. 1,200, and annual carrying cost per unit is Rs. 4. Compute EBQ and number of batches per year.",
            "model_answer": "EBQ = sqrt((2 × 24,000 × 1,200) / 4) = sqrt(1,44,00,000) = 3,795 units (approx). Number of batches = 24,000 / 3,795 = 6.32 (~6 or 7 batches/year).",
            "required_keywords": "3,795, sqrt, 24,000, setup",
        },
        {
            "chapter": 9, "section_code": "COST-CONTRACT-PROFIT", "applicable_act": "Cost Accounting Standards",
            "title": "Contract Costing — Work Certified, Retention Money, Escalation & Notional Profit",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Contract Account collects all direct costs, sub-contract charges, and plant depreciation for long-term site contracts. • Value of Work Certified = Contract Price × % Certified. • Cash Received = Work Certified - Retention Money. • Work Uncertified = Cost incurred after last certification (valued at COST, never includes profit!). • Notional Profit = (Work Certified + Work Uncertified) - Cost of Work to Date. • Escalation Clause protects contractor against price hikes in material/labour above base price for actual standard quantity.",
            "thresholds": {"Work Uncertified": "Valued strictly at Cost", "Retention Money": "Work Certified - Cash Received", "Estimated Profit": "Contract Price - Total Est. Cost"},
            "common_mistakes": "Valuing Work Uncertified at selling/contract price instead of cost, or omitting abnormal plant loss from Credit side of Contract A/c.",
            "mnemonic": "Certified @ Contract %, Uncertified @ COST, Notional = Value - Cost!",
            "scenario_question": "A contract has Cost to Date Rs. 18,00,000, Work Certified Rs. 20,00,000, Work Uncertified (cost) Rs. 1,50,000, and Cash Received Rs. 16,00,000. Compute Notional Profit and Retention Money.",
            "model_answer": "Notional Profit = (Work Certified 20,00,000 + Work Uncertified 1,50,000) - Cost to Date 18,00,000 = Rs. 3,50,000. Retention Money = Work Certified 20,00,000 - Cash Received 16,00,000 = Rs. 4,00,000.",
            "required_keywords": "3,50,000, 4,00,000, notional profit, retention",
        },
        {
            "chapter": 15, "section_code": "COST-BUDGET-FLEX", "applicable_act": "Cost Accounting Standards",
            "title": "Flexible Budgets, Functional Budgets, Capacity Ratios & Zero-Based Budgeting (ZBB)",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Flexible Budget separates Semi-Variable Costs using High-Low method: Variable Cost/unit = (Cost at High - Cost at Low) / (Units High - Units Low); Fixed Cost = Total Cost - (VC/unit × Units). Master Budget consolidates all functional budgets (Sales -> Production -> Material Purchase = Prod + Cl.FG - Op.FG, etc.). • Budget Ratios: Efficiency = (Std Hrs for Actual Output / Actual Hrs) × 100; Capacity = (Actual Hrs / Budgeted Hrs) × 100; Activity/Volume = (Std Hrs for Actual Output / Budgeted Hrs) × 100 = Efficiency × Capacity. • ZBB justifies every rupee from zero base each cycle.",
            "thresholds": {"Activity Ratio": "Efficiency x Capacity / 100", "Efficiency Ratio": "Std Hrs / Actual Hrs", "Capacity Ratio": "Actual Hrs / Budget Hrs", "ZBB Base": "Zero (no historical baseline)"},
            "common_mistakes": "Mixing up Standard Hours for Actual Output vs Budgeted Hours in Capacity vs Efficiency ratios!",
            "mnemonic": "E = SH/AH, C = AH/BH, Activity = SH/BH = E × C!",
            "scenario_question": "In a factory, Standard hours for actual production = 4,500 hrs, Actual hours worked = 4,000 hrs, and Budgeted hours = 5,000 hrs. Compute Efficiency, Capacity, and Activity ratios.",
            "model_answer": "Efficiency Ratio = (4,500 / 4,000) × 100 = 112.5%. Capacity Ratio = (4,000 / 5,000) × 100 = 80%. Activity Ratio = (4,500 / 5,000) × 100 = 90% (= 112.5% × 80%).",
            "required_keywords": "112.5%, 80%, 90%, Efficiency, Capacity, Activity",
        },
        {
            "chapter": 13, "section_code": "COST-VAR-OH", "applicable_act": "Cost Accounting Standards",
            "title": "Variable & Fixed Overhead Variances (Expenditure, Volume, Efficiency, Capacity, Calendar)",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 3,
            "key_provisions": "Variable OH Variance = Recovered VOH (SH×SR) - Actual VOH = Expenditure Variance [(SR - AR)×AH] + Efficiency Variance [(SH - AH)×SR]. Fixed OH Variance = Recovered FOH (SH×SR) - Actual FOH = Expenditure Variance [Budgeted FOH - Actual FOH] + Volume Variance [(SH - BH)×SR]. FOH Volume Variance splits into: • Efficiency = (SH - AH)×SR • Capacity = (AH - Revised Budget Hrs)×SR • Calendar = (Revised BH - Original BH)×SR = (Actual Days - Budget Days)×Std FOH/day.",
            "thresholds": {"FOH Expenditure": "Budget FOH - Actual FOH", "FOH Volume": "(SH - BH) x SR", "FOH Calendar": "(Actual Days - Budget Days) x Daily Rate"},
            "common_mistakes": "Using FOH Recovery Rate per unit instead of per hour when computing Efficiency/Capacity variances, or forgetting sign convention (Standard/Recovered - Actual = +ve Favorable!).",
            "mnemonic": "Always Recovered minus Actual! FOH Volume = Eff + Cap + Cal!",
            "scenario_question": "Budgeted FOH = Rs. 1,00,000 for 5,000 budgeted hours (SR = Rs. 20/hr). Actual FOH = Rs. 1,04,000; Standard hours for actual output = 5,300 hours. Compute FOH Cost, Expenditure, and Volume variances.",
            "model_answer": "Recovered FOH = 5,300 × 20 = Rs. 1,06,000. FOH Cost Variance = 1,06,000 - 1,04,000 = Rs. 2,000 (F). Expenditure Variance = 1,00,000 - 1,04,000 = Rs. 4,000 (A). Volume Variance = (5,300 - 5,000) × 20 = Rs. 6,000 (F). Check: 4,000(A) + 6,000(F) = 2,000(F).",
            "required_keywords": "2,000, 4,000, 6,000, Volume, Expenditure",
        },
        {
            "chapter": 14, "section_code": "COST-KEY-FACTOR", "applicable_act": "Cost Accounting Standards",
            "title": "Marginal Costing Short-Term Decisions — Limiting/Key Factor, Make-or-Buy & Shutdown",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 3,
            "key_provisions": "Short-Term Managerial Decisions: (1) Limiting (Key) Factor (e.g., scarce machine hours or raw material): Rank products by Contribution PER UNIT OF KEY FACTOR (not contribution per unit or P/V ratio!). (2) Make or Buy: Compare Variable Cost to Make + Opportunity Cost of lost capacity vs Purchase Price (ignore unavoidable fixed costs). (3) Export / Special Order (spare capacity): Accept if Offer Price > Incremental Variable Cost (+ incremental specific fixed cost). (4) Shutdown Point = (Total Fixed Cost - Unavoidable/Shutdown Fixed Cost) / Contribution per unit.",
            "thresholds": {"Key Factor Rank": "Contribution / Limiting Factor", "Make vs Buy": "VC + Opp Cost vs Buy Price", "Shutdown Point": "(FC - Shutdown FC) / Contrib per unit"},
            "common_mistakes": "Ranking products by contribution per unit or P/V ratio when machine hours or material kg are scarce!",
            "mnemonic": "Scarce Resource -> Maximize Contribution PER Key Factor!",
            "scenario_question": "Product X gives Rs. 60 contribution using 3 machine hours; Product Y gives Rs. 50 contribution using 2 machine hours. Machine hours are limited to 1,000 hrs. Which product gets priority and why?",
            "model_answer": "Contribution per machine hour: Product X = 60/3 = Rs. 20/hr; Product Y = 50/2 = Rs. 25/hr. Product Y ranks FIRST because when machine hours are the limiting factor, ranking is based on contribution per unit of key factor.",
            "required_keywords": "20, 25, Product Y, machine hour, key factor",
        },
    ]
    for item in p4_sections:
        upsert_section(cur, p4_ch[item["chapter"]], item)

    # -------------------------------------------------------------------------
    # 4. EXPAND PAPER 5 (AUDITING AND ETHICS — ALL 11 CHAPTERS + ALL SAs)
    # -------------------------------------------------------------------------
    p5_id = subj_ids["PAPER_5"]
    p5_ch = {
        i: cur.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?", (p5_id, i)).fetchone()[0]
        for i in range(1, 12)
    }

    p5_sections = [
        {
            "chapter": 3, "section_code": "SA 240", "applicable_act": "Standards on Auditing (SAs)",
            "title": "Auditor's Responsibilities Relating to Fraud (Fraud Risk Factors & Sec 143(12) ADT-4)",
            "item_type": "SA", "exam_priority": "HIGH", "sort_order": 5,
            "key_provisions": "SA 240: Primary responsibility for fraud prevention/detection lies with Management & TCWG. Auditor obtains reasonable assurance that FS are free from material misstatement due to fraud or error (risk of non-detection of fraud is higher due to collusion/override, especially management fraud). Fraud Triangle: Incentive/Pressure, Opportunity, Rationalization. Two types of intentional misstatements: Fraudulent Financial Reporting & Misappropriation of Assets. Reporting u/s 143(12): >= Rs. 1 Crore to Central Govt electronically in Form ADT-4 (G.S.R. 359(E)); < Rs. 1 Crore to Audit Committee/Board.",
            "thresholds": {"Fraud Triangle": "Incentive, Opportunity, Rationalization", "Sec 143(12) Threshold": "Rs. 1 Crore -> Form ADT-4", "Board Reply Window": "45 days", "ADT-4 Filing": "15 days (electronic)"},
            "common_mistakes": "Confusing primary responsibility (Management/TCWG) with auditor's responsibility (reasonable assurance), or forgetting electronic ADT-4 update.",
            "mnemonic": "SA 240 = 2 Frauds (Reporting + Asset Theft) + 3 Triangle Sides + 1Cr ADT-4!",
            "scenario_question": "State the three elements of the Fraud Triangle under SA 240 and distinguish between the two types of intentional misstatements relevant to the auditor.",
            "model_answer": "Under SA 240, the Fraud Triangle comprises: (1) Incentive or Pressure, (2) Perceived Opportunity, and (3) Rationalization/Attitude. Two types of intentional misstatements are: Fraudulent Financial Reporting (manipulating accounts/omitting disclosures) and Misappropriation of Assets (embezzling cash, stealing inventory).",
            "required_keywords": "Incentive, Opportunity, Rationalization, Fraudulent Financial Reporting, Misappropriation",
        },
        {
            "chapter": 3, "section_code": "SA 250", "applicable_act": "Standards on Auditing (SAs)",
            "title": "Consideration of Laws & Regulations (Direct Effect vs Indirect Non-Compliance)",
            "item_type": "SA", "exam_priority": "MEDIUM", "sort_order": 6,
            "key_provisions": "SA 250 divides laws into two categories: (1) Direct Effect Laws (e.g., Tax laws, Companies Act provisions directly affecting FS amounts/disclosures): Auditor must obtain SAAE regarding compliance. (2) Other Laws (e.g., environmental, labour, safety licenses whose breach may impose material penalties/cease operations): Auditor performs specified procedures (inquiry with management/TCWG, inspecting correspondence with licensing/regulatory authorities) to identify non-compliance. If non-compliance is suspected: discuss with management/TCWG, evaluate impact on risk/written representations, report to regulatory authorities if legally mandated.",
            "thresholds": {"Direct Laws": "Obtain SAAE", "Other Laws": "Inquiry + Regulatory Correspondence", "Effect on Opinion": "SA 705 Qualified/Adverse if material"},
            "common_mistakes": "Assuming auditor must obtain full compliance SAAE for ALL laws (like pollution/factory laws)—for Category 2 laws, procedures are limited to inquiry and inspecting regulatory correspondence.",
            "mnemonic": "250 = Direct (Full SAAE) vs Indirect/Operational (Inquire + Inspect Notices)!",
            "scenario_question": "Distinguish the auditor's responsibility under SA 250 for laws having a direct effect on financial statement amounts versus other regulatory laws like environmental regulations.",
            "model_answer": "Under SA 250, for laws directly affecting material FS amounts/disclosures (e.g., tax and corporate laws), the auditor must obtain SAAE of compliance. For other laws (e.g., environmental/labour), responsibility is limited to performing specified audit procedures (management inquiry and inspecting correspondence with licensing authorities) to identify material non-compliance.",
            "required_keywords": "250, direct, SAAE, inquiry, correspondence",
        },
        {
            "chapter": 3, "section_code": "SA 402", "applicable_act": "Standards on Auditing (SAs)",
            "title": "Audit Considerations Relating to an Entity Using a Service Organisation (Type 1 vs Type 2)",
            "item_type": "SA", "exam_priority": "MEDIUM", "sort_order": 7,
            "key_provisions": "SA 402 applies when user entity outsources functions (like payroll, cloud IT, share registry) to a service organisation. User auditor obtains understanding of services & internal controls, and may use Service Auditor's reports: • Type 1 Report: Report on description AND design of controls AT A SPECIFIC DATE (cannot be used as evidence of operating effectiveness!). • Type 2 Report: Report on description, design AND OPERATING EFFECTIVENESS of controls OVER A SPECIFIED PERIOD (supports reducing control risk). User auditor NEVER refers to the service auditor's work in an unmodified report unless required by law.",
            "thresholds": {"Type 1 Report": "Design at specific date ONLY", "Type 2 Report": "Design + Operating Effectiveness over period", "Report Reference": "No mention in Unmodified Opinion"},
            "common_mistakes": "Relying on a Type 1 report to conclude that controls operated effectively throughout the year (only Type 2 covers operating effectiveness!).",
            "mnemonic": "Type 1 = Design at 1 Point; Type 2 = Tested Over Time (2nd step = Operating)!",
            "scenario_question": "Can a user auditor rely on a Type 1 report from a payroll service auditor as audit evidence that controls operated effectively throughout the year under SA 402?",
            "model_answer": "No. Under SA 402, a Type 1 report covers only the description and design of controls as of a specified date. To obtain audit evidence about the operating effectiveness of controls over a period, the user auditor requires a Type 2 report (or must perform tests of controls directly).",
            "required_keywords": "402, Type 1, design, specific date, Type 2, operating effectiveness",
        },
        {
            "chapter": 4, "section_code": "SA 540", "applicable_act": "Standards on Auditing (SAs)",
            "title": "Auditing Accounting Estimates & Related Disclosures (Estimation Uncertainty & Bias)",
            "item_type": "SA", "exam_priority": "MEDIUM", "sort_order": 8,
            "key_provisions": "SA 540 governs accounting estimates (bad debt provisions, warranty obligations, inventory obsolescence, fair values). Auditor evaluates: (1) How management makes estimates & underlying data/assumptions; (2) Subsequent events up to audit report date; (3) Testing management's method/developing an auditor's point estimate or range; (4) Reviewing prior-year estimates retrospectively for management bias; (5) Obtaining Written Representations on reasonableness of significant assumptions.",
            "thresholds": {"4 Core Responses": "Subsequent Events / Test Mgmt / Point Estimate / Controls", "Bias Check": "Retrospective review of prior estimates", "WR": "Required on significant assumptions"},
            "common_mistakes": "Skipping retrospective review of prior year's estimates—it is mandatory under SA 540 to detect management bias.",
            "mnemonic": "SA 540 Estimates = Review Past Bias + Test Method/Range + Check Subsequent Events!",
            "scenario_question": "List the four audit responses available under SA 540 when assessing risks of material misstatement for an accounting estimate like warranty provision.",
            "model_answer": "Under SA 540, the auditor performs one or more of: (1) Determine whether subsequent events up to the audit report date provide audit evidence, (2) Test how management made the estimate and its underlying data/assumptions, (3) Test operating effectiveness of controls over the estimate, (4) Develop an auditor's point estimate or range to evaluate management's estimate.",
            "required_keywords": "540, subsequent events, point estimate, range, management bias",
        },
        {
            "chapter": 5, "section_code": "CH5-FS-ITEMS", "applicable_act": "Auditing & ICAI Module",
            "title": "Audit of Items of Financial Statements — Assertions (Occurrence, Completeness, Existence, Valuation)",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Core Audit Assertions tested heavily in Paper 5 Ch 5: • Income Statement (Transactions): Occurrence (really happened), Completeness (all recorded), Accuracy, Cut-off (correct period), Classification. • Balance Sheet (Balances): Existence (physically exists), Rights & Obligations (entity owns/owes it), Completeness (no unrecorded liabilities), Valuation & Allocation (NRV/depreciation/impairment). • Key Checks: PPE (Title deeds, physical verification, AS 10 capitalization vs repairs), Inventory (SA 501 count, AS 2 lower of cost/NRV), Trade Receivables (Ageing, SA 505 confirmation, ECL/provision), Borrowings (Charge registration u/s 77, debt covenants).",
            "thresholds": {"BS Assertions": "Existence, Rights, Completeness, Valuation", "P&L Assertions": "Occurrence, Completeness, Accuracy, Cut-off, Class", "Inventory Rule": "Lower of Cost or NRV (AS 2)"},
            "common_mistakes": "Mixing up Existence (for Balance Sheet assets) with Occurrence (for P&L transactions like Sales/Purchases).",
            "mnemonic": "P&L = O-C-A-C-C (Occurrence); BS = E-R-C-V (Existence & Valuation)!",
            "scenario_question": "Distinguish between the Occurrence assertion and the Existence assertion in Financial Statement Audit (Chapter 5), giving one procedure each for Sales and Inventory.",
            "model_answer": "Occurrence applies to P&L transactions/events (verifying that recorded sales actually happened and belong to the entity—tested via sales invoices, dispatch/e-way bills, and customer acknowledgements). Existence applies to Balance Sheet balances (verifying that recorded inventory physically exists at year-end—tested via physical inventory count under SA 501).",
            "required_keywords": "Occurrence, Existence, P&L, Balance Sheet, SA 501, dispatch",
        },
        {
            "chapter": 7, "section_code": "SA 710 & SA 720", "applicable_act": "Standards on Auditing (SAs)",
            "title": "Comparative Information (SA 710) & Other Information in Annual Report (SA 720)",
            "item_type": "SA", "exam_priority": "HIGH", "sort_order": 5,
            "key_provisions": "SA 710: Two reporting frameworks: (1) Corresponding Figures (prior period numbers are part of current FS; audit opinion refers ONLY to current period unless prior misstatement unresolved/prior unaudited -> Other Matter para); (2) Comparative Financial Statements (audit opinion refers to EACH period presented). SA 720 (Revised): Auditor reads 'Other Information' (Board Report, MD&A, CSR, Chairman's message) for material inconsistency with FS or auditor's knowledge. Dedicated 'Other Information' section is mandatory in Auditor's Report of listed entities (and others where obtained before report date) stating no assurance is expressed on it.",
            "thresholds": {"SA 710 Frameworks": "Corresponding Figures vs Comparative FS", "Prior Unaudited": "Other Matter Para", "SA 720 Section": "Separate 'Other Information' Para"},
            "common_mistakes": "Stating that the auditor expresses an audit opinion on the Board's Report under SA 720—the auditor only reads it for material inconsistency and disclaims assurance.",
            "mnemonic": "710 = Past Numbers (Corresponding = Current Opinion only); 720 = Board Report Read & Compare!",
            "scenario_question": "If the prior year's financial statements were audited by a predecessor auditor, what disclosure is required in the current year's Auditor's Report under SA 710 (Corresponding Figures)?",
            "model_answer": "Under SA 710, the auditor includes an Other Matter Paragraph stating: (a) that the financial statements of the prior period were audited by a predecessor auditor, (b) the type of opinion expressed (and reasons if modified), and (c) the date of that report.",
            "required_keywords": "710, Other Matter, predecessor auditor, opinion, date",
        },
        {
            "chapter": 8, "section_code": "SA 600 & SA 620", "applicable_act": "Standards on Auditing (SAs)",
            "title": "Using Work of Another Auditor (SA 600) & Using Work of an Auditor's Expert (SA 620)",
            "item_type": "SA", "exam_priority": "MEDIUM", "sort_order": 5,
            "key_provisions": "SA 600 (Branch/Component Auditors): Principal auditor evaluates professional competence of other auditor (if ICAI member, competence is generally presumed unless doubts exist), advises on significant accounting/auditing/reporting requirements, and states the division of responsibility (assets/revenue audited by other auditor) in an Other Matter paragraph. SA 620 (Auditor's Expert — actuarial, valuation, engineering, legal): Auditor assesses competence, capabilities, and objectivity (COI) of expert; agrees scope/confidentiality in writing; evaluates adequacy of expert's findings. Auditor retains SOLE responsibility for the audit opinion and never references an expert in an unmodified report.",
            "thresholds": {"SA 600": "Other Auditor -> Division in Other Matter", "SA 620": "Auditor's Expert -> Sole Responsibility", "Expert Check": "Competence, Capability, Objectivity"},
            "common_mistakes": "Referencing the Auditor's Expert in an unmodified audit report (prohibited under SA 620, whereas SA 600 division of responsibility IS disclosed in Other Matter para).",
            "mnemonic": "600 = Branch Auditor (Share division in OMP); 620 = Expert (Never share responsibility!)",
            "scenario_question": "While auditing an insurance company, the statutory auditor engages an independent actuary to verify IBNR reserves. Can the auditor name the actuary in an unmodified audit report to reduce liability?",
            "model_answer": "No. Under SA 620, the auditor has sole responsibility for the audit opinion expressed, and that responsibility is not reduced by using an auditor's expert. The auditor must NOT refer to the work of an expert in an auditor's report containing an unmodified opinion unless required by law.",
            "required_keywords": "620, sole responsibility, unmodified, refer, expert",
        },
        {
            "chapter": 9, "section_code": "CH9-GOVT-NGO-ENTITIES", "applicable_act": "Auditing & ICAI Module",
            "title": "Audit of Special Entities — Government Audit (CAG), NGOs, LLPs, Hotels, Hospitals & Cinema",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Special Entity Audit Focus (Chapter 9): • Government Audit (CAG Art 148-151): Expenditure Audit covers (1) Audit against Rules & Orders, (2) Audit of Sanctions, (3) Audit against Provision of Funds, (4) Propriety Audit (wisdom, faithfulness & economy — no waste/private gain!), (5) Performance Audit (3Es: Economy, Efficiency, Effectiveness). • LLP Audit: Mandatory if Turnover > Rs. 40 Lakh OR Contribution > Rs. 25 Lakh (Form 8/11). • NGOs: Corpus vs earmarked grants, 80G/12AB compliance, FCRA foreign contributions. • Hospitals/Hotels/Cinema: Daily occupancy/room tariffs, advance bookings, entertainment tax/GST reconciliation, free bed charity compliance.",
            "thresholds": {"LLP Audit Trigger": "Turnover > 40L OR Contrib > 25L", "Performance Audit": "3 Es (Economy, Efficiency, Effectiveness)", "Propriety Audit": "Public interest, no extravagance"},
            "common_mistakes": "Writing 'AND' instead of 'OR' for LLP audit limits (Turnover > Rs. 40L OR Contribution > Rs. 25L triggers LLP audit!).",
            "mnemonic": "CAG = RSF-PP (Rules, Sanctions, Funds, Propriety, 3E Performance); LLP = 40L/25L OR!",
            "scenario_question": "What are the five limbs of Expenditure Audit in Government Audit, and when is statutory audit mandatory for an LLP?",
            "model_answer": "Five limbs of Government Expenditure Audit are: (1) Audit against Rules & Orders, (2) Audit of Sanctions, (3) Audit against Provision of Funds, (4) Propriety Audit, and (5) Performance Audit (Economy, Efficiency, Effectiveness). For an LLP, statutory audit is mandatory if turnover exceeds Rs. 40 Lakh OR capital contribution exceeds Rs. 25 Lakh in a financial year.",
            "required_keywords": "Propriety, Performance, Sanctions, 40 Lakh, 25 Lakh, OR",
        },
        {
            "chapter": 10, "section_code": "CH10-BANK-NPA-CRAR", "applicable_act": "RBI & Banking Reg Act",
            "title": "Audit of Banks — 90-Day NPA Classification, Asset Provisioning, Drawing Power & LFAR",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "RBI Prudential Norms for Bank Audit: • NPA Definition: Interest/principal overdue > 90 days (Term Loan); Cash Credit/OD 'out of order' (outstanding > sanctioned/DP continuously for 90 days, or credits in 90 days insufficient to cover interest debited); Bills purchased/discounted overdue > 90 days; Agri loans: 2 crop seasons (short duration) or 1 crop season (long duration). • Asset Categories & Provisioning: Standard (0.25%/0.40%/1%/2%), Sub-Standard (<=12 months as NPA: 15% secured, 25% unsecured), Doubtful D1 (up to 1 yr: 25% sec), D2 (1–3 yrs: 40% sec), D3 (>3 yrs: 100%), Loss (100%). Unsecured portion of Doubtful = 100%! • Income Recognition: Recognise interest on NPA ONLY on cash/realisation basis. • Drawing Power = Eligible Stock + Debtors (net of creditors) less Stipulated Margin. • Long Form Audit Report (LFAR) submitted alongside statutory report.",
            "thresholds": {"NPA Overdue": "> 90 days", "Sub-Standard": "15% Sec / 25% Unsec", "Doubtful D1/D2/D3": "25% / 40% / 100% Sec (100% Unsec)", "Loss Asset": "100%"},
            "common_mistakes": "Applying 25%/40% provisioning to the UNSECURED portion of a Doubtful asset (the unsecured portion is ALWAYS 100% provided!), or recognising accrued interest on NPA accounts.",
            "mnemonic": "90d NPA -> Sub(15/25) -> D1(25) D2(40) D3(100) -> Unsecured ALWAYS 100%!",
            "scenario_question": "A Doubtful-2 (D2) advance has outstanding balance of Rs. 10,00,000 and realizable security value of Rs. 6,00,000. Compute the required RBI provision.",
            "model_answer": "Secured portion = Rs. 6,00,000 -> D2 rate 40% = Rs. 2,40,000. Unsecured portion = Rs. 4,00,000 -> 100% = Rs. 4,00,000. Total Provision Required = Rs. 6,40,000.",
            "required_keywords": "40%, 2,40,000, 100%, 4,00,000, 6,40,000",
        },
        {
            "chapter": 11, "section_code": "CH11-ETHICS-THREATS", "applicable_act": "ICAI Code of Ethics",
            "title": "Code of Ethics — 5 Fundamental Principles & 5 Threats to Auditor Independence",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "5 Fundamental Principles (ICAI Code of Ethics): (1) Integrity, (2) Objectivity, (3) Professional Competence & Due Care, (4) Confidentiality, (5) Professional Behaviour. Independence = Independence of Mind + Independence in Appearance. 5 Threats to Independence: • Self-Interest Threat (financial stake, overdue fees, contingent fees) • Self-Review Threat (auditing accounts/systems one's own firm designed) • Advocacy Threat (promoting client's shares or acting as legal advocate in court) • Familiarity Threat (close relative as director/CFO, long association) • Intimidation Threat (threat of replacement/litigation).",
            "thresholds": {"Principles": "5 (I-O-C-C-P)", "Threats": "5 (SI, SR, Adv, Fam, Intim)", "Independence": "Mind + Appearance"},
            "common_mistakes": "Confusing Self-Review (checking your own valuation/bookkeeping) with Advocacy (promoting client's shares or legal defense).",
            "mnemonic": "Principles: I-O-PCC-B; Threats: S-S-A-F-I (Self-Int, Self-Rev, Adv, Fam, Intim)!",
            "scenario_question": "An audit firm prepared the financial statements and tax computation of a company and is now appointed as its statutory auditor. Identify the primary threat to independence and state the two dimensions of independence.",
            "model_answer": "This creates a Self-Review Threat (evaluating judgments/figures prepared by the firm itself). Independence has two dimensions: Independence of Mind (state of mind free from bias) and Independence in Appearance (avoiding facts that would lead a reasonable third party to doubt objectivity).",
            "required_keywords": "Self-Review, Independence of Mind, Independence in Appearance",
        },
    ]
    for item in p5_sections:
        upsert_section(cur, p5_ch[item["chapter"]], item)

    # -------------------------------------------------------------------------
    # 5. STANDARDIZE & EXPAND PAPER 6A (FINANCIAL MANAGEMENT — ALL 9 CHAPTERS)
    # -------------------------------------------------------------------------
    p6a_id = subj_ids["PAPER_6A"]
    p6a_titles = {
        1: "Chapter 1: Scope and Objectives of Financial Management",
        2: "Chapter 2: Types of Financing (Debt, Equity, Lease & Venture Capital)",
        3: "Chapter 3: Financial Analysis and Planning — Ratio Analysis",
        4: "Chapter 4: Cost of Capital (Ke, Kd, Kp, WACC)",
        5: "Chapter 5: Financing Decisions — Capital Structure (NI, NOI, MM, EBIT-EPS)",
        6: "Chapter 6: Financing Decisions — Leverages (DOL, DFL, DCL)",
        7: "Chapter 7: Investment Decisions — Capital Budgeting (NPV, IRR, PI, MIRR)",
        8: "Chapter 8: Dividend Decisions (Walter, Gordon & Modigliani-Miller)",
        9: "Chapter 9: Management of Working Capital (Cash, Inventory, Receivables, MPBF)",
    }
    p6a_ch = {num: upsert_chapter(cur, p6a_id, num, title) for num, title in p6a_titles.items()}

    # Relocate existing FM rows into their true Study Material chapters
    for code, tgt in [
        ("FM-WACC-CORE", p6a_ch[4]),
        ("FM-LEVERAGE-CORE", p6a_ch[6]),
        ("FM-LEVERAGES", p6a_ch[6]),
        ("FM-CAPBUD-EVAL", p6a_ch[7]),
        ("FM-CAPBUDGET", p6a_ch[7]),
        ("FM-CAP-RATION-LEASE", p6a_ch[7]),
        ("FM-DIVIDEND-MODELS", p6a_ch[8]),
        ("FM-WORKING-CAPITAL", p6a_ch[9]),
    ]:
        cur.execute(
            "UPDATE sections SET chapter_id = ? WHERE section_code = ? AND chapter_id IN (SELECT id FROM chapters WHERE subject_id = ?)",
            (tgt, code, p6a_id),
        )

    p6a_sections = [
        {
            "chapter": 1, "section_code": "FM-SCOPE-WEALTH", "applicable_act": "Financial Management Frameworks",
            "title": "Wealth Maximization vs Profit Maximization & Agency Problem",
            "item_type": "CONCEPT", "exam_priority": "MEDIUM", "sort_order": 1,
            "key_provisions": "Two primary FM objectives: Profit Maximization (ignores timing/TVM, ignores risk, ambiguous definition) vs WEALTH MAXIMIZATION (maximizing Market Value of Equity = NPV of future cash flows; considers both timing & risk). Three core FM decisions: Financing (capital mix), Investment (capital budgeting), Dividend (retention vs payout). Agency Problem: conflict between Shareholders (Principals) and Managers (Agents), mitigated via ESOPs, performance-linked pay, independent board audit, and takeover threats.",
            "thresholds": {"Primary Goal": "Shareholder Wealth Maximization", "3 Core Decisions": "Financing, Investment, Dividend", "Agency Solution": "ESOPs + Governance"},
            "common_mistakes": "Stating Profit Maximization is the superior goal (Wealth Maximization is always superior because it accounts for Time Value of Money and Risk).",
            "mnemonic": "Wealth > Profit because Wealth counts Time + Risk!",
            "scenario_question": "Explain why Wealth Maximization is preferred over Profit Maximization as the primary objective of Financial Management.",
            "model_answer": "Wealth Maximization (maximizing share market value) is superior because it: (1) accounts for Time Value of Money (cash flows today > later), (2) incorporates business and financial risk via the discount rate, (3) uses unambiguous cash flows rather than manipulable accounting profits, and (4) aligns with long-term sustainability.",
            "required_keywords": "Time Value of Money, risk, cash flows, Wealth Maximization",
        },
        {
            "chapter": 2, "section_code": "FM-FINANCING-SOURCES", "applicable_act": "Financial Management Frameworks",
            "title": "Sources of Finance — Equity, Preference, Debentures, Euro/Masala Bonds, Lease & Seed/VC",
            "item_type": "CONCEPT", "exam_priority": "MEDIUM", "sort_order": 1,
            "key_provisions": "Long-Term Sources: Equity (residual ownership, non-tax-deductible dividend), Preference Shares (fixed dividend, cumulative/convertible), Debentures/Bonds (tax-shielded interest, Deep Discount/Zero Coupon, Convertible). Lease Financing: Operating Lease (short-term, cancellable, lessor bears obsolescence) vs Finance Lease (long-term, non-cancellable, lessee bears maintenance & risks). International Sources: ADR/GDR, ECBs, Foreign Currency Convertible Bonds (FCCBs), Masala Bonds (Rupee-denominated offshore bonds—investor bears currency risk!). Bridge Finance & Venture Capital stages.",
            "thresholds": {"Tax Shield Source": "Debt Interest ONLY", "Masala Bond Risk": "Currency risk on Foreign Investor", "Operating Lease": "Cancellable, short-term"},
            "common_mistakes": "Stating the Indian issuer bears exchange-rate risk on Masala Bonds (because Masala Bonds are Rupee-denominated, the foreign investor bears the currency risk!).",
            "mnemonic": "Debt = Tax Shield; Masala Bond = Rupee (Investor holds FX risk)!",
            "scenario_question": "Distinguish between an Operating Lease and a Finance Lease, and state who bears foreign exchange risk in Masala Bonds.",
            "model_answer": "In an Operating Lease, the term is shorter than asset life, cancellable, and maintenance/obsolescence rests on the lessor; in a Finance Lease, it is non-cancellable over substantially the whole useful life and the lessee bears maintenance and risks/rewards. In Masala Bonds (Rupee-denominated), the foreign investor bears the currency risk.",
            "required_keywords": "Operating Lease, Finance Lease, cancellable, Masala, foreign investor",
        },
        {
            "chapter": 3, "section_code": "FM-RATIOS-DUPONT", "applicable_act": "Financial Management Formulas",
            "title": "Ratio Analysis Master Formulas — Liquidity, Solvency, Activity, Profitability & DuPont",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Core Ratios: • Current Ratio = CA/CL (Ideal 2:1); Quick Ratio = (CA - Inventory - Prepaid)/CL (Ideal 1:1). • Proprietary Ratio = Equity/Total Assets; Debt-Equity = Debt/Equity; Interest Coverage = EBIT/Interest; DSCR = (PAT + Depr + Interest) / (Interest + Principal Instalment). • Inventory Turnover = COGS/Avg Inv; Debtors Turnover = Credit Sales/Avg Debtors (Avg Collection = 365 / DTO). • ROE (DuPont 3-Step) = Net Profit Margin (PAT/Sales) × Asset Turnover (Sales/Assets) × Equity Multiplier (Assets/Equity). • Capital Gearing = (Pref Cap + Debt) / Equity.",
            "thresholds": {"Ideal Current / Quick": "2:1 / 1:1", "DuPont ROE": "NP Margin x Asset Turn x Eq Mult", "DSCR": "(PAT+Depr+Int)/(Int+Principal)"},
            "common_mistakes": "Using Sales instead of COGS in Inventory Turnover, or forgetting to add back Depreciation AND Interest in DSCR numerator!",
            "mnemonic": "DuPont = Margin × Turnover × Leverage; DSCR adds Depr+Int to PAT!",
            "scenario_question": "A firm has Net Profit Margin of 8%, Asset Turnover of 1.5 times, and Equity Multiplier (Total Assets / Equity) of 2.0. Compute Return on Equity (ROE) using the DuPont framework.",
            "model_answer": "Under the 3-step DuPont identity: ROE = Net Profit Margin × Asset Turnover × Equity Multiplier = 8% × 1.5 × 2.0 = 24%.",
            "required_keywords": "24%, Net Profit Margin, Asset Turnover, Equity Multiplier",
        },
        {
            "chapter": 5, "section_code": "FM-CAP-STRUCTURE", "applicable_act": "Financial Management Formulas",
            "title": "Capital Structure Theories (NI, NOI, Traditional, MM) & EBIT-EPS Indifference Point",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Capital Structure Theories: • Net Income (NI) Approach (Durand): Ke and Kd stay constant -> increasing debt LOWERS WACC and MAXIMIZES Firm Value (100% debt optimal). • Net Operating Income (NOI) & MM (Without Taxes): WACC & Firm Value stay CONSTANT regardless of leverage (Ke rises linearly to offset cheaper debt). • MM (With Corporate Tax t): Value of Levered Firm (VL) = Value of Unlevered Firm (VU) + (Debt × Tax Rate t) — tax shield adds value! • EBIT-EPS Indifference Point: [(EBIT - I1)(1-t) - PD1] / N1 = [(EBIT - I2)(1-t) - PD2] / N2. (Above Indifference EBIT -> choose higher-debt plan!).",
            "thresholds": {"NI Approach": "More Debt -> Higher Value", "NOI / MM (No Tax)": "Value Independent of Debt", "MM (With Tax)": "VL = VU + (D x t)", "Above Indiff EBIT": "Choose Higher Fixed-Charge Plan"},
            "common_mistakes": "Choosing the lower-debt plan when expected EBIT is ABOVE the Indifference Point (higher EBIT magnifies EPS faster in the higher-leverage plan!).",
            "mnemonic": "NI = Debt Wins; NOI/MM0 = Irrelevant; MM-Tax = VU + Dt; Above Indiff = Debt!",
            "scenario_question": "Under Modigliani-Miller (MM) with corporate taxes (tax rate 30%), an unlevered firm has Value Rs. 100 Lakh. If it introduces Rs. 40 Lakh of permanent debt, compute the Value of the Levered Firm.",
            "model_answer": "Under MM with corporate taxes: VL = VU + (Debt × Tax Rate) = Rs. 100 Lakh + (Rs. 40 Lakh × 30%) = Rs. 100 Lakh + Rs. 12 Lakh = Rs. 112 Lakh.",
            "required_keywords": "112, VU, Debt, Tax Rate, 12 Lakh",
        },
        {
            "chapter": 9, "section_code": "FM-CASH-INV-CREDIT", "applicable_act": "Financial Management Formulas",
            "title": "Working Capital Sub-Units — Baumol Cash Model, Miller-Orr & Credit Policy Evaluation",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Cash Management: • Baumol Model Optimum Cash Balance (C) = sqrt((2 × A × T) / H), where A = Annual Cash Need, T = Transaction Cost per conversion, H = Holding/Opportunity Cost (interest rate). • Miller-Orr Model (uncertain cash flows): Spread (Z) = 3 × [ (3/4 × b × variance) / i ]^(1/3); Upper Limit = Lower Limit + Spread; Return Point = Lower Limit + (Spread / 3). • Receivables/Credit Policy: Compare Incremental Contribution on extra sales LESS Incremental Variable Cost, Bad Debts, Cash Discount, and Opportunity Cost on Receivables Investment (at Cost, NOT Selling Price!).",
            "thresholds": {"Baumol Cash": "sqrt(2AT / H)", "Miller-Orr Return": "Lower Limit + 1/3 Spread", "Receivables Inv Basis": "Cost of Sales (VC + FC if any)"},
            "common_mistakes": "Computing opportunity cost of receivables on Credit Sales (Selling Price) instead of Cost of Sales (Total Cost / Variable Cost)!",
            "mnemonic": "Baumol = Cash EOQ; Miller-Orr = Lower + 1/3 Spread; Debtors Inv @ COST!",
            "scenario_question": "Annual cash requirement is Rs. 12,00,000, conversion cost per transaction is Rs. 150, and marketable securities yield 10% p.a. Compute optimal cash withdrawal size under Baumol's Model.",
            "model_answer": "Under Baumol's Model: C = sqrt((2 × 12,00,000 × 150) / 0.10) = sqrt(3,60,00,00,000) = Rs. 60,000 per withdrawal (20 conversions per year).",
            "required_keywords": "60,000, Baumol, sqrt, 0.10",
        },
    ]
    for item in p6a_sections:
        upsert_section(cur, p6a_ch[item["chapter"]], item)

    # -------------------------------------------------------------------------
    # 6. STANDARDIZE & EXPAND PAPER 6B (STRATEGIC MANAGEMENT — ALL 5 CHAPTERS)
    # -------------------------------------------------------------------------
    p6b_id = subj_ids["PAPER_6B"]
    p6b_titles = {
        1: "Chapter 1: Introduction to Strategic Management",
        2: "Chapter 2: Strategic Analysis — External Environment",
        3: "Chapter 3: Strategic Analysis — Internal Environment",
        4: "Chapter 4: Strategic Choices (Ansoff, BCG, ADL, GE, Porter & Blue Ocean)",
        5: "Chapter 5: Strategy Implementation and Evaluation",
    }
    p6b_ch = {num: upsert_chapter(cur, p6b_id, num, title) for num, title in p6b_titles.items()}

    # Relocate existing SM rows into their exact ICAI SM Study Material chapters
    for code, tgt in [
        ("SM-PORTER-5F", p6b_ch[2]),
        ("SM-COMPETITIVE", p6b_ch[2]),
        ("SM-CORE-COMPETENCE", p6b_ch[3]),
        ("SM-PORTFOLIO-MATRICES", p6b_ch[4]),
        ("SM-PORTFOLIO", p6b_ch[4]),
        ("SM-BLUE-OCEAN", p6b_ch[4]),
        ("SM-LEWIN-CHANGE", p6b_ch[5]),
        ("SM-IMPLEMENT-CONTROL", p6b_ch[5]),
    ]:
        cur.execute(
            "UPDATE sections SET chapter_id = ? WHERE section_code = ? AND chapter_id IN (SELECT id FROM chapters WHERE subject_id = ?)",
            (tgt, code, p6b_id),
        )

    p6b_sections = [
        {
            "chapter": 1, "section_code": "SM-INTENT-LEVELS", "applicable_act": "Strategic Management Frameworks",
            "title": "Strategic Intent (Vision, Mission, Goals, Objectives) & Three Levels of Strategy",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 1,
            "key_provisions": "Strategic Intent answers 'what an organization strives for': • Vision: Future desired destination ('Where we want to go'). • Mission: Fundamental purpose & business scope ('Who we are and what we do'). • Goals (open-ended) vs Objectives (time-bound, SMART). • Three Strategy Levels: (1) Corporate Level (Board/CEO — portfolio, diversification, expansion/retrenchment); (2) Business/SBU Level (Divisional Heads — how to compete in a specific market via Cost Leadership/Differentiation); (3) Functional Level (Finance, HR, Ops, Marketing — operational execution). Proactive (planned) vs Reactive (adaptive) strategy.",
            "thresholds": {"Intent Hierarchy": "Vision -> Mission -> Goals -> Objectives", "3 Levels": "Corporate -> Business (SBU) -> Functional", "Proactive vs Reactive": "Crafted vs Adaptive"},
            "common_mistakes": "Confusing Vision (future aspiration) with Mission (current purpose & customer scope), or placing SBU competitive strategy at Corporate level.",
            "mnemonic": "V-M-G-O; Corp = Which Business, SBU = How to Win, Func = Daily Work!",
            "scenario_question": "Distinguish between Corporate-level, Business-level (SBU), and Functional-level strategies with an example of a decision made at each level.",
            "model_answer": "Corporate-level strategy (CEO/Board) decides portfolio scope—which businesses to enter or exit (e.g., entering EV manufacturing). Business-level (SBU head) decides how to compete inside one industry (e.g., Cost Leadership vs Differentiation). Functional-level (Finance/HR/Ops heads) executes tactical efficiency within departments.",
            "required_keywords": "Corporate, Business, SBU, Functional, portfolio, compete",
        },
        {
            "chapter": 2, "section_code": "SM-PESTLE-GLOBAL", "applicable_act": "Strategic Management Frameworks",
            "title": "PESTLE Analysis, Key Success Factors (KSF), Product Life Cycle & Globalisation Drivers",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "External Environment Analysis: • PESTLE: Political (stability, policy), Economic (GDP, inflation, interest), Social (demographics, lifestyle), Technological (AI, automation), Legal (regulations, taxes), Environmental (sustainability, carbon rules). • Product Life Cycle (PLC): Introduction (slow growth, high marketing), Growth (rapid sales, new rivals), Maturity (price competition, saturation), Decline (harvest/divest). • Key Success Factors (KSFs): 3–5 capabilities determining competitive survival in an industry. • Strategic Group Mapping plots rivals on two dimensions (e.g., Price vs Quality) to spot whitespace & direct competitors.",
            "thresholds": {"PESTLE": "6 Macro Forces", "PLC Stages": "Intro -> Growth -> Maturity -> Decline", "Strategic Group Map": "Rivals with similar strategies"},
            "common_mistakes": "Treating competitors in DIFFERENT strategic groups as direct rivals instead of firms inside the same strategic group.",
            "mnemonic": "PESTLE = Macro; PLC = I-G-M-D; Strategic Map = Who Competes Directly!",
            "scenario_question": "How does Strategic Group Mapping help a company evaluate external industry competition beyond Porter's Five Forces?",
            "model_answer": "Strategic Group Mapping groups industry rivals with similar competitive approaches (e.g., price tier, geographic reach, product breadth) on a two-axis map. It reveals who the closest direct rivals are, which strategic space is overcrowded, and where profitable market whitespace exists.",
            "required_keywords": "Strategic Group Mapping, similar, rivals, direct competitors, whitespace",
        },
        {
            "chapter": 3, "section_code": "SM-SWOT-DRIVERS", "applicable_act": "Strategic Management Frameworks",
            "title": "Stakeholder Analysis (Mendelow Matrix), Strategic Drivers & SWOT / TOWS Matrix",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Internal & Stakeholder Analysis: • Mendelow's Power-Interest Matrix: High Power + High Interest = Key Players (Manage Closely); High Power + Low Interest = Keep Satisfied; Low Power + High Interest = Keep Informed; Low/Low = Minimal Effort. • Four Strategic Drivers (Sep 2026 RTP!): Industry & Markets, Products & Services, Customers, Channels. • SWOT Analysis matches Internal Strengths/Weaknesses with External Opportunities/Threats (SO Maxi-Maxi, WO Mini-Maxi, ST Maxi-Mini, WT Mini-Mini).",
            "thresholds": {"Mendelow High/High": "Manage Closely (Key Players)", "Mendelow High/Low": "Keep Satisfied", "4 Strategic Drivers": "Industry/Markets, Products, Customers, Channels"},
            "common_mistakes": "Classifying Opportunities/Threats as Internal factors (S & W are Internal; O & T are External!).",
            "mnemonic": "Mendelow: H/H Close, H/L Satisfied, L/H Informed, L/L Minimal; Drivers = I-P-C-C!",
            "scenario_question": "Using Mendelow's Stakeholder Matrix, how should management engage a major institutional investor (High Power, High Interest) versus a local community activist group (Low Power, High Interest)?",
            "model_answer": "Under Mendelow's Matrix, the major institutional investor (High Power, High Interest) is a Key Player requiring 'Manage Closely' engagement, while the community group (Low Power, High Interest) falls in 'Keep Informed' via transparent updates.",
            "required_keywords": "Mendelow, Manage Closely, Key Player, Keep Informed",
        },
        {
            "chapter": 4, "section_code": "SM-GRAND-GENERIC", "applicable_act": "Strategic Management Frameworks",
            "title": "Grand Strategies (Stability, Expansion, Retrenchment/Turnaround) & Porter's Generic Strategies",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 3,
            "key_provisions": "Glueck & Jauch's Grand Strategies: (1) Stability (no-change, cautious pause); (2) Expansion via Concentration (Ansoff) OR Diversification (Vertically Integrated Forward/Backward, Concentric/Related, Conglomerate/Unrelated), Mergers/Acquisitions & Strategic Alliances; (3) Retrenchment: Turnaround (internal recovery when sick), Divestment (sell a unit), Liquidation (last resort). • Porter's Generic Strategies: Cost Leadership (broad low cost), Differentiation (broad unique value), Focused Cost Leadership, Focused Differentiation (narrow niche — tested in Sep 2026 RTP!). Beware getting 'Stuck in the Middle'!",
            "thresholds": {"Diversification Types": "Vertical, Concentric, Conglomerate", "Retrenchment": "Turnaround -> Divestment -> Liquidation", "Porter Generic": "Cost / Diff / Focused Cost / Focused Diff"},
            "common_mistakes": "Confusing Concentric (technologically/market-related) with Conglomerate (completely unrelated) diversification, or confusing Turnaround (saving business) with Divestment (selling a unit).",
            "mnemonic": "S-E-R (Stability, Expansion, Retrenchment); Concentric = Related, Conglomerate = Unrelated!",
            "scenario_question": "A steel manufacturer acquires an iron-ore mine and a steel retail chain. Identify both integration strategies, and distinguish Concentric from Conglomerate diversification.",
            "model_answer": "Acquiring the iron-ore mine is Backward Vertical Integration (controlling raw input), while acquiring the retail chain is Forward Vertical Integration (reaching end customer). Concentric diversification adds new products linked to existing technology/markets, whereas Conglomerate diversification enters completely unrelated industries.",
            "required_keywords": "Backward, Forward, Concentric, related, Conglomerate, unrelated",
        },
        {
            "chapter": 5, "section_code": "SM-BSC-LEADERSHIP", "applicable_act": "Strategic Management Frameworks",
            "title": "Balanced Scorecard (4 Perspectives), Transformational vs Transactional Leadership & Digital Change",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 3,
            "key_provisions": "Strategy Implementation & Evaluation: • Kaplan & Norton Balanced Scorecard (4 Perspectives): (1) Financial, (2) Customer, (3) Internal Business Processes, (4) Learning & Growth. • Strategic Leadership (Sep 2026 RTP!): Transactional Leadership (systems, compliance, explicit rewards & penalties in stable environments) vs Transformational Leadership (charisma, inspiration, intellectual stimulation for turbulent change). • Strategy-Structure Fit (Chandler: 'Structure follows Strategy' — Functional -> Divisional -> SBU -> Matrix -> Hourglass/Network).",
            "thresholds": {"Balanced Scorecard": "Financial, Customer, Internal, Learning & Growth", "Chandler Rule": "Structure follows Strategy", "Leadership": "Transactional vs Transformational"},
            "common_mistakes": "Limiting performance evaluation to Financial ratios alone—Balanced Scorecard requires all four perspectives.",
            "mnemonic": "BSC = F-C-I-L; Chandler = Structure Follows Strategy!",
            "scenario_question": "Name the four perspectives of Kaplan & Norton's Balanced Scorecard and distinguish Transactional from Transformational Strategic Leadership.",
            "model_answer": "The four Balanced Scorecard perspectives are Financial, Customer, Internal Business Processes, and Learning & Growth. Transactional leadership focuses on operational efficiency, rules, and reward/penalty compliance, whereas Transformational leadership uses vision, charisma, and intellectual stimulation to drive major organizational change.",
            "required_keywords": "Financial, Customer, Internal, Learning, Transactional, Transformational",
        },
    ]
    for item in p6b_sections:
        upsert_section(cur, p6b_ch[item["chapter"]], item)

    # -------------------------------------------------------------------------
    # 7. ENRICH PAPER 1 (ADVANCED ACCOUNTING — COMPANY ACCOUNTS & STANDARDS)
    # -------------------------------------------------------------------------
    p1_id = subj_ids["PAPER_1"]
    p1_ch = {
        i: cur.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?", (p1_id, i)).fetchone()[0]
        for i in range(1, 12)
    }

    p1_sections = [
        {
            "chapter": 3, "section_code": "AS 25", "applicable_act": "Accounting Standards",
            "title": "Interim Financial Reporting — Discrete vs Integral View & Minimum Components",
            "item_type": "AS", "exam_priority": "MEDIUM", "sort_order": 7,
            "key_provisions": "AS 25 does not mandate WHO must publish interim reports (SEBI LODR mandates quarterly results for listed entities), only HOW if published. Minimum components: Condensed BS, Condensed P&L, Condensed Cash Flow, Selected Explanatory Notes. Measurement: Same accounting policies as annual FS. Uses Discrete Approach for revenues/costs (no smoothing of seasonal revenues; year-end costs like bonus/volume discounts anticipated only if reliably estimable; income tax computed using estimated weighted-average annual effective tax rate!).",
            "thresholds": {"Tax Rate Basis": "Estimated Annual Effective Tax Rate", "Comparative BS": "As of immediately preceding FY end", "Comparative P&L": "Current + YTD + Prior same period"},
            "common_mistakes": "Spreading seasonal revenues evenly across quarters (AS 25 prohibits deferring/anticipating seasonal revenues) or using quarter-specific tax slabs instead of annual effective tax rate.",
            "mnemonic": "AS 25 = Condensed 4 + Annual Effective Tax + No Seasonal Smoothing!",
            "scenario_question": "How is income tax expense computed in Q1 interim financial statements under AS 25 when corporate profits vary across quarters?",
            "model_answer": "Under AS 25, interim income tax expense is accrued using the best estimate of the weighted-average annual effective income tax rate expected for the full financial year applied to Q1 pre-tax interim income.",
            "required_keywords": "25, weighted-average, annual effective, tax rate",
        },
        {
            "chapter": 7, "section_code": "AS 23 & AS 27", "applicable_act": "Accounting Standards",
            "title": "Associates (AS 23 Equity Method) & Joint Ventures (AS 27 Proportionate Consolidation)",
            "item_type": "AS", "exam_priority": "HIGH", "sort_order": 3,
            "key_provisions": "AS 23 (Associates): Significant influence (>= 20% voting power unless disproved). Consolidated via EQUITY METHOD: Investment initially at cost (identify goodwill/capital reserve inside carrying amount), adjusted post-acquisition for investor's share of profit/loss and dividends received (dividends reduce carrying value!). Eliminate unrealized profits on upstream/downstream transactions to investor's share %. AS 27 (Joint Ventures): Jointly Controlled Operations (no separate books), Jointly Controlled Assets, Jointly Controlled Entities (accounted in CFS using PROPORTIONATE CONSOLIDATION line-by-line).",
            "thresholds": {"Associate Trigger": ">= 20% voting power", "AS 23 Method": "Equity Method (One-line)", "AS 27 JCE Method": "Proportionate Consolidation"},
            "common_mistakes": "Consolidating an Associate line-by-line (only Subsidiaries under AS 21 use full line-by-line consolidation; Associates use 1-line Equity Method and JCEs use Proportionate Consolidation).",
            "mnemonic": "21 Sub = Full Line; 23 Assoc = 1-Line Equity; 27 JV = Proportionate Line!",
            "scenario_question": "Parent Co acquires 30% equity in Assoc Ltd for Rs. 50 Lakh (share of net assets Rs. 42 Lakh). Assoc earns Rs. 20 Lakh profit and pays Rs. 5 Lakh dividend. Find closing investment carrying value under AS 23.",
            "model_answer": "Under AS 23 Equity Method: Initial Cost = Rs. 50 Lakh (includes Rs. 8 Lakh embedded Goodwill). Add 30% share of profit = +Rs. 6 Lakh. Less 30% share of dividend received = -Rs. 1.5 Lakh. Closing Carrying Value = Rs. 54.5 Lakh.",
            "required_keywords": "54.5, Equity Method, 6 Lakh, 1.5 Lakh, Goodwill",
        },
        {
            "chapter": 8, "section_code": "SCHEDULE-III-RATIOS", "applicable_act": "Companies Act, 2013",
            "title": "Schedule III Division I — Operating Cycle, Current/Non-Current & Share Capital Disclosures",
            "item_type": "CONCEPT", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Schedule III Division I Rules: (1) Asset/Liability is Current if settled within 12 months OR within normal Operating Cycle (default 12 months if unidentifiable). (2) Trade Payables ageing (<1 yr, 1-2 yrs, 2-3 yrs, >3 yrs; MSME vs Others) & Trade Receivables ageing (<6m, 6m-1y, 1-2y, 2-3y, >3y) mandatory. (3) Share Capital Notes: Authorised, Issued, Subscribed & Paid-up, Reconciliation of shares, >5% shareholders, Promoter shareholding & % change. (4) Long-term borrowing maturing within 12 months moves to 'Short-term Borrowings' (Current Liability)!",
            "thresholds": {"Default Op Cycle": "12 months", "Shareholder Disclosure": "> 5% holding", "Current Maturities of LT Debt": "Under Short-Term Borrowings"},
            "common_mistakes": "Showing Current Maturities of Long-Term Debt under 'Other Current Liabilities' (ICAI Schedule III amendment moved it under 'Short-Term Borrowings'!).",
            "mnemonic": "12m or Op Cycle; >5% Owners + Promoters; Current LT Debt -> ST Borrowings!",
            "scenario_question": "A company has an operating cycle of 15 months and a trade payable due for settlement in 14 months from the Balance Sheet date. How should it be classified under Schedule III Division I?",
            "model_answer": "It is classified as a CURRENT LIABILITY because a liability expected to be settled within the entity's normal operating cycle (15 months) is Current even if it exceeds 12 months.",
            "required_keywords": "Current, operating cycle, 15 months, 12 months",
        },
        {
            "chapter": 9, "section_code": "BUYBACK-TESTS", "applicable_act": "Companies Act, 2013",
            "title": "Buy-Back of Shares — Three Statutory Limits (25% Paid-up/Free Reserves & 2:1 Post Debt-Equity)",
            "item_type": "FORMULA", "exam_priority": "HIGH", "sort_order": 2,
            "key_provisions": "Under Section 68 of Companies Act, 2013, Maximum Buy-back = LEAST of: (1) Shares Test: 25% of total paid-up EQUITY capital (number of equity shares); (2) Resource Test: 25% of aggregate of Paid-up Capital (Equity + Pref) + Free Reserves (including Securities Premium!); (3) Debt-Equity Ratio Test: Post buy-back Secured & Unsecured Debt / (Post buy-back Equity + Free Reserves incl. Sec Premium) <= 2 : 1 (remember CRR created out of Free Reserves/Sec Premium reduces available equity!).",
            "thresholds": {"Max Equity Shares": "25% in 1 FY", "Resource Test": "25% (Cap + Free Res + SP)", "Post Debt-Equity": "<= 2 : 1", "CRR Creation": "Nominal value bought back"},
            "common_mistakes": "Forgetting that transferring nominal value of bought-back shares to CRR reduces Free Reserves/Securities Premium in the Post-Buyback Debt-Equity Test! Let x = number of shares bought back and adjust denominator by BOTH (Buyback Outflow + CRR) if solving algebraically.",
            "mnemonic": "Buyback = Least of (25% Shares, 25% Funds, 2:1 Debt-Equity); Always Transfer Nominal to CRR!",
            "scenario_question": "State the three statutory maximum tests for determining the maximum number of equity shares a company can buy back under Section 68 in a financial year.",
            "model_answer": "Maximum buy-back is the lowest of: (1) Shares Outstanding Test (25% of total paid-up equity shares), (2) Resource Test (25% of aggregate paid-up share capital + free reserves + securities premium divided by buyback price), and (3) Debt-Equity Ratio Test (post-buyback debt-to-equity + free reserves including CRR impact must not exceed 2:1).",
            "required_keywords": "25%, free reserves, securities premium, 2:1, CRR",
        },
    ]
    for item in p1_sections:
        upsert_section(cur, p1_ch[item["chapter"]], item)

    conn.commit()
    conn.close()

    # Run migrations (re-syncs FTS5 triggers & purges any orphan rows)
    migrate_database()

    # Checkpoint WAL cleanly into artharecall.db
    c2 = get_db()
    c2.execute("PRAGMA wal_checkpoint(TRUNCATE);")
    counts = c2.execute("""
        SELECT sub.paper_code, sub.name, COUNT(DISTINCT ch.id) as chs, COUNT(s.id) as secs,
               SUM(CASE WHEN s.is_amended=1 THEN 1 ELSE 0 END) as amended
        FROM subjects sub
        LEFT JOIN chapters ch ON sub.id = ch.subject_id
        LEFT JOIN sections s ON ch.id = s.chapter_id
        GROUP BY sub.id
        ORDER BY sub.id
    """).fetchall()
    total_secs = c2.execute("SELECT COUNT(*) FROM sections").fetchone()[0]
    total_cards = c2.execute("SELECT COUNT(*) FROM active_recall_cards").fetchone()[0]
    fts_cnt = c2.execute("SELECT COUNT(*) FROM vault_fts").fetchone()[0]
    c2.close()

    print(f"Vault upgrade complete! Total sections={total_secs}, Recall cards={total_cards}, FTS rows={fts_cnt}")
    for row in counts:
        print(f"  {row['paper_code']:9s} | {row['name']:46s} | Ch={row['chs']:2d} | Sec={row['secs']:3d} | Amended={row['amended']}")


if __name__ == "__main__":
    run_upgrade()
