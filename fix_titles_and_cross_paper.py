"""Idempotent Phase 2 migration: restore 33 truncated/short PAPER_3A section titles
from Income_Tax_Act_2025_as_amended_by_FA_Act_2026.pdf (keeping ALL frozen slugs untouched!),
expand PAPER_2 Card 540, add clarifying 2025 Act notes on verbatim statutory quotes in
PAPER_3B #640 & PAPER_2 #715, and refresh stale 2024/FY 2023-24/FY 2024-25 illustrative card dates.
"""

import sqlite3
from pathlib import Path

DB_PATH = Path(__file__).resolve().parent / "artharecall.db"

# Exact official marginal headings from Income_Tax_Act_2025_as_amended_by_FA_Act_2026.pdf
TITLE_FIXES = {
    497: "Apportionment of income between spouses governed by Portuguese Civil Code.",
    501: "Income not forming part of total income and expenditure in relation to such income.",
    502: "Salaries (Basis of Charge).",
    525: "Tea development account, coffee development account and rubber development account.",
    529: "Amortisation of expenditure for telecommunications services, amalgamation, demerger, scheme of voluntary retirement, etc.",
    534: "Computation of royalty and fee for technical services in hands of non-residents.",
    536: "Special provision for computation of income on presumptive basis in respect of certain business activities of certain non-residents.",
    538: "Tax audit.",
    539: "Special provision for computing deductions in case of business reorganisation of co-operative banks.",
    544: "Capital gains on purchase by company of its own shares or other specified securities.",
    549: "Special provision for computation of capital gains in case of depreciable assets.",
    551: "Special provision for computation of capital gains in case of Market Linked Debenture.",
    553: "Special provision for full value of consideration for transfer of share other than quoted share.",
    556: "Capital gains on transfer of land used for agricultural purposes not to be charged in certain cases.",
    557: "Capital gains on compulsory acquisition of lands and buildings not to be charged in certain cases.",
    558: "Exemption of capital gains on transfer of assets in cases of shifting of industrial undertaking from urban area.",
    559: "Exemption of capital gains on transfer of assets in cases of shifting of industrial undertaking from urban area to any Special Economic Zone.",
    560: "Extension of time for acquiring new asset or depositing or investing amount of capital gains.",
    563: "Deductions under Income from Other Sources.",
    580: "Set off and carry forward of losses computed in respect of speculation business.",
    583: "Treatment of accumulated losses and unabsorbed depreciation in amalgamation or demerger, etc.",
    584: "Treatment of accumulated losses and unabsorbed depreciation in scheme of amalgamation in certain cases.",
    585: "Carry forward and set off of losses and unabsorbed depreciation in business reorganization of co-operative banks.",
    587: "No set off of losses against undisclosed income consequent to search, requisition and survey.",
    591: "Deduction in respect of maintenance including medical treatment of a dependant who is a person with disability.",
    598: "Deduction in respect of certain donations for scientific research or rural development.",
    601: "Deductions in respect of profits and gains from industrial undertakings or enterprises engaged in infrastructure development, etc.",
    602: "Deductions in respect of profits and gains by an undertaking or enterprise engaged in development of Special Economic Zone.",
    607: "Special provisions in respect of newly established Units in Special Economic Zones.",
    608: "Deduction for businesses engaged in collecting and processing of bio-degradable waste.",
    613: "Deduction in respect of royalty income, etc., of authors of certain books other than text-books.",
    621: "Processing of TDS/TCS statements.",
    638: "Assessment of Return of Income.",
}

