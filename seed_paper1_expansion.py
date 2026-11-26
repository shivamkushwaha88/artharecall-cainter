"""
Seed Paper 1: Advanced Accounting (Comprehensive Syllabus Expansion)
Populates high-yield standards and company accounting frameworks:
- Chapter 1: Conceptual Framework (Qualitative characteristics, Capital maintenance concepts)
- Chapter 2: Criteria for Classification of Entities (SMC vs Non-SMC, Level I, II, III, IV)
- Chapter 7: AS 21 / AS 23 / AS 27 Consolidated Financial Statements (Cost of Control, Minority Interest, Inter-company eliminations)
- Chapter 8: Schedule III Division I (Current vs Non-current classification, Operating Cycle, Rounding off rules)
- Chapter 9: Buy-Back of Securities (Sec 68 tests: 25% limits, debt-equity ratio <= 2:1, CRR creation)
- Chapter 10: Accounting for Internal Reconstruction (Capital Reduction account, elimination of fictitious assets)
- Chapter 11: Branch Accounting (Debtors vs Stock and Debtors method, Foreign Branch Integral vs Non-Integral under AS 11)
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

ADV_ACC_SECTIONS = [
    # Chapter 1: Framework (ID 18)
    {
        "chapter_id": 18,
        "section_code": "Framework",
        "title": "Conceptual Framework for Preparation and Presentation of Financial Statements",
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "ICAI Framework",
        "key_provisions": (
            "1. Fundamental Accounting Assumptions: Going Concern, Consistency, and Accrual. If followed, specific disclosure is NOT required. If NOT followed, fact must be disclosed.\n"
            "2. Qualitative Characteristics: Understandability, Relevance (materiality), Reliability (faithful representation, substance over form, neutrality, prudence, completeness), and Comparability.\n"
            "3. Capital Maintenance Concepts:\n"
            "   (a) Financial Capital Maintenance: Capital defined in terms of monetary units or purchasing power. Profit earned only if financial amount of net assets at end exceeds beginning, excluding distributions/contributions.\n"
            "   (b) Physical Capital Maintenance: Capital defined in terms of physical productive capacity. Profit earned only if physical productive capacity at end exceeds beginning."
        ),
        "thresholds_json": json.dumps({
            "Fundamental Assumptions": "Going Concern, Consistency, Accrual",
            "Disclosure Requirement": "Only when assumption NOT followed",
            "Capital Concepts": "Financial Capital vs Physical Productive Capital"
        }),
        "common_mistakes": "Stating that disclosure is required when fundamental accounting assumptions are followed. Disclosure is strictly mandatory ONLY when an assumption is breached/not followed.",
        "exam_priority": "HIGH",
        "mnemonic": "G-C-A: Going Concern, Consistency, Accrual. Followed = Silence; Broken = Full Disclosure.",
        "bare_act_text": "If fundamental accounting assumptions, viz. Going Concern, Consistency and Accrual are followed in financial statements, specific disclosure in financial statements is not required. If a fundamental accounting assumption is not followed, the fact should be disclosed.",
        "is_amended": 0,
        "amendment_note": "Governs the theoretical underpinning of all Indian Accounting Standards.",
        "sort_order": 1,
        "card": {
            "scenario_question": "During the audit of Zenith Ltd. for the year ended 31st March 2024, the auditor observes that the company followed accrual basis and consistency, but has serious doubts about its going concern viability. The management did not make any disclosure in the notes. Is this compliance valid?",
            "model_answer": "No. Under the Framework for Preparation and Presentation of Financial Statements and AS 1, going concern is a fundamental accounting assumption. While following fundamental assumptions requires no disclosure, failure to follow or substantial doubt regarding an assumption MUST be specifically and clearly disclosed in the notes to accounts. Non-disclosure violates AS 1 and the Framework.",
            "required_keywords": "Fundamental accounting assumptions, going concern, disclosure mandatory if not followed, AS 1, notes to accounts"
        }
    },

    # Chapter 2: Classification of Entities (ID 43)
    {
        "chapter_id": 43,
        "section_code": "SMC vs Non-SMC",
        "title": "Classification of Non-Corporate & Corporate Entities for Applicability of AS",
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "ICAI Criteria 2021",
        "key_provisions": (
            "1. Small and Medium Sized Company (SMC) Criteria under Companies (AS) Rules:\n"
            "   - Equity/debt not listed or in process of listing.\n"
            "   - Not a bank, financial institution, or insurance company.\n"
            "   - Turnover (excluding other income) does NOT exceed Rs. 250 Crores in the immediately preceding accounting year.\n"
            "   - Borrowings (including public deposits) do NOT exceed Rs. 50 Crores at any time during the immediately preceding accounting year.\n"
            "   - Not a holding or subsidiary of a Non-SMC.\n"
            "2. Relaxations to SMCs: Exempt from AS 3 (Cash Flow Statement), AS 17 (Segment Reporting). Partial exemptions in AS 15 (Employee Benefits), AS 19 (Leases), AS 20 (EPS), AS 28 (Impairment), AS 29 (Provisions)."
        ),
        "thresholds_json": json.dumps({
            "SMC Turnover Ceiling": "Rs. 250 Crores in preceding year",
            "SMC Borrowing Ceiling": "Rs. 50 Crores at any time during preceding year",
            "Full Exemption AS": "AS 3 (Cash Flow) & AS 17 (Segment Reporting)",
            "Listing Status": "Unlisted only"
        }),
        "common_mistakes": "Treating a subsidiary of a Non-SMC as an SMC merely because its own turnover is below Rs. 250 Crores. A holding or subsidiary of a Non-SMC is automatically classified as Non-SMC.",
        "exam_priority": "HIGH",
        "mnemonic": "SMC LIMITS: 250 Cr Turnover, 50 Cr Borrowing. Free from AS 3 (Cash Flow) and AS 17 (Segments).",
        "bare_act_text": "Small and Medium Sized Company means a company whose equity or debt securities are not listed or are not in the process of listing, which is not a bank, financial institution or insurance company, whose turnover does not exceed two hundred and fifty crore rupees in the immediately preceding accounting year, and which does not have borrowings exceeding fifty crore rupees.",
        "is_amended": 1,
        "amendment_note": "Turnover threshold revised upwards to Rs. 250 Crores (borrowing Rs. 50 Crores) under Companies (AS) Rules.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Delta Pvt. Ltd. had a turnover of Rs. 180 Crores and borrowings of Rs. 42 Crores during FY 2023-24. Its shares are unlisted. However, 52% of its equity is held by Omega Ltd., a listed non-SMC company. Can Delta Pvt. Ltd. claim SMC exemptions from presenting a Cash Flow Statement (AS 3)?",
            "model_answer": "No. Although Delta Pvt. Ltd. satisfies the standalone numerical criteria (turnover <= Rs. 250 Cr and borrowings <= Rs. 50 Cr), it is a subsidiary of Omega Ltd., which is a Non-SMC (listed entity). As per the SMC classification criteria, an entity that is a holding or subsidiary company of a Non-SMC cannot be classified as an SMC. Therefore, Delta Pvt. Ltd. is a Non-SMC and must prepare and present a Cash Flow Statement under AS 3.",
            "required_keywords": "Small and Medium Sized Company, SMC criteria, subsidiary of Non-SMC is Non-SMC, AS 3 Cash Flow Statement mandatory"
        }
    },

    # Chapter 7: Consolidation Standards (ID 48)
    {
        "chapter_id": 48,
        "section_code": "AS 21, 23 & 27",
        "title": "Consolidated Financial Statements — Cost of Control, Minority Interest & Eliminating Unrealized Profits",
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 21, 23, 27",
        "key_provisions": (
            "1. Cost of Control (Goodwill / Capital Reserve) on Acquisition Date:\n"
            "   - Cost of Investment by Parent MINUS Parent's share in Equity (Share Capital + Pre-acquisition Reserves & Surplus) on date of acquisition.\n"
            "   - If Cost > Net Worth share -> Goodwill (Asset). If Cost < Net Worth share -> Capital Reserve (Equity).\n"
            "2. Minority Interest (Non-Controlling Interest):\n"
            "   - Calculated as: Nominal value of equity held by minority + Proportionate share in Pre-acquisition Reserves + Proportionate share in Post-acquisition Reserves & Profits.\n"
            "   - Shown separately under 'Equity' in Consolidated Balance Sheet.\n"
            "3. Elimination of Intra-Group Balances & Unrealized Profits:\n"
            "   - All reciprocal debts/loans/bills are eliminated 100%.\n"
            "   - Downstream transaction (Parent to Sub): 100% of unrealized profit in closing inventory eliminated against Parent's Consolidated P&L.\n"
            "   - Upstream transaction (Sub to Parent): Unrealized profit eliminated proportionately between Parent's P&L and Minority Interest."
        ),
        "thresholds_json": json.dumps({
            "Pre-acquisition Profits": "Capitalized against Cost of Investment (Goodwill/Capital Reserve)",
            "Post-acquisition Profits": "Added to Consolidated Reserves (Parent share) & Minority Interest",
            "Upstream Unrealized Profit": "Apportioned between Parent P&L and Minority Interest",
            "Downstream Unrealized Profit": "100% eliminated from Parent P&L"
        }),
        "common_mistakes": "Crediting pre-acquisition dividend received from a subsidiary to the Parent's Profit & Loss Account. Pre-acquisition dividends MUST be credited to the Investment Account to reduce Cost of Investment.",
        "exam_priority": "HIGH",
        "mnemonic": "CONSOL CORE: Pre is Capital (Goodwill/CR), Post is Revenue. Downstream hits Parent; Upstream splits with Minority.",
        "bare_act_text": "The difference between the cost to the parent of its investment in a subsidiary and the parent's portion of equity of the subsidiary, at the date on which investment in the subsidiary is made, is described as goodwill or capital reserve in the consolidated financial statements. Intragroup balances and intragroup transactions and resulting unrealized profits should be eliminated in full.",
        "is_amended": 0,
        "amendment_note": "Governs group financial reporting under Indian GAAP AS 21.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Hold Ltd. holds 80% shares in Sub Ltd. Sub Ltd. sold goods costing Rs. 1,00,000 to Hold Ltd. for Rs. 1,50,000 (upstream sale). At the end of the year, half of these goods remain unsold in Hold Ltd.'s warehouse. How will the unrealized profit be eliminated in the Consolidated Financial Statements?",
            "model_answer": "Total profit on sale = Rs. 1,50,000 - 1,00,000 = Rs. 50,000. Half the goods remain unsold; therefore, unrealized intra-group profit = 50% of Rs. 50,000 = Rs. 25,000. In an upstream transaction (Sub to Hold), the unrealized profit is shared between Parent and Minority Interest in their profit-sharing ratio (80:20): (a) Parent's Consolidated P&L is debited with 80% of Rs. 25,000 = Rs. 20,000; (b) Minority Interest is reduced by 20% of Rs. 25,000 = Rs. 5,000; (c) Consolidated inventory is reduced by Rs. 25,000.",
            "required_keywords": "Upstream transaction, unrealized inventory profit Rs. 25,000, 80:20 allocation, Parent P&L Rs. 20,000, Minority Interest Rs. 5,000"
        }
    },

    # Chapter 8: Schedule III (ID 49)
    {
        "chapter_id": 49,
        "section_code": "Schedule III Div I",
        "title": "Schedule III Division I — General Instructions, Operating Cycle & Current/Non-Current Classification",
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "Companies Act, 2013 Sch III",
        "key_provisions": (
            "1. Current vs Non-Current Asset Criteria (Any ONE satisfied = Current):\n"
            "   (a) Expected to be realized or intended for sale/consumption in normal operating cycle;\n"
            "   (b) Held primarily for the purpose of trading;\n"
            "   (c) Expected to be realized within 12 months after reporting date; or\n"
            "   (d) Cash or cash equivalent unless restricted from exchange for at least 12 months.\n"
            "2. Normal Operating Cycle:\n"
            "   - Time between acquisition of assets for processing and their realization in cash/cash equivalents.\n"
            "   - Where normal operating cycle cannot be identified, it is assumed to have a duration of 12 MONTHS.\n"
            "3. Mandatory Rounding Off Norms (Based on Total Income):\n"
            "   - Total Income < Rs. 100 Crores: Round off to nearest hundreds, thousands, lakhs, or millions, or decimals thereof.\n"
            "   - Total Income >= Rs. 100 Crores: Round off to nearest lakhs, millions, or crores, or decimals thereof."
        ),
        "thresholds_json": json.dumps({
            "Default Operating Cycle": "12 Months (if indeterminate)",
            "Rounding Off < 100 Cr": "Nearest hundreds, thousands, lakhs, millions",
            "Rounding Off >= 100 Cr": "Nearest lakhs, millions, crores",
            "Format": "Vertical Balance Sheet & P&L"
        }),
        "common_mistakes": "Classifying a trade receivable with 15-month credit period as non-current when the company's operating cycle is 18 months. If within the operating cycle, it is classified as CURRENT.",
        "exam_priority": "HIGH",
        "mnemonic": "CYCLE-12: Within operating cycle OR within 12 months = Current. If cycle unknown, default is 12m.",
        "bare_act_text": "An asset shall be classified as current when it is expected to be realized in, or is intended for sale or consumption in, the company's normal operating cycle, or is held primarily for trading, or is expected to be realized within twelve months after the reporting date. Where the normal operating cycle cannot be identified, it is assumed to have a duration of twelve months.",
        "is_amended": 1,
        "amendment_note": "Rounding off figures is now mandatory for all corporate balance sheets based on total income.",
        "sort_order": 1,
        "card": {
            "scenario_question": "M/s Heavy Engineering Ltd. manufactures custom power turbines with an operating cycle of 22 months. Trade receivables of Rs. 8 Crores are expected to be realized in 16 months from the reporting date. How should these receivables be classified under Schedule III?",
            "model_answer": "Under Schedule III Division I, an asset is classified as 'Current' if it is expected to be realized in the company's normal operating cycle, even if that period exceeds 12 months. Since Heavy Engineering Ltd.'s operating cycle is 22 months, and the receivables will be realized within 16 months (which falls within its 22-month operating cycle), the trade receivables must be classified as 'Current Assets' under 'Current Trade Receivables'.",
            "required_keywords": "Schedule III Division I, operating cycle 22 months, realization within 16 months, Current Assets, Trade Receivables"
        }
    },

    # Chapter 9: Buy-Back of Securities (ID 50)
    {
        "chapter_id": 50,
        "section_code": "Sec 68 Buy-Back",
        "title": "Buy-Back of Shares & Securities — Section 68 Statutory Tests & CRR Accounting",
        "applicable_act": "Companies Act, 2013",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "Sec 68 Companies Act",
        "key_provisions": (
            "1. Three Statutory Limit Tests under Section 68(2):\n"
            "   (a) Share Outstanding Test: Maximum 25% of total paid-up equity shares in that financial year.\n"
            "   (b) Resources Test: Maximum 25% of aggregate paid-up capital and free reserves (including securities premium).\n"
            "   (c) Debt-Equity Ratio Test: Ratio of aggregate debts (secured + unsecured) owed by the company after buy-back must NOT be more than TWICE the paid-up capital and free reserves (Debt / Equity <= 2 : 1).\n"
            "2. Permitted Sources: Free reserves, Securities Premium account, or proceeds of fresh issue of shares (excluding proceeds from earlier issue of same kind of shares).\n"
            "3. Capital Redemption Reserve (CRR) Creation [Sec 69]: Where shares are bought back out of free reserves or securities premium, a sum equal to the nominal value of shares bought back must be transferred to CRR."
        ),
        "thresholds_json": json.dumps({
            "Share Outstanding Cap": "25% of total paid-up equity shares",
            "Resources Cap": "25% of Paid-up Capital + Free Reserves",
            "Post-Buy-Back Debt/Equity": "Must not exceed 2 : 1",
            "CRR Transfer": "Nominal value of shares bought back out of reserves"
        }),
        "common_mistakes": "Transferring the buy-back purchase price (instead of nominal face value) to CRR, or funding buy-back from fresh issue of the SAME kind of shares (prohibited u/s 68(1)).",
        "exam_priority": "HIGH",
        "mnemonic": "25-25-2:1: 25% shares, 25% resources, 2:1 post-buy-back debt-equity ceiling. Nominal to CRR.",
        "bare_act_text": "No company shall purchase its own shares unless the buy-back is twenty-five per cent or less of the aggregate of paid-up capital and free reserves of the company, and the ratio of the aggregate of secured and unsecured debts owed by the company after buy-back is not more than twice the paid-up capital and its free reserves. Where a company purchases its own shares out of free reserves or securities premium, a sum equal to the nominal value of the shares so purchased shall be transferred to the capital redemption reserve account.",
        "is_amended": 0,
        "amendment_note": "Rigorous capital protection thresholds governing corporate share repurchase.",
        "sort_order": 1,
        "card": {
            "scenario_question": "A company has 10,00,000 Equity Shares of Rs. 10 each (Paid-up: Rs. 1 Crore), General Reserve: Rs. 80 Lakhs, Securities Premium: Rs. 20 Lakhs, and Loan Funds (Debt): Rs. 2.4 Crores. The company intends to buy back shares at Rs. 25 per share. Determine the maximum number of shares that can be bought back under the statutory tests.",
            "model_answer": "1. Share Outstanding Test: 25% of 10,00,000 shares = 2,50,000 shares. 2. Resources Test: 25% of (Capital 1 Cr + GR 80L + Sec Prem 20L = 2 Cr) = Rs. 50 Lakhs. At Rs. 25/share = 50L / 25 = 2,00,000 shares. 3. Debt-Equity Test: Debt = 2.4 Cr. Minimum post-buy-back equity required = Debt / 2 = 2.4 Cr / 2 = Rs. 1.20 Cr. Present equity = Rs. 2.0 Cr. Maximum reduction in equity allowed = 2.0 Cr - 1.2 Cr = Rs. 80 Lakhs. Max buy-back outlay = Rs. 80L / (1 + 0.40) or per formula: Max shares = (Present Equity - Min Equity) / (Buy-back price + Face Value) = 80,00,000 / (25 + 10) = 2,28,571 shares. Most restrictive is Resources Test = 2,00,000 shares.",
            "required_keywords": "Section 68, Share Outstanding Test 25%, Resources Test 25%, Debt-Equity 2:1 ratio test, Capital Redemption Reserve"
        }
    },

    # Chapter 10: Internal Reconstruction (ID 51)
    {
        "chapter_id": 51,
        "section_code": "Internal Reconstruction",
        "title": "Capital Reduction Scheme & Accounting for Internal Reconstruction",
        "applicable_act": "Companies Act, 2013",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "Sec 66 Companies Act",
        "key_provisions": (
            "1. Capital Reduction Account (Internal Reconstruction Account):\n"
            "   - Serves as a temporary ledger to accumulate sacrificed amounts from equity shareholders, preference shareholders, debenture holders, and trade creditors.\n"
            "   - Credit entries: Sacrifices/waivers by stakeholders (reduction in share capital, waiver of claims by creditors/lenders), appreciation in book values of undervalued assets.\n"
            "   - Debit entries: Writing off accumulated losses (Debit balance of P&L), preliminary expenses, fictitious/intangible assets (goodwill, patents, trade marks without real value), reduction in overvalued assets.\n"
            "2. Surplus Balance: Any credit balance remaining in the Capital Reduction Account after writing off all losses and overvalued assets MUST be transferred to CAPITAL RESERVE.\n"
            "3. Suffix 'And Reduced': If directed by the National Company Law Tribunal (NCLT), the company must add the words 'And Reduced' to its corporate name for a specified duration."
        ),
        "thresholds_json": json.dumps({
            "Governing Provision": "Section 66 Companies Act, 2013",
            "Special Resolution": "Mandatory in General Meeting",
            "NCLT Approval": "Mandatory confirmation required",
            "Surplus Treatment": "Transferred to Capital Reserve"
        }),
        "common_mistakes": "Transferring the surplus of Capital Reduction Account to General Reserve. It represents a capital gain on debt/equity cancellation and must strictly be credited to Capital Reserve.",
        "exam_priority": "HIGH",
        "mnemonic": "RECON SACRIFICE: Stakeholder waivers credit Capital Reduction; wipe out losses/fictitious assets; remaining surplus to Capital Reserve.",
        "bare_act_text": "Subject to confirmation by the Tribunal on an application by the company, a company may, by a special resolution, reduce the share capital in any manner. Any surplus arising out of the scheme of capital reduction must be transferred to the Capital Reserve account and cannot be distributed as dividend.",
        "is_amended": 0,
        "amendment_note": "Governs balance sheet rehabilitation of financially distressed corporate entities.",
        "sort_order": 1,
        "card": {
            "scenario_question": "In a scheme of internal reconstruction confirmed by NCLT: (1) 1,00,000 Equity shares of Rs. 10 each are reduced to Rs. 2 each; (2) Trade creditors agree to waive 30% of their Rs. 10,00,000 claims; (3) Accumulated losses of Rs. 7,50,000 and unamortized preliminary expenses of Rs. 50,000 are written off. How is the final balance of Capital Reduction accounted for?",
            "model_answer": "1. Credits to Capital Reduction A/c: (a) Equity reduction: 1,00,000 x Rs. 8 = Rs. 8,00,000; (b) Creditors waiver: 30% of 10L = Rs. 3,00,000. Total credits = Rs. 11,00,000. 2. Debits to Capital Reduction A/c: (a) Accumulated P&L loss = Rs. 7,50,000; (b) Preliminary expenses = Rs. 50,000. Total debits = Rs. 8,00,000. 3. Remaining credit balance = Rs. 11,00,000 - 8,00,000 = Rs. 3,00,000. This surplus represents a capital profit and MUST be transferred to Capital Reserve Account.",
            "required_keywords": "Capital Reduction Account, equity sacrifice Rs. 8,00,000, creditors waiver Rs. 3,00,000, write off accumulated losses, Capital Reserve Rs. 3,00,000"
        }
    },

    # Chapter 11: Branch Accounting (ID 52)
    {
        "chapter_id": 52,
        "section_code": "Branch Accounting & AS 11",
        "title": "Branch Accounting Methods & Translation of Foreign Branches under AS 11",
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 11 Branch Accounting",
        "key_provisions": (
            "1. Dependent Branches:\n"
            "   (a) Debtors Method: Branch Account prepared in Head Office ledger showing goods sent, cash sent, remittances, and closing balances of assets/liabilities. Nominal account determining branch profit/loss.\n"
            "   (b) Stock and Debtors Method: Used when goods sent at Invoice Price (Cost + Mark-up). Accounts opened: Branch Stock A/c, Branch Debtors A/c, Branch Adjustment A/c (accumulates loading to derive gross profit), Branch P&L A/c.\n"
            "2. Foreign Branch Classification under AS 11:\n"
            "   (a) Integral Foreign Operation (IFO): Business carried on as if it were an extension of head office operations. Monetary items translated at closing rate; non-monetary items at transaction date rate; revenue/expense at average rate. Exchange difference -> DEBITED/CREDITED to PROFIT & LOSS ACCOUNT.\n"
            "   (b) Non-Integral Foreign Operation (NFO): Operates with significant autonomy. Both assets and liabilities (monetary & non-monetary) translated at closing rate; income/expenses at average rate. Exchange difference -> ACCUMULATED in FOREIGN CURRENCY TRANSLATION RESERVE (FCTR) in balance sheet until disposal."
        ),
        "thresholds_json": json.dumps({
            "Integral Operation Exchange Difference": "Recognized in Profit and Loss Account",
            "Non-Integral Exchange Difference": "Accumulated in Foreign Currency Translation Reserve (FCTR)",
            "Goods at Invoice Price Method": "Branch Stock + Branch Adjustment A/c for loading"
        }),
        "common_mistakes": "Routing the exchange difference of an Integral foreign branch to FCTR. Only Non-Integral operations accumulate translation differences in FCTR; Integral branch differences go directly to P&L.",
        "exam_priority": "HIGH",
        "mnemonic": "INTEGRAL-PL vs NON-FCTR: Integral = Direct extension -> hits P&L. Non-integral = Independent -> parked in FCTR.",
        "bare_act_text": "An integral foreign operation carries on its business as if it were an extension of the reporting enterprise's operations. The translation of financial statements of an integral foreign operation should be carried out using the principles that exchange differences arising on translation are recognized in the profit and loss statement. In case of non-integral operations, exchange differences should be accumulated in a foreign currency translation reserve.",
        "is_amended": 0,
        "amendment_note": "Governs the currency translation and accounting consolidation of overseas operations under AS 11.",
        "sort_order": 1,
        "card": {
            "scenario_question": "A Mumbai head office has a sales branch in Singapore that simply receives imported goods from Mumbai and sells them as an agent. The branch had an exchange gain of Rs. 4,50,000 on translating its balances. The accountant transferred this gain to Foreign Currency Translation Reserve (FCTR). Is this treatment correct under AS 11?",
            "model_answer": "No. Under AS 11, because the Singapore branch merely sells goods received from the Mumbai head office and functions as an extension of head office operations, it is an 'Integral Foreign Operation' (not a Non-Integral Foreign Operation). In the case of an integral foreign operation, all translation exchange differences must be recognized directly in the Profit and Loss Statement. Transferring the exchange difference to FCTR is permitted only for Non-Integral foreign operations.",
            "required_keywords": "AS 11, Integral Foreign Operation, extension of head office, exchange difference recognized in Profit and Loss, FCTR incorrect"
        }
    }
]

def seed_paper1():
    conn = get_db()
    c = conn.cursor()
    print("Seeding Paper 1 Advanced Accounting expansions...")
    inserted = 0
    for s in ADV_ACC_SECTIONS:
        card = s.pop('card', None)
        thresholds_str = s['thresholds_json']
        if isinstance(thresholds_str, dict):
            thresholds_str = json.dumps(thresholds_str)
        
        c.execute("""
            INSERT OR REPLACE INTO sections (
                chapter_id, section_code, title, applicable_act, tax_year,
                legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                exam_priority, source_verified, item_type, mnemonic, sort_order,
                bare_act_text, is_amended, amendment_note, created_at, updated_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'ICAI_MODULE_VERIFIED', 'Section', ?, ?, ?, ?, ?, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
        """, (
            s['chapter_id'], s['section_code'], s['title'], s['applicable_act'],
            s['tax_year'], s['legacy_1961_ref'], s['key_provisions'], thresholds_str,
            s['common_mistakes'], s['exam_priority'], s['mnemonic'], s['sort_order'],
            s['bare_act_text'], s['is_amended'], s['amendment_note']
        ))
        sec_id = c.lastrowid
        
        if card:
            c.execute("""
                INSERT OR REPLACE INTO active_recall_cards (
                    section_id, scenario_question, model_answer, required_keywords,
                    current_bucket, next_review_date, last_score, total_reviews
                ) VALUES (?, ?, ?, ?, 1, DATE('now', '+1 day'), 0, 0)
            """, (sec_id, card['scenario_question'], card['model_answer'], card['required_keywords']))
        inserted += 1
        print(f"  + Added Adv Acc: {s['section_code']} - {s['title']}")

    conn.commit()
    conn.close()
    print(f"Successfully seeded {inserted} Paper 1 sections and active recall cards.")

if __name__ == '__main__':
    seed_paper1()
