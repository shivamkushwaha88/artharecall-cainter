"""
seed_all_as.py - Seed all 27 Accounting Standards (AS 1 to AS 29)
"""
import sqlite3
import json
from datetime import date

AS_LIST = [
    ("AS 1", "Disclosure of Accounting Policies", "Fundamental accounting assumptions: Going Concern, Consistency, Accrual. If followed, no specific disclosure needed; if NOT followed, fact must be disclosed. Selection criteria: Prudence, Substance over Form, Materiality.", "AS 1 = Foundation: Going Concern, Consistency, Accrual (GCA)! If followed, keep quiet; if broken, SHOUT!"),
    ("AS 2", "Valuation of Inventories", "Inventories valued at Cost or Net Realizable Value (NRV), whichever is LOWER. Cost includes purchase cost, conversion cost, and costs to bring to present location/condition. Excludes abnormal waste, storage cost, admin overhead, selling cost. Cost formulas: FIFO or Weighted Average.", "AS 2 = Cost or NRV Whichever is Lower! Abnormal loss strictly expensed to P&L!"),
    ("AS 3", "Cash Flow Statements", "Cash flows classified into 3 activities: Operating, Investing, Financing. Operating cash flows reported via Direct or Indirect method. Non-cash transactions excluded. Bank overdraft generally financing (unless cash management integral part).", "AS 3 = O-I-F Trinity: Operating (Core), Investing (Fixed assets), Financing (Capital & Debt)!"),
    ("AS 4", "Contingencies and Events Occurring After the Balance Sheet Date", "Events between BS date and approval date: Adjusting events (conditions existed at BS date, e.g. insolvency of debtor) vs Non-adjusting events (conditions arose after BS date, e.g. fire loss, disclose only). Exception: Going concern failure is ALWAYS adjusting.", "AS 4 = Post BS Events: Pre-existing condition = ADJUST; New condition = DISCLOSE only!"),
    ("AS 5", "Net Profit or Loss for the Period, Prior Period Items and Changes in Accounting Policies", "Components of net profit: Ordinary activities and Extraordinary items (distinct disclosure). Prior period items arise from errors or omissions in prior periods. Change in accounting policy permitted only if required by statute, for compliance with AS, or for more appropriate presentation.", "AS 5 = Error vs Estimate: Change in estimate = Prospective; Prior period error = Separate disclosure in P&L!"),
    ("AS 7", "Construction Contracts", "Revenue and costs recognized by Percentage of Completion Method (POCM) based on stage of completion. When total contract cost is expected to exceed total contract revenue, the EXPECTED LOSS is recognized as an expense IMMEDIATELY, regardless of stage of completion.", "AS 7 = POCM & Prudence: Profit as per % completion, but EXPECTED LOSS recognized 100% IMMEDIATELY!"),
    ("AS 9", "Revenue Recognition", "Revenue from sale of goods recognized when significant risks and rewards of ownership transferred and no significant uncertainty exists. Service revenue recognized under Completed Service Contract method or Proportionate Completion method. Interest on time basis, Royalty on accrual, Dividend when right to receive established.", "AS 9 = Transfer of Risks & Rewards! Dividend recognized ONLY when shareholders declare right to receive!"),
    ("AS 11", "The Effects of Changes in Foreign Exchange Rates", "Monetary items (cash, debtors, creditors, loans) reported at closing rate; exchange differences recognized in P&L. Non-monetary items (fixed assets, inventory) carried at historical exchange rate. Forward exchange contracts: premium/discount amortized over contract life.", "AS 11 = Monetary items @ Closing Rate to P&L! Non-monetary items stay at Historical Rate!"),
    ("AS 12", "Accounting for Government Grants", "Grants for specific fixed assets: Deducted from gross book value OR treated as deferred income and recognized in P&L over useful life. Revenue grants credited to P&L or deducted from related expense. Refund of grant: First adjusted against unamortized deferred income, balance to P&L.", "AS 12 = Asset grant: Deduct from Cost OR Deferred Income! Revenue grant: Credit to P&L!"),
    ("AS 13", "Accounting for Investments", "Current investments (readily realizable and held <= 1 yr): Valued at Cost or Fair Value/NAV, whichever is LOWER, on individual or category basis. Long-term investments: Carried at Cost; provision for decline made ONLY if decline is OTHER THAN TEMPORARY.", "AS 13 = Current: Cost or Fair Value lower! Long-term: At Cost, provision only if permanent decline!"),
    ("AS 14", "Accounting for Amalgamations", "Two methods: (1) Pooling of Interests method (for amalgamation in the nature of merger - all assets/liabilities taken at book value, reserves preserved); (2) Purchase method (amalgamation in nature of purchase - assets/liabilities at book or agreed fair values; excess/shortfall of consideration recognized as Goodwill/Capital Reserve).", "AS 14 = Merger = Pooling of Interests (Book values); Purchase = Fair values & Goodwill/Capital Reserve!"),
    ("AS 15", "Employee Benefits", "Short-term employee benefits recognized as expense when service rendered. Defined contribution plans: accrued contributions recognized. Defined benefit plans (gratuity, pension): valued using Projected Unit Credit (PUC) actuarial method; actuarial gains/losses recognized immediately in P&L.", "AS 15 = Actuarial PUC Method for Gratuity/Pension! All gains/losses straight to P&L!"),
    ("AS 17", "Segment Reporting", "Reportable segments: Segment revenue >= 10% of total revenue, OR Segment result (profit/loss) >= 10% of greater of absolute total profit/loss, OR Segment assets >= 10% of total assets. Total external revenue of reportable segments must be at least 75% of total enterprise revenue.", "AS 17 = 10% Threshold Rule (Revenue, Profit, Assets) + 75% Overall Revenue Coverage!"),
    ("AS 18", "Related Party Disclosures", "Parties considered related if one party has ability to control the other or exercise significant influence. Disclosures required: Name of related party, relationship nature, transaction description, volume of transaction, outstanding amounts, pricing policies.", "AS 18 = Who Controls Whom: Holding, Subsidiary, Associate, KMP & Relatives! Disclose terms & amounts!"),
    ("AS 19", "Leases", "Finance lease (transfers substantially all risks and rewards): Lessee recognizes asset and liability at lower of fair value or PV of minimum lease payments (MLP). Operating lease: Lease payments recognized as expense on straight-line basis unless another systematic basis is more representative.", "AS 19 = Finance Lease: Asset & Debt on Balance Sheet! Operating Lease: Straight-line rent in P&L!"),
    ("AS 20", "Earnings Per Share (EPS)", "Basic EPS = Net Profit attributable to Equity Shareholders / Weighted Average Number of Equity Shares outstanding during the period. Diluted EPS: Adjusts net profit and weighted average shares for the effects of all dilutive potential equity shares (convertible debentures, ESOPs).", "AS 20 = Basic EPS (Actual shares) vs Diluted EPS (Potential conversion worst-case)!"),
    ("AS 21", "Consolidated Financial Statements", "Holding company presents consolidated financial statements combining line-by-line assets, liabilities, income, and expenses of parent and subsidiaries. Intra-group balances and transactions eliminated in full. Non-controlling interest (NCI) and Goodwill/Capital Reserve on consolidation presented separately.", "AS 21 = Line-by-Line Consolidation! Eliminate 100% intra-group transactions and unrealized profits!"),
    ("AS 22", "Accounting for Taxes on Income", "Taxes on income comprised of Current Tax and Deferred Tax. Deferred tax arises from timing differences (originating in one period and reversing in subsequent periods). Deferred Tax Asset (DTA) recognized ONLY to the extent of reasonable certainty (virtual certainty supported by convincing evidence in case of unabsorbed depreciation/carry forward losses).", "AS 22 = Timing Differences: DTA / DTL! DTA with losses requires VIRTUAL CERTAINTY!"),
    ("AS 24", "Discontinuing Operations", "A component of an enterprise that is being disposed of pursuant to a single formal plan. Disclosures begin from Initial Disclosure Event (IDE: binding sale agreement or approval of detailed plan by Board).", "AS 24 = Formal Exit Plan: Disclose revenue, expenses, cash flows of discontinuing division!"),
    ("AS 26", "Intangible Assets", "Recognized if probable future economic benefits and cost measured reliably. Internally generated goodwill, brands, publishing titles NEVER recognized. R&D: Research expenditure ALWAYS expensed; Development expenditure capitalized only if technical and commercial feasibility established. Useful life rebuttable presumption <= 10 years.", "AS 26 = Research = Expense! Development = Capitalize if feasible! Internally generated goodwill = ZERO!"),
    ("AS 28", "Impairment of Assets", "Asset is impaired when Carrying Amount > Recoverable Amount. Recoverable Amount = HIGHER of Net Selling Price (Fair Value less costs to sell) and Value in Use (PV of estimated future cash flows). Impairment loss recognized as expense in P&L immediately.", "AS 28 = Recoverable Amount = Higher of Net Selling Price & Value in Use! Impairment goes to P&L!")
]

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()