# Exact surgical updates for non-PAPER_3A rows
CARD_DATE_AND_QUALITY_UPDATES = {
    # PAPER_3B — refresh 2024 / FY 2024-25 illustrative dates
    220: {
        "scenario_question": (
            "Apex Ltd. availed legal services from a Senior Advocate for Rs. 2,00,000 in December 2026. "
            "Its turnover in the preceding year was Rs. 85 Lakhs. Apex Ltd. has an unutilized ITC balance of Rs. 50,000 in its "
            "Electronic Credit Ledger. Can Apex Ltd. utilize this ITC to pay the GST on legal services?"
        ),
    },
    223: {
        "scenario_question": (
            "Alpha Consultants completed a management advisory service on 10th May 2026. "
            "They received an advance payment of Rs. 1,00,000 on 2nd May 2026. "
            "The invoice for Rs. 3,00,000 was issued on 25th June 2026, and the balance Rs. 2,00,000 was received on 30th June 2026. "
            "Determine the Time of Supply for the entire consideration."
        ),
        "model_answer": (
            "1. For the advance of Rs. 1,00,000: Time of supply is the date of receipt of payment, i.e., 2nd May 2026 "
            "(advances for services attract GST immediately). "
            "2. For the balance Rs. 2,00,000: The invoice was issued on 25th June 2026, which is beyond 30 days from completion of service (10th May). "
            "Under Sec 13(2)(b), time of supply is earlier of completion date (10th May) or payment date (30th June). "
            "Therefore, TOS is 10th May 2026 for the remaining Rs. 2,00,000."
        ),
    },
    247: {
        "scenario_question": (
            "A developer in Jaipur is constructing residential apartments. Total value of inputs and input services during FY 2025-26 was Rs. 100 Lakhs. "
            "The developer procured: (a) Inputs from registered suppliers: Rs. 65 Lakhs; "
            "(b) Cement from unregistered suppliers: Rs. 10 Lakhs; "
            "(c) Other general inputs from unregistered suppliers: Rs. 25 Lakhs. "
            "Explain the RCM liability under Section 9(4)."
        ),
        "model_answer": (
            "1. Cement from unregistered suppliers: Must be paid under RCM @ 28% on monthly basis. RCM on cement = 28% of Rs. 10 Lakhs = Rs. 2.80 Lakhs. "
            "2. Registered procurement threshold test: Total inputs = Rs. 100 Lakhs. Registered inputs = Rs. 65 Lakhs + Unregistered cement on which tax paid "
            "under RCM (treated as registered) Rs. 10 Lakhs = Rs. 75 Lakhs (75%). "
            "3. Target is 80% (i.e. Rs. 80 Lakhs). Shortfall = 80L - 75L = Rs. 5 Lakhs. "
            "4. Shortfall liability under Sec 9(4) = 18% on Rs. 5 Lakhs = Rs. 90,000 (payable in DRC-03 by 30th June 2026)."
        ),
    },
    # PAPER_5 — refresh 2024 illustrative date
    252: {
        "scenario_question": (
            "During the audit of Pragati Multi-State Credit Co-operative Society for the year ended 31st March 2026, the auditor observes: "
            "(1) The society earned net profit of Rs. 40 Lakhs and transferred Rs. 6 Lakhs to the Reserve Fund; "
            "(2) Mr. Mehta holds shares of nominal value Rs. 1,40,000 (which represents 7% of total share capital); "
            "(3) Society granted an unsecured loan of Rs. 2,00,000 to a local non-member. Identify the statutory contraventions."
        ),
    },
    # PAPER_1 — refresh FY 2023-24 / 2024 illustrative dates
    225: {
        "scenario_question": (
            "During the audit of Zenith Ltd. for the year ended 31st March 2026, the auditor observes that the company followed accrual basis "
            "and consistency, but has serious doubts about its going concern viability. The management did not make any disclosure in the notes. "
            "Is this compliance valid?"
        ),
    },
    226: {
        "scenario_question": (
            "Delta Pvt. Ltd. had a turnover of Rs. 180 Crores and borrowings of Rs. 42 Crores during FY 2025-26. "
            "Its shares are unlisted. However, 52% of its equity is held by Omega Ltd., a listed non-SMC company. "
            "Can Delta Pvt. Ltd. claim SMC exemptions from presenting a Cash Flow Statement (AS 3)?"
        ),
    },
    261: {
        "scenario_question": (
            "Nova Ltd. incurred a business loss of Rs. 80 Lakhs in FY 2025-26, resulting in a tax loss carry-forward. "
            "The CFO created a Deferred Tax Asset (DTA) of Rs. 24 Lakhs (@ 30% tax rate) on the basis that management expects a turnaround "
            "next year based on projected sales growth. Nova has no binding contracts or existing order backlog. "
            "Is the creation of DTA justified under AS 22?"
        ),
    },
    264: {
        "scenario_question": (
            "Symphony Ltd. took a specific loan of Rs. 100 Lakhs @ 10% p.a. on 1st April 2025 to construct a custom production plant "
            "(construction period: 18 months). Construction began immediately. During the first 6 months, unutilized loan funds of Rs. 40 Lakhs "
            "were temporarily kept in short-term bank fixed deposits, earning interest of Rs. 1,40,000. "
            "In December 2025, work was completely halted for 2 months due to a major non-routine labor strike. "
            "Calculate the borrowing cost to be capitalized for FY 2025-26."
        ),
    },
    # PAPER_2 — expand short Card 540 (LLP Act Sec 65)
    540: {
        "model_answer": (
            "Under Section 65 of the LLP Act, 2008, the Central Government may make rules for the provisions in relation to "
            "winding up and dissolution of Limited Liability Partnerships (exercised via the LLP Winding Up and Dissolution Rules)."
        ),
        "required_keywords": "Central Government, rules, winding up, dissolution, LLP",
    },
}


