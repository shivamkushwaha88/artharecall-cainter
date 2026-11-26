"""
Seed Paper 3A & Paper 3B: Niche Examination Topics
High-yield statutory topics heavily tested in practical case studies:
- Paper 3A Ch 6: Sec 94(7) & 94(8) (Dividend Stripping & Bonus Stripping)
- Paper 3A Ch 6: Sec 54 & 54F Exemption Ceiling (Rs. 10 Crore Maximum Cap)
- Paper 3A Ch 7: Sec 115BBJ & 194BA (Net Winnings from Online Gaming at 30%)
- Paper 3A Ch 10: Sec 194S & Sec 115BBH (Virtual Digital Assets / Crypto 1% TDS & 30% Tax)
- Paper 3A Ch 10: Sec 206AB & 206CCA (Higher TDS/TCS Rates for Non-Filers)
- Paper 3B Ch 3: Real Estate Special Scheme (1%/5% GST & 80% Registered Procurement Rule)
- Paper 3B Ch 10: Rule 138, 138A & 138E (E-Way Bill 200km/Day, Validity & 2-Period Blocking)
- Paper 3B Ch 15: Sec 129 & Sec 130 (Detention in Transit, 200% Penalty & Confiscation)
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

NICHE_DATA = [
    # 1. Paper 3A Ch 6 (ID 9): Dividend & Bonus Stripping
    {
        "chapter_id": 9,
        "section_code": "Sec 94(7) & 94(8)",
        "title": "Anti-Avoidance: Dividend Stripping & Bonus Stripping in Shares and Securities",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 94(7), 94(8)",
        "key_provisions": (
            "1. Dividend Stripping [Sec 94(7)]:\n"
            "   - Applies when an assessee acquires shares/securities/units within 3 MONTHS prior to the record date, and sells them within 3 MONTHS (for shares) or 9 MONTHS (for units) after the record date.\n"
            "   - Assessee receives dividend/income on such securities that is tax-exempt or taxed at concessional rates.\n"
            "   - Consequence: Loss arising on sale of such shares/units is IGNORED to the extent of the dividend received (cannot be set off against any capital gains).\n"
            "2. Bonus Stripping [Sec 94(8)]:\n"
            "   - Applies when an assessee acquires units, shares, or securities within 3 MONTHS prior to the record date.\n"
            "   - Is allotted bonus units/shares without payment on the basis of original holding.\n"
            "   - Sells the original units/shares within 9 MONTHS after the record date, while retaining all or any of the bonus units/shares.\n"
            "   - Consequence: Loss arising on sale of original units/shares is IGNORED for tax purposes; the ignored loss is DEEMED to be the Cost of Acquisition of the bonus units/shares held."
        ),
        "thresholds_json": json.dumps({
            "Pre-Record Date Acquisition Window": "Within 3 Months prior to record date",
            "Post-Record Date Sale (Shares)": "Within 3 Months (Dividend Stripping)",
            "Post-Record Date Sale (Units)": "Within 9 Months (Dividend Stripping)",
            "Bonus Stripping Sale Window": "Within 9 Months after record date",
            "Bonus Stripping Coverage": "Units, Shares, and Securities"
        }),
        "common_mistakes": "Allowing the loss on sale of original shares in a bonus stripping transaction to be set off against other capital gains. The loss is strictly disallowed and added to the cost of acquisition of the retained bonus shares.",
        "exam_priority": "HIGH",
        "mnemonic": "STRIP-3-9: Buy within 3m before record date, sell within 3m (shares) / 9m (units). Div stripped = Loss ignored up to dividend. Bonus stripped = Loss becomes cost of bonus.",
        "bare_act_text": "Where any person buys or acquires any securities or units within a period of three months prior to the record date, and sells or transfers such securities within three months, or such units within nine months after such date, and the dividend or income received is exempt, then the loss arising to such person on sale shall be ignored to the amount of such dividend. In case of bonus stripping, the loss arising on sale of original units or securities within nine months shall be deemed to be the cost of acquisition of the bonus units.",
        "is_amended": 1,
        "amendment_note": "Bonus stripping provisions under Section 94(8) explicitly extended to cover equity shares and other securities.",
        "sort_order": 7,
        "card": {
            "scenario_question": "On 1st June 2024, Mr. Ankit purchased 1,000 shares of XYZ Ltd. at Rs. 120 per share. The record date for bonus shares in 1:1 ratio was 10th July 2024. He was allotted 1,000 bonus shares on 10th July 2024. On 20th September 2024, he sold all original 1,000 shares at Rs. 55 per share, retaining all 1,000 bonus shares. Calculate his capital gains/loss for AY 2025-26 and the cost of bonus shares.",
            "model_answer": "1. Test of Sec 94(8): Purchased within 3 months prior to record date (1-June to 10-July = 40 days); allotted bonus shares; sold original shares within 9 months after record date (10-July to 20-Sept = ~2.5 months); retains bonus shares. Section 94(8) applies. 2. Computed Loss on Original Shares = Sale consideration (1,000 x 55 = 55,000) - Cost (1,000 x 120 = 1,20,000) = Short-term loss of Rs. 65,000. 3. Application of Sec 94(8): The entire loss of Rs. 65,000 is IGNORED and cannot be set off. 4. Cost of Bonus Shares: The ignored loss of Rs. 65,000 becomes the cost of acquisition of the 1,000 bonus shares (i.e. Rs. 65 per share).",
            "required_keywords": "Section 94(8), bonus stripping, original shares sold within 9 months, short-term loss Rs. 65,000 ignored, cost of bonus shares Rs. 65,000"
        }
    },

    # 2. Paper 3A Ch 6 (ID 9): Sec 54 & 54F Exemption Cap Rs. 10 Crores
    {
        "chapter_id": 9,
        "section_code": "Sec 54 & 54F Cap",
        "title": "Capital Gains Exemption Ceiling on Residential Property (Rs. 10 Crore Statutory Cap)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 54, 54F Provisos",
        "key_provisions": (
            "1. Section 54 (Sale of Residential House -> Purchase/Construction of Residential House):\n"
            "   - Exemption is equal to capital gains invested in new house (or deposited in CGAS).\n"
            "   - Statutory Cap: Where the cost of the new residential house exceeds Rs. 10 Crores, the cost shall be DEEMED TO BE Rs. 10 CRORES for computing exemption.\n"
            "2. Section 54F (Sale of any Long-Term Asset other than Residential House -> Purchase/Construction of Residential House):\n"
            "   - Exemption = [LTCG x Cost of New House] / Net Sale Consideration.\n"
            "   - Statutory Cap: If the cost of the new house exceeds Rs. 10 Crores, the amount of cost taken for formula computation is CAPPED at Rs. 10 CRORES.\n"
            "3. Capital Gain Account Scheme (CGAS) Cap: The maximum sum that can be deposited in CGAS to claim exemption under Sec 54 or 54F is strictly capped at Rs. 10 Crores."
        ),
        "thresholds_json": json.dumps({
            "Maximum Exemption Cap under Sec 54": "Rs. 10 Crores",
            "Maximum Exemption Cap under Sec 54F": "Rs. 10 Crores",
            "Maximum CGAS Deposit Eligible": "Rs. 10 Crores",
            "Eligible Assessee": "Individual / HUF only"
        }),
        "common_mistakes": "Allowing an exemption exceeding Rs. 10 Crores under Sec 54 or Sec 54F when the assessee purchases a luxury residential property costing Rs. 15-20 Crores. The eligible investment is statutorily capped at Rs. 10 Crores.",
        "exam_priority": "HIGH",
        "mnemonic": "CAP-10-CRORE: Sec 54 & 54F investment and CGAS deposit have a hard statutory ceiling of Rs. 10 Crores.",
        "bare_act_text": "Provided that where the cost of the new asset exceeds ten crore rupees, the amount of cost of the new asset exceeding ten crore rupees shall be ignored for the purpose of computing exemption under sub-section (1) of section 54 or section 54F.",
        "is_amended": 1,
        "amendment_note": "Hard statutory cap of Rs. 10 Crores introduced to curb HNIs claiming unlimited exemptions on ultra-luxury properties.",
        "sort_order": 8,
        "card": {
            "scenario_question": "Mr. Vikram sold a commercial plot of land for Rs. 25 Crores, realizing Long-Term Capital Gains of Rs. 15 Crores. He purchased a new residential bungalow for Rs. 16 Crores within the prescribed time. Compute his exemption under Section 54F and the taxable Long-Term Capital Gains for AY 2025-26.",
            "model_answer": "1. Application of Sec 54F Cap: Although the actual cost of the new bungalow is Rs. 16 Crores, the eligible cost of the new asset under the proviso to Section 54F is capped at Rs. 10 Crores. 2. Exemption formula under Sec 54F = [LTCG x Eligible Cost of New House] / Net Sale Consideration = [Rs. 15 Crores x Rs. 10 Crores] / Rs. 25 Crores = Rs. 6.00 Crores. 3. Taxable Long-Term Capital Gain = Total LTCG (15 Cr) - Exemption under Sec 54F (6 Cr) = Rs. 9.00 Crores.",
            "required_keywords": "Section 54F proviso, Rs. 10 Crore statutory cap, proportional exemption formula, exemption Rs. 6 Crores, taxable LTCG Rs. 9 Crores"
        }
    },

    # 3. Paper 3A Ch 7 (ID 10): Online Gaming (Sec 115BBJ & 194BA)
    {
        "chapter_id": 10,
        "section_code": "Sec 115BBJ & 194BA",
        "title": "Taxation & TDS on Net Winnings from Online Games (Flat 30% without Threshold)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 115BBJ, 194BA",
        "key_provisions": (
            "1. Flat Tax Rate [Sec 115BBJ]: Net winnings from online games are taxable at a flat rate of 30% (plus 4% cess). No basic exemption limit adjustment, no expenditure deduction, and no Chapter VI-A deductions are allowable.\n"
            "2. Computation of Net Winnings (Rule 133): Net Winnings = [Total withdrawals from user account] + [Closing balance in user account at year-end] - [Non-taxable opening balance] - [Total deposits during the year].\n"
            "3. TDS on Net Winnings [Sec 194BA]: Any person responsible for paying to any person any income by way of net winnings in user account shall deduct tax @ 30% at the time of withdrawal (on net winning portion) and at the end of the financial year on remaining net winnings.\n"
            "4. Zero Threshold: Unlike lottery/crossword puzzles under Sec 194B (where threshold is Rs. 10,000), Sec 194BA has NO threshold limit. TDS applies to every rupee of net winnings."
        ),
        "thresholds_json": json.dumps({
            "Tax Rate (Sec 115BBJ)": "30% flat (plus 4% cess)",
            "TDS Rate (Sec 194BA)": "30%",
            "TDS Threshold": "NIL (No basic threshold; applies to every rupee)",
            "Rule 133 Formula": "Withdrawals + Closing Balance - Opening Balance - Deposits"
        }),
        "common_mistakes": "Applying the Rs. 10,000 threshold of Section 194B to online gaming. Online games are strictly governed by Section 194BA, which has NO minimum threshold.",
        "exam_priority": "HIGH",
        "mnemonic": "GAME-30-ZERO: 30% tax, 30% TDS, ZERO threshold. Rule 133 balances out deposits and withdrawals.",
        "bare_act_text": "Notwithstanding anything contained in this Act, where the total income of an assessee includes any income by way of winnings from any online game, the income-tax payable shall be the aggregate of the amount of income-tax calculated on net winnings from online games at the rate of thirty per cent. Any person responsible for paying net winnings in an online game user account shall deduct income-tax thereon at thirty per cent.",
        "is_amended": 1,
        "amendment_note": "Distinct statutory regime for online gaming separating it from traditional lotteries and casual income.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Mr. Rohit opened an online gaming account on 1st April 2024 with nil opening balance. During FY 2024-25, he deposited Rs. 80,000 into the gaming wallet. On 15th December 2024, he withdrew Rs. 1,30,000 from the wallet. At the end of the year (31-March-2025), the closing balance in his wallet was Rs. 20,000. Calculate the net winnings and the TDS deductible under Sec 194BA.",
            "model_answer": "1. Net Winnings under Rule 133 = (Withdrawals + Closing Balance) - (Opening Balance + Deposits) = (Rs. 1,30,000 + Rs. 20,000) - (0 + Rs. 80,000) = Rs. 1,50,000 - Rs. 80,000 = Rs. 70,000. 2. TDS under Sec 194BA: Deductible @ 30% on total net winnings of Rs. 70,000 = Rs. 21,000 (deducted at the time of withdrawal and year-end). 3. Tax under Sec 115BBJ: Taxable @ 30% + 4% cess = 31.2% on Rs. 70,000 = Rs. 21,840.",
            "required_keywords": "Section 115BBJ, Section 194BA, Rule 133, net winnings Rs. 70,000, 30% TDS Rs. 21,000, no minimum threshold"
        }
    },

    # 4. Paper 3A Ch 10 (ID 34): Virtual Digital Assets (Sec 115BBH & 194S)
    {
        "chapter_id": 34,
        "section_code": "Sec 115BBH & 194S",
        "title": "Taxation & TDS on Transfer of Virtual Digital Assets (Cryptocurrency & NFTs)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 115BBH, 194S",
        "key_provisions": (
            "1. Taxation under Sec 115BBH:\n"
            "   - Taxable at flat 30% (plus 4% cess).\n"
            "   - Cost of Acquisition: ONLY direct cost of acquisition of the VDA is deductible. NO deduction for mining electricity, trading fees, platform charges, or internet costs.\n"
            "   - Loss Restrictions: Loss from transfer of VDA CANNOT be set off against any other income (salary, business, house property, or other capital gains) OR against profits from another VDA. No carry forward of VDA losses.\n"
            "2. TDS under Sec 194S:\n"
            "   - Deductible @ 1% of the gross sale consideration at the time of credit or payment, whichever is earlier.\n"
            "   - Threshold Limit:\n"
            "     (a) Specified Person: Rs. 50,000 per financial year (Individual/HUF with business turnover <= Rs. 1 Cr or professional receipts <= Rs. 50 Lakhs, or having no business income).\n"
            "     (b) Other Persons: Rs. 10,000 per financial year."
        ),
        "thresholds_json": json.dumps({
            "VDA Tax Rate (Sec 115BBH)": "30% flat (plus cess)",
            "VDA TDS Rate (Sec 194S)": "1% on gross consideration",
            "Specified Person TDS Threshold": "Rs. 50,000 per FY",
            "Other Person TDS Threshold": "Rs. 10,000 per FY",
            "Set-off of Losses": "STRICTLY PROHIBITED (Zero inter-VDA or inter-head set-off)"
        }),
        "common_mistakes": "Setting off loss incurred on Bitcoin against profit earned on Ethereum. Section 115BBH strictly bars setting off loss from one VDA against profit of another VDA.",
        "exam_priority": "HIGH",
        "mnemonic": "VDA-30-1: 30% tax, 1% TDS, only Cost of Acquisition deductible. No set-off of losses even between cryptos.",
        "bare_act_text": "Where the total income of an assessee includes any income from the transfer of any virtual digital asset, the income-tax payable shall be thirty per cent on the amount of such income. No deduction in respect of any expenditure or allowance shall be allowed under any provision of this Act, except cost of acquisition. No loss from transfer of virtual digital asset shall be allowed to be set off against any income.",
        "is_amended": 1,
        "amendment_note": "Rigorous ring-fenced taxation regime for cryptocurrency, tokens, and non-fungible tokens.",
        "sort_order": 7,
        "card": {
            "scenario_question": "During FY 2024-25, Mr. Kunal had the following cryptocurrency transactions: (1) Sold Bitcoin for Rs. 6,00,000 (Cost of acquisition: Rs. 4,50,000, exchange transaction fee: Rs. 5,000); (2) Sold Ethereum for Rs. 2,00,000 (Cost of acquisition: Rs. 2,80,000). Compute his taxable income under Section 115BBH.",
            "model_answer": "1. Bitcoin Transaction: Sale consideration = Rs. 6,00,000. Less Cost of acquisition = Rs. 4,50,000 (Exchange fee of Rs. 5,000 is NOT deductible under Sec 115BBH). Gain on Bitcoin = Rs. 1,50,000. 2. Ethereum Transaction: Sale = Rs. 2,00,000, Cost = Rs. 2,80,000 -> Loss = (Rs. 80,000). 3. Ring-fencing Rule: As per Sec 115BBH(2)(b), loss from transfer of a VDA cannot be set off against income from transfer of another VDA. Hence, the Ethereum loss of Rs. 80,000 CANNOT be set off against the Bitcoin gain. Total Taxable VDA Income = Rs. 1,50,000, taxable @ 30% = Rs. 45,000 + 4% cess = Rs. 46,800. The Rs. 80,000 loss lapses completely.",
            "required_keywords": "Section 115BBH, exchange fee not deductible, Bitcoin gain Rs. 1,50,000, Ethereum loss cannot be set off, 30% tax Rs. 46,800, loss lapses"
        }
    },

    # 5. Paper 3A Ch 10 (ID 34): Non-Filers Higher TDS/TCS (Sec 206AB & 206CCA)
    {
        "chapter_id": 34,
        "section_code": "Sec 206AB & 206CCA",
        "title": "Special Higher Rates of TDS & TCS for Non-Filers of Income-tax Returns",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 206AB, 206CCA",
        "key_provisions": (
            "1. Specified Person Definition: A person who has NOT filed his ITR for the assessment year relevant to the previous year immediately preceding the financial year in which tax is to be deducted/collected, for which the due date u/s 139(1) has expired; AND the aggregate of TDS and TCS in his case is Rs. 50,000 OR MORE in that preceding year.\n"
            "2. Higher TDS Rate under Sec 206AB: Tax shall be deducted at the HIGHEST of:\n"
            "   (a) Twice the rate specified in the relevant Act provision;\n"
            "   (b) Twice the rate or rates in force; or\n"
            "   (c) 5%.\n"
            "3. Exceptions: Section 206AB does NOT apply to TDS under: Sec 192 (Salary), Sec 192A (PF withdrawal), Sec 194B/194BB (Lottery), Sec 194BA (Online games), Sec 194-IA (Immovable property), Sec 194-IB (Rent by individual/HUF), Sec 194M (Certain payments by individual/HUF), and Sec 194S (VDA payments by specified persons)."
        ),
        "thresholds_json": json.dumps({
            "Non-Filer Condition": "Not filed ITR for 1 immediately preceding AY whose due date expired",
            "TDS/TCS Threshold": "Aggregate TDS + TCS >= Rs. 50,000 in preceding year",
            "Higher Rate": "Highest of: 2x provision rate, 2x rate in force, or 5%",
            "Key Carve-outs": "Sec 192, 192A, 194B, 194BA, 194-IA, 194-IB, 194M"
        }),
        "common_mistakes": "Applying Section 206AB to salary payments under Section 192 or to property purchases under Section 194-IA. These sections are specifically excluded from higher TDS under 206AB.",
        "exam_priority": "HIGH",
        "mnemonic": "NON-FILER-TWICE-5: No ITR + 50k TDS in preceding year -> Deduct highest of 2x normal rate or 5%.",
        "bare_act_text": "Where tax is required to be deducted at source on any sum or income or amount paid, or payable, or credited, by a person to a specified person, the tax shall be deducted at the higher of the following rates, namely: at twice the rate specified in the relevant provision of this Act; or at twice the rate or rates in force; or at the rate of five per cent.",
        "is_amended": 0,
        "amendment_note": "Streamlined compliance mechanism requiring verification of deductor via MCA/ITD non-filer verification portal.",
        "sort_order": 8,
        "card": {
            "scenario_question": "ABC Ltd. pays professional fees of Rs. 4,00,000 to Mr. Somesh on 15th November 2024. Mr. Somesh did not file his return of income for AY 2024-25 (due date 31st July 2024 expired). His TDS credit in Form 26AS for FY 2023-24 was Rs. 68,000. What is the applicable TDS rate under Section 194J read with Section 206AB?",
            "model_answer": "1. Check Specified Person criteria: (a) Somesh failed to file ITR for preceding AY 2024-25 whose Sec 139(1) due date has expired; (b) Aggregate TDS in that year (Rs. 68,000) exceeds Rs. 50,000. Hence, Somesh is a 'specified person' under Sec 206AB. 2. Sec 194J normal rate = 10% (for technical/professional). 3. Higher Rate under Sec 206AB is highest of: (i) Twice normal rate = 2 x 10% = 20%; (ii) 5%. 4. Therefore, ABC Ltd. must deduct TDS @ 20% on Rs. 4,00,000 = Rs. 80,000.",
            "required_keywords": "Section 206AB, specified person, ITR not filed, TDS exceeded Rs. 50,000, twice the normal rate 20%, Section 194J"
        }
    },

    # 6. Paper 3B Ch 3 (ID 13): Real Estate Special Scheme
    {
        "chapter_id": 13,
        "section_code": "Real Estate GST Scheme",
        "title": "Real Estate Special GST Scheme (1%/5% Effective Rates & 80% Procurement Rule)",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Notification No. 03/2019-CT(R)",
        "key_provisions": (
            "1. Concessional Effective GST Rates (w.e.f. 01-04-2019):\n"
            "   (a) Affordable Residential Apartments: Effective 1% GST without ITC (Gross 1.5% less 1/3rd deemed value of land).\n"
            "       - Criteria: Carpet area up to 60 sq.m. in metropolitan cities (Delhi NCR, Mumbai MMR, Kolkata, Chennai, Bengaluru, Hyderabad) or up to 90 sq.m. in non-metros; AND gross consideration up to Rs. 45 Lakhs.\n"
            "   (b) Residential Apartments other than affordable: Effective 5% GST without ITC (Gross 7.5% less 1/3rd land deduction).\n"
            "   (c) Commercial Apartments in RREP (Residential Real Estate Project): Effective 5% GST without ITC (commercial carpet area <= 15% of total project carpet area).\n"
            "2. Mandatory 80% Procurement Condition:\n"
            "   - At least 80% of inputs and input services (other than grant of TDR, long term lease, electricity, HSD, petrol, natural gas) must be purchased from REGISTERED SUPPLIERS.\n"
            "   - Shortfall Rule: If procurement from registered suppliers is < 80%, promoter must pay GST @ 18% on the shortfall under Reverse Charge Mechanism (Sec 9(4)) by 30th June of subsequent FY in Form DRC-03.\n"
            "   - Special Cement & Capital Goods Rule: Cement procured from unregistered persons attracts 28% under RCM in the month of receipt itself (independent of the 80% shortfall). Capital goods attract applicable rates under RCM."
        ),
        "thresholds_json": json.dumps({
            "Affordable Housing Rate": "Effective 1% without ITC",
            "Affordable Carpet & Price Limit": "60 sqm (Metro) / 90 sqm (Non-metro) & <= Rs. 45 Lakhs",
            "Other Residential Apartments": "Effective 5% without ITC",
            "Registered Procurement Minimum": "80% of inputs and input services",
            "Shortfall RCM Rate": "18% (Cement @ 28% under RCM immediately)"
        }),
        "common_mistakes": "Postponing the RCM payment on unregistered cement purchases to the year-end 80% shortfall calculation. Cement purchased from unregistered suppliers must be paid under RCM @ 28% on a monthly basis in the month of purchase.",
        "exam_priority": "HIGH",
        "mnemonic": "REALTY-1-5-80: 1% affordable, 5% other, 80% registered procurement. 18% shortfall RCM, 28% cement RCM immediately.",
        "bare_act_text": "In case of residential apartments, the rate of tax shall be effective one per cent for affordable residential apartments and effective five per cent for other residential apartments, provided that eighty per cent of the value of inputs and input services shall be procured from registered persons, and tax on the shortfall shall be paid by the promoter under reverse charge at eighteen per cent, and on cement at twenty-eight per cent.",
        "is_amended": 1,
        "amendment_note": "Governs the landmark shift in real estate GST eliminating input tax credit for builders in favor of 1%/5% rates.",
        "sort_order": 3,
        "card": {
            "scenario_question": "A developer in Jaipur is constructing residential apartments. Total value of inputs and input services during FY 2024-25 was Rs. 100 Lakhs. The developer procured: (a) Inputs from registered suppliers: Rs. 65 Lakhs; (b) Cement from unregistered suppliers: Rs. 10 Lakhs; (c) Other general inputs from unregistered suppliers: Rs. 25 Lakhs. Explain the RCM liability under Section 9(4).",
            "model_answer": "1. Cement from unregistered suppliers: Must be paid under RCM @ 28% on monthly basis. RCM on cement = 28% of Rs. 10 Lakhs = Rs. 2.80 Lakhs. 2. Registered procurement threshold test: Total inputs = Rs. 100 Lakhs. Registered inputs = Rs. 65 Lakhs + Unregistered cement on which tax paid under RCM (treated as registered) Rs. 10 Lakhs = Rs. 75 Lakhs (75%). 3. Target is 80% (i.e. Rs. 80 Lakhs). Shortfall = 80L - 75L = Rs. 5 Lakhs. 4. Shortfall liability under Sec 9(4) = 18% on Rs. 5 Lakhs = Rs. 90,000 (payable in DRC-03 by 30th June 2025).",
            "required_keywords": "Notification 03/2019, 80% registered procurement rule, cement from unregistered 28% RCM, shortfall 5% taxed at 18% RCM, Section 9(4)"
        }
    },

    # 7. Paper 3B Ch 10 (ID 60): E-Way Bill (Rules 138, 138A, 138E)
    {
        "chapter_id": 60,
        "section_code": "Rule 138, 138A & 138E",
        "title": "E-Way Bill Generation, Distance-Based Validity & Rule 138E Blocking Provisions",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Rule 138 CGST Rules",
        "key_provisions": (
            "1. Threshold for Mandatory Generation: Consignment value of goods exceeds Rs. 50,000 (including CGST/SGST/IGST and cess, but excluding exempt goods value when billed together).\n"
            "2. Exceptions to Rs. 50,000 Threshold (E-Way bill mandatory EVEN IF value <= Rs. 50,000):\n"
            "   (a) Inter-State transfer of goods by Principal to Job-Worker;\n"
            "   (b) Inter-State transport of Handicraft goods by person exempted from registration.\n"
            "3. Distance Validity Norms:\n"
            "   - General Cargo (Other than Over Dimensional Cargo / Multimodal with vessel): 1 day for distance up to 200 km, and 1 additional day for every 200 km or part thereof (increased from 100 km).\n"
            "   - Over Dimensional Cargo (ODC) or Multimodal transport involving ship: 1 day for distance up to 20 km, and 1 additional day for every 20 km or part thereof.\n"
            "4. Extension of Validity: Can be extended within 8 hours before or 8 hours after the time of expiry.\n"
            "5. Rule 138E Blocking of E-Way Bill Facility: Generation of E-way bill is BLOCKED if a registered person fails to furnish: (a) GSTR-3B for consecutive TWO tax periods; or (b) Statement in CMP-08 (composition) for consecutive TWO quarters."
        ),
        "thresholds_json": json.dumps({
            "Mandatory Consignment Threshold": "Exceeding Rs. 50,000",
            "Normal Cargo Validity Rate": "200 km per day (or part thereof)",
            "ODC Cargo Validity Rate": "20 km per day (or part thereof)",
            "Extension Window": "8 hours before or 8 hours after expiry",
            "Rule 138E Blocking Threshold": "Default in returns for 2 consecutive tax periods"
        }),
        "common_mistakes": "Applying the old 100 km per day rule. The standard validity rate is 200 km per day. Calculating validity expiry as 24 hours from generation instead of midnight of the following day.",
        "exam_priority": "HIGH",
        "mnemonic": "EWB-200-8-2: 200 km per day, 8-hour extension window, blocked after 2 missed returns.",
        "bare_act_text": "Every registered person who causes movement of goods of consignment value exceeding fifty thousand rupees shall generate an e-way bill. The validity of an e-way bill shall be one day for every two hundred kilometres or part thereof. No person shall be allowed to furnish information in Part A of Form GST EWB-01 in respect of a person who has not furnished returns for two consecutive tax periods.",
        "is_amended": 1,
        "amendment_note": "Normal cargo distance validity revised to 200 km per day, cutting logistics transit buffer.",
        "sort_order": 2,
        "card": {
            "scenario_question": "A consignment of electronic goods valued at Rs. 1,40,000 is transported from Noida to Nagpur (distance 920 km). The E-way bill was generated on Tuesday, 10th October at 11:00 AM. (1) What is the total validity period of this E-way bill? (2) Exactly when will the validity expire?",
            "model_answer": "1. Distance Validity Rule: 1 day for the first 200 km, plus 1 additional day for every 200 km or part thereof. Total distance = 920 km. Number of days = 920 / 200 = 4.6 -> Rounded up to 5 days. 2. Expiry Timing: The first day ends at the midnight of the day following generation (i.e. Wednesday midnight is Day 1). 5 days validity: Day 1: Wed midnight, Day 2: Thu midnight, Day 3: Fri midnight, Day 4: Sat midnight, Day 5: Sunday, 15th October midnight (12:00 midnight). The validity expires at 12:00 midnight on Sunday, 15th October.",
            "required_keywords": "Rule 138, 200 km per day or part thereof, 920 km = 5 days, validity expires at midnight, Sunday 15th October midnight"
        }
    },

    # 8. Paper 3B Ch 15 (ID 86): Sec 129 & 130 Penalties
    {
        "chapter_id": 86,
        "section_code": "Sec 129 & Sec 130",
        "title": "Detention, Seizure, 200% Penalty & Confiscation of Goods in Transit",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 129, 130",
        "key_provisions": (
            "1. Detention and Seizure of Goods & Conveyances [Sec 129]:\n"
            "   - Applies when goods are transported in contravention of GST law/rules (e.g., without e-way bill, fake invoice).\n"
            "   - Release where Owner comes forward [Sec 129(1)(a)]: Penalty equal to 200% OF THE TAX PAYABLE on such goods (for exempt goods: 2% of value of goods or Rs. 25,000, whichever is less).\n"
            "   - Release where Owner does NOT come forward [Sec 129(1)(b)]: Penalty equal to HIGHER of: 50% of the value of the goods OR 200% of the tax payable (for exempt goods: 5% of value or Rs. 25,000, whichever is less).\n"
            "2. Notice & Order: Proper officer must issue notice within 7 days of detention and pass order within 7 days of service of notice.\n"
            "3. Conveyance Penalty [Sec 129(6)]: Transporter can secure release of vehicle on payment of penalty under Sec 129(3) or Rs. 1,00,000, whichever is less.\n"
            "4. Confiscation [Sec 130]: Triggered where supply/transport is carried out with INTENT TO EVADE payment of tax. Option to pay fine in lieu of confiscation (cannot exceed market value less tax)."
        ),
        "thresholds_json": json.dumps({
            "Owner Comes Forward Penalty": "200% of the tax payable",
            "Owner Not Coming Forward Penalty": "Higher of 50% of goods value or 200% of tax",
            "Notice Issuance Window": "7 days of detention",
            "Order Passing Window": "7 days of notice service",
            "Transporter Conveyance Cap": "Rs. 1,00,000 or penalty, whichever is less"
        }),
        "common_mistakes": "Applying the old pre-amendment formula (100% tax + 100% penalty). Post-amendment, the tax is not paid separately under Sec 129; the penalty ITSELF is 200% of the tax payable.",
        "exam_priority": "HIGH",
        "mnemonic": "PENAL-200: Owner comes forward = 200% tax. Owner hides = Higher of 50% value or 200% tax. Transporter vehicle cap = 1 Lakh.",
        "bare_act_text": "Where any person transports any goods in contravention of this Act, all such goods and conveyances shall be liable to detention or seizure and shall be released on payment of penalty equal to two hundred per cent of the tax payable on such goods where the owner comes forward, or on payment of penalty equal to fifty per cent of the value of goods or two hundred per cent of tax, whichever is higher, where the owner does not come forward.",
        "is_amended": 1,
        "amendment_note": "Penalty rationalized to a single penalty of 200% of tax payable, decoupling tax from penalty payment.",
        "sort_order": 2,
        "card": {
            "scenario_question": "A truck carrying taxable goods worth Rs. 10,00,000 (applicable GST @ 18% = Rs. 1,80,000) was intercepted by GST authorities. The driver could not produce a valid E-way bill. (1) What is the penalty payable to release the goods if the owner comes forward? (2) What is the penalty if the owner does not come forward?",
            "model_answer": "1. If Owner Comes Forward [Sec 129(1)(a)]: Penalty is equal to 200% of the tax payable on such goods. Tax payable = 18% of Rs. 10,00,000 = Rs. 1,80,000. Penalty = 200% of Rs. 1,80,000 = Rs. 3,60,000. 2. If Owner Does NOT Come Forward [Sec 129(1)(b)]: Penalty is higher of: (i) 50% of value of goods = 50% of 10,00,000 = Rs. 5,00,000; or (ii) 200% of tax payable = 200% of 1,80,000 = Rs. 3,60,000. Higher amount is Rs. 5,00,000. Therefore, penalty is Rs. 5,00,000.",
            "required_keywords": "Section 129, owner comes forward 200% of tax payable Rs. 3,60,000, owner does not come forward higher of 50% value or 200% tax, Rs. 5,00,000"
        }
    }
]

def seed_niche():
    conn = get_db()
    c = conn.cursor()
    print("Seeding Paper 3A & Paper 3B Niche Examination Topics...")
    inserted = 0
    for s in NICHE_DATA:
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
        print(f"  + Added Niche Topic: {s['section_code']} - {s['title']}")

    conn.commit()
    conn.close()
    print(f"Successfully seeded {inserted} Taxation & GST niche topics and active recall cards.")

if __name__ == '__main__':
    seed_niche()
