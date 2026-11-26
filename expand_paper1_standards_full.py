"""
Upgrade & Expand Paper 1 Accounting Standards to Full Depth
Populates comprehensive edge-cases, statutory provisions, numerical thresholds,
ICAI exam traps, mnemonics, and scenario cards for:
- AS 15: Employee Benefits (Defined Benefit, Actuarial Gains/Losses in P&L, PUC Method)
- AS 19: Leases (Finance lease 5 tests, Lessor unearned income, Sale & Leaseback 3 cases)
- AS 22: Taxes on Income (Timing vs Permanent, DTA Virtual Certainty on carry-forward loss)
- AS 28: Impairment of Assets (Recoverable Amount, Value in Use, CGU Goodwill write-off, Reversal cap)
- AS 10 (Revised): Property, Plant & Equipment (Component Accounting, Decommissioning cost)
- AS 16: Borrowing Costs (Qualifying asset 12m, Specific vs General capitalization rate, Suspension)
- AS 7: Construction Contracts (Percentage of Completion, Immediate Foreseeable Loss)
- AS 14: Amalgamations (Merger Pooling of Interests vs Purchase Method, Statutory Reserves)
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

STANDARDS_UPGRADES = [
    # 1. AS 15: Employee Benefits (Ch 5 - ID 46)
    {
        "section_code": "AS 15",
        "title": "Employee Benefits — Defined Benefit Obligations, Actuarial Gains/Losses & PUC Method",
        "chapter_id": 46,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 15 (Revised 2005)",
        "key_provisions": (
            "1. Four Categories of Employee Benefits:\n"
            "   (a) Short-term employee benefits (wages, paid annual leave, sick leave within 12 months) -> recognized as undiscounted expense.\n"
            "   (b) Post-employment benefits (gratuity, pension, post-employment medical care).\n"
            "   (c) Other long-term employee benefits (long-service leave, sabbatical leave).\n"
            "   (d) Termination benefits (voluntary retirement schemes).\n"
            "2. Defined Contribution vs Defined Benefit Plans:\n"
            "   - Defined Contribution: Enterprise pays fixed contributions into fund (e.g. Provident Fund); has no legal or constructive obligation to pay further. Expense recognized on accrual.\n"
            "   - Defined Benefit: Enterprise has obligation to provide agreed benefits; actuarial risk and investment risk fall on enterprise.\n"
            "3. Actuarial Valuation & Accounting under Defined Benefit:\n"
            "   - Projected Unit Credit (PUC) Method must be used to measure present value of obligation.\n"
            "   - Actuarial Gains and Losses: MUST be recognized IMMEDIATELY in the Statement of Profit and Loss as income or expense (NO deferral or corridor approach allowed under Indian AS 15).\n"
            "   - Past Service Cost: Recognized immediately in P&L to the extent benefits are already vested; unvested benefits amortized on straight-line basis over average vesting period."
        ),
        "thresholds_json": json.dumps({
            "Valuation Method": "Projected Unit Credit (PUC) Method",
            "Actuarial Gains/Losses": "Recognized IMMEDIATELY in Profit and Loss Statement",
            "Discount Rate Base": "Market yields on Government bonds",
            "Past Service Cost Vested": "Recognized immediately in P&L",
            "Past Service Cost Unvested": "Amortized straight-line over average vesting period"
        }),
        "common_mistakes": "Deferring actuarial gains/losses using a corridor approach or parking them in reserves. Under AS 15, ALL actuarial gains and losses must be recognized immediately in the Statement of Profit and Loss.",
        "exam_priority": "HIGH",
        "mnemonic": "PUC-IMMEDIATE: Projected Unit Credit valuation; Actuarial swings hit P&L immediately; Vested past service cost hits P&L now.",
        "bare_act_text": "An enterprise should use the Projected Unit Credit Method to determine the present value of its defined benefit obligations and the related current service cost and past service cost. Actuarial gains and losses should be recognized immediately in the statement of profit and loss as income or expense.",
        "is_amended": 0,
        "amendment_note": "Governs the actuarial provisioning of long-term retirement and gratuity liabilities.",
        "sort_order": 3,
        "card": {
            "scenario_question": "ABC Ltd. operates a defined benefit gratuity plan. At the beginning of the year, the present value of obligation was Rs. 20,00,000. During the year, current service cost was Rs. 2,50,000, interest cost was Rs. 1,60,000, and benefits paid were Rs. 1,80,000. At year-end, the actuarial valuation determined the present value of the obligation to be Rs. 23,20,000. Calculate the actuarial gain or loss and explain its accounting treatment under AS 15.",
            "model_answer": "1. Expected Obligation at year-end = Opening Obligation (Rs. 20,00,000) + Current Service Cost (Rs. 2,50,000) + Interest Cost (Rs. 1,60,000) - Benefits Paid (Rs. 1,80,000) = Rs. 22,30,000. 2. Actual Obligation at year-end = Rs. 23,20,000. 3. Actuarial Loss = Actual Obligation (Rs. 23,20,000) - Expected Obligation (Rs. 22,30,000) = Rs. 90,000. 4. Accounting Treatment: Under AS 15, the entire actuarial loss of Rs. 90,000 must be recognized immediately as an expense in the Statement of Profit and Loss for the year. It cannot be deferred or amortized.",
            "required_keywords": "AS 15, Expected obligation Rs. 22,30,000, Actuarial loss Rs. 90,000, recognized immediately in Profit and Loss, Projected Unit Credit"
        }
    },

    # 2. AS 19: Leases (Ch 4 - ID 45)
    {
        "section_code": "AS 19",
        "title": "Leases — Finance Lease Criteria, Unearned Finance Income & Sale and Leaseback Accounting",
        "chapter_id": 45,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 19 Leases",
        "key_provisions": (
            "1. Finance Lease Classification Tests (Substance over Form - Any one met):\n"
            "   (a) Lease transfers ownership to lessee by end of lease term;\n"
            "   (b) Lessee has option to purchase asset at price significantly below fair value (bargain purchase);\n"
            "   (c) Lease term is for major part of economic life of asset (ordinarily >= 75%);\n"
            "   (d) At inception, Present Value of Minimum Lease Payments (PV of MLP) substantially equals fair value (ordinarily >= 90%);\n"
            "   (e) Leased asset is of specialized nature such that only lessee can use it without major modifications.\n"
            "2. Accounting in Lessee's Books (Finance Lease):\n"
            "   - Asset & Liability recognized at LOWER of Fair Value of asset and Present Value of Minimum Lease Payments.\n"
            "   - Discount rate: Interest rate implicit in the lease, or lessee's incremental borrowing rate.\n"
            "3. Accounting in Lessor's Books (Finance Lease):\n"
            "   - Recognize receivable equal to Net Investment in the Lease = Gross Investment (MLP + Unguaranteed Residual Value) discounted at implicit rate.\n"
            "   - Unearned Finance Income = Gross Investment MINUS Net Investment.\n"
            "4. Sale and Leaseback Accounting:\n"
            "   - Resulting in Finance Lease: Any excess of sale proceeds over carrying amount shall be DEFERRED AND AMORTIZED over lease term in proportion to depreciation.\n"
            "   - Resulting in Operating Lease:\n"
            "     (a) Sale Price = Fair Value: Profit or loss recognized IMMEDIATELY in P&L.\n"
            "     (b) Sale Price < Fair Value: Profit/loss recognized immediately, EXCEPT if loss is compensated by future below-market lease payments, it is deferred and amortized.\n"
            "     (c) Sale Price > Fair Value: Excess over fair value is DEFERRED AND AMORTIZED over period of asset use."
        ),
        "thresholds_json": json.dumps({
            "Economic Life Benchmark": ">= 75% of economic life indicates finance lease",
            "PV of MLP Benchmark": ">= 90% of Fair Value indicates finance lease",
            "Lessee Recognition Value": "Lower of Fair Value and PV of Minimum Lease Payments",
            "Sale & Leaseback (Finance)": "Gain deferred and amortized over lease term"
        }),
        "common_mistakes": "Recognizing profit immediately on a sale and leaseback transaction that results in a Finance Lease. In a finance leaseback, the transaction is purely a financing arrangement; any gain must be deferred and amortized over the lease term.",
        "exam_priority": "HIGH",
        "mnemonic": "75-90-LOWER: 75% life, 90% PV = Finance lease. Book at lower of Fair Value or PV. Finance leaseback gain is deferred.",
        "bare_act_text": "A lease is classified as a finance lease if it transfers substantially all the risks and rewards incident to ownership. If a sale and leaseback transaction results in a finance lease, any excess of sales proceeds over the carrying amount should not be immediately recognized as income in the financial statements of a seller-lessee, but should be deferred and amortized over the lease term in proportion to the depreciation of the leased asset.",
        "is_amended": 0,
        "amendment_note": "Rigorous lease classification and lessor/lessee accounting under AS 19.",
        "sort_order": 5,
        "card": {
            "scenario_question": "Starline Ltd. sold a plant having a carrying book value of Rs. 40 Lakhs to a leasing entity for Rs. 50 Lakhs and immediately leased it back for 5 years under a Finance Lease. Starline recognized the Rs. 10 Lakhs profit immediately in its Profit & Loss Account. The plant is depreciated on a straight-line basis over 5 years. Evaluate the compliance with AS 19.",
            "model_answer": "Under AS 19, where a sale and leaseback transaction results in a FINANCE LEASE, the transaction is in substance a financing arrangement. Therefore, any excess of sale proceeds over the carrying amount (Rs. 50 Lakhs - Rs. 40 Lakhs = Rs. 10 Lakhs) CANNOT be recognized immediately as income in the Profit and Loss Account. The Rs. 10 Lakhs gain must be deferred and amortized over the lease term (5 years) in proportion to the depreciation of the leased asset (i.e. Rs. 2 Lakhs credited to P&L per year). Starline Ltd.'s immediate profit recognition of Rs. 10 Lakhs violates AS 19.",
            "required_keywords": "AS 19, Sale and leaseback, finance lease, profit cannot be recognized immediately, deferred and amortized over lease term, Rs. 2 Lakhs per year"
        }
    },

    # 3. AS 22: Taxes on Income (Ch 6 - ID 47)
    {
        "section_code": "AS 22",
        "title": "Accounting for Taxes on Income — Timing Differences & Strict Virtual Certainty for DTA",
        "chapter_id": 47,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 22 Taxes on Income",
        "key_provisions": (
            "1. Core Principles of Deferred Tax:\n"
            "   - Tax expense for the period = Current Tax + Deferred Tax.\n"
            "   - Timing Differences: Differences between taxable income and accounting income that originate in one period and are capable of reversal in one or more subsequent periods (e.g. depreciation rate differences, Sec 43B disallowances).\n"
            "   - Permanent Differences: Differences that originate in one period and do NOT reverse subsequently (e.g. CSR expenses disallowed permanently, tax-exempt agricultural income, penalties).\n"
            "2. Deferred Tax Asset (DTA) vs Deferred Tax Liability (DTL):\n"
            "   - Timing difference where Accounting Income > Taxable Income -> Deferred Tax Liability (DTL).\n"
            "   - Timing difference where Taxable Income > Accounting Income -> Deferred Tax Asset (DTA).\n"
            "3. Strict Tests for Recognition of Deferred Tax Asset (DTA):\n"
            "   (a) General Timing Differences: DTA is recognized ONLY to the extent that there is REASONABLE CERTAINTY that sufficient future taxable income will be available.\n"
            "   (b) Unabsorbed Depreciation or Carry-Forward of Losses: DTA is recognized ONLY to the extent that there is VIRTUAL CERTAINTY SUPPORTED BY CONVINCING EVIDENCE that sufficient future taxable income will be available.\n"
            "   - Virtual certainty cannot be based on mere management projections; it requires binding export orders, profitable long-term contracts, or existing backlog guaranteeing future taxable profit.\n"
            "4. Measurement & Non-Discounting: DTA/DTL measured using tax rates substantively enacted by balance sheet date. DTA/DTL is NEVER discounted to present value."
        ),
        "thresholds_json": json.dumps({
            "General DTA Standard": "Reasonable Certainty of future taxable profit",
            "Loss / Unabsorbed Dep DTA Standard": "VIRTUAL CERTAINTY supported by CONVINCING EVIDENCE",
            "Discounting of DTA/DTL": "STRICTLY PROHIBITED",
            "Applicable Tax Rate": "Substantively enacted rate at Balance Sheet date"
        }),
        "common_mistakes": "Creating a Deferred Tax Asset on carry-forward business losses based on simple management budgets or future market optimism. AS 22 strictly demands virtual certainty supported by convincing objective evidence (e.g. binding non-cancellable profitable orders).",
        "exam_priority": "HIGH",
        "mnemonic": "VIRTUAL-LOSS-NO-DISCOUNT: Loss DTA needs Virtual Certainty + Convincing Evidence. Never discount deferred taxes.",
        "bare_act_text": "Deferred tax should be recognized for all timing differences, subject to the consideration of prudence in respect of deferred tax assets. Where an enterprise has unabsorbed depreciation or carry forward of losses under tax laws, deferred tax assets should be recognized only to the extent that there is virtual certainty supported by convincing evidence that sufficient future taxable income will be available against which such deferred tax assets can be realized.",
        "is_amended": 0,
        "amendment_note": "Governs balance sheet tax provisions and deferred tax asset realization testing.",
        "sort_order": 6,
        "card": {
            "scenario_question": "Nova Ltd. incurred a business loss of Rs. 80 Lakhs in FY 2023-24, resulting in a tax loss carry-forward. The CFO created a Deferred Tax Asset (DTA) of Rs. 24 Lakhs (@ 30% tax rate) on the basis that management expects a turnaround next year based on projected sales growth. Nova has no binding contracts or existing order backlog. Is the creation of DTA justified under AS 22?",
            "model_answer": "No. Under AS 22, where an enterprise has unabsorbed depreciation or carry-forward of business losses, a Deferred Tax Asset can be recognized ONLY to the extent that there is VIRTUAL CERTAINTY SUPPORTED BY CONVINCING EVIDENCE that sufficient future taxable income will be available against which such DTA can be realized. Virtual certainty requires objective, verifiable evidence (such as binding non-cancellable sales orders or profitable executed agreements). Mere management expectations or internal sales growth projections do NOT constitute convincing evidence. Therefore, the creation of DTA of Rs. 24 Lakhs is not justified and violates AS 22.",
            "required_keywords": "AS 22, unabsorbed loss carry-forward, virtual certainty supported by convincing evidence, internal projections not convincing evidence, creation of DTA not justified"
        }
    },

    # 4. AS 28: Impairment of Assets (Ch 4 - ID 45)
    {
        "section_code": "AS 28",
        "title": "Impairment of Assets — Recoverable Amount, Value in Use, CGU Allocation & Reversal Rules",
        "chapter_id": 45,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 28 Impairment",
        "key_provisions": (
            "1. Impairment Trigger: An asset is impaired when its Carrying Amount EXCEEDS its Recoverable Amount.\n"
            "   - Impairment Loss = Carrying Amount MINUS Recoverable Amount (recognized immediately in P&L, unless asset carried at revalued amount under AS 10).\n"
            "2. Recoverable Amount = HIGHER of Net Selling Price and Value in Use:\n"
            "   (a) Net Selling Price = Fair value in an arm's length transaction MINUS incremental costs directly attributable to the disposal.\n"
            "   (b) Value in Use = Present Value of estimated future cash flows expected to arise from continuing use of asset and from its disposal at end of useful life.\n"
            "3. Cash-Generating Unit (CGU):\n"
            "   - Smallest identifiable group of assets that generates cash inflows largely independent of other assets.\n"
            "   - Impairment Allocation Order: When an impairment loss is recognized for a CGU, it is allocated:\n"
            "     (i) FIRST, to write down any Goodwill allocated to the CGU to NIL;\n"
            "     (ii) SECOND, to other assets of the unit pro-rata on the basis of the carrying amount of each asset.\n"
            "   - Floor Limit: Carrying amount of an asset cannot be reduced below HIGHEST of its Net Selling Price (if determinable), Value in Use (if determinable), or ZERO.\n"
            "4. Reversal of Impairment Loss:\n"
            "   - General Assets: Reversal recognized in P&L, but capped at carrying amount that would have been determined (net of amortization/depreciation) had NO impairment loss been recognized in prior years.\n"
            "   - Goodwill: Impairment loss recognized for Goodwill CAN NEVER BE REVERSED in a subsequent period."
        ),
        "thresholds_json": json.dumps({
            "Recoverable Amount": "HIGHER of Net Selling Price and Value in Use",
            "Impairment Loss Formula": "Carrying Amount - Recoverable Amount",
            "CGU Allocation Priority": "Goodwill FIRST, then other assets pro-rata",
            "Asset Write-Down Floor": "Highest of Net Selling Price, Value in Use, or Zero",
            "Goodwill Impairment Reversal": "STRICTLY PROHIBITED"
        }),
        "common_mistakes": "Reversing an impairment loss on Goodwill when circumstances improve. Reversal of impairment on Goodwill is strictly prohibited under AS 28. Reducing an individual asset below its net selling price during CGU allocation.",
        "exam_priority": "HIGH",
        "mnemonic": "HIGH-REC-GOOD-FIRST: Recoverable = Higher of Selling Price & Value in Use. CGU loss hits Goodwill first. Goodwill impairment never reverses.",
        "bare_act_text": "An impairment loss is the amount by which the carrying amount of an asset exceeds its recoverable amount. The recoverable amount of an asset is the higher of its net selling price and its value in use. An impairment loss recognized for goodwill should not be reversed in a subsequent period.",
        "is_amended": 0,
        "amendment_note": "Governs the write-down of overvalued capital assets and CGU goodwill.",
        "sort_order": 7,
        "card": {
            "scenario_question": "A Cash Generating Unit (CGU) has the following carrying amounts: Goodwill: Rs. 40 Lakhs; Plant & Machinery: Rs. 80 Lakhs; Building: Rs. 80 Lakhs (Total = Rs. 200 Lakhs). The recoverable amount of the CGU is assessed at Rs. 140 Lakhs. The net selling price of the Building is Rs. 75 Lakhs. Allocate the impairment loss among the assets.",
            "model_answer": "1. Total Impairment Loss = Carrying Amount (Rs. 200 Lakhs) - Recoverable Amount (Rs. 140 Lakhs) = Rs. 60 Lakhs. 2. Allocation Step 1 (Goodwill): Allocated first to extinguish Goodwill = Rs. 40 Lakhs (Goodwill becomes NIL). Remaining impairment loss = Rs. 60L - 40L = Rs. 20 Lakhs. 3. Allocation Step 2 (Pro-rata on Plant & Building): Plant (80L) and Building (80L) are in 1:1 ratio -> Rs. 10 Lakhs each. 4. Floor Limit Test: Building carrying amount would become 80L - 10L = Rs. 70 Lakhs. But its net selling price is Rs. 75 Lakhs. Under AS 28, building cannot be reduced below its net selling price (Rs. 75L). Hence, impairment allocated to Building is restricted to Rs. 5 Lakhs (80L - 75L). 5. Re-allocation: The unallocated Rs. 5 Lakhs is transferred to Plant & Machinery. Final Allocation: Goodwill = Rs. 40L (Balance: 0); Building = Rs. 5L (Balance: 75L); Plant & Machinery = Rs. 15L (Balance: 65L). Total Loss = Rs. 60 Lakhs.",
            "required_keywords": "AS 28, Total impairment loss Rs. 60 Lakhs, Goodwill written off first Rs. 40 Lakhs, Building floor limit Rs. 75 Lakhs, Plant Rs. 15 Lakhs impairment"
        }
    },

    # 5. AS 10 (Revised): Property, Plant & Equipment (Ch 4 - ID 45)
    {
        "section_code": "AS 10",
        "title": "Property, Plant & Equipment (PPE) — Component Accounting, Decommissioning Costs & Revaluation",
        "chapter_id": 45,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 10 (Revised 2016)",
        "key_provisions": (
            "1. Recognition Criteria: PPE recognized if probable that future economic benefits will flow and cost can be measured reliably.\n"
            "2. Initial Elements of Cost:\n"
            "   (a) Purchase price (including import duties, non-refundable taxes, after deducting trade discounts and rebates);\n"
            "   (b) Directly attributable costs of bringing asset to location and condition for intended use (site preparation, initial delivery, installation, testing costs net of test-run sales);\n"
            "   (c) Initial estimate of Decommissioning, Restoration and Site Rehabilitation Costs: Capitalized into asset cost at Present Value with corresponding provision under AS 29.\n"
            "   (d) Excluded: Administration costs, general overheads, startup/pre-operating expenses, costs of opening new facility.\n"
            "3. Component Accounting (Mandatory):\n"
            "   - Each part of an item of PPE with a cost that is significant in relation to total cost of item and having a different useful life MUST be depreciated SEPARATELY (e.g., aircraft airframe vs aircraft engines).\n"
            "4. Subsequent Measurement Models:\n"
            "   - Cost Model: Cost less accumulated depreciation and impairment.\n"
            "   - Revaluation Model: Entire class of PPE revalued. Upward revaluation credited to Revaluation Reserve (OCI/Reserves); Downward charged to P&L (unless reversing prior revaluation reserve on same asset)."
        ),
        "thresholds_json": json.dumps({
            "Component Accounting": "Mandatory for significant parts with different useful lives",
            "Decommissioning Cost": "Capitalized at Present Value at inception",
            "Revaluation Frequency": "Sufficient regularity (3 to 5 years)",
            "Administration Overheads": "STRICTLY EXCLUDED from asset cost"
        }),
        "common_mistakes": "Expensing the initial estimate of dismantling and site restoration costs in the Profit & Loss Account in the year of installation. Dismantling costs must be capitalized into the cost of PPE at present value.",
        "exam_priority": "HIGH",
        "mnemonic": "COMP-RESTORE-REVAL: Separate components with distinct lives; Capitalize decommissioning PV; Revaluation applies to entire asset class.",
        "bare_act_text": "The cost of an item of property, plant and equipment comprises its purchase price, directly attributable costs, and the initial estimate of the costs of dismantling and removing the item and restoring the site on which it is located. Each part of an item of property, plant and equipment with a cost that is significant in relation to the total cost shall be depreciated separately.",
        "is_amended": 1,
        "amendment_note": "Revised AS 10 harmonized with IFRS IAS 16, mandating component accounting and decommissioning provisions.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Global Power Ltd. acquired an offshore wind turbine for Rs. 10 Crores. Installation costs were Rs. 50 Lakhs. The operating license mandates that the turbine must be dismantled and the seabed restored at the end of its 20-year useful life. The estimated decommissioning cost in 20 years is Rs. 2 Crores, and the present value of this obligation is Rs. 40 Lakhs. General administrative costs allocated were Rs. 15 Lakhs. What is the initial cost of the turbine under AS 10?",
            "model_answer": "Under AS 10 (Revised), the initial cost of PPE includes: (1) Purchase price: Rs. 10,00,00,000; (2) Directly attributable installation costs: Rs. 50,00,000; (3) Present value of decommissioning and site restoration obligation: Rs. 40,00,000 (with a corresponding credit to Provision for Decommissioning under AS 29). General administrative costs (Rs. 15 Lakhs) do not directly relate to bringing the asset to working condition and must be expensed in P&L. Total initial cost of the turbine = Rs. 10,00,00,000 + 50,00,000 + 40,00,000 = Rs. 10,90,00,000 (Rs. 10.90 Crores).",
            "required_keywords": "AS 10 (Revised), purchase price Rs. 10 Crores, installation Rs. 50 Lakhs, present value of decommissioning Rs. 40 Lakhs, admin costs excluded, initial cost Rs. 10.90 Crores"
        }
    },

    # 6. AS 16: Borrowing Costs (Ch 4 - ID 45)
    {
        "section_code": "AS 16",
        "title": "Borrowing Costs — Qualifying Asset Period (12 Months), Capitalization Rate & Suspension Rules",
        "chapter_id": 45,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 16 Borrowing Costs",
        "key_provisions": (
            "1. Qualifying Asset Definition:\n"
            "   - An asset that NECESSARILY takes a SUBSTANTIAL PERIOD OF TIME to get ready for its intended use or sale.\n"
            "   - Substantial Period of Time: Ordinarily a period of at least 12 MONTHS, unless a shorter period can be justified considering the facts of the case.\n"
            "   - Assets that are ready for use when acquired (or inventories routinely produced in short cycles) are NOT qualifying assets.\n"
            "2. Capitalization of Borrowing Costs:\n"
            "   (a) Specific Borrowings: Actual borrowing costs incurred during period of acquisition/construction, LESS any investment income on the temporary investment of those borrowings.\n"
            "   (b) General Borrowings: Capitalization Rate = Weighted Average Rate of all general borrowings outstanding during the period. Capitalized cost = Expenditure on qualifying asset x Capitalization Rate.\n"
            "   - Ceiling Rule: Amount of borrowing costs capitalized cannot exceed actual borrowing costs incurred during that period.\n"
            "3. Suspension & Cessation of Capitalization:\n"
            "   - Suspension: Capitalization MUST BE SUSPENDED during extended periods in which active development of the asset is interrupted (not suspended during normal technical or weather delays).\n"
            "   - Cessation: Capitalization ceases when substantially all the activities necessary to prepare the qualifying asset for its intended use or sale are complete."
        ),
        "thresholds_json": json.dumps({
            "Substantial Period Benchmark": "Ordinarily at least 12 Months",
            "Specific Borrowing Offset": "Deduct income from temporary investment of surplus loan funds",
            "General Borrowing Rate": "Weighted Average Borrowing Cost",
            "Suspension Condition": "Extended periods of abnormal active work stoppage"
        }),
        "common_mistakes": "Failing to deduct interest earned on temporary reinvestment of specific borrowed funds from the capitalized borrowing cost. Investment income earned on unutilized specific borrowing funds MUST reduce capitalized interest.",
        "exam_priority": "HIGH",
        "mnemonic": "QUAL-12M-NET: Qualifying takes 12m; Net off temporary investment income; Suspend during extended work stoppages.",
        "bare_act_text": "Borrowing costs that are directly attributable to the acquisition, construction or production of a qualifying asset should be capitalized as part of the cost of that asset. To the extent that funds are borrowed specifically for the purpose of obtaining a qualifying asset, the amount of borrowing costs eligible for capitalization should be determined as the actual borrowing costs incurred less any investment income on the temporary investment of those borrowings.",
        "is_amended": 0,
        "amendment_note": "Governs interest capitalization on major infrastructure and industrial plant construction.",
        "sort_order": 4,
        "card": {
            "scenario_question": "Symphony Ltd. took a specific loan of Rs. 100 Lakhs @ 10% p.a. on 1st April 2023 to construct a custom production plant (construction period: 18 months). Construction began immediately. During the first 6 months, unutilized loan funds of Rs. 40 Lakhs were temporarily kept in short-term bank fixed deposits, earning interest of Rs. 1,40,000. In December 2023, work was completely halted for 2 months due to a major non-routine labor strike. Calculate the borrowing cost to be capitalized for FY 2023-24.",
            "model_answer": "1. Gross Specific Borrowing Cost for 12 months = Rs. 100 Lakhs x 10% = Rs. 10,00,000. 2. Less Temporary Investment Income: Under AS 16, interest earned on unutilized specific borrowing funds (Rs. 1,40,000) must be deducted from borrowing cost = Rs. 10,00,000 - Rs. 1,40,000 = Rs. 8,60,000. 3. Suspension of Capitalization: Work was halted for 2 months due to an abnormal labor strike (an extended period of abnormal active stoppage). Capitalization must be suspended for these 2 months. 4. Allowable Capitalization Period = 10 months (out of 12 months). Capitalized Borrowing Cost = 10/12 x Rs. 8,60,000 = Rs. 7,16,667. The remaining borrowing cost of Rs. 1,43,333 is charged as an expense to the Profit and Loss Account.",
            "required_keywords": "AS 16, specific borrowing interest Rs. 10,00,000, deduct temporary investment income Rs. 1,40,000, suspension for 2 months abnormal strike, capitalized Rs. 7,16,667, P&L expense Rs. 1,43,333"
        }
    },

    # 7. AS 7: Construction Contracts (Ch 5 - ID 46)
    {
        "section_code": "AS 7",
        "title": "Construction Contracts — Percentage of Completion Method & Immediate Foreseeable Loss Provisioning",
        "chapter_id": 46,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 7 (Revised 2002)",
        "key_provisions": (
            "1. Percentage of Completion Method (POCM) (Mandatory):\n"
            "   - Contract revenue and contract costs recognized as revenue and expenses by reference to stage of completion at reporting date.\n"
            "   - Stage of Completion Determination (Cost-to-Cost Method):\n"
            "     Degree of Completion = (Cumulative Contract Costs Incurred to Date) / (Total Estimated Contract Costs).\n"
            "   - Cumulative Revenue to Date = Degree of Completion x Total Contract Revenue.\n"
            "   - Revenue for the Current Period = Cumulative Revenue to Date MINUS Revenue recognized in prior periods.\n"
            "2. Mandatory Foreseeable Loss Provisioning (The Golden Exam Rule):\n"
            "   - When it is probable that Total Contract Costs will EXCEED Total Contract Revenue, the EXPECTED LOSS MUST BE RECOGNIZED AS AN EXPENSE IMMEDIATELY.\n"
            "   - The entire expected loss is recognized in full in the current period's P&L, IRRESPECTIVE of:\n"
            "     (a) Whether or not work has commenced on the contract;\n"
            "     (b) The stage of completion of contract activity; or\n"
            "     (c) The amount of profits expected to arise on other unrelated contracts."
        ),
        "thresholds_json": json.dumps({
            "Method": "Percentage of Completion Method (POCM)",
            "Cost-to-Cost Formula": "Costs Incurred to Date / Total Estimated Costs",
            "Foreseeable Loss Timing": "Recognized 100% IMMEDIATELY as an expense",
            "Contract Segregation": "Losses evaluated contract-by-contract (no cross-offsetting)"
        }),
        "common_mistakes": "Pro-rating an anticipated overall contract loss based on the percentage of completion. If a contract is expected to incur a net loss, 100% of the entire anticipated loss must be provided immediately in the P&L.",
        "exam_priority": "HIGH",
        "mnemonic": "POCM-FULL-LOSS: Stage = Cost to date / Total cost. Expected loss provided 100% immediately regardless of stage.",
        "bare_act_text": "When the outcome of a construction contract can be estimated reliably, contract revenue and contract costs associated with the construction contract should be recognized as revenue and expenses respectively by reference to the stage of completion of the contract activity at the reporting date. When it is probable that total contract costs will exceed total contract revenue, the expected loss should be recognized as an expense immediately.",
        "is_amended": 0,
        "amendment_note": "Governs multi-year long-term engineering and infrastructure project accounting.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Buildwell Ltd. entered into a fixed price contract of Rs. 100 Crores to build a bridge. During Year 1, costs incurred were Rs. 30 Crores. At the end of Year 1, due to unexpected design escalations, the company estimated that further costs to complete the bridge will be Rs. 90 Crores (making total estimated cost Rs. 120 Crores). How should Buildwell Ltd. account for this contract in Year 1 under AS 7?",
            "model_answer": "1. Parameters: Contract Price = Rs. 100 Crores. Total Estimated Costs = Costs to date (30 Cr) + Future costs (90 Cr) = Rs. 120 Crores. 2. Anticipated Overall Contract Loss = Total Estimated Costs (120 Cr) - Contract Price (100 Cr) = Rs. 20 Crores. 3. Degree of Completion = Costs incurred to date / Total costs = 30 Cr / 120 Cr = 25%. 4. Revenue to recognize = 25% of Rs. 100 Crores = Rs. 25 Crores. Cost recognized in P&L for work done = Rs. 30 Crores. Current operational loss = 25 Cr - 30 Cr = (Rs. 5 Crores). 5. Foreseeable Loss Provision: Under AS 7, when total costs exceed total revenue, the entire expected loss must be recognized IMMEDIATELY. Total loss is Rs. 20 Crores. Since Rs. 5 Crores loss is recognized through revenue/cost matching, an additional provision for foreseeable loss of Rs. 15 Crores (20 Cr - 5 Cr) must be charged to P&L immediately, making the total P&L loss Rs. 20 Crores.",
            "required_keywords": "AS 7, Percentage of completion 25%, Total estimated cost Rs. 120 Crores, expected loss Rs. 20 Crores, recognized immediately in P&L, Provision for foreseeable loss"
        }
    },

    # 8. AS 14: Accounting for Amalgamations (Ch 6 - ID 47)
    {
        "section_code": "AS 14",
        "title": "Amalgamations — Pooling of Interests vs Purchase Method & Amalgamation Adjustment Deficit",
        "chapter_id": 47,
        "applicable_act": "Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "AS 14 Amalgamations",
        "key_provisions": (
            "1. Two Types of Amalgamation:\n"
            "   (a) Amalgamation in the Nature of Merger: ALL five conditions of AS 14 must be satisfied simultaneously:\n"
            "       (i) All assets and liabilities of transferor become assets/liabilities of transferee;\n"
            "       (ii) Equity shareholders holding >= 90% of face value of equity shares of transferor company become equity shareholders of transferee;\n"
            "       (iii) Consideration discharged by issue of equity shares in transferee (except cash for fractional shares);\n"
            "       (iv) Business of transferor intended to be continued by transferee;\n"
            "       (v) No adjustment intended to book values of assets and liabilities (except to harmonize accounting policies).\n"
            "   (b) Amalgamation in the Nature of Purchase: When ANY of the above five conditions is NOT satisfied.\n"
            "2. Accounting Methods:\n"
            "   - Pooling of Interests Method (for Mergers): Assets/liabilities recorded at existing book values. Identity of all reserves (General, Capital, P&L) of transferor preserved. Difference between consideration and share capital of transferor adjusted in General Reserve / Reserves.\n"
            "   - Purchase Method (for Purchases): Assets/liabilities recorded at book values or fair values. Reserves (except Statutory Reserves) NOT recorded in transferee books. Purchase consideration MINUS Net Assets Acquired -> Excess is GOODWILL (debited); Deficit is CAPITAL RESERVE (credited).\n"
            "3. Statutory Reserves Accounting (Purchase Method):\n"
            "   - Statutory reserves (e.g. Export Profit Reserve, Investment Allowance Reserve) required to be maintained by law are recorded via entry:\n"
            "     Amalgamation Adjustment Deficit/Reserve A/c ... Dr.\n"
            "       To Statutory Reserve A/c"
        ),
        "thresholds_json": json.dumps({
            "Merger Equity Shareholder Threshold": ">= 90% of face value must become shareholders",
            "Merger Accounting Method": "Pooling of Interests Method (Book values & all reserves)",
            "Purchase Accounting Method": "Purchase Method (Fair values, Goodwill / Capital Reserve)",
            "Purchase Price Differential": "Excess consideration = Goodwill; Deficit = Capital Reserve",
            "Statutory Reserve Vehicle": "Amalgamation Adjustment Deficit Account"
        }),
        "common_mistakes": "Carrying forward General Reserve or P&L balance of the transferor company in an Amalgamation in the Nature of Purchase. Only Statutory Reserves are carried forward in the purchase method via Amalgamation Adjustment Deficit.",
        "exam_priority": "HIGH",
        "mnemonic": "MERGE-90-POOL: 90% owners, Pooling of interests, Book values, All reserves. Purchase = Net Assets difference to Goodwill/Capital Reserve.",
        "bare_act_text": "An amalgamation should be considered to be an amalgamation in the nature of merger when all the five specified conditions are satisfied, and should be accounted for under the pooling of interests method. In an amalgamation in the nature of purchase, the transferee company accounts for the amalgamation using the purchase method, where the difference between purchase consideration and net assets acquired is recognized as goodwill or capital reserve.",
        "is_amended": 0,
        "amendment_note": "Governs corporate mergers, de-mergers, and acquisitions under Indian GAAP.",
        "sort_order": 5,
        "card": {
            "scenario_question": "X Ltd. acquired Y Ltd. under the Purchase Method. Net assets acquired at fair value amounted to Rs. 75 Lakhs. Purchase consideration agreed was Rs. 85 Lakhs (satisfied by issuing equity shares of X Ltd.). Y Ltd. had an 'Export Profit Reserve' (a statutory reserve required to be maintained for 3 more years) of Rs. 6 Lakhs. Show the accounting entries in the books of X Ltd.",
            "model_answer": "1. Determination of Goodwill/Capital Reserve: Purchase Consideration (Rs. 85 Lakhs) - Net Assets Acquired (Rs. 75 Lakhs) = Excess of consideration = Goodwill of Rs. 10 Lakhs. 2. Statutory Reserve Entry: In the purchase method, general reserves of the vendor are not carried forward, but statutory reserves must be maintained by law. Entry: Debit 'Amalgamation Adjustment Deficit Account' Rs. 6 Lakhs; Credit 'Export Profit Reserve Account' Rs. 6 Lakhs. In the Balance Sheet, Export Profit Reserve is shown under Reserves & Surplus, and Amalgamation Adjustment Deficit is presented as a negative deduction under Reserves and Surplus.",
            "required_keywords": "AS 14, Purchase Method, Purchase consideration Rs. 85 Lakhs, Goodwill Rs. 10 Lakhs, Amalgamation Adjustment Deficit Rs. 6 Lakhs, Statutory Reserve"
        }
    }
]

def upgrade_standards():
    conn = get_db()
    c = conn.cursor()
    print("Upgrading Paper 1 Accounting Standards to full edge-case depth...")
    upgraded = 0
    for s in STANDARDS_UPGRADES:
        card = s.pop('card', None)
        thresholds_str = s['thresholds_json']
        if isinstance(thresholds_str, dict):
            thresholds_str = json.dumps(thresholds_str)
            
        c.execute("""
            UPDATE sections
            SET title = ?, applicable_act = ?, tax_year = ?, legacy_1961_ref = ?,
                key_provisions = ?, thresholds_json = ?, common_mistakes = ?,
                exam_priority = ?, source_verified = 'ICAI_MODULE_VERIFIED', item_type = 'Section',
                mnemonic = ?, sort_order = ?, bare_act_text = ?, is_amended = ?,
                amendment_note = ?, updated_at = CURRENT_TIMESTAMP
            WHERE chapter_id = ? AND section_code = ?
        """, (
            s['title'], s['applicable_act'], s['tax_year'], s['legacy_1961_ref'],
            s['key_provisions'], thresholds_str, s['common_mistakes'], s['exam_priority'],
            s['mnemonic'], s['sort_order'], s['bare_act_text'], s['is_amended'],
            s['amendment_note'], s['chapter_id'], s['section_code']
        ))
        
        # Get section id
        c.execute("SELECT id FROM sections WHERE chapter_id = ? AND section_code = ?", (s['chapter_id'], s['section_code']))
        row = c.fetchone()
        if row:
            sec_id = row['id']
            if card:
                c.execute("""
                    INSERT OR REPLACE INTO active_recall_cards (
                        section_id, scenario_question, model_answer, required_keywords,
                        current_bucket, next_review_date, last_score, total_reviews
                    ) VALUES (?, ?, ?, ?, 1, DATE('now', '+1 day'), 0, 0)
                """, (sec_id, card['scenario_question'], card['model_answer'], card['required_keywords']))
            upgraded += 1
            print(f"  + Upgraded to Full Edge-Case Depth: {s['section_code']} - {s['title']}")

    conn.commit()
    conn.close()
    print(f"Successfully upgraded {upgraded} Accounting Standards in Paper 1.")

if __name__ == '__main__':
    upgrade_standards()