def main():
    conn = sqlite3.connect(DB_PATH)
    cur = conn.cursor()

    # 1. Restore truncated PAPER_3A titles (NEVER touch slug!)
    for sid, new_title in TITLE_FIXES.items():
        cur.execute(
            "UPDATE sections SET title = ?, updated_at = CURRENT_TIMESTAMP WHERE id = ?",
            (new_title, sid),
        )
        assert cur.rowcount == 1, f"Expected 1 row for section id={sid}"

    # 2. Refresh card dates & short answer
    for cid, fields in CARD_DATE_AND_QUALITY_UPDATES.items():
        cols = ", ".join(f"{k} = ?" for k in fields)
        params = list(fields.values()) + [cid]
        cur.execute(f"UPDATE active_recall_cards SET {cols} WHERE id = ?", params)
        assert cur.rowcount == 1, f"Expected 1 row for card id={cid}"

    # 3. Refresh PAPER_3B #658 (Sec 36 retention examples) illustrative FY (descending order!)
    cur.execute(
        """
        UPDATE sections
        SET examples_text = replace(replace(replace(replace(replace(examples_text,
            '31 March 2033', '31 March 2034'),
            '31 March 2032', '31 March 2033'),
            '31 December 2031', '31 December 2032'),
            '31 December 2025', '31 December 2026'),
            'FY 2024-25', 'FY 2025-26'),
            updated_at = CURRENT_TIMESTAMP
        WHERE id = 658
        """
    )

    # 4. Add non-destructive clarifying note on verbatim statutory quotes in key_provisions ONLY (bare_act_text untouched!)
    row640 = cur.execute("SELECT key_provisions FROM sections WHERE id = 640").fetchone()[0] or ""
    if "Income-tax Act, 2025" not in row640 and "Income-tax Act, 1961" in row640:
        cur.execute(
            "UPDATE sections SET key_provisions = replace(key_provisions, 'Income-tax Act, 1961', 'Income-tax Act, 1961 [succeeded by Income-tax Act, 2025 w.e.f. 1-4-2026]'), updated_at = CURRENT_TIMESTAMP WHERE id = 640"
        )

    row715 = cur.execute("SELECT key_provisions FROM sections WHERE id = 715").fetchone()[0] or ""
    if "Income-tax Act, 2025" not in row715 and "Income-tax Act, 1961" in row715:
        cur.execute(
            "UPDATE sections SET key_provisions = replace(key_provisions, 'Income-tax Act, 1961', 'Income-tax Act, 1961 [succeeded by Income-tax Act, 2025 w.e.f. 1-4-2026]'), updated_at = CURRENT_TIMESTAMP WHERE id = 715"
        )

    # 5. Update PAPER_2 #174 FEMA example to current cycle (descending order!)
    cur.execute(
        """
        UPDATE sections
        SET common_mistakes = replace(replace(replace(common_mistakes,
            'FY 2025-26 because', 'FY 2026-27 because'),
            '10th May 2025', '10th May 2026'),
            'FY 2024-25', 'FY 2025-26'),
            updated_at = CURRENT_TIMESTAMP
        WHERE id = 174
        """
    )

    conn.commit()
    conn.close()
    print(f"Updated {len(TITLE_FIXES)} truncated PAPER_3A titles, {len(CARD_DATE_AND_QUALITY_UPDATES)} cross-paper cards, and statutory notes.")


if __name__ == "__main__":
    main()
