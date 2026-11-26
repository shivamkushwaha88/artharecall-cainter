import sqlite3
import json

def expand_group2():
    conn = sqlite3.connect("artharecall.db", timeout=10)
    conn.execute("PRAGMA journal_mode = WAL;")
    conn.execute("PRAGMA busy_timeout = 10000;")
    c = conn.cursor()

    # 1. Paper 4: Cost and Management Accounting
    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_4'")
    p4_id = c.fetchone()[0]

    # Chapters in Paper 4
    p4_chapters = [
        (1, "Chapter 1: Standard Costing & Variances"),
        (2, "Chapter 2: Marginal Costing & Decision Making"),
        (3, "Chapter 3: Cost Sheet & Activity Based Costing")
    ]
    p4_ch_map = {}
    for num, title in p4_chapters:
        c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?", (p4_id, num))
        row = c.fetchone()
        if not row:
            c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (p4_id, num, title))
            p4_ch_map[num] = c.lastrowid
        else:
            c.execute("UPDATE chapters SET title = ? WHERE id = ?", (title, row[0]))
            p4_ch_map[num] = row[0]

    p4_items = [
        {
            "chapter_id": p4_ch_map[1],
            "section_code": "COST-VAR-MAT",
            "applicable_act": "Cost Accounting Standards",
            "tax_year": "May 2027",
            "title": "Material Cost Variances (MCV = MPV + MUV, MMV, MYV)",
            "item_type": "FORMULA",
            "bare_act_text": """Material Cost Variances Framework:
1. Material Cost Variance (MCV) = (Standard Quantity for actual output × Standard Price) - (Actual Quantity × Actual Price) = (SQ × SP) - (AQ × AP)
2. Material Price Variance (MPV) = Actual Quantity × (Standard Price - Actual Price) = AQ × (SP - AP)
3. Material Usage Variance (MUV) = Standard Price × (Standard Quantity - Actual Quantity) = SP × (SQ - AQ)
Verification Check: MCV = MPV + MUV
Sub-analysis of Usage:
4. Material Mix Variance (MMV) = Standard Price × (Revised Standard Quantity - Actual Quantity) = SP × (RSQ - AQ)
5. Material Yield Variance (MYV) = Standard Price × (Standard Quantity - Revised Standard Quantity) = SP × (SQ - RSQ)
Verification Check: MUV = MMV + MYV""",
            "key_provisions": "SQ must ALWAYS be computed for ACTUAL output achieved (SQ for actual output = Standard Qty per unit × Actual Units produced). If raw material price variance is recorded at the point of purchase, AQ in MPV represents Actual Quantity Purchased, not consumed.",
            "thresholds": json.dumps({"primary_identity": "MCV = MPV + MUV", "sub_split": "MUV = MMV + MYV", "standard_base": "SQ must be for Actual Output"}),
            "mnemonic": "P-U-M-Y: Price + Usage = Total! Mix + Yield = Usage!",
            "common_mistakes": "ICAI Trap: Never take standard quantity from budget directly without multiplying by actual production output! SQ = Budgeted Qty / Budgeted Output * Actual Output.",
            "exam_priority": "HIGH",
            "sort_order": 1
        },
        {
            "chapter_id": p4_ch_map[1],
            "section_code": "COST-VAR-LAB",
            "applicable_act": "Cost Accounting Standards",
            "tax_year": "May 2027",
            "title": "Labour Cost Variances (LCV = LRV + LEV + LITV, LMV, LYV)",
            "item_type": "FORMULA",
            "bare_act_text": """Labour Cost Variances Framework:
1. Labour Cost Variance (LCV) = (Standard Hours for actual output × Standard Rate) - (Actual Hours Paid × Actual Rate) = (SH × SR) - (AH_paid × AR)
2. Labour Rate Variance (LRV) = Actual Hours Paid × (Standard Rate - Actual Rate) = AH_paid × (SR - AR)
3. Labour Idle Time Variance (LITV) = Idle Hours × Standard Rate (ALWAYS ADVERSE) = Abnormal Idle Hours × SR
4. Labour Efficiency Variance (LEV) = Standard Rate × (Standard Hours - Actual Hours Worked) = SR × (SH - AH_worked)
Verification Check: LCV = LRV + LITV + LEV
Sub-analysis of Efficiency:
5. Labour Mix Variance (LMV / Gang Variance) = SR × (Revised Standard Hours - Actual Hours Worked)
6. Labour Yield / Sub-efficiency Variance (LYV) = SR × (Standard Hours - Revised Standard Hours)""",
            "key_provisions": "Idle time variance is ALWAYS an Adverse variance because idle hours generate zero production. Actual hours paid includes idle hours; Actual hours worked excludes abnormal idle time. Efficiency variance evaluates only productive hours worked.",
            "thresholds": json.dumps({"idle_time_nature": "Always Adverse", "primary_identity": "LCV = LRV + LITV + LEV", "productive_hours": "AH worked = AH paid - Idle hours"}),
            "mnemonic": "R-I-E: Rate + Idle + Efficiency = Total Labour Cost Variance!",
            "common_mistakes": "ICAI Trap: Using AH paid instead of AH worked when computing Labour Efficiency Variance. Standard hours must be compared with actual productive hours worked!",
            "exam_priority": "HIGH",
            "sort_order": 2
        },
        {
            "chapter_id": p4_ch_map[2],
            "section_code": "COST-MARG-CORE",
            "applicable_act": "Cost Accounting Standards",
            "tax_year": "May 2027",
            "title": "Marginal Costing Equations: P/V Ratio, BEP, MOS, and Indifference Point",
            "item_type": "FORMULA",
            "bare_act_text": """Marginal Costing Fundamental Identities:
1. Contribution = Sales - Variable Cost = Fixed Cost + Profit
2. Profit-Volume Ratio (P/V Ratio) = (Contribution / Sales) × 100 = (Change in Profit / Change in Sales) × 100
3. Break-Even Point (BEP in units) = Total Fixed Cost / Contribution per unit
4. Break-Even Point (BEP in Rupees) = Total Fixed Cost / P/V Ratio
5. Margin of Safety (MOS in Rupees) = Total Sales - Break-Even Sales = Profit / P/V Ratio
6. Margin of Safety (MOS % ratio) = (Total Sales - BEP Sales) / Total Sales = MOS / Sales
7. Indifference Point (in units) = Change in Fixed Cost / Change in Variable Cost per unit
8. Shut-down Point (in units) = Avoidable Fixed Cost / Contribution per unit""",
            "key_provisions": "At Break-Even Point, Contribution equals Fixed Cost, and Profit is zero. Above BEP, all contribution flows directly to Profit: Profit = Margin of Safety × P/V Ratio. Indifference Point is the level of sales where total cost (or profit) of two alternatives is identical.",
            "thresholds": json.dumps({"profit_equation": "Profit = Margin of Safety * P/V Ratio", "bep_sales": "Fixed Cost / PV Ratio", "indifference_point": "Delta Fixed Cost / Delta VC per unit"}),
            "mnemonic": "C = S - V = F + P! MOS * PV = Profit! Above BEP every rupee of contribution is pure profit!",
            "common_mistakes": "ICAI Trap: In multiple-period comparison problems, P/V Ratio = Change in Profit / Change in Sales ONLY IF fixed costs remain unchanged between the two periods.",
            "exam_priority": "HIGH",
            "sort_order": 1
        }
    ]

    # 2. Paper 6A: Financial Management
    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_6A'")
    p6a_id = c.fetchone()[0]

    p6a_chapters = [
        (1, "Chapter 1: Cost of Capital (Ke, Kd, Kp, WACC)"),
        (2, "Chapter 2: Leverage & Capital Structure (DOL, DFL, DCL)"),
        (3, "Chapter 3: Capital Budgeting & Working Capital Decisions")
    ]
    p6a_ch_map = {}
    for num, title in p6a_chapters:
        c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?", (p6a_id, num))
        row = c.fetchone()
        if not row:
            c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (p6a_id, num, title))
            p6a_ch_map[num] = c.lastrowid
        else:
            c.execute("UPDATE chapters SET title = ? WHERE id = ?", (title, row[0]))
            p6a_ch_map[num] = row[0]

    p6a_items = [
        {
            "chapter_id": p6a_ch_map[1],
            "section_code": "FM-WACC-CORE",
            "applicable_act": "Financial Management Principles",
            "tax_year": "May 2027",
            "title": "Cost of Capital & WACC (Ke via CAPM/Gordon, Kd after-tax, Kp, Ko)",
            "item_type": "FORMULA",
            "bare_act_text": """Cost of Capital & WACC Equations:
1. Cost of Debt (Kd):
   - Irredeemable: Kd = [Interest × (1 - Tax Rate)] / Net Proceeds
   - Redeemable (Approximation): Kd = [I(1 - t) + (RV - NP)/n] / [(RV + NP)/2]
2. Cost of Preference Share Capital (Kp):
   - Irredeemable: Kp = Preference Dividend / Net Proceeds
   - Redeemable: Kp = [PD + (RV - NP)/n] / [(RV + NP)/2]
3. Cost of Equity (Ke):
   - CAPM: Ke = Rf + Beta × (Rm - Rf) [where (Rm - Rf) is Market Risk Premium]
   - Dividend Growth (Gordon): Ke = (D1 / P0) + g [where D1 = D0 × (1 + g)]
   - Cost of Retained Earnings (Kr): Kr = Ke (ignoring floatation cost and personal tax)
4. Weighted Average Cost of Capital (Ko / WACC):
   - WACC = (We × Ke) + (Wp × Kp) + (Wd × Kd) + (Wr × Kr)
   - Weights: Market Value Weights are theoretically superior to Book Value Weights.""",
            "key_provisions": "Debt interest provides a tax shield, so Kd is always computed net of tax: I × (1 - t). Preference dividend is an appropriation of after-tax profit, so NO tax shield applies to Kp. When market value weights are used, retained earnings are already reflected in the market price of equity shares.",
            "thresholds": json.dumps({"tax_shield": "Only on Debt interest I*(1-t)", "capm_risk_premium": "Market Risk Premium = Rm - Rf", "weights_preference": "Market value weights preferred"}),
            "mnemonic": "WACC = SUM(W * K)! Debt has tax shield, equity has growth, preference has no tax shelter!",
            "common_mistakes": "ICAI Trap: In CAPM, watch out for the question giving 'Market Risk Premium' vs 'Market Return (Rm)'. If it says 'Market risk premium is 8%', do NOT subtract Rf again!",
            "exam_priority": "HIGH",
            "sort_order": 1
        },
        {
            "chapter_id": p6a_ch_map[2],
            "section_code": "FM-LEVERAGE-CORE",
            "applicable_act": "Financial Management Principles",
            "tax_year": "May 2027",
            "title": "Operating, Financial & Combined Leverage (DOL, DFL, DCL)",
            "item_type": "FORMULA",
            "bare_act_text": """Leverage Master Formulas:
1. Income Statement Framework:
   Sales (-) Variable Cost = Contribution
   Contribution (-) Fixed Cost = Operating Profit (EBIT)
   EBIT (-) Interest = Earnings Before Tax (EBT)
   EBT (-) Tax = Earnings After Tax (EAT)
   EAT (-) Preference Dividend = Earnings Available to Equity (EAE)
2. Degree of Operating Leverage (DOL):
   - DOL = Contribution / EBIT = % change in EBIT / % change in Sales
3. Degree of Financial Leverage (DFL):
   - Without Preference Shares: DFL = EBIT / EBT
   - With Preference Shares: DFL = EBIT / [EBT - (Preference Dividend / (1 - t))]
   - DFL = % change in EPS / % change in EBIT
4. Degree of Combined Leverage (DCL):
   - DCL = DOL × DFL = Contribution / [EBT - (PD / (1 - t))] = % change in EPS / % change in Sales
5. Financial Break-Even Point = Interest + [Preference Dividend / (1 - t)]""",
            "key_provisions": "DOL measures business risk due to operating fixed costs. DFL measures financial risk due to fixed financing charges (interest and preference dividend). DCL measures total risk. If a company has zero fixed costs, DOL = 1. If it has zero debt and zero preference shares, DFL = 1.",
            "thresholds": json.dumps({"total_leverage": "DCL = DOL * DFL", "pref_dividend_adjustment": "Grossed up by 1 / (1 - t)", "financial_bep": "Interest + PD / (1 - t)"}),
            "mnemonic": "C-O-F-C: Contribution / EBIT = Operating! EBIT / EBT = Financial! DOL * DFL = Combined!",
            "common_mistakes": "ICAI Trap: Forgetting to gross up Preference Dividend by (1 - t) when calculating DFL! Preference dividends are paid out of post-tax profits, so they require PD / (1 - t) pre-tax earnings to service.",
            "exam_priority": "HIGH",
            "sort_order": 1
        },
        {
            "chapter_id": p6a_ch_map[3],
            "section_code": "FM-CAPBUD-EVAL",
            "applicable_act": "Financial Management Principles",
            "tax_year": "May 2027",
            "title": "Capital Budgeting Evaluation Techniques (NPV, IRR, PI, Payback)",
            "item_type": "FORMULA",
            "bare_act_text": """Capital Budgeting Evaluation Metrics:
1. Net Present Value (NPV) = Present Value of Inflows - Present Value of Initial Outlay
   - Accept if NPV > 0. NPV is the conceptually superior criterion as it measures absolute shareholder wealth creation.
2. Internal Rate of Return (IRR): The discount rate at which NPV = 0.
   - Interpolation Formula: IRR = L + [NPV_L / (NPV_L - NPV_H)] × (H - L)
   - Accept if IRR > Cost of Capital (WACC).
3. Profitability Index (PI) / Benefit-Cost Ratio = Present Value of Cash Inflows / Present Value of Initial Outlay
   - Accept if PI > 1.0. Used for ranking projects under capital rationing.
4. Payback Period = Time required to recover initial investment.
   - Discounted Payback Period accounts for time value of money.""",
            "key_provisions": "Cash flows must be evaluated AFTER-TAX but BEFORE DEPRECIATION (CFAT = (EBIT - Tax) + Depreciation = EAT + Depreciation). Sunk costs are ignored. Opportunity costs and working capital commitments are included. Working capital is released at the end of the project life at face value.",
            "thresholds": json.dumps({"superior_criterion": "NPV (Wealth Maximization)", "irr_identity": "NPV at IRR is 0", "cfat_rule": "CFAT = EAT + Depreciation"}),
            "mnemonic": "CFAT = EAT + DEP! Sunk costs ignored, working capital released at terminal year!",
            "common_mistakes": "ICAI Trap: Deducting depreciation and forgetting to add it back! Depreciation is a non-cash expense; it provides a tax shield (Depreciation × Tax rate), but must be added back to get operating cash inflow.",
            "exam_priority": "HIGH",
            "sort_order": 1
        }
    ]

    # 3. Paper 6B: Strategic Management
    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_6B'")
    p6b_id = c.fetchone()[0]

    p6b_chapters = [
        (1, "Chapter 1: Strategic Analysis & External Environment"),
        (2, "Chapter 2: Strategic Portfolio Matrices & Frameworks"),
        (3, "Chapter 3: Strategic Implementation & Lewin's Change")
    ]
    p6b_ch_map = {}
    for num, title in p6b_chapters:
        c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?", (p6b_id, num))
        row = c.fetchone()
        if not row:
            c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (p6b_id, num, title))
            p6b_ch_map[num] = c.lastrowid
        else:
            c.execute("UPDATE chapters SET title = ? WHERE id = ?", (title, row[0]))
            p6b_ch_map[num] = row[0]

    p6b_items = [
        {
            "chapter_id": p6b_ch_map[1],
            "section_code": "SM-PORTER-5F",
            "applicable_act": "Strategic Management Frameworks",
            "tax_year": "May 2027",
            "title": "Michael Porter's Five Forces Model of Industry Attractiveness",
            "item_type": "FRAMEWORK",
            "bare_act_text": """Michael Porter's Five Forces Model:
A framework to analyze industry structure and level of competition:
1. Threat of New Entrants: High when entry barriers are low (economies of scale, capital requirements, switching costs, brand identity, access to distribution).
2. Bargaining Power of Buyers: High when buyers are few/concentrated, purchase in large volumes, products are standardized, switching costs are low, or threat of backward integration.
3. Bargaining Power of Suppliers: High when suppliers are concentrated, input is crucial/differentiated, high switching costs, or threat of forward integration.
4. Threat of Substitute Products: High when viable substitutes exist with attractive price-performance tradeoffs and low switching costs.
5. Rivalry among Existing Competitors: High when competitors are numerous/equal, slow industry growth, high fixed/storage costs, lack of differentiation, high exit barriers.""",
            "key_provisions": "The collective strength of these five forces determines the profit potential of an industry. When all five forces are intense, industry profitability is low (e.g. airlines, retail). When forces are benign, companies can earn superior returns (e.g. software, pharmaceuticals).",
            "thresholds": json.dumps({"forces_count": 5, "objective": "Assess industry attractiveness and long-term profitability", "intensity_effect": "Stronger forces = Lower industry profits"}),
            "mnemonic": "E-B-S-S-R: Entrants, Buyers, Suppliers, Substitutes, Rivalry!",
            "common_mistakes": "ICAI Trap: Confusing 'Substitutes' with 'Competitors'. Coca-Cola and Pepsi are direct rivals, NOT substitutes! Fruit juices, bottled water, or tea/coffee are substitutes for carbonated soft drinks.",
            "exam_priority": "HIGH",
            "sort_order": 1
        },
        {
            "chapter_id": p6b_ch_map[2],
            "section_code": "SM-PORTFOLIO-MATRICES",
            "applicable_act": "Strategic Management Frameworks",
            "tax_year": "May 2027",
            "title": "Portfolio Analysis: BCG Matrix, Ansoff Matrix, ADL Matrix, and GE 9-Cell",
            "item_type": "FRAMEWORK",
            "bare_act_text": """Strategic Portfolio Analysis Frameworks:
1. BCG Growth-Share Matrix (Market Growth vs Relative Market Share):
   - Stars: High Growth, High Share (Require investment to maintain leadership).
   - Cash Cows: Low Growth, High Share (Generate surplus cash for other SBUs).
   - Question Marks / Problem Children: High Growth, Low Share (Require heavy cash or divestment).
   - Dogs: Low Growth, Low Share (Liquidate or harvest).
2. Ansoff's Product-Market Matrix (Market Penetration vs Diversification):
   - Market Penetration: Existing Market, Existing Product (Lowest risk, increase market share).
   - Market Development: New Market, Existing Product (Geographic expansion, new segments).
   - Product Development: Existing Market, New Product (Line extensions, new features).
   - Diversification: New Market, New Product (Highest risk: Concentric or Conglomerate).
3. ADL Matrix (Arthur D. Little): 20 cells based on Stage of Industry Life Cycle (Embryonic, Growth, Mature, Aging) and Competitive Position (Dominant, Strong, Favourable, Tenable, Weak).
4. GE-McKinsey 9-Cell Matrix: 3x3 grid based on Industry Attractiveness (High, Medium, Low) and Business Unit Strength (Strong, Average, Weak).""",
            "key_provisions": "Portfolio models help multi-business conglomerates allocate corporate capital across diverse Strategic Business Units (SBUs). Cash cows fund Question Marks to turn them into Stars. Ansoff matrix guides corporate growth direction.",
            "thresholds": json.dumps({"bcg_dimensions": "Market Growth vs Relative Market Share", "ansoff_growth_routes": 4, "adl_cells": 20, "ge_matrix_cells": 9}),
            "mnemonic": "BCG: Star shines, Cow milks, Question puzzles, Dog sleeps! Ansoff: MP-MD-PD-DIV!",
            "common_mistakes": "ICAI Trap: In the BCG matrix, the horizontal axis is RELATIVE market share (Firm's share / Largest competitor's share), NOT absolute market share!",
            "exam_priority": "HIGH",
            "sort_order": 1
        },
        {
            "chapter_id": p6b_ch_map[3],
            "section_code": "SM-LEWIN-CHANGE",
            "applicable_act": "Strategic Management Frameworks",
            "tax_year": "May 2027",
            "title": "Kurt Lewin's Three-Stage Model of Strategic Change (Unfreezing, Changing, Refreezing)",
            "item_type": "FRAMEWORK",
            "bare_act_text": """Kurt Lewin's Change Model:
To implement strategic change effectively and overcome organizational inertia/resistance:
1. Unfreezing: Breaking down the existing mindset and comfort zone. Creating psychological safety and urgency. Recognizing the need for change and disconfirming past assumptions.
2. Changing / Moving: Transitioning to the new state. Developing new behaviors, values, attitudes, structures, and processes. Role modeling and hands-on coaching.
3. Refreezing: Institutionalizing and stabilizing the new state so that people do not revert to old habits. Integrating changes into organizational culture, policies, reward systems, and performance appraisal metrics.""",
            "key_provisions": "Strategic implementation fails most often at the 'Refreezing' stage where staff gradually revert to comfortable legacy patterns. Refreezing requires continuous reinforcement, KPIs, and celebratory milestones.",
            "thresholds": json.dumps({"stages_count": 3, "stage_1": "Unfreezing (Creating Urgency)", "stage_2": "Changing (Transitioning)", "stage_3": "Refreezing (Institutionalizing)"}),
            "mnemonic": "U-C-R: Unfreeze the ice, Change the shape, Refreeze into new mold!",
            "common_mistakes": "ICAI Trap: Many candidates omit 'Refreezing' or consider change complete after training. Without refreezing, organizational change is short-lived and will collapse back into old patterns.",
            "exam_priority": "MEDIUM",
            "sort_order": 1
        }
    ]

    all_items = p4_items + p6a_items + p6b_items
    for item in all_items:
        c.execute("SELECT id FROM sections WHERE section_code = ?", (item["section_code"],))
        existing = c.fetchone()
        if existing:
            c.execute("""
            UPDATE sections SET
                chapter_id = ?, applicable_act = ?, tax_year = ?, title = ?, item_type = ?,
                bare_act_text = ?, key_provisions = ?, thresholds_json = ?, mnemonic = ?,
                common_mistakes = ?, exam_priority = ?, sort_order = ?
            WHERE id = ?
            """, (
                item["chapter_id"], item["applicable_act"], item["tax_year"], item["title"],
                item["item_type"], item["bare_act_text"], item["key_provisions"], item["thresholds"],
                item["mnemonic"], item["common_mistakes"], item["exam_priority"], item["sort_order"],
                existing[0]
            ))
        else:
            c.execute("""
            INSERT INTO sections (chapter_id, section_code, legacy_1961_ref, applicable_act, tax_year, title,
                                  item_type, bare_act_text, key_provisions, thresholds_json, mnemonic,
                                  common_mistakes, exam_priority, sort_order)
            VALUES (?, ?, NULL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """, (
                item["chapter_id"], item["section_code"], item["applicable_act"], item["tax_year"],
                item["title"], item["item_type"], item["bare_act_text"], item["key_provisions"],
                item["thresholds"], item["mnemonic"], item["common_mistakes"], item["exam_priority"],
                item["sort_order"]
            ))

    # Link active recall cards for all new items
    c.execute("""
    SELECT s.id, s.section_code, s.title, s.key_provisions, s.thresholds_json, s.mnemonic, s.common_mistakes
    FROM sections s
    LEFT JOIN active_recall_cards c ON s.id = c.section_id
    WHERE c.id IS NULL
    """)
    unlinked = c.fetchall()
    print(f"Creating active recall cards for {len(unlinked)} Group 2 formulas/models...")
    for row in unlinked:
        sec_id, code, title, prov, th, mnem, trap = row
        q = f"In CA Inter Paper 4/6 examination, explain the core formulas, key relationships, and typical exam pitfalls for {code} — {title}."
        ans = f"Under {code}: {prov} Key formulas/thresholds: {th}. Beware of exam trap: {trap}"
        kw = f"{code}, {title[:25]}"
        c.execute("""
        INSERT INTO active_recall_cards (section_id, scenario_question, model_answer, required_keywords, current_bucket, next_review_date)
        VALUES (?, ?, ?, ?, 1, date('now'))
        """, (sec_id, q, ans, kw))

    conn.commit()
    conn.close()
    print("Group 2 Costing, FM, and SM formulas successfully loaded into master SQLite database!")

if __name__ == "__main__":
    expand_group2()
