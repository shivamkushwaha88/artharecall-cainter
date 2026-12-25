"""Idempotent Phase 1 migration: fix Income-tax Act, 1961 leakage, substantive errors,
placeholder labels, outdated FY/AY dates, and tax_year normalization across PAPER_3A.

NEVER modifies `sections.id` or `sections.slug` (frozen in data/frozen_slugs.json).
Authoritative source: Income_Tax_Act_2025_as_amended_by_FA_Act_2026.pdf + ICAI May 2027 PDFs.
"""

import sqlite3
from pathlib import Path

DB_PATH = Path(__file__).resolve().parent / "artharecall.db"

CANONICAL_TAX_YEAR = "Tax Year 2026-27 (May 2027)"

# ---------------------------------------------------------------------------
# 1. Exact SECTION updates (dict keyed by sections.id)
# ---------------------------------------------------------------------------
SECTION_UPDATES = {
    # Reported item: PAPER_3A Sec 22 (House Property Deductions)
    # Verified against _icai_may2027/p3a_ch03u2_house_property.pdf (pp. 2, 19-24)
    113: {
        "key_provisions": (
            "Deductions from Net Annual Value (NAV) under Section 22 (exhaustive):\n"
            "1. Section 22(1)(a): Standard Deduction of 30% of NAV (flat deduction irrespective of actual expenditure; Nil if NAV is Nil).\n"
            "2. Section 22(1)(b) & (c): Interest on borrowed capital (acquisition, construction, repair, renewal or reconstruction; accrual basis; includes fresh loan to repay original loan):\n"
            "   - Let-Out / Deemed Let-Out Property: 100% of actual interest allowed with NO monetary ceiling under both regimes.\n"
            "   - Self-Occupied / Unoccupied Property (Sec 21(6)):\n"
            "     • Default Tax Regime u/s 202(1): NO interest deduction allowable u/s 22(1)(b).\n"
            "     • Optional Tax Regime u/s 202(4): Max Rs. 2,00,000 aggregate for 1 or 2 self-occupied properties if loan is for acquisition/construction completed within 5 years from end of tax year of borrowing + lender certificate furnished; otherwise max Rs. 30,000.\n"
            "   - Pre-construction / pre-acquisition interest: allowed in 5 equal annual instalments starting from tax year of completion/acquisition."
        ),
        "common_mistakes": (
            "1. Under Default Tax Regime u/s 202(1), loss from House Property CANNOT be set off against income under any other head (and no interest deduction is allowed for self-occupied property).\n"
            "2. Only under Optional Tax Regime u/s 202(4) is inter-head set-off of House Property loss allowed u/s 109(1)(b), capped at Rs. 2,00,000 per tax year! Unabsorbed loss is carried forward for 8 tax years.\n"
            "3. Never cite legacy Sec 24(a)/(b) without citing Sec 22(1)(a)/(b) of the Income-tax Act, 2025."
        ),
        "mnemonic": (
            "Sec 22(1)(a): Flat 30% of NAV (zero if NAV is Nil)! "
            "Sec 22(1)(b)/(c): Interest — Let-Out = Unlimited; Self-Occupied = NIL under Default Sec 202(1), "
            "Max Rs. 2L (5-yr + cert) or Rs. 30k under Optional Sec 202(4)!"
        ),
        "bare_act_text": (
            "Section 22(1)(a), (b) & (c) (Income-tax Act, 2025; corresp. Sec 24 Act 1961): "
            "Deductions from annual value of house property shall be exhaustive and comprise: "
            "(a) a sum equal to 30% of the annual value; "
            "(b) & (c) interest payable on capital borrowed for acquisition, construction, repair, renewal or reconstruction "
            "(pre-construction interest deductible in 5 equal annual instalments from tax year of completion/acquisition). "
            "For self-occupied/unoccupied property u/s 21(6), no deduction u/s 22(1)(b) is allowed under the default tax regime u/s 202(1); "
            "under the optional tax regime u/s 202(4), aggregate interest is capped at Rs. 2,00,000 (5-year completion + lender certificate) or Rs. 30,000."
        ),
        "decoder_text": (
            "Sec 22 allows two exhaustive deductions from the net annual value of a house property.\n"
            "What it does: Section 22(1)(a) grants a flat 30 per cent standard deduction of net annual value regardless of actual repair spend (so it is Nil whenever annual value itself is Nil). "
            "Section 22(1)(b) and (c) allow interest payable on capital borrowed for acquisition, construction, repair, renewal or reconstruction on an accrual basis.\n"
            "Who it binds: the owner of the house property, whether let out or self-occupied.\n"
            "When it bites: after determining net annual value (GAV less municipal taxes paid).\n"
            "What happens: on a let-out or deemed let-out property, full interest is allowed with no monetary ceiling under both regimes. "
            "On one or two self-occupied or unoccupied properties (Sec 21(6)), NO interest deduction is allowed under the default tax regime u/s 202(1). "
            "If the assessee shifts out to the optional tax regime u/s 202(4), aggregate interest is capped at Rs. 2,00,000 where the loan is for acquisition or construction completed within 5 years from the end of the tax year of borrowing and a lender certificate is furnished; in any other case (such as repairs, renewal, or delayed completion), the cap is Rs. 30,000.\n"
            "Pre-construction or pre-acquisition interest is allowed in 5 equal annual instalments starting from the tax year of completion/acquisition.\n"
            "Under Sec 202(1), loss from house property cannot be set off against other heads; under Sec 202(4), inter-head set-off is capped at Rs. 2,00,000 u/s 109(1)(b)."
        ),
        "examples_text": (
            "Example 1 (Self-occupied property — Nil NAV): Mr. Manas owns a self-occupied house (NAV = Nil u/s 21(6)) with Rs. 1,80,000 interest on a qualifying housing loan (construction completed within 5 years, lender certificate obtained). "
            "Standard deduction u/s 22(1)(a) is Nil because NAV is Nil. "
            "Under the default regime u/s 202(1), interest deduction is Nil (income = Nil). "
            "Under the optional regime u/s 202(4), interest of Rs. 1,80,000 is allowed u/s 22(1)(b), giving a house property loss of Rs. 1,80,000 eligible for inter-head set-off u/s 109(1)(b) (within the Rs. 2,00,000 cap).\n"
            "Example 2 (Let-out property): A let-out house has NAV of Rs. 5,00,000 and accrued interest of Rs. 3,00,000. "
            "There is no interest ceiling for let-out property under either regime, so deductions are Rs. 1,50,000 u/s 22(1)(a) plus Rs. 3,00,000 u/s 22(1)(b)/(c) = Rs. 4,50,000, leaving taxable income of Rs. 50,000.\n"
            "Example 3 (Pre-construction & repair cap): Pre-construction interest of Rs. 5,00,000 up to 31.3.2026 on a house completed on 1.5.2026 is claimed in 5 equal instalments of Rs. 1,00,000 each from TY 2026-27 to TY 2030-31. "
            "If a loan is solely for repairs of a self-occupied house under Sec 202(4), the interest deduction is restricted to Rs. 30,000."
        ),
        "exam_angle": (
            "ICAI tests the tax-regime split under Sec 22: (1) self-occupied property has Nil NAV (no 30% standard deduction u/s 22(1)(a)) and ZERO interest deduction under default regime u/s 202(1); "
            "(2) optional regime u/s 202(4) allows Rs. 2,00,000 (5-yr completion + lender certificate) or Rs. 30,000 for repairs/other cases; "
            "(3) let-out property has no ceiling on interest, and remember the Rs. 2,00,000 inter-head loss cap u/s 109(1)(b) applies only under Sec 202(4)."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },

    # Sec 117 — Sec 17(1)(c) & Rule 3C (Specified Employees)
    117: {
        "bare_act_text": (
            "Section 17(1)(c) (Income-tax Act, 2025; corresp. Sec 17(2)(iii) Act 1961): "
            "The value of any benefit or amenity granted or provided free of cost or at concessional rate "
            "(i) by a company to a director-employee or an employee holding substantial interest (≥20% voting power), or "
            "(ii) by any employer to any other employee whose monetary income under the head 'Salaries' exceeds the prescribed limit "
            "(Rs. 4,00,000 under Rule 3C, superseding legacy Rs. 50,000)."
        ),
        "amendment_note": (
            "Notification No. 133/2025 dated 18.08.2025 inserted Rule 3C prescribing monetary salary threshold of "
            "Rs. 4,00,000 (superseding legacy Rs. 50,000). Under Income-tax Act, 2025, this rule corresponds to Sec 17(1)(c)."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },

    # Sec 118 — Sec 17(2)(f) & 17(3) & Rule 3D (Medical Treatment Abroad)
    118: {
        "section_code": "Sec 17(2)(f) & Rule 3D",
        "bare_act_text": (
            "Section 17(2)(f) & 17(3) (Income-tax Act, 2025; corresp. Sec 17(2) Proviso (iv) Act 1961): "
            "Expenditure incurred/reimbursed by employer on (i) medical treatment outside India of employee or family member, "
            "(ii) travel and stay abroad for treatment, and (iii) travel and stay abroad of one attendant. "
            "Treatment and stay abroad are excluded up to RBI-permitted limits; travel expenditure is excluded only if GTI "
            "before adding travel expenditure does not exceed the prescribed amount (Rs. 8,00,000 under Rule 3D)."
        ),
        "amendment_note": (
            "Notification No. 133/2025 dated 18.08.2025 inserted Rule 3D prescribing Gross Total Income limit of "
            "Rs. 8,00,000 for exempt travel expenditure abroad. Under Income-tax Act, 2025, this maps to Sec 17(2)(f) & 17(3)."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },

    # Sec 214 — Sec 33, 35(b)(i) & 36(4)/(6) (PGBP Depreciation, TDS Disallowance & Cash Limits)
    214: {
        "key_provisions": (
            "1. Depreciation on Block of Assets [Sec 33]: Calculated on WDV. If asset is acquired and put to use for < 180 days in the tax year, "
            "rate is restricted to 50% of normal rate (half-year rule).\n"
            "2. Non-TDS Disallowance [Sec 35(b)(i)]: 30% of any sum payable to a resident on which TDS is deductible under Chapter XIX-B "
            "(e.g., Sec 393(1) Sl. 6(iii)) is disallowed if tax is not deducted during the tax year or not deposited by the Sec 263(1) due date.\n"
            "3. Cash Payment Disallowance [Sec 36(4) & 36(6)]: Aggregate payments to a person in a single day exceeding Rs. 10,000 (Rs. 35,000 for "
            "plying, hiring or leasing of goods carriages under Sec 36(6)) made other than by specified banking/online mode are 100% disallowed."
        ),
        "common_mistakes": (
            "Citing legacy Sec 32 / 40(a)(ia) / 40A(3) instead of IT Act 2025 Sec 33 / 35(b)(i) / 36(4)&(6); "
            "applying Rs. 10,000 per bill instead of aggregate payments to one person in a day."
        ),
    },

    # Sec 7 — Sec 37(2)(g) (MSME Actual Payment)
    7: {
        "common_mistakes": (
            "Does NOT apply to Medium enterprises or traders. Payment made before the return filing due date u/s 263(1) "
            "does NOT save this disallowance (unlike other Sec 37 items)."
        ),
    },

    # Sec 215 — Sec 78, 196 & 198 (SDV Safe Harbor & Equity CG Rates)
    215: {
        "key_provisions": (
            "1. Stamp Duty Value Safe Harbor [Sec 78]: On transfer of land/building, if SDV does not exceed 110% of actual consideration, "
            "declared consideration is accepted as Full Value of Consideration (FVC).\n"
            "2. Date of SDV: Agreement-date SDV may be taken where part consideration was received by specified electronic/banking mode on or before agreement date.\n"
            "3. STCG u/s 196 (STT-paid listed equity / equity MF): Taxed at 20% (w.e.f. 23 July 2024).\n"
            "4. LTCG u/s 198 (STT-paid listed equity / equity MF): Gains exceeding Rs. 1,25,000 per tax year taxed at 12.5% without indexation."
        ),
        "amendment_note": (
            "Rates carried into Income-tax Act, 2025 Sec 196 (20% STCG) and Sec 198 (12.5% LTCG above Rs. 1,25,000) "
            "from Finance (No. 2) Act, 2024 (legacy Sec 111A / 112A)."
        ),
    },

    # Sec 245 — Sec 175 (Bonus & Dividend Stripping)
    245: {
        "key_provisions": (
            "1. Dividend Stripping [Sec 175]: Applies when securities/units are acquired within 3 months prior to record date and sold within "
            "3 months (9 months for units) after record date while receiving tax-exempt dividend/income — loss to extent of dividend is ignored.\n"
            "2. Bonus Stripping [Sec 175]: Applies to units, shares AND securities acquired within 3 months prior to record date where bonus "
            "is allotted without payment and original holding is sold within 9 months after record date — loss is ignored and added to cost of bonus holding."
        ),
        "common_mistakes": (
            "1. Citing only repealed 1961 Act Sec 94(7)/(8) instead of Sec 175 of Income-tax Act, 2025.\n"
            "2. Assuming bonus stripping applies only to mutual fund units — it covers shares and securities as well."
        ),
        "exam_angle": (
            "ICAI tests the 3-month-prior / 9-month-after holding window u/s 175 and asks for both the ignored loss "
            "and the deemed cost of acquisition of the retained bonus shares/units."
        ),
        "amendment_note": (
            "Renumbered from legacy Sec 94(7) & 94(8) of the 1961 Act to Sec 175 of the Income-tax Act, 2025 (TY 2026-27)."
        ),
    },

    # Sec 246 — Sec 82 & 86 Cap (Rs. 10 Crore Cap)
    246: {
        "key_provisions": (
            "1. Section 82 (Transfer of residential house → new residential house): Cost of new residential house considered for exemption "
            "is strictly capped at Rs. 10 Crores (2-house option allowed once in lifetime if LTCG ≤ Rs. 2 Crores).\n"
            "2. Section 86 (Transfer of any long-term asset other than residential house → residential house): Eligible cost of new house "
            "for proportional exemption [LTCG × Eligible Cost / Net Consideration] is capped at Rs. 10 Crores.\n"
            "3. Capital Gains Account Scheme (CGAS) deposit ceiling u/s 82 and Sec 86 is likewise capped at Rs. 10 Crores."
        ),
        "common_mistakes": (
            "Forgetting to cap the cost of the new residential house (and CGAS deposit) at Rs. 10 Crores u/s 82 and Sec 86 "
            "when computing exemption on luxury residential purchases."
        ),
        "mnemonic": "CAP-10-CRORE: Under Sec 82 & Sec 86, new residential house cost and CGAS deposit are hard-capped at Rs. 10 Crores!",
        "bare_act_text": (
            "Sections 82 & 86 (Income-tax Act, 2025; corresp. Sec 54 & 54F Act 1961): "
            "Where cost of the new residential house (or deposit in CGAS) exceeds Rs. 10 Crores, the amount exceeding Rs. 10 Crores "
            "shall be ignored for computing capital gains exemption."
        ),
    },

    # Sec 247 — Sec 194(1) Sl. 5 & Sec 393(3) Sl. 2 (Online Games)
    247: {
        "key_provisions": (
            "1. Flat Tax Rate [Sec 194(1) Table Sl. No. 5]: Net winnings from any online game are taxable at flat 30% (+ applicable surcharge & 4% cess).\n"
            "2. Computation of Net Winnings: Prescribed under the Income-tax Rules (Withdrawals + Closing Balance − Opening Balance − Non-taxable Deposits).\n"
            "3. TDS on Net Winnings [Sec 393(3) Table Sl. No. 2]: Deductible @ 30% on net winnings at time of withdrawal and/or end of tax year — NO minimum threshold limit."
        ),
        "common_mistakes": (
            "Applying a Rs. 10,000 threshold to online games — unlike lottery/crossword puzzles, online gaming TDS u/s 393(3) Sl. No. 2 "
            "applies from the very first rupee of net winnings."
        ),
    },

    # Sec 248 — Sec 194(1) Sl. 4 & Sec 393(1) Sl. 8(vi) (Virtual Digital Assets)
    248: {
        "key_provisions": (
            "1. Taxation [Sec 194(1) Table Sl. No. 4]: Income from transfer of any Virtual Digital Asset (VDA) taxed at flat 30% (+ surcharge & 4% cess).\n"
            "2. Ring-fencing rules: NO deduction for any expenditure (such as exchange/brokerage fees) other than cost of acquisition; "
            "NO set-off of VDA loss against any other income (including another VDA gain); NO carry forward of VDA losses.\n"
            "3. TDS [Sec 393(1) Table Sl. No. 8(vi)]: 1% of gross consideration beyond prescribed thresholds (Rs. 50,000 for specified persons; Rs. 10,000 for others)."
        ),
        "common_mistakes": (
            "Deducting exchange transaction fees or setting off loss from one cryptocurrency against gain on another. "
            "Sec 194(1) Table Sl. No. 4 strictly prohibits both."
        ),
    },

    # Sec 216 — Sec 92(2)(m) (Gifts / Inadequate Consideration)
    216: {
        "common_mistakes": (
            "Treating a first cousin as a 'relative' u/s 92(2)(m). Cousin is NOT a relative; gifts exceeding Rs. 50,000 aggregate "
            "from non-relatives are wholly taxable."
        ),
    },

    # Sec 217 — Sec 99, 108 & 109 (Clubbing & Set-Off)
    217: {
        "key_provisions": (
            "1. Minor Child Clubbing [Sec 99]: Income of minor child clubbed with higher-earning parent (Rs. 1,500/child exemption only under optional regime; "
            "manual/skill/talent income excluded).\n"
            "2. Inter-Source Set-Off [Sec 108]: Speculation loss only vs speculation profit; under Sec 108(2)(b), LTCL can be set off ONLY against LTCG (never STCG).\n"
            "3. Inter-Head Set-Off [Sec 109]: Under Sec 109(1)(a), PGBP loss CANNOT be set off against Salary; "
            "under Sec 109(1)(b), House Property loss inter-head set-off is capped at Rs. 2,00,000 (optional regime u/s 202(4) only; disallowed under default regime u/s 202(1))."
        ),
    },

    # Sec 120 — Sec 124(11), 124(12) & Sch II (Unified Pension Scheme)
    120: {
        "section_code": "Sec 124(11)-(12) & Sch II",
        "key_provisions": (
            "1. Unified Pension Scheme (UPS) introduced for Central Government employees as an option under NPS for assured pension payout.\n"
            "2. Sec 124(11): Balance received on superannuation/voluntary retirement/FR 56(j) is deemed income, EXCEPT under Sec 124(12) "
            "any transfer from individual corpus to pool corpus is NOT deemed to be received.\n"
            "3. Schedule II Exemptions: Eligible lump-sum withdrawals (up to 60% of individual corpus) and superannuation lump sum "
            "(10% of monthly Basic + DA per 6 completed months of service) receive aligned exempt treatment comparable to NPS."
        ),
        "common_mistakes": (
            "Treating the transfer from individual corpus to pool corpus as taxable income on retirement — "
            "Sec 124(12) expressly deems such transfer NOT to be a receipt."
        ),
        "bare_act_text": (
            "Section 124(11) & (12) and Schedule II (Income-tax Act, 2025; corresp. Sec 80CCD(3A), 80CCD(6) & 10(12AA)/(12AB) Act 1961): "
            "Amount standing to the credit of a UPS subscriber received on superannuation/voluntary retirement/FR 56(j) is deemed income "
            "unless transferred from individual corpus to pool corpus under Sec 124(12). Schedule II aligns exempt lump-sum payout rules with NPS."
        ),
        "decoder_text": (
            "Sec 124(11) and (12) align Unified Pension Scheme (UPS) taxation with NPS.\n"
            "What happens: On superannuation, voluntary retirement, or non-penalty retirement under FR 56(j), balances received by a UPS subscriber "
            "are deemed income under Sec 124(11) — however, under Sec 124(12), transferring funds from the individual corpus to the pool corpus "
            "to fund assured pension is NOT deemed to be a receipt and triggers no tax.\n"
            "Exempt payouts: Schedule II aligns exempt lump-sum payout treatment (up to 60% of individual corpus and qualifying superannuation lump sum) "
            "with NPS rules."
        ),
        "exam_angle": (
            "ICAI tests whether transferring individual corpus to the pool corpus on retirement creates taxable income — "
            "cite Sec 124(12) to exclude it from deemed receipt."
        ),
        "amendment_note": (
            "Originally inserted in the 1961 Act by Taxation Laws (Amendment) Act, 2025 (legacy Sec 80CCD(3A)/(6), 10(12AA)/(12AB)) "
            "and enacted directly as Sec 124(11)-(12) and Schedule II in the Income-tax Act, 2025."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },

    # Sec 69 — Sec 393(1) Sl. 6(iii) (Professional / Technical Fees TDS)
    69: {
        "key_provisions": (
            "TDS on Fees for Professional or Technical Services u/s 393(1) Table Sl. No. 6(iii):\n"
            "(a) Professional services / non-compete / other royalty: 10% (threshold Rs. 50,000 per tax year per category).\n"
            "(b) Technical services / cinematographic royalty / call centre: 2% (threshold Rs. 50,000 per tax year).\n"
            "(c) Director sitting fees / non-employee director remuneration: 10% with NO threshold limit."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },

    # Sec 70 — Sec 393(1) Sl. 2 (Rent TDS)
    70: {
        "key_provisions": (
            "TDS on Rent u/s 393(1) Table Sl. No. 2:\n"
            "1. Monthly Threshold: Exceeding Rs. 50,000 per month or part of a month (replaces legacy annual Rs. 2,40,000 limit).\n"
            "2. Rates for business/audited payers: 2% for plant, machinery or equipment; 10% for land, building, furniture or fittings.\n"
            "3. Non-audit Individual/HUF tenant: 2% deducted in last month of tax year or tenancy without TAN."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },

    # Sec 71 — Sec 393(1) Sl. 8(ii) (TDS on Purchase of Goods)
    71: {
        "key_provisions": (
            "Applicable to a buyer whose total sales/turnover/gross receipts exceeded Rs. 10 Crores in the preceding tax year. "
            "Deduct TDS @ 0.1% on purchase value exceeding Rs. 50 Lakhs from a resident seller in a tax year. "
            "Note: Legacy TCS on sale of goods (Sec 206C(1H) of 1961 Act) was omitted w.e.f. 01.04.2025, removing the earlier TDS/TCS overlap."
        ),
        "common_mistakes": (
            "1. Deducting 0.1% on the entire purchase amount instead of only the excess over Rs. 50 Lakhs.\n"
            "2. Applying TDS on purchases from non-residents (not covered u/s 393(1) Sl. 8(ii)) or still applying repealed legacy Sec 206C(1H)."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },

    # Sec 121 — Circular 9/2025 (Sec 262 / Sec 397(2)(b))
    121: {
        "key_provisions": (
            "If a deductee/collectee's PAN is inoperative (not linked with Aadhaar u/s 262), Section 397(2)(b) mandates higher TDS/TCS "
            "(20% or 5%). CBDT Circular No. 9/2025 protects deductors from short-deduction default if the deductee links Aadhaar and makes PAN "
            "operative within 2 months from the end of the month in which the transaction occurred."
        ),
        "bare_act_text": (
            "CBDT Circular No. 9/2025 read with Sec 262 & Sec 397(2)(b) (Income-tax Act, 2025; corresp. Sec 139AA, 206AA & 206CC Act 1961): "
            "Provides relief to deductors/collectors from higher TDS/TCS rates for inoperative PAN where PAN is made operative within 2 months "
            "from the end of the month of transaction."
        ),
        "decoder_text": (
            "Circular 9/2025 gives practical relief to deductors and collectors facing higher rates under Section 397(2)(b) "
            "because of an inoperative PAN (not linked with Aadhaar u/s 262). If the deductee/collectee links Aadhaar and restores PAN "
            "within 2 months from the end of the month in which the amount was credited/paid, no short-deduction default is enforced."
        ),
        "source_verified": "ICAI_MODULE_VERIFIED",
    },
}

# ---------------------------------------------------------------------------
# 2. Exact ACTIVE RECALL CARD updates (dict keyed by active_recall_cards.id)
# ---------------------------------------------------------------------------
CARD_UPDATES = {
    # Reported item: Card 109 / Sec 113 (PAPER_3A Sec 22)
    109: {
        "scenario_question": (
            "State the deductions allowed from Net Annual Value under Section 22 of the Income-tax Act, 2025, "
            "including the difference between the default regime (Sec 202(1)) and optional regime (Sec 202(4)) for self-occupied property."
        ),
        "model_answer": (
            "Deductions from Net Annual Value (NAV) under Section 22 (exhaustive):\n"
            "1. Section 22(1)(a): Standard Deduction of 30% of NAV (flat, irrespective of actual expenditure; Nil if NAV is Nil).\n"
            "2. Section 22(1)(b) & (c): Interest on borrowed capital (accrual basis):\n"
            "   - Let-Out / Deemed Let-Out Property: 100% of actual interest allowed with NO monetary limit under both regimes.\n"
            "   - Self-Occupied / Unoccupied Property (Sec 21(6)):\n"
            "     • Default Regime u/s 202(1): NO interest deduction allowed.\n"
            "     • Optional Regime u/s 202(4): Max Rs. 2,00,000 aggregate for 1–2 SOPs (acquisition/construction completed within 5 years + lender certificate); else max Rs. 30,000.\n"
            "   - Pre-construction interest allowed in 5 equal annual instalments from tax year of completion/acquisition."
        ),
        "required_keywords": "22(1)(a), 30%, 22(1)(b), 2,00,000, 30,000, 202(1), 202(4), 5 years, lender certificate",
    },

    # Card 108 / Sec 112 (Sec 6 — remove placeholder "Sec 6(1) / 2025 Equivalent")
    108: {
        "scenario_question": (
            "State the basic conditions, key exceptions, and deemed residency rule for determining Residential Status "
            "of an individual under Section 6 of the Income-tax Act, 2025."
        ),
        "required_keywords": "Sec 6, 182 days, 60 days, 365 days, 120 days, 15 lakhs, deemed resident",
    },

    # Card 114 / Sec 117 (Sec 17(1)(c) & Rule 3C)
    114: {
        "scenario_question": (
            "For Tax Year 2026-27 (May 2027), explain who qualifies as a 'Specified Employee' under Section 17(1)(c) "
            "of the Income-tax Act, 2025 read with Rule 3C, including the revised monetary salary threshold."
        ),
        "model_answer": (
            "Under Section 17(1)(c) & Rule 3C, specified non-monetary perquisites (motor car, gas/electricity/water, domestic servants, "
            "education facilities) are taxable ONLY in the hands of a 'Specified Employee': "
            "(1) Director-employee, (2) Employee holding substantial interest (≥20% voting power), or "
            "(3) Any employee whose monetary salary under 'Salaries' exceeds Rs. 4,00,000 (superseding legacy Rs. 50,000 threshold)."
        ),
        "required_keywords": "17(1)(c), Rule 3C, 4,00,000, director, 20%, specified employee",
    },

    # Card 115 / Sec 118 (Sec 17(2)(f) & 17(3) & Rule 3D)
    115: {
        "scenario_question": (
            "State the exemption conditions for employer-borne medical treatment, stay, and travel expenditure abroad "
            "under Section 17(2)(f) & 17(3) of the Income-tax Act, 2025 read with Rule 3D."
        ),
        "model_answer": (
            "Under Section 17(2)(f) & 17(3) read with Rule 3D:\n"
            "1. Medical treatment and stay abroad (patient + one attendant): Exempt up to the ceiling permitted by the Reserve Bank of India (RBI).\n"
            "2. Travel expenditure abroad (patient + one attendant): 100% exempt ONLY IF employee's Gross Total Income before adding travel "
            "expenditure does NOT exceed Rs. 8,00,000 (cliff limit — if GTI is Rs. 8,00,001, entire travel expenditure is taxable)."
        ),
        "required_keywords": "17(2)(f), 17(3), Rule 3D, RBI, 8,00,000, one attendant",
    },

    # Card 64 / Sec 67 (HRA)
    64: {
        "scenario_question": (
            "Explain the House Rent Allowance (HRA) exemption computation under Section 19 & Schedule III "
            "of the Income-tax Act, 2025."
        ),
        "required_keywords": "Schedule III, actual HRA, rent paid minus 10%, 50%, 40%, basic, DA, turnover commission",
    },

    # Card 65 / Sec 68 (Gratuity)
    65: {
        "scenario_question": (
            "State the Death-cum-Retirement Gratuity exemption limits under Section 19(1) Sl. 5–6 "
            "of the Income-tax Act, 2025 for Government and non-Government employees."
        ),
        "required_keywords": "20,00,000, 15/26, 1/2, 10 months, Gratuity Act",
    },

    # Card 211 / Sec 214 (Sec 33, 35(b)(i) & 36(4)/(6))
    211: {
        "scenario_question": (
            "M/s ABC Enterprises paid the following in cash on 14th November 2026 (TY 2026-27): "
            "(a) Rs. 28,000 to a goods transporter for freight; "
            "(b) Two cash payments of Rs. 6,000 and Rs. 7,000 to a stationery supplier on the same day against a single bill; "
            "(c) Rs. 50,000 to a resident consultant without deducting TDS u/s 393(1) Sl. 6(iii). "
            "Determine disallowances under PGBP under the Income-tax Act, 2025."
        ),
        "model_answer": (
            "(a) Transporter cash payment of Rs. 28,000 does not exceed the Rs. 35,000 ceiling under Section 36(6) → No disallowance.\n"
            "(b) Aggregate cash payments to stationery supplier in a single day = Rs. 13,000 (exceeds Rs. 10,000 u/s 36(4)) → 100% disallowed (Rs. 13,000).\n"
            "(c) Payment to resident consultant without TDS: 30% of Rs. 50,000 disallowed u/s 35(b)(i) = Rs. 15,000.\n"
            "Total disallowance = Rs. 28,000."
        ),
        "required_keywords": "36(4), 36(6), 35,000, 10,000, 35(b)(i), 30%, 15,000, 28,000",
    },

    # Card 212 / Sec 215 (Sec 78, 196 & 198)
    212: {
        "scenario_question": (
            "In Tax Year 2026-27, Mr. Varun sold a plot of land for Rs. 50 Lakhs (Stamp Duty Value on registration date: Rs. 54 Lakhs) "
            "and sold listed equity shares (STT paid) realizing LTCG of Rs. 3,75,000. "
            "Compute Full Value of Consideration for the land u/s 78 and LTCG tax before cess u/s 198."
        ),
        "model_answer": (
            "1. Land Sale (Sec 78): 110% of consideration = Rs. 55 Lakhs. Since SDV (Rs. 54 Lakhs) ≤ 110% safe harbor, "
            "Full Value of Consideration = Rs. 50 Lakhs.\n"
            "2. Equity LTCG (Sec 198): Gains exceeding Rs. 1,25,000 are taxed at 12.5%. Taxable LTCG = Rs. 3,75,000 − Rs. 1,25,000 = Rs. 2,50,000. "
            "Tax @ 12.5% = Rs. 31,250 (plus 4% cess = Rs. 32,500)."
        ),
        "required_keywords": "78, 110%, 50 Lakhs, 198, 1,25,000, 12.5%, 31,250",
    },

    # Card 242 / Sec 245 (Sec 175 — update dates & required_keywords)
    242: {
        "scenario_question": (
            "On 1st June 2026, Mr. Ankit purchased 1,000 shares of XYZ Ltd. at Rs. 120 per share. "
            "Record date for 1:1 bonus shares was 10th July 2026 (1,000 bonus shares allotted). "
            "On 20th September 2026, he sold all original 1,000 shares at Rs. 55 per share while retaining the bonus shares. "
            "Compute the capital loss treatment for Tax Year 2026-27 and deemed cost of the bonus shares under Section 175."
        ),
        "model_answer": (
            "1. Bonus Stripping u/s 175 of the Income-tax Act, 2025: Original shares acquired within 3 months prior to record date, "
            "bonus shares allotted without payment, and original shares sold within 9 months after record date while retaining bonus shares.\n"
            "2. Consequence: Short-term capital loss of Rs. 65,000 [1,000 × (120 − 55)] is IGNORED and cannot be set off; "
            "it is treated as the cost of acquisition of the 1,000 retained bonus shares (Rs. 65 per bonus share)."
        ),
        "required_keywords": "175, 3 months prior, 9 months after, bonus stripping, 65,000, loss ignored, cost of acquisition",
    },

    # Card 245 / Sec 248 (Sec 194(1) Sl. 4 & 393(1) Sl. 8(vi))
    245: {
        "scenario_question": (
            "During Tax Year 2026-27, Mr. Kunal sold: (1) Bitcoin for Rs. 6,00,000 (cost: Rs. 4,50,000, exchange fee: Rs. 5,000); "
            "(2) Ethereum for Rs. 2,00,000 (cost: Rs. 2,80,000). "
            "Compute his taxable VDA income and tax (including 4% cess) under Section 194(1) Table Sl. No. 4."
        ),
        "model_answer": (
            "1. Bitcoin: Rs. 6,00,000 − Rs. 4,50,000 = Rs. 1,50,000 gain (exchange fee of Rs. 5,000 NOT deductible u/s 194(1) Table Sl. No. 4).\n"
            "2. Ethereum: Rs. 2,00,000 − Rs. 2,80,000 = (Rs. 80,000) loss.\n"
            "3. Ring-fencing: Under Sec 194(1) Table Sl. No. 4, VDA loss CANNOT be set off against any other income (including Bitcoin gain) "
            "and lapses (no carry forward). Tax = 30% × Rs. 1,50,000 = Rs. 45,000 + 4% cess = Rs. 46,800."
        ),
        "required_keywords": "194, Sl. No. 4, exchange fee not deductible, 1,50,000, loss cannot be set off, 30%, 46,800",
    },

    # Card 243 / Sec 246 (Sec 82 & 86 Rs. 10 Crore Cap)
    243: {
        "scenario_question": (
            "In Tax Year 2026-27, Mr. Vikram sold a commercial plot for Rs. 25 Crores (LTCG: Rs. 15 Crores) and purchased a new "
            "residential bungalow for Rs. 16 Crores within the prescribed period. "
            "Compute his exemption and taxable LTCG under Section 86 of the Income-tax Act, 2025."
        ),
        "model_answer": (
            "1. Sec 86 Cap: Although actual cost of the new residential house is Rs. 16 Crores, eligible cost under Section 86 is capped at Rs. 10 Crores.\n"
            "2. Exemption = [LTCG × Eligible Cost] / Net Sale Consideration = [Rs. 15 Cr × Rs. 10 Cr] / Rs. 25 Cr = Rs. 6.00 Crores.\n"
            "3. Taxable LTCG = Rs. 15 Cr − Rs. 6 Cr = Rs. 9.00 Crores."
        ),
        "required_keywords": "86, 10 Crore, proportional exemption, 6 Crores, 9 Crores",
    },

    # Card 213 / Sec 216 (Sec 92(2)(m) — Gifts)
    213: {
        "scenario_question": (
            "During Tax Year 2026-27, Ms. Neha received: (1) Cash gift of Rs. 60,000 from her first cousin; "
            "(2) Gold jewellery (FMV Rs. 80,000) on her birthday from friends; "
            "(3) Flat with SDV Rs. 45 Lakhs purchased for Rs. 40 Lakhs from an unrelated seller. "
            "Calculate income taxable under Section 92(2)(m) of the Income-tax Act, 2025."
        ),
        "model_answer": (
            "(1) First cousin is NOT a relative u/s 92(2)(m); cash exceeds Rs. 50,000 → Rs. 60,000 taxable.\n"
            "(2) Jewellery from friends exceeds Rs. 50,000 aggregate FMV → Rs. 80,000 taxable.\n"
            "(3) Flat: Difference = Rs. 5,00,000. Higher of Rs. 50,000 or 10% of consideration (Rs. 4,00,000) = Rs. 4,00,000. "
            "Since Rs. 5,00,000 > Rs. 4,00,000 → Rs. 5,00,000 taxable.\n"
            "Total taxable u/s 92(2)(m) = Rs. 6,40,000."
        ),
        "required_keywords": "92(2)(m), cousin not relative, 50,000, 10%, 6,40,000",
    },

    # Card 244 / Sec 247 (Sec 194(1) Sl. 5 & Sec 393(3) Sl. 2 — Online Games)
    244: {
        "scenario_question": (
            "Mr. Rohit opened an online gaming account on 1st April 2026 (Nil opening balance). During Tax Year 2026-27 he deposited "
            "Rs. 80,000, withdrew Rs. 1,30,000 on 15th December 2026, and had Rs. 20,000 closing balance on 31st March 2027. "
            "Compute net winnings, TDS u/s 393(3) Table Sl. No. 2, and tax rate u/s 194(1) Table Sl. No. 5."
        ),
        "model_answer": (
            "1. Net Winnings = (Withdrawals + Closing Balance) − (Opening Balance + Deposits) = (1,30,000 + 20,000) − (0 + 80,000) = Rs. 70,000.\n"
            "2. TDS u/s 393(3) Table Sl. No. 2: 30% on Rs. 70,000 = Rs. 21,000 (NO minimum threshold limit).\n"
            "3. Tax u/s 194(1) Table Sl. No. 5: Flat 30% (+ applicable surcharge & 4% cess)."
        ),
        "required_keywords": "194, Sl. No. 5, 393(3), 70,000, 30%, 21,000, no threshold",
    },

    # Card 214 / Sec 217 (Sec 99, 108 & 109 — Clubbing & Set-Off)
    214: {
        "scenario_question": (
            "Under the optional tax regime u/s 202(4), Mr. Rajesh has: (1) Salary: Rs. 8,00,000; "
            "(2) Non-speculative business loss: (Rs. 2,50,000); (3) Long-term capital loss: (Rs. 1,20,000); "
            "(4) Short-term capital gain: Rs. 1,50,000; (5) Loss from self-occupied house property: (Rs. 70,000). "
            "Compute his Gross Total Income citing Sections 108 and 109."
        ),
        "model_answer": (
            "1. Business loss (Rs. 2,50,000) CANNOT be set off against Salary u/s 109(1)(a) → carried forward.\n"
            "2. LTCL (Rs. 1,20,000) CANNOT be set off against STCG u/s 108(2)(b) → carried forward; STCG stays Rs. 1,50,000.\n"
            "3. House property loss (Rs. 70,000) can be set off against Salary u/s 109(1)(b) (within Rs. 2,00,000 cap under Sec 202(4)): "
            "8,00,000 − 70,000 = Rs. 7,30,000.\n"
            "GTI = Rs. 7,30,000 + Rs. 1,50,000 = Rs. 8,80,000."
        ),
        "required_keywords": "109(1)(a), 108(2)(b), 109(1)(b), 2,00,000, 8,80,000",
    },

    # Card 117 / Sec 120 (UPS — Sec 124(11)-(12) & Schedule II)
    117: {
        "scenario_question": (
            "Explain the taxation of the Unified Pension Scheme (UPS) for Central Government employees under "
            "Section 124(11)–(12) and Schedule II of the Income-tax Act, 2025."
        ),
        "model_answer": (
            "1. Sec 124(11): Balance received by a UPS subscriber on superannuation, voluntary retirement, or non-penalty FR 56(j) retirement "
            "is deemed income.\n"
            "2. Sec 124(12): Any amount transferred from the individual corpus to the pool corpus to fund assured pension payout is NOT deemed "
            "to be a receipt (no tax triggered).\n"
            "3. Schedule II aligns exempt lump-sum withdrawals (up to 60% of individual corpus and qualifying superannuation lump sum) with NPS rules."
        ),
        "required_keywords": "124(11), 124(12), Schedule II, pool corpus, individual corpus, UPS, 60%",
    },

    # Card 60 / Sec 63 (Sec 123 & Sch XV)
    60: {
        "scenario_question": (
            "State the eligible investments, monetary ceiling, and applicability of deduction under Section 123 read with Schedule XV "
            "of the Income-tax Act, 2025 (optional tax regime)."
        ),
        "required_keywords": "123, Schedule XV, 1,50,000, Individual, HUF, LIC, PPF, ELSS, tuition fees",
    },

    # Card 61 / Sec 64 (Sec 124(3) & (4))
    61: {
        "scenario_question": (
            "State the exclusive additional NPS deduction limit and minor NPS rule under Section 124(3) and 124(4) "
            "of the Income-tax Act, 2025 (optional tax regime)."
        ),
        "model_answer": (
            "Under Section 124(3) (and Section 124(4) for contributions to a minor's NPS account), an individual can claim an aggregate "
            "additional deduction of up to Rs. 50,000 for NPS Tier 1 contributions. This Rs. 50,000 limit is independent of and over and above "
            "the Rs. 1,50,000 deduction ceiling under Section 123."
        ),
        "required_keywords": "124(3), 124(4), 50,000, NPS, over and above, 123, 1,50,000",
    },

    # Card 62 / Sec 65 (Sec 146)
    62: {
        "scenario_question": (
            "State the deduction rate, duration, emolument ceiling, and minimum employment days for new employees "
            "under Section 146 of the Income-tax Act, 2025."
        ),
        "required_keywords": "146, 30%, 3 successive tax years, 25,000, 240 days, 150 days",
    },

    # Card 63 / Sec 66 (Sec 133)
    63: {
        "scenario_question": (
            "Explain the four deduction baskets and qualifying limit rule for charitable donations under Section 133 "
            "of the Income-tax Act, 2025."
        ),
        "required_keywords": "133, 100%, 50%, 10% of Adjusted GTI, cash, 2,000",
    },

    # Card 110 / Sec 114 (Sec 392)
    110: {
        "scenario_question": (
            "State the timing, rate basis, and adjustment rules for TDS on Salaries under Section 392 of the Income-tax Act, 2025."
        ),
        "required_keywords": "392, time of payment, average rate, estimated income, tax regime",
    },

    # Card 66 / Sec 69 (Sec 393(1) Sl. 6(iii))
    66: {
        "scenario_question": (
            "Explain the TDS rates and threshold u/s 393(1) Table Sl. No. 6(iii) of the Income-tax Act, 2025 "
            "for professional fees, technical fees, and director sitting fees."
        ),
        "model_answer": (
            "Under Section 393(1) Table Sl. No. 6(iii), TDS applies when aggregate payments in a tax year exceed Rs. 50,000 separately per category: "
            "10% for professional services, 2% for technical services / cinematographic royalty, and 10% for other royalty / non-compete fees. "
            "For non-employee director sitting fees/remuneration, 10% TDS applies with NO Rs. 50,000 threshold."
        ),
        "required_keywords": "393, 6(iii), 50,000, 10%, 2%, director sitting fees, no threshold",
    },

    # Card 67 / Sec 70 (Sec 393(1) Sl. 2)
    67: {
        "scenario_question": (
            "Explain the monthly threshold and TDS rates u/s 393(1) Table Sl. No. 2 of the Income-tax Act, 2025 "
            "for rent of plant/machinery vs land/building and non-audit Individual/HUF tenants."
        ),
        "model_answer": (
            "Under Section 393(1) Table Sl. No. 2, TDS triggers when rent exceeds Rs. 50,000 per month (or part of a month). "
            "For business/audited payers: 2% for plant, machinery or equipment, and 10% for land, building, furniture or fittings. "
            "For non-audit Individual/HUF tenants: 2% deducted in the last month of the tax year or tenancy without TAN."
        ),
        "required_keywords": "393, Sl. No. 2, 50,000 per month, 2%, 10%, without TAN",
    },

    # Card 68 / Sec 71 (Sec 393(1) Sl. 8(ii) — remove live 206C(1H) overlap!)
    68: {
        "scenario_question": (
            "Explain the buyer turnover threshold, TDS rate, and purchase threshold u/s 393(1) Table Sl. No. 8(ii) "
            "of the Income-tax Act, 2025 (TDS on Purchase of Goods)."
        ),
        "model_answer": (
            "Applicable to a buyer whose total sales/turnover/gross receipts exceeded Rs. 10 Crores in the preceding tax year. "
            "Deducts TDS @ 0.1% on purchase value exceeding Rs. 50 Lakhs from a resident seller in a tax year. "
            "Note: Legacy TCS on sale of goods (Sec 206C(1H) of the 1961 Act) was omitted w.e.f. 01.04.2025."
        ),
        "required_keywords": "393, 8(ii), 10 Crores, 0.1%, 50 Lakhs, resident seller",
    },

    # Card 111 / Sec 115 (Sec 393(1) Sl. 3(i))
    111: {
        "scenario_question": (
            "State the TDS rate, Rs. 50 Lakh threshold rule, and TAN exemption for transfer of immovable property "
            "(other than agricultural land) u/s 393(1) Table Sl. No. 3(i) of the Income-tax Act, 2025."
        ),
        "required_keywords": "393, 3(i), 1%, 50 Lakhs, SDV, incidental charges, no TAN",
    },

    # Card 118 / Sec 121 (Circular 9/2025 — Sec 262 & Sec 397(2)(b))
    118: {
        "scenario_question": (
            "Explain the relief granted to deductors/collectors under CBDT Circular No. 9/2025 when a deductee's PAN "
            "is inoperative (not linked with Aadhaar u/s 262), triggering higher rates under Section 397(2)(b)."
        ),
        "model_answer": (
            "If a deductee/collectee's PAN is inoperative (not linked with Aadhaar u/s 262), Section 397(2)(b) mandates higher TDS/TCS "
            "(20% or 5%). CBDT Circular No. 9/2025 protects deductors from short-deduction default/notice if the deductee links Aadhaar "
            "and makes PAN operative within 2 months from the end of the month in which the transaction occurred."
        ),
        "required_keywords": "Circular 9/2025, 262, 397(2)(b), 20%, 2 months, inoperative PAN",
    },
}


def main():
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()

    sec_count = 0
    for sid, fields in SECTION_UPDATES.items():
        cols = ", ".join(f"{k} = ?" for k in fields)
        params = list(fields.values()) + [sid]
        cur.execute(
            f"UPDATE sections SET {cols}, updated_at = CURRENT_TIMESTAMP WHERE id = ?",
            params,
        )
        assert cur.rowcount == 1, f"Expected 1 row for section id={sid}, got {cur.rowcount}"
        sec_count += 1

    card_count = 0
    for cid, fields in CARD_UPDATES.items():
        cols = ", ".join(f"{k} = ?" for k in fields)
        params = list(fields.values()) + [cid]
        cur.execute(f"UPDATE active_recall_cards SET {cols} WHERE id = ?", params)
        assert cur.rowcount == 1, f"Expected 1 row for card id={cid}, got {cur.rowcount}"
        card_count += 1

    # Normalize tax_year across all PAPER_3A rows
    cur.execute(
        """
        UPDATE sections
        SET tax_year = ?
        WHERE chapter_id IN (
            SELECT ch.id FROM chapters ch
            JOIN subjects sub ON ch.subject_id = sub.id
            WHERE sub.paper_code = 'PAPER_3A'
        )
        AND tax_year != ?
        """,
        (CANONICAL_TAX_YEAR, CANONICAL_TAX_YEAR),
    )
    ty_updated = cur.rowcount

    conn.commit()
    conn.close()
    print(f"Updated {sec_count} PAPER_3A sections, {card_count} active_recall_cards, and normalized {ty_updated} tax_year values.")


if __name__ == "__main__":
    main()
