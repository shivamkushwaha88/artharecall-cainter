"""
Seed Group 2 Niche Examination Topics (Paper 4, Paper 5, Paper 6A, Paper 6B)
High-yield practical topics heavily tested in ICAI Group 2 case studies:
- Paper 4 Ch 10: Service Costing (Absolute vs Commercial Ton-km, Hotel Room-Day Occupancy)
- Paper 4 Ch 9: Joint & By-Products (Reverse Cost Method & Further Processing Decision)
- Paper 4 Ch 8: Contract Costing (Escalation Clause, Work Certified, Retention Money)
- Paper 5 Ch 8: Audit of Co-operative Societies (25% Reserve Fund, 1/5th Shareholding Limit)
- Paper 5 Ch 8: Audit of Educational Institutions & Hospitals (Fee reconciliation, Caution money, Grants)
- Paper 5 Ch 4: SA 505 (External Confirmations: Negative Confirmation 4 Strict Conditions)
- Paper 5 Ch 6: SA 570 (Going Concern: Material Uncertainty Paragraph vs Qualified Opinion)
- Paper 6A Ch 7: Capital Rationing (Divisible vs Indivisible) & Lease vs Borrow Decision
- Paper 6B Ch 4: Blue Ocean Strategy & ERRC Grid (Eliminate, Reduce, Raise, Create)
- Paper 6B Ch 1: Core Competence (3 Tests of Prahalad & Hamel) & Porter's Value Chain
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

GROUP2_NICHE = [
    # 1. Paper 4 Ch 10 (ID 67): Service Costing
    {
        "chapter_id": 67,
        "section_code": "COST-SERVICE-TON-KM",
        "title": "Service Costing — Absolute vs Commercial Ton-Km & Hotel Room-Day Occupancy Costing",
        "applicable_act": "Cost Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "CAS Service Costing",
        "key_provisions": (
            "1. Transport Costing — Composite Ton-Kilometres:\n"
            "   (a) Absolute (Weighted Average) Ton-Km = Sum of [Distance of each individual leg x Actual weight carried on that leg]. Example: Leg 1 (50 km x 10 tons) + Leg 2 (30 km x 8 tons) = 500 + 240 = 740 absolute ton-km.\n"
            "   (b) Commercial (Simple Average) Ton-Km = Total Distance covered on trip x Average Load carried. Example: (50 + 30 km) x [(10 + 8)/2 tons] = 80 x 9 = 720 commercial ton-km.\n"
            "2. Passenger-Kilometres = Number of Buses x Number of Trips x Distance per Trip x Seating Capacity x % Capacity Occupancy.\n"
            "3. Hotel Costing — Equivalent Room-Day Concept:\n"
            "   - Used when a hotel operates rooms of varying types/tariffs (e.g., Suite Room tariff is 2.5 times Deluxe Room, Deluxe Room is 2 times Standard Room).\n"
            "   - Total Equivalent Room-Days = Sum of [Actual Occupied Room-Days of each type x Respective Weighting Factor].\n"
            "   - Room Tariff per Standard Room = (Total Operating Costs + Desired Profit) / Total Equivalent Standard Room-Days."
        ),
        "thresholds_json": json.dumps({
            "Absolute Ton-Km Formula": "Sum of (Leg Distance x Leg Load)",
            "Commercial Ton-Km Formula": "Total Distance x Average Load",
            "Passenger-Km": "Buses x Trips x Distance x Capacity x Occupancy %",
            "Hotel Tariff Unit": "Cost per Equivalent Room-Day"
        }),
        "common_mistakes": "Mixing up Absolute and Commercial Ton-km. Absolute ton-km calculates leg by leg; Commercial ton-km multiplies total distance by the simple average load.",
        "exam_priority": "HIGH",
        "mnemonic": "LEG-vs-AVG: Absolute = Leg-by-leg weighted. Commercial = Total distance times Average load.",
        "bare_act_text": "Service costing or operating costing is designed to establish the cost of services rendered rather than goods manufactured. In goods transport undertakings, ton-kilometres are computed either as absolute ton-km (weighted average) or commercial ton-km (simple average), while passenger transport undertakings utilize passenger-kilometres.",
        "is_amended": 0,
        "amendment_note": "Foundational methodology for logistics, hospitality, and healthcare cost determination.",
        "sort_order": 1,
        "card": {
            "scenario_question": "A truck carries goods from Station A to Station B (distance 60 km) carrying 12 tons, drops 4 tons at B, and carries the remaining 8 tons from B to C (distance 40 km). The truck returns empty from C directly to A (distance 100 km). Calculate: (1) Absolute Ton-km; (2) Commercial Ton-km.",
            "model_answer": "1. Absolute Ton-km = Sum of (Leg distance x Leg weight): Leg A to B = 60 km x 12 tons = 720 ton-km; Leg B to C = 40 km x 8 tons = 320 ton-km; Leg C to A = 100 km x 0 tons = 0 ton-km. Total Absolute Ton-km = 720 + 320 + 0 = 1,040 Absolute Ton-km. 2. Commercial Ton-km = Total distance x Average load: Total distance = 60 + 40 + 100 = 200 km. Average load = (12 + 8 + 0) / 3 legs = 20 / 3 = 6.667 tons. Total Commercial Ton-km = 200 km x 6.667 tons = 1,333.33 Commercial Ton-km.",
            "required_keywords": "Absolute Ton-km 1,040, leg by leg weighted, Commercial Ton-km 1,333.33, total distance 200 km, average load"
        }
    },

    # 2. Paper 4 Ch 9 (ID 66): Reverse Cost Method for By-Products
    {
        "chapter_id": 66,
        "section_code": "COST-REVERSE-BYPRODUCT",
        "title": "Reverse Cost Method for By-Products & Further Processing Decision Analysis",
        "applicable_act": "Cost Accounting Standards",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "CAS Joint & By-Products",
        "key_provisions": (
            "1. By-Product Accounting — Reverse Cost Method:\n"
            "   - Works backward from final sales value of by-product to determine the credit to be given to main product process.\n"
            "   - Net Realizable Value / Credit to Main Process = Final Sales Value of By-Product MINUS (Estimated Profit Margin + Estimated Selling & Distribution Expenses + Post-Split-off / Further Processing Costs).\n"
            "   - The resulting net credit is DEDUCTED from the joint production cost of the main process before allocating joint costs among main products.\n"
            "2. Sell at Split-Off vs Process Further Decision:\n"
            "   - Compare Incremental Revenue (Final Sales Value after further processing - Sales Value at split-off point) with Incremental Processing Cost.\n"
            "   - If Incremental Revenue > Incremental Processing Cost -> PROCESS FURTHER (generates additional operating profit).\n"
            "   - If Incremental Revenue < Incremental Processing Cost -> SELL AT SPLIT-OFF POINT.\n"
            "   - Sunk Cost Rule: Joint costs incurred up to split-off point are SUNK and completely IRRELEVANT to the further processing decision."
        ),
        "thresholds_json": json.dumps({
            "Reverse Cost Deduction Order": "Sales Value - Profit - Selling Expense - Further Processing Cost",
            "Joint Cost Sunk Rule": "Joint costs are completely irrelevant for further processing",
            "Decision Rule": "Incremental Revenue vs Incremental Cost"
        }),
        "common_mistakes": "Allocating allocated joint costs to the incremental revenue when evaluating whether to process further. Joint costs will be incurred anyway and are irrelevant; only incremental post-split-off costs matter.",
        "exam_priority": "HIGH",
        "mnemonic": "REVERSE-CREDIT: Sales less Profit, Selling, Further Cost = Net credit to Main Process. Joint costs are sunk.",
        "bare_act_text": "Under the reverse cost method, the net realizable value of by-products is determined by deducting an estimated profit margin, selling and distribution costs, and post-split-off costs from their market value. The net amount is credited to the main product production account.",
        "is_amended": 0,
        "amendment_note": "Standardized valuation principle preventing arbitrary cost loading on minor by-products.",
        "sort_order": 2,
        "card": {
            "scenario_question": "A joint process yields 10,000 units of main product Alpha and 1,000 units of by-product Beta. Total joint cost is Rs. 3,50,000. By-product Beta can be sold for Rs. 50 per unit after further processing costing Rs. 10 per unit. Beta requires selling expenses of Rs. 5 per unit and yields a normal profit margin of 20% on sales. Compute the net cost of producing main product Alpha.",
            "model_answer": "1. Valuation of By-Product Beta via Reverse Cost Method: Final Sales Value = 1,000 units x Rs. 50 = Rs. 50,000. Less: Estimated Profit (20% of 50,000) = Rs. 10,000. Less: Selling Expenses (1,000 x Rs. 5) = Rs. 5,000. Less: Further Processing Cost (1,000 x Rs. 10) = Rs. 10,000. Net Credit to Main Process = Rs. 50,000 - (10,000 + 5,000 + 10,000) = Rs. 25,000. 2. Net Cost of Main Product Alpha = Total Joint Cost (Rs. 3,50,000) - Net Credit of By-Product (Rs. 25,000) = Rs. 3,25,000. Cost per unit of Alpha = Rs. 3,25,000 / 10,000 = Rs. 32.50 per unit.",
            "required_keywords": "Reverse cost method, Sales value Rs. 50,000, less profit Rs. 10,000, less selling Rs. 5,000, less further processing Rs. 10,000, Net credit Rs. 25,000, Net cost of Alpha Rs. 3,25,000"
        }
    },

    # 3. Paper 5 Ch 8 (ID 71): Audit of Co-operative Societies
    {
        "chapter_id": 71,
        "section_code": "Co-op Society Audit",
        "title": "Special Features of Audit of Co-operative Societies & Statutory Reserve Fund Requirements",
        "applicable_act": "Standards on Auditing (SAs)",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "Multi-State Co-op Societies Act",
        "key_provisions": (
            "1. Auditor Appointment & Qualifications: Appointed from the panel approved by the Registrar of Co-operative Societies / State Government or at Annual General Meeting. Must be a Chartered Accountant.\n"
            "2. Statutory Reserve Fund: Every co-operative society must transfer at least 25% of its net profits to the Reserve Fund before distributing any dividend or bonus to members.\n"
            "3. Contribution to Co-operative Education Fund: Multi-State co-operative societies must credit 1% of net profits to the Co-operative Education Fund maintained by the National Co-operative Union of India.\n"
            "4. Restrictions on Shareholding: No member (other than Central/State Govt or another co-op society) can hold more than 1/5th (20%) of total share capital or shares exceeding Rs. 1 Lakh in nominal value (whichever is less).\n"
            "5. Restrictions on Loans: A co-operative society cannot lend money to a non-member without special sanction of the Registrar.\n"
            "6. Audit Classification / Grading: The auditor awards audit classification (A, B, C, D) based on financial health, overdue loans recovery, internal controls, and statutory compliance."
        ),
        "thresholds_json": json.dumps({
            "Statutory Reserve Fund Transfer": "At least 25% of net profits",
            "Co-operative Education Fund": "1% of net profits (Multi-State)",
            "Member Shareholding Cap": "Max 1/5th (20%) or Rs. 1,00,000, whichever is less",
            "Loans to Non-Members": "PROHIBITED without Registrar sanction",
            "Investment of Funds": "Restricted to Sec 57 approved securities / co-op banks"
        }),
        "common_mistakes": "Assuming a member can hold up to 25% shareholding. The cap is strictly 1/5th (20%) or Rs. 1,00,000 nominal value, whichever is less. Forgetting the mandatory 25% profit transfer to the Reserve Fund.",
        "exam_priority": "HIGH",
        "mnemonic": "CO-OP-25-1-20: 25% to Reserve Fund, 1% to Edu Fund, Max 20% / 1 Lakh shareholding.",
        "bare_act_text": "Every co-operative society shall out of its net profits in any year transfer an amount not less than twenty-five per cent to the reserve fund. No individual member of a co-operative society shall hold more than one-fifth of the total share capital or have an interest in shares exceeding one lakh rupees.",
        "is_amended": 0,
        "amendment_note": "Governs statutory examination of co-operative credit, housing, and multi-state societies.",
        "sort_order": 3,
        "card": {
            "scenario_question": "During the audit of Pragati Multi-State Credit Co-operative Society for the year ended 31st March 2024, the auditor observes: (1) The society earned net profit of Rs. 40 Lakhs and transferred Rs. 6 Lakhs to the Reserve Fund; (2) Mr. Mehta holds shares of nominal value Rs. 1,40,000 (which represents 7% of total share capital); (3) Society granted an unsecured loan of Rs. 2,00,000 to a local non-member. Identify the statutory contraventions.",
            "model_answer": "1. Reserve Fund Contravention: Multi-State Co-operative Societies Act mandates transferring AT LEAST 25% of net profit to the Reserve Fund. 25% of Rs. 40 Lakhs = Rs. 10 Lakhs. The society only transferred Rs. 6 Lakhs (shortfall of Rs. 4 Lakhs) -> Statutory breach. 2. Shareholding Limit Contravention: Under the Act, no individual member can hold more than 1/5th of total capital OR shares exceeding Rs. 1,00,000 in nominal value, whichever is lower. Mr. Mehta's holding of Rs. 1,40,000 breaches the Rs. 1,00,000 ceiling. 3. Loan to Non-Member: A co-operative society is prohibited from lending to non-members without prior permission of the Registrar. Granting a loan to a non-member without sanction violates statutory lending norms.",
            "required_keywords": "25% statutory reserve fund transfer Rs. 10 Lakhs, maximum shareholding limit Rs. 1,00,000, restriction on loans to non-members, Registrar approval"
        }
    },

    # 4. Paper 5 Ch 8 (ID 71): Audit of Educational Institutions
    {
        "chapter_id": 71,
        "section_code": "Educational Inst Audit",
        "title": "Audit Programme for Educational Institutions (Tuition Fees, Caution Money & Grants)",
        "applicable_act": "Standards on Auditing (SAs)",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "ICAI Audit of Special Entities",
        "key_provisions": (
            "1. Verification of Fee Collections (Tuition & Special Fees):\n"
            "   - Reconcile total fees collected with: Number of Students on rolls (Student Register) x Standard Approved Fee Structure per course.\n"
            "   - Check fee concessions, scholarships, and free-ships with authorization by governing body / Principal.\n"
            "   - Verify that fees received in advance are carried forward and not treated as current year revenue.\n"
            "2. Caution Money & Hostel Deposits:\n"
            "   - Treated as a CURRENT LIABILITY (not income) in the Balance Sheet.\n"
            "   - Unclaimed caution money refunded to students or lapsed caution money credited to capital reserve / building fund only if authorized by institutional charter/rules.\n"
            "3. Government & UGC Grants:\n"
            "   - Verify grant sanction letters. Distinguish between Capital Grants (earmarked for specific building/equipment -> credited to Capital Fund/Asset) and Revenue/Maintenance Grants (credited to Income & Expenditure A/c).\n"
            "   - Check compliance with grant utilization certificates (UCs) and refund provisions for unutilized grants.\n"
            "4. Salary & Provident Fund Verification: Reconcile payroll with appointment letters, biometric attendance, and verify timely deposit of EPF and TDS deducted under Section 192."
        ),
        "thresholds_json": json.dumps({
            "Caution Money Classification": "Current Liability (never revenue income)",
            "Tuition Fee Verification": "Student Register x Approved Fee Scale",
            "Capital Grants": "Credited to Capital Fund / Asset-linked",
            "Revenue Grants": "Credited to Income & Expenditure Account"
        }),
        "common_mistakes": "Treating caution money received from students as revenue income in the Income and Expenditure Account. Caution money is refundable and must be classified as a Current Liability.",
        "exam_priority": "HIGH",
        "mnemonic": "FEES-CAUTION-GRANT: Fee reconciliation (rolls x scale), Caution money is liability, Grant split (capital vs revenue).",
        "bare_act_text": "In the audit of an educational institution, the auditor should verify fee receipts by checking counterfoils with the student register, ensure caution deposits are treated as liabilities, and examine whether government and UGC grants have been applied strictly to the purposes for which they were sanctioned.",
        "is_amended": 0,
        "amendment_note": "Rigorous audit checks for non-profit schools, colleges, and deemed universities.",
        "sort_order": 4,
        "card": {
            "scenario_question": "During the statutory audit of St. Xavier College, the auditor noted that: (1) Caution deposits received from 500 new students amounting to Rs. 25,00,000 were credited to the Income and Expenditure Account as 'Other College Income'; (2) A specific UGC grant of Rs. 60,00,000 received for construction of a digital library was credited to the general revenue account. State the auditor's reporting and accounting objections.",
            "model_answer": "1. Caution Money Objection: Caution deposits are refundable to students upon completion or withdrawal from the course. Crediting them to the Income & Expenditure Account violates fundamental accrual and matching principles and overstates operational surplus. Caution deposits must be shown as a 'Current Liability' in the Balance Sheet. 2. UGC Grant Objection: The UGC grant is a specific capital grant earmarked for the construction of a capital asset (digital library). As per AS 12 / established accounting principles, specific capital grants cannot be recognized as general revenue income. It must be credited to a specific 'Capital Reserve / Library Building Fund' or deducted from the gross asset cost. The auditor must insist on reclassification and qualify the audit report if management refuses.",
            "required_keywords": "Caution money is current liability, refundable deposit, overstatement of income, UGC specific capital grant, AS 12, Capital Fund, audit report qualification"
        }
    },

    # 5. Paper 5 Ch 4 (ID 22): SA 505 External Confirmations
    {
        "chapter_id": 22,
        "section_code": "SA 505",
        "title": "External Confirmations — Positive vs Negative Confirmations & Non-Response Procedures",
        "applicable_act": "Standards on Auditing (SAs)",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "SA 505",
        "key_provisions": (
            "1. Definitions:\n"
            "   (a) Positive Confirmation Request: A request that the confirming party respond directly to the auditor indicating whether the party agrees or disagrees with the information in the request, or providing the requested information.\n"
            "   (b) Negative Confirmation Request: A request that the confirming party respond directly to the auditor ONLY IF the confirming party disagrees with the information provided in the request.\n"
            "2. Four Strict Mandatory Conditions to Use Negative Confirmations as Sole Substantive Procedure (ALL 4 MUST BE SATISFIED):\n"
            "   (i) The auditor has assessed the risk of material misstatement as LOW and obtained sufficient appropriate evidence regarding operating effectiveness of controls;\n"
            "   (ii) The population comprises a LARGE NUMBER of SMALL, HOMOGENEOUS account balances or transactions;\n"
            "   (iii) A VERY LOW EXCEPTION RATE is expected; AND\n"
            "   (iv) The auditor is not aware of any circumstances or conditions that would cause recipients of negative confirmation requests to DISREGARD such requests.\n"
            "3. Non-Response to Positive Confirmation: The auditor must perform alternative audit procedures (e.g., examining subsequent cash receipts, shipping documentation, and sales invoices)."
        ),
        "thresholds_json": json.dumps({
            "Negative Confirmation Use": "Permitted ONLY if ALL 4 conditions are simultaneously met",
            "Negative Evidence Value": "Provides significantly less persuasive audit evidence than positive",
            "Management Refusal to Confirm": "Inquire reasons, evaluate impact on RMM, perform alternative procedures, consider impact on audit opinion"
        }),
        "common_mistakes": "Using negative confirmation requests when the customer base consists of a few large corporate debtors with high balances. Negative confirmation requires a large number of small, homogeneous balances.",
        "exam_priority": "HIGH",
        "mnemonic": "LOW-LARGE-LOW-NO: Low RMM, Large number of small balances, Low exception rate, No reason to believe disregarded.",
        "bare_act_text": "Negative confirmation requests provide less persuasive audit evidence than positive confirmation requests. The auditor shall not use negative confirmation requests as the sole substantive procedure to address an assessed risk of material misstatement at the assertion level unless all four specified conditions are present.",
        "is_amended": 0,
        "amendment_note": "Governs third-party confirmation protocol for trade receivables, bank balances, and loans.",
        "sort_order": 8,
        "card": {
            "scenario_question": "The auditor of a wholesale trading company decided to send negative confirmation requests to 8 major corporate trade debtors who together account for 75% of the total trade receivables book value. Has the auditor complied with SA 505?",
            "model_answer": "No. Under SA 505, negative confirmations can be used as the sole substantive procedure ONLY when four strict conditions are simultaneously satisfied, one of which is that the population consists of a 'large number of small, homogeneous account balances'. Here, the population consists of a few (only 8) major corporate accounts representing a material concentration (75%) of the total debtors. Furthermore, negative confirmations provide significantly less persuasive evidence than positive confirmations. The auditor must send Positive Confirmation requests to these major accounts.",
            "required_keywords": "SA 505, negative confirmation prohibited, four strict conditions, large number of small homogeneous balances, material concentration 75%, positive confirmation mandatory"
        }
    },

    # 6. Paper 5 Ch 6 (ID 24): SA 570 Going Concern
    {
        "chapter_id": 24,
        "section_code": "SA 570",
        "title": "Going Concern — Evaluation, Material Uncertainty Paragraph vs Qualified / Adverse Opinion",
        "applicable_act": "Standards on Auditing (SAs)",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "SA 570 (Revised)",
        "key_provisions": (
            "1. Going Concern Basis of Accounting: Financial statements prepared on assumption that entity is a going concern and will continue in business for the foreseeable future (at least 12 MONTHS from balance sheet date).\n"
            "2. Reporting Scenarios under SA 570 (Revised):\n"
            "   (a) Going Concern Assumption Inappropriate: Management prepared statements on going concern basis, but auditor concludes going concern is invalid -> ADVERSE OPINION.\n"
            "   (b) Going Concern Appropriate, but Material Uncertainty Exists:\n"
            "       - Case I (Adequate Disclosure in Notes): Auditor issues an UNMODIFIED OPINION, but includes a separate dedicated section under the heading 'Material Uncertainty Related to Going Concern' (MURGC).\n"
            "       - Case II (Inadequate Disclosure in Notes): Auditor must issue a QUALIFIED OPINION or ADVERSE OPINION in accordance with SA 705, stating the existence of undisclosed material uncertainty in the Basis for Opinion section.\n"
            "   (c) Management Unwilling to Make/Extend Assessment (minimum 12 months): Consider implications for audit opinion (Scope limitation)."
        ),
        "thresholds_json": json.dumps({
            "Foreseeable Future": "At least 12 Months from Balance Sheet / Reporting Date",
            "Adequate Disclosure of Uncertainty": "Unmodified Opinion + Separate MURGC Section",
            "Inadequate Disclosure of Uncertainty": "Qualified or Adverse Opinion (SA 705)",
            "Going Concern Inappropriate": "Adverse Opinion"
        }),
        "common_mistakes": "Putting material uncertainty related to going concern inside an 'Emphasis of Matter' paragraph or 'Key Audit Matters' (KAM). SA 570 strictly mandates a dedicated separate section titled 'Material Uncertainty Related to Going Concern'.",
        "exam_priority": "HIGH",
        "mnemonic": "MURGC-RULE: Adequate disclosure = Unmodified + MURGC paragraph. Inadequate disclosure = Qualified/Adverse. Inappropriate basis = Adverse.",
        "bare_act_text": "If adequate disclosure about the material uncertainty is made in the financial statements, the auditor shall express an unmodified opinion and the auditor's report shall include a separate section under the heading 'Material Uncertainty Related to Going Concern'. If adequate disclosure is not made, the auditor shall express a qualified or adverse opinion as appropriate in accordance with SA 705.",
        "is_amended": 0,
        "amendment_note": "Governs auditor's evaluation of operational solvency and reporting transparency.",
        "sort_order": 6,
        "card": {
            "scenario_question": "During the audit of Future Flight Ltd., the auditor identifies continuous operating losses, negative working capital of Rs. 80 Crores, and a defaulted major bank loan. The management has prepared financial statements on a going concern basis and made exhaustive disclosures regarding these uncertainties and its debt restructuring plan in Note 24. What audit opinion should the auditor issue?",
            "model_answer": "Under SA 570 (Revised), if the auditor concludes that the use of the going concern basis is appropriate in the circumstances but a material uncertainty exists, and adequate disclosure about the material uncertainty is made in the financial statements (Note 24): (1) The auditor shall express an UNMODIFIED OPINION; (2) The auditor's report shall include a separate dedicated section under the heading 'Material Uncertainty Related to Going Concern' (MURGC); (3) This section will draw attention to Note 24 and state that these events indicate a material uncertainty exists that may cast significant doubt on the entity's ability to continue as a going concern, and that the auditor's opinion is not modified in respect of this matter.",
            "required_keywords": "SA 570 (Revised), going concern basis appropriate, material uncertainty exists, adequate disclosure in Note 24, Unmodified Opinion, Material Uncertainty Related to Going Concern section"
        }
    },

    # 7. Paper 6A Ch 7 (ID 79): Capital Rationing & Lease vs Borrow
    {
        "chapter_id": 79,
        "section_code": "FM-CAP-RATION-LEASE",
        "title": "Capital Budgeting under Capital Rationing & Lease vs Borrow-to-Buy Decisions",
        "applicable_act": "Financial Management Formulas",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "FM Advanced Capital Budgeting",
        "key_provisions": (
            "1. Capital Rationing Techniques (Budget Constraint):\n"
            "   (a) Divisible Projects: Projects can be accepted in fractions. Rank projects by PROFITABILITY INDEX (PI = Present Value of Cash Inflows / Initial Outlay). Accept projects in descending order of PI until budget exhausted; take fraction of the marginal project.\n"
            "   (b) Indivisible Projects: Projects cannot be accepted in parts (must accept 100% or 0%). Evaluate all feasible combinations that fit within the budget; select the combination that MAXIMIZES TOTAL NET PRESENT VALUE (NPV).\n"
            "2. Lease vs Borrow-and-Buy Evaluation (Lessee's Perspective):\n"
            "   - Relevant Discount Rate for Debt-Equivalent Cash Flows: Post-Tax Cost of Debt = Kd x (1 - Tax Rate).\n"
            "   - Cash Flows under Leasing: Annual Lease Rentals after tax = Lease Rent x (1 - Tax Rate) [Outflow].\n"
            "   - Cash Flows under Buying: Initial Outlay (borrowed), Tax shield on depreciation = Depreciation x Tax Rate [Inflow], Salvage value at end (net of tax) [Inflow], Loan interest tax shield.\n"
            "   - Decision Metric: Net Advantage of Leasing (NAL) = PV of Cost of Buying - PV of Cost of Leasing. If NAL > 0 -> LEASE; if NAL < 0 -> BUY."
        ),
        "thresholds_json": json.dumps({
            "Divisible Projects Method": "Rank by Profitability Index (PI)",
            "Indivisible Projects Method": "Maximize aggregate NPV of feasible combinations",
            "Lease Discount Rate": "After-tax cost of debt: Kd(1 - t)",
            "Decision Rule": "Choose alternative with LOWER Present Value of Cash Outflows"
        }),
        "common_mistakes": "Discounting lease rental cash flows at the Cost of Capital (WACC / Ke). Lease payments are contractual financial obligations and must be discounted at the after-tax cost of debt [Kd(1 - t)].",
        "exam_priority": "HIGH",
        "mnemonic": "DIV-PI vs INDIV-NPV: Divisible = Rank by PI. Indivisible = Best NPV Combo. Lease discount rate is Kd(1 - t).",
        "bare_act_text": "Capital rationing occurs when a firm faces a budget ceiling on its capital expenditure. In divisible projects, ranking is conducted using Profitability Index, whereas in indivisible projects, combinations maximizing aggregate NPV are identified. In lease evaluation, cash flows are discounted at the post-tax cost of debt.",
        "is_amended": 0,
        "amendment_note": "Core decision-making frameworks for capital allocation and corporate asset acquisition.",
        "sort_order": 2,
        "card": {
            "scenario_question": "A firm has a capital budget ceiling of Rs. 40 Lakhs. The available projects (all indivisible) are: Project A (Cost 20L, NPV 7L), Project B (Cost 25L, NPV 9L), Project C (Cost 15L, NPV 5L), Project D (Cost 20L, NPV 6L). Which combination of projects should the firm select?",
            "model_answer": "Since the projects are INDIVISIBLE, the firm cannot take fractional projects and cannot simply rank by PI. It must evaluate all feasible combinations within the Rs. 40 Lakhs budget: (1) Combo 1: A + D = Cost (20L + 20L = 40L), Total NPV = 7L + 6L = Rs. 13 Lakhs. (2) Combo 2: B + C = Cost (25L + 15L = 40L), Total NPV = 9L + 5L = Rs. 14 Lakhs. (3) Combo 3: A + C = Cost (20L + 15L = 35L), Total NPV = 7L + 5L = Rs. 12 Lakhs. (4) Combo 4: C + D = Cost (15L + 20L = 35L), Total NPV = 5L + 6L = Rs. 11 Lakhs. The optimal decision is Combo 2 (Projects B and C), which achieves the highest aggregate NPV of Rs. 14 Lakhs within the budget constraint.",
            "required_keywords": "Capital rationing, indivisible projects, feasible combinations within Rs. 40 Lakhs budget, Project B and C combination, maximum aggregate NPV Rs. 14 Lakhs"
        }
    },

    # 8. Paper 6B Ch 4 (ID 84): Blue Ocean Strategy & ERRC Grid
    {
        "chapter_id": 84,
        "section_code": "SM-BLUE-OCEAN",
        "title": "Blue Ocean Strategy & The Four Actions Framework (ERRC Grid)",
        "applicable_act": "Strategic Management Frameworks",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "Kim & Mauborgne Framework",
        "key_provisions": (
            "1. Blue Ocean Strategy vs Red Ocean Strategy (W. Chan Kim & Renée Mauborgne):\n"
            "   (a) Red Ocean: Competing in existing market space; beating the competition; exploiting existing demand; making the value-cost trade-off (cost leadership OR differentiation).\n"
            "   (b) Blue Ocean: Creating uncontested market space; making the competition irrelevant; creating and capturing new demand; breaking the value-cost trade-off (pursuing BOTH differentiation AND low cost simultaneously: Value Innovation).\n"
            "2. Four Actions Framework (ERRC Grid):\n"
            "   (a) Eliminate: Which factors that the industry takes for granted should be eliminated? (Reduces cost structure).\n"
            "   (b) Reduce: Which factors should be reduced well below industry standards? (Reduces unnecessary features).\n"
            "   (c) Raise: Which factors should be raised well above industry standards? (Enhances customer value).\n"
            "   (d) Create: Which factors should be created that the industry has never offered? (Spurs entirely new demand)."
        ),
        "thresholds_json": json.dumps({
            "Core Premise": "Value Innovation (Simultaneous Low Cost & Differentiation)",
            "ERRC Components": "Eliminate, Reduce, Raise, Create",
            "Red Ocean": "Compete in existing space, beat competition, value-cost trade-off",
            "Blue Ocean": "Uncontested market space, competition irrelevant, break trade-off"
        }),
        "common_mistakes": "Describing Blue Ocean Strategy as merely finding a niche or choosing cost leadership over differentiation. Blue Ocean uniquely breaks the value-cost trade-off to achieve BOTH differentiation and low cost simultaneously.",
        "exam_priority": "HIGH",
        "mnemonic": "E-R-R-C: Eliminate (unneeded), Reduce (over-designed), Raise (key value), Create (novel features) = Value Innovation.",
        "bare_act_text": "Blue Ocean Strategy focuses on generating uncontested market space and making the competition irrelevant through value innovation. The Four Actions Framework reconstructs buyer value elements through the ERRC grid: Eliminate, Reduce, Raise, and Create.",
        "is_amended": 0,
        "amendment_note": "Influential strategic formulation framework taught across global business schools and ICAI syllabus.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Explain the concept of 'Value Innovation' in Blue Ocean Strategy. How does the ERRC Grid operationalize value innovation with an example?",
            "model_answer": "1. Value Innovation: The cornerstone of Blue Ocean Strategy. Instead of focusing on beating the competition by making a trade-off between differentiation and low cost, value innovation pursues BOTH differentiation and low cost simultaneously, breaking the conventional value-cost trade-off. 2. Operationalizing via ERRC Grid: (a) Cost Reduction is achieved by Eliminating and Reducing factors the industry has long competed on (e.g., Cirque du Soleil eliminated expensive animal acts and star performers); (b) Buyer Value is lifted by Raising and Creating elements the industry has never offered (e.g., introducing artistic themes, refined music, and theatrical drama). This creates a leap in value for buyers and for the company.",
            "required_keywords": "Blue Ocean Strategy, Value Innovation, break value-cost trade-off, simultaneous low cost and differentiation, ERRC Grid, Eliminate, Reduce, Raise, Create"
        }
    },

    # 9. Paper 6B Ch 1 (ID 42): Core Competence & Value Chain
    {
        "chapter_id": 42,
        "section_code": "SM-CORE-COMPETENCE",
        "title": "Core Competence (Prahalad & Hamel Three Tests) & Porter's Value Chain Analysis",
        "applicable_act": "Strategic Management Frameworks",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "Prahalad-Hamel & Porter",
        "key_provisions": (
            "1. Core Competence (C.K. Prahalad & Gary Hamel):\n"
            "   - Defined as collective learning in the organization, especially coordinating diverse production skills and integrating multiple streams of technologies.\n"
            "   - Three Mandatory Tests to qualify as a Core Competence:\n"
            "     (i) Application to Wide Variety of Markets: Provides potential access to a wide variety of unrelated markets (e.g., Honda's competence in small engine design applied to motorbikes, cars, lawnmowers, and generators).\n"
            "     (ii) Significant Contribution to Customer Value: Makes a significant contribution to the perceived customer benefit of the end product.\n"
            "     (iii) Difficult to Imitate: Competitors find it extremely difficult and time-consuming to replicate.\n"
            "2. Michael Porter's Value Chain Analysis:\n"
            "   - Primary Activities (Directly involved in physical creation, sale, transfer, and service of product): Inbound Logistics, Operations, Outbound Logistics, Marketing & Sales, Service.\n"
            "   - Support Activities (Sustain primary activities and each other): Procurement, Technology Development, Human Resource Management, Firm Infrastructure."
        ),
        "thresholds_json": json.dumps({
            "Three Core Competence Tests": "Wide Market Access, Customer Value Contribution, Difficult to Imitate",
            "Porter 5 Primary Activities": "Inbound, Operations, Outbound, Marketing & Sales, Service",
            "Porter 4 Support Activities": "Procurement, Technology, HR Management, Firm Infrastructure"
        }),
        "common_mistakes": "Classifying 'Procurement' as a primary activity in Porter's value chain. Procurement is a SUPPORT activity (it acquires inputs across all value activities).",
        "exam_priority": "HIGH",
        "mnemonic": "PRAHALAD-3 (Access, Value, Imitate) & PORTER-5P-4S: Primary (IOOMS), Support (PTHI - Procurement, Tech, HR, Infra).",
        "bare_act_text": "Core competencies are the unique combinations of knowledge, skills, and technologies that distinguish a company from its competitors. Porter's Value Chain decomposes a firm into its strategically relevant activities—five primary and four support activities—to understand cost behavior and sources of differentiation.",
        "is_amended": 0,
        "amendment_note": "Foundational internal organizational analysis frameworks in Strategic Management.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Explain the three tests propounded by C.K. Prahalad and Gary Hamel to identify whether an organization's capability qualifies as a 'Core Competence'. Give an illustrative example.",
            "model_answer": "To qualify as a Core Competence, a capability must pass three tests: 1. Market Access Test: It must provide potential access to a wide variety of markets. (e.g., Canon's core competence in optics and imaging enabled it to succeed in cameras, photocopiers, laser printers, and semiconductor scanners). 2. Customer Value Test: It must make a significant contribution to the perceived customer benefits of the end product. (e.g., Honda's engine competence delivers exceptional fuel efficiency and reliability valued by car and motorcycle buyers). 3. Competitive Inimitability Test: It should be difficult for competitors to imitate because it is a complex harmonization of individual technologies and organizational learning rather than a standalone asset.",
            "required_keywords": "C.K. Prahalad and Gary Hamel, Core Competence, Market Access Test, Customer Value Test, Competitive Inimitability Test, Honda or Canon example"
        }
    }
]

def seed_group2_niche():
    conn = get_db()
    c = conn.cursor()
    print("Seeding Group 2 Niche Examination Topics...")
    inserted = 0
    for s in GROUP2_NICHE:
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
        print(f"  + Added Group 2 Niche Topic: {s['section_code']} - {s['title']}")

    conn.commit()
    conn.close()
    print(f"Successfully seeded {inserted} Group 2 niche topics and active recall cards.")

if __name__ == '__main__':
    seed_group2_niche()
