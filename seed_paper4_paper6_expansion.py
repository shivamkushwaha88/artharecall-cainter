"""
Seed Paper 4 (Costing) and Paper 6A/6B (FM & SM) - Comprehensive Syllabus Expansion
Populates high-yield sections, formulas, limits, mnemonics, exam traps, and recall cards for:
- Paper 4 Ch 4: Overheads Absorption & Machine Hour Rate
- Paper 4 Ch 5: Activity Based Costing (ABC)
- Paper 4 Ch 6: Cost Sheet Framework
- Paper 4 Ch 9: Process Costing & Joint Products / By-Products
- Paper 4 Ch 13: Budget and Budgetary Control (Flexible Budgets)
- Paper 6A Ch 8: Dividend Decisions (Walter, Gordon & MM Models)
- Paper 6A Ch 9: Working Capital Management (Operating Cycle & MPBF)
- Paper 6B Ch 5: Strategy Implementation & Control (McKinsey 7S, SBU & Control Systems)
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

DATA = [
    # Paper 4: Ch 4 (ID 61) Overheads Absorption
    {
        "chapter_id": 61,
        "section_code": "COST-OVERHEADS",
        "title": "Overheads: Allocation, Apportionment, Absorption & Under/Over Absorption Treatment",
        "applicable_act": "Cost Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "CAS-3 Overheads",
        "key_provisions": (
            "1. Secondary Distribution Methods: (a) Direct Re-apportionment; (b) Step-Ladder Method (service dept serving most depts first); (c) Reciprocal Service Methods: Repeated Distribution or Simultaneous Equation Method.\n"
            "2. Predetermined Overhead Absorption Rate: Budgeted Overheads / Budgeted Base (Direct Labour Hours or Machine Hours).\n"
            "3. Under / Over Absorption Computation: Actual Overheads Incurred MINUS Absorbed Overheads (Actual Hours x Predetermined Rate). If Incurred > Absorbed = Under-absorbed; if Absorbed > Incurred = Over-absorbed.\n"
            "4. Accounting Treatment of Under/Over Absorption:\n"
            "   (a) Due to normal reasons / miscalculation: Supplementary Rate applied to Finished Goods, WIP, and Cost of Sales in proportion to equivalent units / balances.\n"
            "   (b) Due to abnormal factors (strike, major breakdown): Written off directly to Costing Profit & Loss Account."
        ),
        "thresholds_json": json.dumps({
            "Absorption Base": "Normal Capacity or Budgeted Hours",
            "Abnormal Under-absorption": "Debited to Costing Profit and Loss Account",
            "Normal Under-absorption": "Supplementary Rate on WIP, Finished Goods & Cost of Sales"
        }),
        "common_mistakes": "Applying supplementary rate to raw material inventory. Supplementary rate is applied ONLY to units in production/sold: Work-in-Progress, Finished Goods, and Cost of Sales.",
        "exam_priority": "HIGH",
        "mnemonic": "AB-RECIP-SUPP: Absorbed = Actual hours x Budgeted rate. Abnormal to P&L; Normal supplementary to WIP/FG/Sales.",
        "bare_act_text": "Overhead absorption is the process of charging overhead costs to cost objects by means of an overhead absorption rate. Any unabsorbed or over-absorbed overhead due to abnormal reasons shall be transferred to the Costing Profit and Loss Account, while that due to normal fluctuations shall be adjusted using a supplementary overhead rate.",
        "is_amended": 0,
        "amendment_note": "Core absorption costing standard CAS-3 governing factory overheads.",
        "sort_order": 1,
        "card": {
            "scenario_question": "A company absorbed overheads of Rs. 4,50,000 during the year based on a predetermined rate of Rs. 30 per machine hour. The actual overheads incurred were Rs. 5,20,000. Investigation revealed that Rs. 20,000 was due to an abnormal machine breakdown and the balance was due to an increase in general factory electricity tariffs. The balances were: Cost of Sales Rs. 14,00,000; Finished Goods Rs. 4,00,000; WIP Rs. 2,00,000. How should the under-absorption be accounted for?",
            "model_answer": "1. Total Under-absorption = Actual Rs. 5,20,000 - Absorbed Rs. 4,50,000 = Rs. 70,000. 2. Abnormal portion (Rs. 20,000) due to machine breakdown: Debited directly to Costing Profit & Loss Account. 3. Normal balance (Rs. 50,000) due to tariff increase: Distributed via supplementary rate across Cost of Sales, Finished Goods, and WIP in their value ratio (14 : 4 : 2, i.e., 70% : 20% : 10%): Cost of Sales = Rs. 35,000; Finished Goods = Rs. 10,000; WIP = Rs. 5,000.",
            "required_keywords": "Under-absorption Rs. 70,000, abnormal Rs. 20,000 to Costing P&L, normal Rs. 50,000 supplementary rate, Cost of Sales, Finished Goods, WIP"
        }
    },

    # Paper 4: Ch 5 (ID 62) Activity Based Costing
    {
        "chapter_id": 62,
        "section_code": "COST-ABC",
        "title": "Activity Based Costing (ABC) — Cost Pools, Cost Drivers & Activity Cost Driver Rates",
        "applicable_act": "Cost Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "CAS-3 Activity Based Costing",
        "key_provisions": (
            "1. Core Philosophy of ABC: Activities consume resources; Cost objects (products/services) consume activities.\n"
            "2. Cost Hierarchy Levels:\n"
            "   (a) Unit-level: Performed each time a unit is produced (machine operation, direct inspection).\n"
            "   (b) Batch-level: Performed each time a batch is processed (machine set-ups, material purchase orders).\n"
            "   (c) Product-level / Service-sustaining: Performed to support individual products (product design, testing, engineering changes).\n"
            "   (d) Facility-level: Sustain the general manufacturing facility (factory security, plant maintenance, heating/lighting).\n"
            "3. Activity Cost Driver Rate: Total Cost of Activity Pool / Total Activity Driver Volume."
        ),
        "thresholds_json": json.dumps({
            "Hierarchy Levels": "Unit-level, Batch-level, Product-level, Facility-level",
            "Driver Rate Formula": "Activity Cost Pool / Cost Driver Volume",
            "Traditional Flaw": "Volume-based distortion (over-costing high-volume, under-costing complex low-volume)"
        }),
        "common_mistakes": "Assigning facility-level costs using arbitrary non-volume drivers. Facility-level costs are common to the entire organization and should be assigned with caution or treated as period costs.",
        "exam_priority": "HIGH",
        "mnemonic": "U-B-P-F: Unit, Batch, Product, Facility. Activities eat resources, products eat activities.",
        "bare_act_text": "Activity Based Costing assigns overhead costs to activities that drive costs and then allocates those costs to products based on each product's consumption of activities. This eliminates product-cost cross-subsidization caused by arbitrary volume-based absorption.",
        "is_amended": 0,
        "amendment_note": "Modern management costing framework eliminating volume distortions.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Explain the phenomenon of 'product-cost cross-subsidization' in traditional absorption costing and how Activity Based Costing (ABC) resolves it.",
            "model_answer": "In traditional volume-based absorption costing, overheads are applied using single plant-wide or departmental volume drivers (like direct labour or machine hours). High-volume, simple products consume high machine hours and are burdened with excessive overheads ('over-costed'), while low-volume, complex customized products consume numerous batch and product-level activities (like frequent machine setups, order processing) but few total hours and are under-charged ('under-costed'). High-volume products subsidize low-volume products. ABC resolves this by identifying distinct cost pools and assigning costs based on actual consumption of cost drivers (e.g., number of setups, inspection orders).",
            "required_keywords": "Product-cost cross-subsidization, volume-based absorption, over-costing high volume, under-costing low volume, batch-level drivers, cost driver rate"
        }
    },

    # Paper 4: Ch 6 (ID 63) Cost Sheet
    {
        "chapter_id": 63,
        "section_code": "COST-SHEET-CAS",
        "title": "Cost Sheet Presentation — Prime Cost to Cost of Sales Structure per CAS-4",
        "applicable_act": "Cost Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "CAS-4 Cost Sheet",
        "key_provisions": (
            "1. Prime Cost = Direct Material Consumed (Opening Stock + Purchases + Freight Inward - Closing Stock) + Direct Wages + Direct Expenses.\n"
            "2. Works / Factory Cost = Prime Cost + Factory / Works Overheads + Opening WIP - Closing WIP - Credit for Sale of Scrap.\n"
            "3. Cost of Production = Works Cost + Quality Control Cost + Research & Development Cost (Process Related) + Administration Overheads related to Production - Credit for Scrap/By-products.\n"
            "4. Cost of Goods Sold (COGS) = Cost of Production + Opening Stock of Finished Goods - Closing Stock of Finished Goods.\n"
            "5. Cost of Sales = COGS + Selling and Distribution Overheads + General Administration Overheads.\n"
            "6. Excluded Items: Purely financial items are STRICTLY EXCLUDED (Income tax, interest on loans/debentures, dividend paid/received, loss on sale of capital assets, donations)."
        ),
        "thresholds_json": json.dumps({
            "Scrap Treatment": "Deducted from Factory Cost / Cost of Production",
            "Admin Overheads Split": "Production-related (in Cost of Production) vs General (in Cost of Sales)",
            "Financial Charges": "STRICTLY EXCLUDED from Cost Sheet"
        }),
        "common_mistakes": "Including interest on bank borrowings or income tax inside the cost sheet. Finance charges and tax provisions are financial accounting items and must be excluded from cost of sales.",
        "exam_priority": "HIGH",
        "mnemonic": "P-W-P-G-S: Prime -> Works (+WIP -Scrap) -> Production (+QC +R&D) -> Goods Sold (+FG) -> Sales (+Selling +Gen Admin).",
        "bare_act_text": "A Cost Sheet is a statement prepared to determine the cost of a product or service showing the detailed components: Prime Cost, Factory Cost, Cost of Production, Cost of Goods Sold, and Cost of Sales. Financial items like interest, loss on sale of investments, and tax shall not form part of cost.",
        "is_amended": 0,
        "amendment_note": "Standardized cost sheet format aligned with ICAI Cost Accounting Standards.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Which of the following items should be included in the calculation of Cost of Production in a cost sheet? (1) Quality control cost; (2) Interest on working capital loan; (3) Research and development cost for product development; (4) Dividend paid to shareholders; (5) Sale of factory scrap.",
            "model_answer": "1. Quality control cost: Included in Cost of Production. 2. Interest on working capital loan: Excluded (pure financial charge). 3. Research & Development cost for product development: Included in Cost of Production. 4. Dividend paid: Excluded (appropriation of profit). 5. Sale of factory scrap: Deducted in arriving at Factory Cost / Cost of Production.",
            "required_keywords": "Cost of Production, Quality control cost included, R&D included, Interest excluded, Dividend excluded, Sale of scrap deducted"
        }
    },

    # Paper 4: Ch 9 (ID 66) Process Costing & Joint Products
    {
        "chapter_id": 66,
        "section_code": "COST-PROCESS-JOINT",
        "title": "Process Costing (Equivalent Production Units) & Joint Product Cost Apportionment",
        "applicable_act": "Cost Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "CAS Process Costing",
        "key_provisions": (
            "1. Equivalent Production Units:\n"
            "   (a) Weighted Average Method: Units Completed + (Closing WIP x % of completion). (Prior period costs combined with current period costs).\n"
            "   (b) FIFO Method: (Opening WIP x remaining % to complete) + (Units Introduced and Completed) + (Closing WIP x % of completion). (Strict cost vintage separation).\n"
            "2. Abnormal Loss / Gain Treatment:\n"
            "   - Cost per unit = (Total Process Cost - Scrap Value of Normal Loss) / (Input Units - Normal Loss Units).\n"
            "   - Abnormal Loss debited to Costing P&L at full cost; Scrap value credited to Abnormal Loss Account.\n"
            "   - Abnormal Gain credited to Costing P&L; normal scrap value shortfall debited to Abnormal Gain Account.\n"
            "3. Joint Product Cost Apportionment Methods: (a) Physical Units Method; (b) Sales Value at Split-off; (c) Net Realizable Value (NRV) Method [Final Sales Value - Further Processing Cost - Selling Expense]; (d) Constant Gross Margin NRV Method."
        ),
        "thresholds_json": json.dumps({
            "Normal Loss Scrap": "Deducted from process cost to compute cost per good unit",
            "Abnormal Loss/Gain": "Valued at full good-unit cost; net impact to Costing P&L",
            "Joint Product Preferred Method": "Net Realizable Value (NRV) method"
        }),
        "common_mistakes": "Assigning joint costs to by-products. By-products are NOT allocated joint costs; their net realizable value is simply deducted from the total joint production cost.",
        "exam_priority": "HIGH",
        "mnemonic": "NRV-SPLIT: NRV = Final Sale - Further Cost - Selling Cost. Normal loss scrap reduces process cost. Abnormal to Costing P&L.",
        "bare_act_text": "In process costing where production is continuous, equivalent units measure work done on partially completed units in terms of fully completed units. Joint products are produced simultaneously from a common input up to a split-off point, where common costs are apportioned using methods like Net Realizable Value.",
        "is_amended": 0,
        "amendment_note": "Governs continuous production valuation and multi-product oil/chemical cost allocation.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Process 1 inputs 10,000 units costing Rs. 2,00,000. Normal loss is 10% of input, realizable at Rs. 4 per unit. Output transferred to Process 2 is 8,800 units. There is no opening or closing WIP. Compute the cost per unit of output and the accounting treatment of the loss.",
            "model_answer": "1. Normal Loss = 10% of 10,000 = 1,000 units. Scrap value = 1,000 x Rs. 4 = Rs. 4,000. 2. Expected output = 10,000 - 1,000 = 9,000 units. Actual output = 8,800 units. 3. Abnormal Loss = 9,000 - 8,800 = 200 units. 4. Cost per good unit = (Total Cost Rs. 2,00,000 - Normal Scrap Rs. 4,00,000) / (Input 10,000 - Normal Loss 1,000) = Rs. 1,96,000 / 9,000 = Rs. 21.78 per unit. 5. Output transferred (8,800 units x Rs. 21.78) = Rs. 1,91,664. Abnormal loss valuation (200 units x Rs. 21.78) = Rs. 4,356. In Abnormal Loss A/c: Scrap recovery = 200 x 4 = Rs. 800; Net loss to Costing P&L = Rs. 4,356 - 800 = Rs. 3,556.",
            "required_keywords": "Normal loss 1,000 units, scrap value Rs. 4,000, Abnormal loss 200 units, cost per unit Rs. 21.78, Costing P&L Rs. 3,556"
        }
    },

    # Paper 6A: Ch 8 (ID 80) Dividend Decisions
    {
        "chapter_id": 80,
        "section_code": "FM-DIVIDEND-MODELS",
        "title": "Dividend Theories & Valuation Models (Walter, Gordon & Modigliani-Miller)",
        "applicable_act": "Financial Management Formulas",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "FM Dividend Theory",
        "key_provisions": (
            "1. Walter's Valuation Model: P = [D + (r / Ke)(E - D)] / Ke\n"
            "   - Where: P = Market price, D = Dividend per share, E = Earnings per share, r = Return on investment, Ke = Cost of equity.\n"
            "   - Growth Firm (r > Ke): Optimal dividend payout is 0% (retention 100% maximizes share price).\n"
            "   - Declining Firm (r < Ke): Optimal dividend payout is 100%.\n"
            "   - Normal Firm (r = Ke): Dividend payout is indifferent (share price remains unchanged).\n"
            "2. Gordon's Dividend Growth Model: P0 = D1 / (Ke - g) = [E1 x (1 - b)] / [Ke - (b x r)]\n"
            "   - Where: b = Retention ratio, g = Growth rate = b x r.\n"
            "3. Modigliani-Miller (MM) Dividend Irrelevance Hypothesis:\n"
            "   - Dividend policy does not affect market value of firm in a perfect capital market without taxes/transaction costs.\n"
            "   - Market Price: P0 = (P1 + D1) / (1 + Ke) -> P1 = P0(1 + Ke) - D1.\n"
            "   - Number of New Shares Issued: delta_n = (I - [E - n x D1]) / P1."
        ),
        "thresholds_json": json.dumps({
            "Growth Firm (r > Ke) Optimal Payout": "0% (All earnings retained)",
            "Declining Firm (r < Ke) Optimal Payout": "100% (All earnings distributed)",
            "Normal Firm (r = Ke) Optimal Payout": "Indifferent",
            "MM Foundation": "Arbitrage process renders dividend payout irrelevant"
        }),
        "common_mistakes": "Applying 100% payout for a growth firm in Walter's model. For a growth firm (r > Ke), any retention increases market price; hence optimal payout is 0%.",
        "exam_priority": "HIGH",
        "mnemonic": "WALTER-RULES: r > Ke -> Keep all (0% payout). r < Ke -> Pay all (100% payout). r = Ke -> Anything.",
        "bare_act_text": "Under Walter's model, the choice of dividend policy always affects the value of a firm whenever the internal rate of return differs from the cost of capital. Modigliani-Miller argue that market value is determined solely by investment policy and earning power, not by dividend distribution.",
        "is_amended": 0,
        "amendment_note": "Fundamental financial theory governing corporate payout policy.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Gamma Ltd. earns EPS of Rs. 10. Cost of capital (Ke) is 10%. Determine the market price per share under Walter's model if: (1) r = 15% and payout is 30%; (2) What is the optimal payout ratio and maximum share price?",
            "model_answer": "1. Parameters: E = 10, Ke = 0.10, r = 0.15. At 30% payout, D = Rs. 3. Using Walter formula P = [D + (r/Ke)(E - D)] / Ke = [3 + (0.15/0.10)(10 - 3)] / 0.10 = [3 + 1.5 x 7] / 0.10 = [3 + 10.5] / 0.10 = 13.5 / 0.10 = Rs. 135. 2. Optimal Payout: Since r (15%) > Ke (10%), Gamma Ltd. is a growth company. The optimal dividend payout ratio is 0% (D = 0). Maximum market price = [0 + 1.5 x (10 - 0)] / 0.10 = 15 / 0.10 = Rs. 150.",
            "required_keywords": "Walter model formula, r > Ke growth firm, optimal payout 0%, share price Rs. 135 at 30% payout, maximum price Rs. 150"
        }
    },

    # Paper 6A: Ch 9 (ID 81) Working Capital Management
    {
        "chapter_id": 81,
        "section_code": "FM-WORKING-CAPITAL",
        "title": "Operating Cycle Estimation & Tandon Committee Maximum Permissible Bank Finance (MPBF)",
        "applicable_act": "Financial Management Formulas",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "FM Working Capital",
        "key_provisions": (
            "1. Gross Operating Cycle (GOC) = Raw Material Storage Period (R) + Work-in-Progress Conversion Period (W) + Finished Goods Storage Period (F) + Debtors Collection Period (D).\n"
            "2. Net Operating Cycle (Cash Cycle) = GOC - Creditors Deferral Period (C).\n"
            "3. Number of Operating Cycles per Year (N) = 365 Days / Net Operating Cycle.\n"
            "4. Working Capital Requirement = Estimated Total Operating Cost / N.\n"
            "5. Tandon Committee MPBF Recommendations:\n"
            "   (a) Method 1: MPBF = 75% of [Current Assets - Current Liabilities (other than bank borrowings)]. Borrower contributes 25% of Working Capital Gap.\n"
            "   (b) Method 2: MPBF = [75% of Current Assets] - Current Liabilities (other than bank borrowings). Borrower contributes 25% of Total Current Assets from long-term funds.\n"
            "   (c) Method 3: MPBF = [75% of Realizable Current Assets] - Current Liabilities (Core current assets financed by long-term funds)."
        ),
        "thresholds_json": json.dumps({
            "Tandon Method 1 Contribution": "25% of Working Capital Gap (CA - CL)",
            "Tandon Method 2 Contribution": "25% of Total Current Assets",
            "Tandon Method 2 Minimum Current Ratio": "1.33 : 1"
        }),
        "common_mistakes": "Deducting bank borrowings while computing other Current Liabilities in Tandon MPBF. Bank borrowings represent the finance being computed and are excluded from CL.",
        "exam_priority": "HIGH",
        "mnemonic": "R-W-F-D-C: Raw + WIP + FG + Debtors minus Creditors = Net Cycle. Tandon 1 = 75% of Gap; Tandon 2 = 75% of CA minus CL.",
        "bare_act_text": "The Operating Cycle is the length of time between the commitment of cash for purchase of raw materials and the recovery of cash resulting from sales. The Tandon Committee guidelines govern bank lending norms to ensure borrowers finance a minimum portion of current assets out of long-term funds.",
        "is_amended": 0,
        "amendment_note": "Standardized banking prudential framework for industrial working capital assessment.",
        "sort_order": 1,
        "card": {
            "scenario_question": "A firm has Total Current Assets of Rs. 600 Lakhs, and Current Liabilities (excluding bank borrowings) of Rs. 160 Lakhs. Compute the Maximum Permissible Bank Finance (MPBF) under Tandon Committee Method 1 and Method 2. What is the borrower's minimum long-term fund contribution under Method 2?",
            "model_answer": "1. Working Capital Gap = Current Assets (600L) - Current Liabilities (160L) = Rs. 440 Lakhs. 2. Method 1 MPBF = 75% of Working Capital Gap = 0.75 x 440L = Rs. 330 Lakhs (Borrower contributes 25% of Gap = Rs. 110 Lakhs). 3. Method 2 MPBF = (75% of Current Assets) - Current Liabilities = (0.75 x 600L) - 160L = 450L - 160L = Rs. 290 Lakhs. 4. Under Method 2, the borrower must finance 25% of Total Current Assets from long-term funds = 0.25 x 600L = Rs. 150 Lakhs.",
            "required_keywords": "Working Capital Gap Rs. 440 Lakhs, Tandon Method 1 MPBF Rs. 330 Lakhs, Tandon Method 2 MPBF Rs. 290 Lakhs, Method 2 long-term margin Rs. 150 Lakhs"
        }
    },

    # Paper 6B: Ch 5 (ID 85) Strategy Implementation & Control
    {
        "chapter_id": 85,
        "section_code": "SM-IMPLEMENT-CONTROL",
        "title": "Strategy Implementation & Strategic Control — McKinsey 7S, SBU & Four Strategic Controls",
        "applicable_act": "Strategic Management Frameworks",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "SM Control Framework",
        "key_provisions": (
            "1. McKinsey's 7S Framework (Holistic Organizational Alignment):\n"
            "   - Hard Elements (Easily identified and influenced by management): Strategy, Structure, Systems.\n"
            "   - Soft Elements (Harder to define, culturally driven): Shared Values (central guiding beliefs), Style (leadership approach), Staff (human capital), Skills (capabilities).\n"
            "2. Strategic Business Unit (SBU) Structure: A distinct single business or collection of related businesses with its own set of competitors and a dedicated manager responsible for strategic planning and profit performance.\n"
            "3. Four Types of Strategic Control:\n"
            "   (a) Premise Control: Systematically checks whether the assumptions/premises established during strategic planning continue to remain valid (economic, industry shifts).\n"
            "   (b) Strategic Surveillance: Broad, general monitoring across multiple information sources to uncover unanticipated events.\n"
            "   (c) Special Alert Control: Rapid re-assessment triggered by sudden, dramatic unexpected events (natural disaster, sudden takeover bid, geopolitical disruption).\n"
            "   (d) Implementation Control: Assesses whether the overall strategy should be modified in light of incremental milestone achievements and operational reviews."
        ),
        "thresholds_json": json.dumps({
            "McKinsey Hard Elements": "Strategy, Structure, Systems",
            "McKinsey Soft Elements": "Shared Values, Style, Staff, Skills",
            "Strategic Controls": "Premise, Surveillance, Special Alert, Implementation Control"
        }),
        "common_mistakes": "Confusing Premise Control with Strategic Surveillance. Premise control monitors specific underlying assumptions made during formulation, whereas Surveillance is broad, unfocused environmental scanning.",
        "exam_priority": "HIGH",
        "mnemonic": "7S + P-S-S-I: Hard (SSS), Soft (SSSS). Controls: Premise (assumptions), Surveillance (broad scan), Special Alert (crisis shock), Implementation (milestones).",
        "bare_act_text": "Strategic implementation is the process that turns formulated plans into actionable deeds. Strategic control focuses on whether the strategy as implemented is steering the organization toward its long-term objectives, correcting deviations through premise control, surveillance, special alerts, and implementation review.",
        "is_amended": 0,
        "amendment_note": "Governs the organizational execution and governance module in Strategic Management.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Differentiate between 'Premise Control' and 'Special Alert Control' in Strategic Management with an example of each.",
            "model_answer": "1. Premise Control: A strategy is built on certain premises (assumptions) about future environmental and organizational factors (such as inflation rates, competitor pricing, or GDP growth). Premise control systematically tests whether these explicit assumptions continue to remain valid. Example: A car manufacturer monitoring whether projected crude oil prices remain below $80/barrel as assumed in its SUV expansion plan. 2. Special Alert Control: The thorough, immediate reassessment of an organization's strategy triggered by an abrupt, unexpected and severe crisis or trigger event. Example: Sudden regulatory ban on a core product chemical, military conflict disrupting key shipping routes, or sudden hostile takeover attempt.",
            "required_keywords": "Strategic control, Premise control, validity of planning assumptions, Special alert control, unexpected crisis event, immediate reassessment"
        }
    }
]

def seed_paper4_6():
    conn = get_db()
    c = conn.cursor()
    print("Seeding Paper 4, 6A & 6B expansions...")
    inserted = 0
    for s in DATA:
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
        print(f"  + Added: {s['section_code']} - {s['title']}")

    conn.commit()
    conn.close()
    print(f"Successfully seeded {inserted} Paper 4, 6A & 6B sections and active recall cards.")

if __name__ == '__main__':
    seed_paper4_6()