# Get chapter for Accounting Standards
c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_1'")
sub_id = c.fetchone()[0]

c.execute("SELECT id FROM chapters WHERE subject_id = ? AND title = 'Accounting Standards'", (sub_id,))
chap_row = c.fetchone()
if not chap_row:
    c.execute("SELECT coalesce(max(chapter_number), 0) + 1 FROM chapters WHERE subject_id = ?", (sub_id,))
    next_num = c.fetchone()[0]
    c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, 'Accounting Standards')", (sub_id, next_num))
    chap_id = c.lastrowid
else:
    chap_id = chap_row[0]

seeded = 0
for code, title, prov, mnem in AS_LIST:
    c.execute("""
        INSERT INTO sections (
            chapter_id, section_code, title, applicable_act, key_provisions,
            thresholds_json, common_mistakes, exam_priority, item_type, mnemonic
        ) VALUES (?, ?, ?, 'Accounting Standards', ?, '{}', '', 'HIGH', 'STANDARD_AS', ?)
        ON CONFLICT(applicable_act, section_code) DO UPDATE SET
            title = excluded.title,
            key_provisions = excluded.key_provisions,
            mnemonic = excluded.mnemonic,
            item_type = excluded.item_type
    """, (chap_id, code, title, prov, mnem))

    c.execute("SELECT id FROM sections WHERE applicable_act = 'Accounting Standards' AND section_code = ?", (code,))
    sec_id = c.fetchone()[0]

    c.execute("SELECT id FROM active_recall_cards WHERE section_id = ?", (sec_id,))
    if not c.fetchone():
        c.execute("""
            INSERT INTO active_recall_cards (
                section_id, scenario_question, model_answer, required_keywords, current_bucket, next_review_date
            ) VALUES (?, ?, ?, ?, 1, ?)
        """, (
            sec_id,
            f"State the core recognition, measurement and disclosure requirements under {code} ({title}).",
            prov,
            f"{code}, {title}",
            date.today().isoformat()
        ))
    seeded += 1

conn.commit()
conn.close()
print(f"🎉 Successfully seeded {seeded} additional Accounting Standards into artharecall.db!")
