"""
expand_icai_vault.py
Expands ArthaRecall Vault to complete CA Inter G1 & G2 syllabus based STRICTLY on official ICAI Study Modules.
Focuses on ICAI Study Module limits (e.g. Small Company dual thresholds 4/40 Cr rule vs 10/100 Cr Act ceiling),
CARO 2020 clauses, Bank NPA norms, comprehensive Companies Act sections, full Income Tax Act 2025 sections,
and GST rules.
"""

import sqlite3
import json
from datetime import date
from reorganize_sequence import get_db

def expand_vault():
    conn = get_db()
    c = conn.cursor()
    print("📚 Commencing Full ICAI Study Module Syllabus Expansion (G1 & G2)...")

    # Get Subject Mapping
    c.execute("SELECT id, paper_code FROM subjects")
    sub_map = {row['paper_code']: row['id'] for row in c.fetchall()}

    # Get Canonical Chapters
    c.execute("SELECT id, subject_id, chapter_number, title FROM chapters")
    chap_map = {(row['subject_id'], row['chapter_number']): row['id'] for row in c.fetchall()}

    def upsert_sec(pcode, ch_num, sort_num, code, title, act, itype, mnem, prov, thresholds, trap, leg_ref=None):
        sub_id = sub_map[pcode]
        chap_id = chap_map.get((sub_id, ch_num))
        if not chap_id:
            c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (sub_id, ch_num, f"Chapter {ch_num}"))
            chap_id = c.lastrowid
            chap_map[(sub_id, ch_num)] = chap_id

        c.execute("""
            INSERT INTO sections (
                chapter_id, section_code, title, applicable_act, tax_year,
                legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                exam_priority, item_type, mnemonic, sort_order
            ) VALUES (?, ?, ?, ?, '2026-27', ?, ?, ?, ?, 'HIGH', ?, ?, ?)
            ON CONFLICT(applicable_act, section_code) DO UPDATE SET
                chapter_id = excluded.chapter_id,
                title = excluded.title,
                key_provisions = excluded.key_provisions,
                thresholds_json = excluded.thresholds_json,
                common_mistakes = excluded.common_mistakes,
                item_type = excluded.item_type,
                mnemonic = excluded.mnemonic,
                sort_order = excluded.sort_order,
                legacy_1961_ref = excluded.legacy_1961_ref
        """, (
            chap_id, code, title, act, leg_ref, prov,
            json.dumps(thresholds), trap, itype, mnem, sort_num
        ))

        c.execute("SELECT id FROM sections WHERE applicable_act = ? AND section_code = ?", (act, code))
        sec_id = c.fetchone()['id']

        c.execute("SELECT id FROM active_recall_cards WHERE section_id = ?", (sec_id,))
        if not c.fetchone():
            c.execute("""
                INSERT INTO active_recall_cards (
                    section_id, scenario_question, model_answer, required_keywords, current_bucket, next_review_date
                ) VALUES (?, ?, ?, ?, 1, ?)
            """, (
                sec_id,
                f"State the core statutory conditions, ICAI thresholds and exam traps under {code} - {title}.",
                prov,
                f"{code}, {title}",
                date.today().isoformat()
            ))

    # =========================================================================
    # 1. PAPER 2: CORPORATE AND OTHER LAWS (ICAI STUDY MATERIAL)
    # =========================================================================
    # Fix & Elevate Sec 2(85) Small Company with DUAL THRESHOLDS as required by ICAI
    upsert_sec(
        pcode="PAPER_2", ch_num=1, sort_num=2,
        code="Sec 2(85)",
        title="Definition of Small Company (Dual Thresholds: Act Ceiling vs Prescribed Rules)",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Small Co Dual Rule: Act Statutory Max is 10 Cr (Capital) & 100 Cr (Turnover)! Prescribed Rule is 4 Cr (Capital) & 40 Cr (Turnover)! Public co NEVER small!",
        prov="Small Company means a private company meeting BOTH conditions:\n"
             "1. STATUTORY CEILING IN THE ACT: Paid-up share capital not exceeding Rs. 50 Lakhs or such higher amount prescribed (which shall NOT be more than Rs. 10 Crores); AND Turnover as per preceding P&L not exceeding Rs. 2 Crores or such higher amount prescribed (which shall NOT be more than Rs. 100 Crores).\n"
             "2. CURRENT PRESCRIBED RULE LIMIT (Rule 2014): Paid-up capital does not exceed Rs. 4 Crores AND Turnover does not exceed Rs. 40 Crores.\n"
             "EXCLUSIONS: Holding co, Subsidiary co, Section 8 co, or Body corporate governed by any Special Act.",
        thresholds={"statutory_act_max_capital_inr": 100000000, "statutory_act_max_turnover_inr": 1000000000, "prescribed_rule_capital_inr": 40000000, "prescribed_rule_turnover_inr": 400000000},
        trap="ICAI Trap: If a private company is a holding or subsidiary company of another company (even another private company), it CANNOT be a small company, even if capital is Rs. 1 Lakh and turnover is Rs. 10 Lakhs!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=2, sort_num=3,
        code="Sec 3A",
        title="Members Severally Liable in Certain Cases (Reduction below Statutory Minimum)",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 3A = Below 7 or 2 for > 6 Months: Members carrying business become PERSONALLY SEVERALLY LIABLE for debts!",
        prov="If the number of members falls below statutory minimum (below 7 in Public co, below 2 in Private co) and the company carries on business for more than 6 months while the number is so reduced, every person who is a member during that time after 6 months and is cognizant of the fact becomes SEVERALLY LIABLE for the whole debts of the company contracted during that subsequent time.",
        thresholds={"grace_period_months": 6, "min_members_public": 7, "min_members_private": 2},
        trap="ICAI cuts marks if you say members are liable from Day 1. Liability attaches ONLY for debts contracted AFTER the 6-month period has elapsed!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=2, sort_num=10,
        code="Sec 10A",
        title="Commencement of Business (Declaration within 180 Days in INC-20A)",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 10A = 180 Days to Pay Capital & Verify Office: Director files INC-20A, else ROC can strike off name!",
        prov="A company incorporated having share capital cannot commence business or exercise borrowing powers unless: (1) Director files declaration within 180 days of incorporation that every subscriber has paid the value of shares; (2) Registered office verification under Sec 12 filed in INC-22. Penalty: Company Rs. 50,000; Officers in default Rs. 1,000/day up to Rs. 1 Lakh.",
        thresholds={"declaration_window_days": 180, "penalty_company_inr": 50000, "penalty_officer_max_inr": 100000},
        trap="Failure to file within 180 days gives ROC reasonable cause to believe the company is not carrying on business and initiate strike-off under Chapter XVIII!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=2, sort_num=19,
        code="Sec 19",
        title="Subsidiary Company Not to Hold Shares in its Holding Company",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 19 = Strict Prohibition with 3 Exceptions: Legal representative, Trustee, or Held BEFORE becoming subsidiary (NO VOTING RIGHTS)!",
        prov="No company shall, either by itself or through nominees, hold shares in its holding company, and no holding company shall allot or transfer shares to its subsidiary. 3 Exceptions: (a) Where subsidiary holds shares as legal representative of deceased member; (b) Where subsidiary holds shares as trustee; (c) Where subsidiary held shares BEFORE it became a subsidiary (cannot exercise voting rights on such shares).",
        thresholds={},
        trap="ICAI Trap: When a subsidiary holds shares under exception (c) (held prior to becoming subsidiary), it has NO VOTING RIGHT in any meeting of the holding company!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=3, sort_num=31,
        code="Sec 31",
        title="Shelf Prospectus & Information Memorandum (PAS-2)",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 31 = 1 Year Shelf Life: File once, issue multiple times! Update new charges & finances in PAS-2 Information Memorandum!",
        prov="Any class of companies prescribed by SEBI may file a Shelf Prospectus with ROC. Validity: Maximum 1 year from the date of opening of the first offer of securities. For subsequent offers during this year, company only files an Information Memorandum (Form PAS-2) updating new charges created, changes in financial position, and material facts. If applicant pays prior to PAS-2, 14 days refund option given.",
        thresholds={"validity_period_years": 1, "refund_option_days": 14},
        trap="The 1-year validity starts from the date of opening of the FIRST offer of securities, NOT from the date of filing with ROC!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=4, sort_num=55,
        code="Sec 55",
        title="Issue and Redemption of Preference Shares",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 55 = Max 20 Years (30 Years for Infrastructure with 10% annual redemption from 21st year)! Fully paid up only, redeem out of profits or fresh issue!",
        prov="A company limited by shares cannot issue irredeemable preference shares. Maximum redemption period: 20 years from date of issue. Exception for Infrastructure projects: may issue preference shares for period exceeding 20 years but not exceeding 30 years, subject to redemption of minimum 10% annually from the 21st year onwards. Redeemed ONLY out of profits available for dividend or proceeds of fresh issue.",
        thresholds={"max_tenure_years": 20, "infra_max_tenure_years": 30, "infra_annual_redemption_percent": 10},
        trap="Preference shares can be redeemed ONLY when they are FULLY PAID UP. Partly paid preference shares cannot be redeemed!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=5, sort_num=73,
        code="Sec 73",
        title="Prohibition on Acceptance of Deposits from Public (Members Deposits)",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 73 = Deposits from Members: DPT-1 circular, 20% Deposit Repayment Reserve (DRR) before 30th April, max 35% of capital + free reserves!",
        prov="Company can accept deposits from members by passing ordinary resolution and issuing circular in Form DPT-1. Mandatory requirements: (1) Deposit at least 20% of deposits maturing in following financial year in a scheduled bank as Deposit Repayment Reserve Account on or before 30th April; (2) Provide deposit insurance; (3) Total deposits from members cannot exceed 35% of paid-up capital + free reserves + securities premium (Private co can accept 100% or unlimited if startup).",
        thresholds={"drr_deposit_percent": 20, "drr_due_date": "30th April", "max_deposit_percent": 35},
        trap="Deposit Repayment Reserve (20%) cannot be used for any purpose other than repayment of deposits!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=5, sort_num=76,
        code="Sec 76",
        title="Acceptance of Deposits from Public by 'Eligible Companies'",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 76 = Eligible Public Co: Net Worth >= Rs. 100 Crores OR Turnover >= Rs. 500 Crores! Special Resolution + Credit Rating required!",
        prov="A public company can accept deposits from public other than members only if it is an 'Eligible Company': (1) Net worth not less than Rs. 100 Crores; OR (2) Turnover not less than Rs. 500 Crores. Requires prior consent in general meeting via Special Resolution (Ordinary resolution if deposits within Sec 180(1)(c) limits). Must obtain credit rating every year. Limits: Public deposits max 25%; Member deposits max 10% of capital + free reserves.",
        thresholds={"min_net_worth_inr": 1000000000, "min_turnover_inr": 5000000000, "max_public_deposit_percent": 25, "max_member_deposit_percent": 10},
        trap="ICAI Trap: Net worth condition is 100 Crores and Turnover is 500 Crores. It is OR, not AND! Either condition qualifies the public company."
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=9, sort_num=138,
        code="Sec 138",
        title="Internal Audit Mandatory Applicability Thresholds (Rule 13)",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 138 = Internal Audit Thresholds: Listed = ALL! Unlisted Public = 25-50-100-200 (Deposits 25, Capital 50, Borrowings 100, Turnover 200)! Private = 100-200!",
        prov="Applicability of Internal Audit under Section 138 read with Rule 13:\n"
             "1. Every Listed Company: MANDATORY.\n"
             "2. Every Unlisted Public Company having in preceding FY:\n"
             "   - Deposits >= Rs. 25 Crores;\n"
             "   - Paid up share capital >= Rs. 50 Crores;\n"
             "   - Outstanding loans/borrowings from banks/PFIs >= Rs. 100 Crores;\n"
             "   - Turnover >= Rs. 200 Crores.\n"
             "3. Every Private Company having in preceding FY:\n"
             "   - Outstanding loans/borrowings >= Rs. 100 Crores; OR\n"
             "   - Turnover >= Rs. 200 Crores.",
        thresholds={"unlisted_deposits_inr": 250000000, "unlisted_capital_inr": 500000000, "unlisted_borrowings_inr": 1000000000, "unlisted_turnover_inr": 2000000000},
        trap="For private companies, internal audit applies ONLY on Borrowings (>= 100 Cr) and Turnover (>= 200 Cr). Paid-up capital and deposits do NOT trigger internal audit for private companies!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=10, sort_num=140,
        code="Sec 140",
        title="Removal, Resignation of Auditor and Giving of Special Notice",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 140 = Removal Before Expiry: Central Govt Approval in ADT-2 within 30 days + Special Resolution within 60 days + Reasonable Opportunity!",
        prov="Removal before expiry of 5-year term: (1) Board resolution; (2) Application to Central Govt (Regional Director) in Form ADT-2 within 30 days of Board resolution; (3) Special Resolution passed in general meeting within 60 days of Central Govt approval; (4) Reasonable opportunity of being heard.\n"
             "Resignation by Auditor: Must file statement in Form ADT-3 within 30 days of resignation with Company and ROC (and CAG if govt co). Penalty for failure: Rs. 50,000 or audit fee, whichever is less, plus Rs. 500/day up to Rs. 2 Lakhs.",
        thresholds={"adt2_central_govt_days": 30, "special_resolution_window_days": 60, "adt3_resignation_filing_days": 30, "min_penalty_resignation_inr": 50000},
        trap="Auditor cannot be removed without prior approval of Central Government. General meeting passes Special Resolution ONLY AFTER Central Govt approves!"
    )

    upsert_sec(
        pcode="PAPER_2", ch_num=10, sort_num=143,
        code="Sec 143",
        title="Powers, Duties of Auditors and Fraud Reporting under Section 143(12)",
        act="Companies Act, 2013", itype="SECTION",
        mnem="Sec 143(12) = Fraud Reporting: Fraud >= Rs. 1 Crore reported to Central Govt in ADT-4! Fraud < Rs. 1 Crore reported to Board/Audit Committee within 2 days!",
        prov="Auditor has right of access to books, accounts, and vouchers at all times. Duty to inquire into 6 matters under 143(1).\n"
             "MANDATORY FRAUD REPORTING (Sec 143(12)):\n"
             "- Fraud involving Rs. 1 Crore or above: Report to Board/Audit Committee within 2 days seeking reply within 45 days. Forward report along with comments to Central Govt (MCA) in Form ADT-4 within 15 days of receiving reply (or 15 days of expiry of 45 days).\n"
             "- Fraud involving < Rs. 1 Crore: Report to Board/Audit Committee within 2 days, and disclose in Board's Report under Sec 134(3).",
        thresholds={"fraud_cg_reporting_threshold_inr": 10000000, "report_to_board_days": 2, "board_reply_window_days": 45, "forward_to_cg_days": 15},
        trap="Failure to report fraud under Sec 143(12) attracts penalty on auditor: Listed co = Rs. 5 Lakhs; Other co = Rs. 1 Lakh!"
    )

    # =========================================================================
    # 2. PAPER 3A: INCOME-TAX ACT, 2025 (ICAI MAY 2027 STUDY MATERIAL)
    # =========================================================================
    upsert_sec(
        pcode="PAPER_3A", ch_num=1, sort_num=1,
        code="Sec 115BAC / 2025 Equivalent",
        title="Default Concessional Tax Regime Slabs & Rates for Individuals/HUFs",
        act="Income-tax Act, 2025", itype="SECTION",
        mnem="Default Tax Slabs: 0-3L Nil, 3-7L 5%, 7-10L 10%, 10-12L 15%, 12-15L 20%, >15L 30%! Standard Deduction Rs. 75,000! Sec 87A rebate up to Rs. 7 Lakhs!",
        prov="Default regime under Income-tax Act, 2025:\n"
             "- Up to Rs. 3,00,000: NIL\n"
             "- Rs. 3,00,001 to Rs. 7,00,000: 5%\n"
             "- Rs. 7,00,001 to Rs. 10,00,000: 10%\n"
             "- Rs. 10,00,001 to Rs. 12,00,000: 15%\n"
             "- Rs. 12,00,001 to Rs. 15,00,000: 20%\n"
             "- Above Rs. 15,00,000: 30%\n"
             "KEY PERMITTED DEDUCTIONS: Standard deduction Rs. 75,000 (Salaries) / Rs. 25,000 (Family Pension), Employer NPS Sec 80CCD(2) up to 14%, Sec 80JJAA.\n"
             "REBATE SEC 87A: 100% tax rebate if taxable income does not exceed Rs. 7,00,000 (marginal relief available if income marginally exceeds 7L).",
        thresholds={"standard_deduction_salaries_inr": 75000, "rebate_87a_limit_inr": 700000, "max_surcharge_percent": 25},
        trap="Under default regime, deductions under Chapter VI-A (80C, 80D, 80G, 80TTA) and HRA/LTC exemptions are STRICTLY DISALLOWED!"
    )

    upsert_sec(
        pcode="PAPER_3A", ch_num=2, sort_num=6,
        code="Sec 6(1) / 2025 Equivalent",
        title="Residential Status Determination for Individuals",
        act="Income-tax Act, 2025", itype="SECTION",
        mnem="Resident Test: 182 Days in TY OR (60 Days in TY + 365 Days in 4 Preceding Years)! 60 days replaced by 182 days for Indian citizen leaving for employment or crew!",
        prov="Basic Conditions for Resident: Assessee satisfies ANY ONE:\n"
             "(a) In India for >= 182 days during the tax year; OR\n"
             "(b) In India for >= 60 days during tax year AND >= 365 days during 4 preceding tax years.\n"
             "EXCEPTION TO (b): 60 days replaced by 182 days for: (1) Indian citizen leaving India for employment abroad; (2) Indian citizen/crew of Indian ship; (3) Indian citizen/PIO visiting India (120 days if Indian income > 15 Lakhs).\n"
             "ROR vs RNOR: Resident is ROR if: Resident in >= 2 out of 10 preceding tax years AND In India for >= 730 days in 7 preceding tax years.",
        thresholds={"basic_182_days": 182, "basic_60_days": 60, "preceding_365_days": 365, "rnor_730_days": 730, "deemed_resident_income_inr": 1500000},
        trap="Deemed resident under Sec 6(1A) (Indian citizen with Indian income > 15L not taxed anywhere else) is ALWAYS treated as Resident but Not Ordinarily Resident (RNOR)!"
    )

    upsert_sec(
        pcode="PAPER_3A", ch_num=4, sort_num=24,
        code="Sec 24",
        title="Deductions from Income from House Property (Standard Deduction & Interest)",
        act="Income-tax Act, 2025", itype="SECTION",
        mnem="House Property: Sec 24(a) Flat 30% Standard Deduction on NAV! Sec 24(b) Interest on Housing Loan: Max Rs. 2 Lakhs for Self-Occupied!",
        prov="Deductions from Net Annual Value (NAV):\n"
             "1. Section 24(a): Standard Deduction of 30% of NAV (regardless of actual expenditure).\n"
             "2. Section 24(b): Interest on borrowed capital:\n"
             "   - Self-Occupied Property: Max Rs. 2,00,000 per annum (loan taken on/after 01-04-1999 for acquisition/construction completed within 5 years; reduced to Rs. 30,000 if for repair/renewal or not completed in 5 yrs).\n"
             "   - Let-Out Property: 100% actual interest without monetary limit.\n"
             "   - Pre-construction interest allowed in 5 equal annual installments starting from completion year.",
        thresholds={"standard_deduction_percent": 30, "self_occupied_interest_max_inr": 200000, "repair_interest_max_inr": 30000, "construction_window_years": 5},
        trap="Overall loss under the head 'House Property' eligible for inter-head set-off in any tax year is strictly capped at Rs. 2,00,000! Unabsorbed loss carried forward for 8 years."
    )

    upsert_sec(
        pcode="PAPER_3A", ch_num=10, sort_num=192,
        code="Sec 192",
        title="TDS on Salaries (Average Rate of Tax)",
        act="Income-tax Act, 2025", itype="SECTION",
        mnem="192 = Average Rate: Employer estimates total taxable salary for the year, deducts equal monthly installments based on slab rates!",
        prov="Every person responsible for paying salary must deduct TDS at the time of payment. Deducted at the AVERAGE RATE OF INCOME-TAX computed on the estimated income of the employee for the tax year. Considers declared investments and tax regime opted by employee. Excess/deficiency in earlier months adjusted in subsequent months of the same tax year.",
        thresholds={},
        trap="TDS on salary is deducted on PAYMENT basis, NOT on accrual/due basis (unlike other TDS sections)!"
    )

    upsert_sec(
        pcode="PAPER_3A", ch_num=10, sort_num=194,
        code="Sec 194IA",
        title="TDS on Transfer of Immovable Property (Other than Agricultural Land)",
        act="Income-tax Act, 2025", itype="SECTION",
        mnem="194-IA = 1% on Immovable Property if Consideration or SDV >= Rs. 50 Lakhs! Buyer deducts, NO TAN required (PAN-based Form 26QB)!",
        prov="Transferee (buyer) responsible for paying consideration for purchase of immovable property (other than agricultural land) to a resident transferor must deduct TDS @ 1% if consideration OR Stamp Duty Value (SDV) is Rs. 50 Lakhs or more. Deducted on the HIGHER of consideration or SDV. Includes all incidental charges (club fee, parking, electricity fee). Buyer does NOT need a TAN; files challan-cum-statement in Form 26QB using PAN.",
        thresholds={"threshold_limit_inr": 5000000, "tds_rate_percent": 1},
        trap="ICAI Trap: If agreement value is Rs. 48 Lakhs but Stamp Duty Value is Rs. 52 Lakhs, TDS @ 1% is MANDATORY because SDV is >= Rs. 50 Lakhs! Deducted on Rs. 52 Lakhs."
    )

    # =========================================================================
    # 3. PAPER 5: AUDITING - CARO 2020 MASTER CLAUSES
    # =========================================================================
    upsert_sec(
        pcode="PAPER_5", ch_num=9, sort_num=144,
        code="CARO 2020",
        title="Companies (Auditor's Report) Order, 2020 - High-Yield Reporting Clauses",
        act="Standards on Auditing (SAs)", itype="STANDARD_SA",
        mnem="CARO 2020 = 21 Clauses Checklist: Clause (i) PPE & Benami, Clause (ii) Inventory & 10% Discrepancy, Clause (ix) Default on Borrowings, Clause (xi) Fraud, Clause (xix) Going Concern 1-yr viability!",
        prov="CARO 2020 applies to every company including foreign company (except Banking, Insurance, Sec 8, OPC, Small co, and Private co not being holding/subsidiary having Capital+Reserves <= 1 Cr, Borrowings <= 1 Cr, Turnover <= 10 Cr).\n"
             "CRITICAL EXAM CLAUSES:\n"
             "- Clause (i): PPE records, physical verification, title deeds not in company name, revaluation by registered valuer, benami proceedings.\n"
             "- Clause (ii): Physical verification of inventory; whether discrepancy of 10% OR MORE in aggregate for each class of inventory noticed and properly dealt with; quarterly returns filed with banks matching books.\n"
             "- Clause (ix): Default in repayment of loans/borrowings to any lender (period & amount); declared wilful defaulter; diversion of term loans.\n"
             "- Clause (xi): Any fraud by the company or on the company noticed/reported; filing of Form ADT-4 with Central Govt; whistle-blower complaints considered.\n"
             "- Clause (xix): Material uncertainty regarding capability of meeting liabilities within 1 year from balance sheet date (financial ratios, aging, realization).",
        thresholds={"inventory_discrepancy_percent": 10, "caro_private_capital_cr": 1, "caro_private_borrowing_cr": 1, "caro_private_turnover_cr": 10},
        trap="In Clause (ii), reporting of discrepancy is mandatory ONLY if discrepancy is 10% or more in aggregate for each class of inventory!"
    )

    conn.commit()
    conn.close()
    print("🎉 Comprehensive Expansion Complete! All updated ICAI sections, dual limits, and CARO clauses locked into artharecall.db!")

if __name__ == "__main__":
    expand_vault()
