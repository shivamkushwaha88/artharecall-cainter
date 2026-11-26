"""
seed_from_exam_vault.py - Ingest and Seed High-Yield CA Inter G1 Statutory Master Data
Incorporating May 2027 BOS modules, Income-tax Act 2025, CGST Act 2017, Companies Act 2013, and AS 1-29.
"""

import sqlite3
import json
from datetime import date
from init_db import get_db

# Comprehensive high-yield statutory cards for CA Inter Group 1
HIGH_YIELD_DATA = [
    # ==========================================
    # 1. TAXATION - INCOME-TAX ACT, 2025 (TY 2026-27)
    # ==========================================
    {
        "subject_name": "Taxation",
        "chapter_name": "Capital Gains",
        "section_code": "Sec 78",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "2026-27",
        "legacy_1961_ref": "54EC",
        "title": "Capital Gains Exemption on Long-Term Specified Bonds (NHAI/REC/PFC/IRFC)",
        "key_provisions": "Exemption on capital gains arising from transfer of long-term land or building. The investment must be made within 6 months from transfer date in specified bonds with a 5-year lock-in period. If bonds are pledged or transferred within 5 years, exemption is revoked and taxed in the year of violation.",
        "thresholds": {"max_investment_cap_inr": 5000000, "investment_window_months": 6, "lockin_period_years": 5},
        "common_mistakes": "Students often invest across two financial years hoping to get 50L + 50L. The statute strictly caps aggregate investment across the year of transfer and subsequent year to Rs. 50 Lakhs total.",
        "exam_priority": "HIGH",
        "scenario_question": "Mr. Arjun transfers commercial land on 15th December 2026, earning capital gain of Rs. 85 Lakhs. He invests Rs. 50 Lakhs in REC bonds on 20th May 2027, and another Rs. 20 Lakhs in NHAI bonds on 10th June 2027. Determine eligible exemption.",
        "model_answer": "Under the 2025 Act (Legacy Sec 54EC), exemption is available only up to an aggregate cap of Rs. 50 Lakhs. The investment of Rs. 50 Lakhs on 20th May 2027 is within 6 months. The subsequent Rs. 20 Lakhs cannot be claimed. Total exemption is restricted to Rs. 50,00,000.",
        "required_keywords": "50 Lakhs aggregate cap, 6 months from transfer date, 5 years lock-in, land or building, specified bonds"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "Capital Gains",
        "section_code": "Sec 76",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "2026-27",
        "legacy_1961_ref": "54",
        "title": "Profit on Sale of Residential House Property Used for Residence",
        "key_provisions": "Exemption available to Individual/HUF on transfer of long-term residential house property if net consideration/capital gain is invested in purchase (1 yr before or 2 yrs after) or construction (within 3 yrs) of one residential house in India. Once-in-a-lifetime two-house option available if capital gain does not exceed Rs. 2 Crores.",
        "thresholds": {"max_exemption_cap_inr": 100000000, "two_house_gain_limit_inr": 20000000, "purchase_after_years": 2, "construction_years": 3},
        "common_mistakes": "Forgetting the Rs. 10 Crore overall ceiling introduced in recent Finance Acts, or attempting the 2-house benefit when capital gain exceeds Rs. 2 Crores.",
        "exam_priority": "HIGH",
        "scenario_question": "Mrs. Priya sells a residential flat on 10-08-2026 for long-term capital gain of Rs. 2.4 Crores. She purchases two residential flats in Pune for Rs. 1.1 Crore and Rs. 90 Lakhs within 18 months. Can she claim exemption for both flats?",
        "model_answer": "No. The option to invest in two residential houses is only available when long-term capital gain does not exceed Rs. 2 Crores. Since her gain is Rs. 2.4 Crores, she can claim exemption for only ONE residential house of her choice (Rs. 1.1 Crore).",
        "required_keywords": "Rs. 2 Crore threshold, only one residential house, Rs. 10 Crore maximum cap, 2 years purchase, 3 years construction"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "Profits and Gains of Business or Profession",
        "section_code": "Sec 51",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "2026-27",
        "legacy_1961_ref": "44AD",
        "title": "Special Provision for Computing Profits and Gains of Business on Presumptive Basis",
        "key_provisions": "Resident Individual, HUF, or Partnership Firm (excluding LLP) with turnover up to Rs. 2 Crores (extended to Rs. 3 Crores if aggregate cash receipts do not exceed 5% of total turnover) can declare presumptive income at 8% (non-digital) or 6% (digital receipts through banking channels/prescribed electronic modes).",
        "thresholds": {"standard_turnover_limit_inr": 20000000, "extended_turnover_limit_inr": 30000000, "digital_rate_percent": 6, "non_digital_rate_percent": 8, "cash_receipt_max_percent": 5},
        "common_mistakes": "LLPs cannot opt for this scheme. Also, opting out within 5 years triggers tax audit and lock-out from presumptive scheme for 5 successive years.",
        "exam_priority": "HIGH",
        "scenario_question": "M/s ABC, an eligible partnership firm, reports turnover of Rs. 2.80 Crores for Tax Year 2026-27, of which Rs. 2.70 Crores is received via RTGS and UPI, and Rs. 10 Lakhs in cash. What is the minimum presumptive income?",
        "model_answer": "Since cash receipts (Rs. 10 Lakhs) are less than 5% of turnover (Rs. 14 Lakhs max allowable), the turnover limit is enhanced to Rs. 3 Crores. Minimum presumptive income: 6% on Rs. 2.70 Crores = Rs. 16,20,000 + 8% on Rs. 10 Lakhs = Rs. 80,000. Total = Rs. 17,00,000.",
        "required_keywords": "Rs. 3 Crore enhanced limit, 5% cash threshold, 6% digital, 8% non-digital, LLP excluded"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "Profits and Gains of Business or Profession",
        "section_code": "Sec 49",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "2026-27",
        "legacy_1961_ref": "43B(h)",
        "title": "Certain Deductions to be Allowed Only on Actual Payment to Micro and Small Enterprises",
        "key_provisions": "Any sum payable by the assessee to a Micro or Small enterprise beyond the time limit specified in Section 15 of the MSMED Act, 2006 (15 days if no written agreement; max 45 days if written agreement exists) is disallowed in the year of incurring and allowed only in the year of actual payment.",
        "thresholds": {"no_agreement_days": 15, "with_agreement_max_days": 45},
        "common_mistakes": "This section does NOT apply to Medium enterprises or traders. Also, payment made before the due date of filing return under Section 139(1) does NOT protect this disallowance (unlike normal Sec 43B items).",
        "exam_priority": "HIGH",
        "scenario_question": "X Ltd. purchased raw materials from a Micro enterprise on 15-02-2027 under a written agreement providing 60 days credit. Payment was made on 15-05-2027. Can X Ltd. claim deduction in TY 2026-27?",
        "model_answer": "Under MSMED Act, agreement term cannot exceed 45 days. The 45-day window expired on 01-04-2027. Since payment was made on 15-05-2027, the expenditure is disallowed in TY 2026-27 and allowed only in TY 2027-28 upon actual payment.",
        "required_keywords": "MSMED Act Section 15, 15 days without agreement, 45 days maximum with agreement, disallowed in year of accrual, traders excluded"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "Profits and Gains of Business or Profession",
        "section_code": "Sec 50",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "2026-27",
        "legacy_1961_ref": "43CA / 50C",
        "title": "Stamp Duty Value Safe Harbor for Land and Building Transfers",
        "key_provisions": "Where the consideration received or accruing on transfer of land/building/both is less than the Stamp Duty Value (SDV), the SDV is taken as full value of consideration. Safe harbor: If SDV does not exceed 110% of declared consideration, the declared consideration itself is accepted.",
        "thresholds": {"safe_harbor_percent": 110},
        "common_mistakes": "Assuming the safe harbor is 105%. It was enhanced to 110% by Finance Act. Also, date of agreement SDV can be taken only if part consideration was received by prescribed electronic mode on or before agreement date.",
        "exam_priority": "HIGH",
        "scenario_question": "A builder sells an immovable inventory unit for Rs. 80 Lakhs. The Stamp Duty Value on registration date is Rs. 87 Lakhs. The purchaser paid Rs. 10 Lakhs by account payee cheque on agreement date when SDV was Rs. 82 Lakhs. What is full value of consideration?",
        "model_answer": "Since part consideration was paid via account payee cheque on/before agreement date, agreement date SDV (Rs. 82 Lakhs) applies. Safe harbor allows 110% of Rs. 80 Lakhs = Rs. 88 Lakhs. Since SDV (Rs. 82 Lakhs) <= Rs. 88 Lakhs, declared consideration of Rs. 80 Lakhs is accepted.",
        "required_keywords": "110% safe harbor, agreement date vs registration date, electronic mode on or before agreement"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "Deductions from Gross Total Income",
        "section_code": "Sec 125",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "2026-27",
        "legacy_1961_ref": "80D",
        "title": "Deduction in Respect of Health Insurance Premia & Preventive Health Check-Up",
        "key_provisions": "Deduction for medical insurance premium/CGHS/preventive health check-up. Individual & family: up to Rs. 25,000 (Rs. 50,000 if senior citizen). Parents: additional Rs. 25,000 (Rs. 50,000 if senior citizen). Preventive health check-up capped at Rs. 5,000 within overall limit (can be paid in cash).",
        "thresholds": {"individual_limit_inr": 25000, "senior_citizen_limit_inr": 50000, "preventive_checkup_cap_inr": 5000, "max_combined_senior_inr": 100000},
        "common_mistakes": "Health insurance premia paid in cash is 100% DISALLOWED. Only preventive health check-up up to Rs. 5,000 is allowed in cash.",
        "exam_priority": "HIGH",
        "scenario_question": "Mr. Rohit (age 42) pays Rs. 28,000 by cheque for his family health policy, Rs. 6,000 in cash for preventive health check-up, and Rs. 54,000 by cheque for his senior citizen father (age 68). Compute allowable deduction.",
        "model_answer": "Self & Family: Rs. 25,000 (capped at Rs. 25,000; cash check-up cannot breach Rs. 25k limit). Senior Father: Rs. 50,000 (capped at Rs. 50,000). Total deduction = Rs. 25,000 + Rs. 50,000 = Rs. 75,000.",
        "required_keywords": "Rs. 25,000 normal, Rs. 50,000 senior citizen, Rs. 5,000 preventive checkup in cash, non-cash payment for premium"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "TDS, TCS and Advance Tax",
        "section_code": "Sec 194C",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "2026-27",
        "legacy_1961_ref": "194C",
        "title": "TDS on Payments to Contractors and Sub-contractors",
        "key_provisions": "TDS deducted at 1% for Individual/HUF payee and 2% for other payees on work contracts. Applicable if a single contract payment exceeds Rs. 30,000 or aggregate payments during the tax year exceed Rs. 1,00,000.",
        "thresholds": {"single_contract_threshold_inr": 30000, "aggregate_annual_threshold_inr": 100000, "rate_individual_percent": 1, "rate_other_percent": 2},
        "common_mistakes": "No TDS applies on a transport contractor owning 10 or fewer goods carriages who furnishes a PAN and declaration.",
        "exam_priority": "HIGH",
        "scenario_question": "Z Ltd. makes three payments of Rs. 25,000, Rs. 28,000, and Rs. 55,000 to a partnership firm contractor during the year. When and how much TDS must be deducted?",
        "model_answer": "No TDS on 1st & 2nd payments as single sums are under Rs. 30,000 and total Rs. 53,000 <= Rs. 1,00,000. On 3rd payment, aggregate becomes Rs. 1,08,000 (exceeding Rs. 1,00,000). TDS must be deducted on the ENTIRE aggregate of Rs. 1,08,000 at 2% = Rs. 2,160.",
        "required_keywords": "Single Rs. 30,000, Aggregate Rs. 1,00,000, 1% individual / 2% others, entire aggregate deducted once breached"
    },

    # ==========================================
    # 2. INDIRECT TAX - CGST ACT, 2017 & RULES
    # ==========================================
    {
        "subject_name": "Taxation",
        "chapter_name": "Input Tax Credit",
        "section_code": "Sec 16",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "2026-27",
        "legacy_1961_ref": None,
        "title": "Eligibility and Conditions for Taking Input Tax Credit (ITC)",
        "key_provisions": "Four fundamental pillars: (1) Possession of tax invoice/debit note; (2) Receipt of goods or services; (3) Tax charged actually paid to Government by supplier; (4) Return filed under Section 39. Mandatory 180-day rule: Recipient must pay supplier invoice value + tax within 180 days from invoice date, else ITC must be reversed with interest.",
        "thresholds": {"payment_window_days": 180, "recredit_allowed": True},
        "common_mistakes": "Forgetting that once payment is made after 180 days, the recipient can reclaim the credit without any time limit.",
        "exam_priority": "HIGH",
        "scenario_question": "PQR Ltd. received raw material on 1st April along with tax invoice of Rs. 5 Lakhs + Rs. 90,000 GST. PQR Ltd. availed ITC in April GSTR-3B. By 30th September (182 days later), PQR Ltd. has not paid the supplier. What is the statutory consequence?",
        "model_answer": "Under Section 16(2), since payment was not made within 180 days, PQR Ltd. must reverse ITC of Rs. 90,000 along with interest under Section 50 in the return following the 180-day expiry. Upon making payment later, it can re-avail the credit.",
        "required_keywords": "Possession of invoice, receipt of goods, tax paid to govt, return filed, 180 days payment condition, reversal with interest"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "Input Tax Credit",
        "section_code": "Sec 17(5)",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "2026-27",
        "legacy_1961_ref": None,
        "title": "Blocked Credits under GST",
        "key_provisions": "ITC blocked on: (a) Motor vehicles with seating capacity <= 13 persons (unless used for further supply, transportation of passengers, or driving school); (b) Food, beverages, outdoor catering, beauty treatment, health services, club membership; (c) Works contract services for construction of immovable property (except plant and machinery or input service for further works contract); (d) Goods lost, stolen, destroyed, written off, or disposed of as gifts/free samples.",
        "thresholds": {"seating_capacity_cap": 13},
        "common_mistakes": "Assuming plant and machinery construction credit is blocked. ITC on works contract for Plant & Machinery is FULLY ALLOWED. Only land/building/civil structure construction is blocked.",
        "exam_priority": "HIGH",
        "scenario_question": "A pharma manufacturing company purchased: (i) 10-seater car for directors: Rs. 15L + GST Rs. 4.2L; (ii) Specialized fabrication service to erect factory plant & machinery: Rs. 8L + GST Rs. 1.44L; (iii) Free medical test kits distributed as CSR: GST Rs. 50,000. Calculate eligible ITC.",
        "model_answer": "(i) Car seating <= 13 is blocked under Sec 17(5)(a): Rs. 0. (ii) Works contract for Plant & Machinery is specifically excluded from blockage: Eligible Rs. 1,44,000. (iii) CSR/free distribution is blocked under Sec 17(5)(h): Rs. 0. Total eligible ITC = Rs. 1,44,000.",
        "required_keywords": "Seating capacity <= 13 blocked, Plant and Machinery eligible, Works contract for civil structure blocked, Goods given as gifts/free samples blocked"
    },
    {
        "subject_name": "Taxation",
        "chapter_name": "Charge and Composition",
        "section_code": "Sec 10",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "2026-27",
        "legacy_1961_ref": None,
        "title": "Composition Levy Scheme for Goods and Services",
        "key_provisions": "Eligible for registered persons with aggregate turnover in preceding FY up to Rs. 1.5 Crores (Rs. 75 Lakhs in 8 Special Category States). Rates: Manufacturers & Traders 1% (0.5% CGST + 0.5% SGST), Restaurant service 5%. Sec 10(2A) for mixed service providers: turnover up to Rs. 50 Lakhs at 6% (3% + 3%). Cannot collect tax from customer or claim ITC.",
        "thresholds": {"standard_turnover_limit_inr": 15000000, "special_category_turnover_inr": 7500000, "service_provider_limit_inr": 5000000, "service_rate_percent": 6},
        "common_mistakes": "Composition dealers cannot make any INTER-STATE outward supplies of goods. Making even a single rupee of inter-state outward supply immediately terminates eligibility.",
        "exam_priority": "HIGH",
        "scenario_question": "Mr. Dev operates a retail cloth store in Gujarat with preceding FY turnover of Rs. 1.10 Crores. In August, he sells goods worth Rs. 12,000 to a customer in Mumbai. Can he continue under composition scheme?",
        "model_answer": "No. Under Section 10(2), a person opting for composition scheme cannot engage in inter-state outward supplies. Making an inter-state sale of Rs. 12,000 immediately invalidates his composition eligibility from that date.",
        "required_keywords": "Rs. 1.5 Crore threshold, no inter-state outward supply, cannot collect tax, cannot claim ITC, 1% rate"
    },

    # ==========================================
    # 3. CORPORATE & OTHER LAWS - COMPANIES ACT, 2013
    # ==========================================
    {
        "subject_name": "Corporate and Other Laws",
        "chapter_name": "Management and Administration",
        "section_code": "Sec 135",
        "applicable_act": "Companies Act, 2013",
        "tax_year": None,
        "legacy_1961_ref": None,
        "title": "Corporate Social Responsibility (CSR) Mandatory Criteria and Spending",
        "key_provisions": "Applicable to every company having: (1) Net worth >= Rs. 500 Crores, OR (2) Turnover >= Rs. 1,000 Crores, OR (3) Net Profit >= Rs. 5 Crores during the immediately preceding financial year. Mandatory spend: At least 2% of average net profits made during 3 immediately preceding financial years.",
        "thresholds": {"net_worth_threshold_inr": 5000000000, "turnover_threshold_inr": 10000000000, "net_profit_threshold_inr": 50000000, "spend_rate_percent": 2},
        "common_mistakes": "If CSR obligation is <= Rs. 50 Lakhs, the requirement to constitute a CSR Committee is waived; the Board of Directors can discharge the functions directly.",
        "exam_priority": "HIGH",
        "scenario_question": "Omega Ltd. has Net Worth of Rs. 200 Cr, Turnover of Rs. 850 Cr, and Net Profit of Rs. 5.50 Cr for FY 2025-26. Is it required to constitute a CSR Committee and spend on CSR for FY 2026-27?",
        "model_answer": "Yes. Even though Net Worth (< 500 Cr) and Turnover (< 1,000 Cr) are below thresholds, its Net Profit (Rs. 5.5 Cr) exceeds Rs. 5 Crores. Hence, Section 135 is triggered. It must spend at least 2% of avg net profit of preceding 3 FYs.",
        "required_keywords": "Net worth >= 500 Cr, Turnover >= 1000 Cr, Net profit >= 5 Cr, 2% average net profit of 3 preceding years, Rs. 50 Lakh committee waiver"
    },
    {
        "subject_name": "Corporate and Other Laws",
        "chapter_name": "Share Capital and Debentures",
        "section_code": "Sec 42",
        "applicable_act": "Companies Act, 2013",
        "tax_year": None,
        "legacy_1961_ref": None,
        "title": "Offer or Invitation for Subscription of Securities on Private Placement",
        "key_provisions": "Offer made to a select group of persons not exceeding 200 in a financial year (excluding QIBs and employees under ESOP). Monies must be paid through banking channels from the subscriber's bank account (no cash). Allotment must be completed within 60 days of receipt of application money; else refund within 15 days, failing which 12% p.a. interest applies.",
        "thresholds": {"max_persons_per_fy": 200, "allotment_window_days": 60, "refund_window_days": 15, "delayed_refund_interest_percent": 12},
        "common_mistakes": "Company cannot utilize application money until securities are allotted and the return of allotment (PAS-3) is filed with ROC.",
        "exam_priority": "HIGH",
        "scenario_question": "Apex Ltd. received private placement application money on 1st March. It fails to allot shares by 30th April (60 days). It refunds the money on 25th May. Is it liable to pay interest?",
        "model_answer": "Yes. 60 days expired on 30th April. The company had 15 days (till 15th May) to refund without interest. Since it refunded on 25th May (10 days late), it is liable to pay interest @ 12% p.a. from the expiry of the 60th day (1st May) until payment.",
        "required_keywords": "Max 200 persons, 60 days allotment limit, 15 days refund window, 12% p.a. interest from 60th day expiry, separate bank account"
    },
    {
        "subject_name": "Corporate and Other Laws",
        "chapter_name": "Declaration and Payment of Dividend",
        "section_code": "Sec 123",
        "applicable_act": "Companies Act, 2013",
        "tax_year": None,
        "legacy_1961_ref": None,
        "title": "Declaration of Dividend and Withdrawal from Reserves",
        "key_provisions": "Dividend can only be declared out of current year profits after depreciation, or past accumulated profits. If declared out of free reserves due to inadequate profits: (1) Rate cannot exceed average rate of 3 preceding years; (2) Total withdrawal cannot exceed 10% of paid-up capital + free reserves; (3) Balance of reserves after withdrawal must not fall below 15% of paid-up share capital.",
        "thresholds": {"max_withdrawal_percent": 10, "min_residual_reserve_percent": 15, "transfer_to_separate_bank_days": 5},
        "common_mistakes": "Dividend amount must be deposited in a scheduled bank in a separate account within 5 days from declaration date.",
        "exam_priority": "HIGH",
        "scenario_question": "Due to a loss in FY 2026-27, Board of Delta Ltd. proposes dividend out of accumulated reserves. Paid-up capital is Rs. 10 Cr, Free Reserves Rs. 8 Cr. Average dividend rate of past 3 years is 12%. Max dividend withdrawable?",
        "model_answer": "10% of (Paid up capital Rs. 10 Cr + Free Reserves Rs. 8 Cr) = Rs. 1.80 Crores. Also, residual reserve after withdrawal (Rs. 8 Cr - Rs. 1.8 Cr = Rs. 6.2 Cr) must be >= 15% of Rs. 10 Cr = Rs. 1.5 Cr (satisfied). Max allowable withdrawal is Rs. 1.80 Crores.",
        "required_keywords": "10% of paid-up capital + free reserves, residual reserves >= 15% of capital, average of past 3 years rate, separate bank account within 5 days"
    },

    # ==========================================
    # 4. ADVANCED ACCOUNTING - KEY ACCOUNTING STANDARDS
    # ==========================================
    {
        "subject_name": "Advanced Accounting",
        "chapter_name": "Accounting Standards",
        "section_code": "AS 10",
        "applicable_act": "Accounting Standards",
        "tax_year": None,
        "legacy_1961_ref": None,
        "title": "Property, Plant and Equipment (PPE)",
        "key_provisions": "PPE recognized when future economic benefits are probable and cost measured reliably. Component approach: each part of an item of PPE with cost significant in relation to total cost must be depreciated separately. Subsequent major inspections capitalized if criteria met, derecognizing remaining carrying amount of previous inspection.",
        "thresholds": {"component_accounting": True, "revaluation_frequency_years": 3},
        "common_mistakes": "Initial delivery, site preparation, and dismantling/site restoration costs are capitalized into PPE cost. Administrative and general overheads are strictly expensed.",
        "exam_priority": "HIGH",
        "scenario_question": "A company purchases plant for Rs. 50 Lakhs. Incurs Rs. 2 Lakhs freight, Rs. 1 Lakh site prep, Rs. 50,000 inaugural party expenses, and estimated dismantling obligation present value of Rs. 4 Lakhs. Calculate initial capitalized cost of PPE.",
        "model_answer": "Capitalized: Purchase price (50L) + Freight (2L) + Site preparation (1L) + Decommissioning/dismantling obligation (4L) = Rs. 57 Lakhs. Inaugural party expense (Rs. 50,000) is general selling/admin cost and must be expensed to P&L.",
        "required_keywords": "Component accounting, dismantling obligation capitalized, site prep capitalized, inaugural/admin expensed, revaluation surplus"
    },
    {
        "subject_name": "Advanced Accounting",
        "chapter_name": "Accounting Standards",
        "section_code": "AS 16",
        "applicable_act": "Accounting Standards",
        "tax_year": None,
        "legacy_1961_ref": None,
        "title": "Borrowing Costs",
        "key_provisions": "Borrowing costs directly attributable to acquisition, construction, or production of a qualifying asset (takes substantial period of time, ordinarily > 12 months, to get ready for intended use) must be capitalized. Income earned on temporary investment of specific borrowings is deducted from borrowing costs. Capitalization suspended during extended periods of active development interruption.",
        "thresholds": {"qualifying_period_months": 12},
        "common_mistakes": "Capitalization must cease when substantially all activities necessary to prepare the qualifying asset for intended use are complete.",
        "exam_priority": "HIGH",
        "scenario_question": "Beta Ltd. borrowed Rs. 1 Crore @ 10% specifically to construct a factory building (qualifying asset). Total interest incurred Rs. 10 Lakhs. During construction, Rs. 1.20 Lakhs interest was earned by temporarily placing unutilized funds in short-term deposits. What borrowing cost is capitalized?",
        "model_answer": "Under AS 16, borrowing costs capitalized on specific borrowings = Actual interest incurred (Rs. 10 Lakhs) minus interest income from temporary deployment of unutilized funds (Rs. 1.20 Lakhs) = Rs. 8.80 Lakhs.",
        "required_keywords": "Qualifying asset (>12 months), specific borrowing netting, temporary income deducted, suspension during interruption, cessation on completion"
    },
    {
        "subject_name": "Advanced Accounting",
        "chapter_name": "Accounting Standards",
        "section_code": "AS 29",
        "applicable_act": "Accounting Standards",
        "tax_year": None,
        "legacy_1961_ref": None,
        "title": "Provisions, Contingent Liabilities and Contingent Assets",
        "key_provisions": "A provision is recognized when: (a) Present obligation from past event; (b) Probable outflow of resources (>50% probability); (c) Reliable estimate can be made. Contingent liability: Possible obligation OR present obligation where outflow is not probable or cannot be measured reliably (disclosed in Notes). Contingent assets never recognized.",
        "thresholds": {"probable_outflow_threshold_percent": 50},
        "common_mistakes": "Provisions are NOT discounted to present value under AS 29 (unlike Ind AS 37).",
        "exam_priority": "HIGH",
        "scenario_question": "A customer sues a manufacturing company for Rs. 20 Lakhs for breach of warranty. Legal counsel advises that there is a 65% probability the company will be found liable for an estimated Rs. 12 Lakhs. How should this be treated in financial statements?",
        "model_answer": "Since probability (>50%) indicates a probable outflow from a present obligation and a reliable estimate (Rs. 12 Lakhs) exists, a PROVISION of Rs. 12 Lakhs must be recognized in P&L and Balance Sheet under AS 29. The remaining Rs. 8 Lakhs is disclosed as a Contingent Liability.",
        "required_keywords": "Present obligation, probable outflow (>50%), reliable estimate, provision recognized, contingent liability disclosed in notes, no discounting"
    }
]

def seed_vault():
    conn = get_db()
    c = conn.cursor()

    print("🌱 Commencing Ingestion of High-Yield CA Inter G1 Curriculum into SQLite Vault...")
    seeded_count = 0

    # Act to Subject ID mapping
    act_to_subject = {
        "Income-tax Act, 2025": 3,
        "CGST Act, 2017": 4,
        "Companies Act, 2013": 2,
        "Accounting Standards": 1
    }

    for item in HIGH_YIELD_DATA:
        # 1. Fetch Subject ID
        subject_id = act_to_subject.get(item["applicable_act"], 3)

        # 2. Fetch or Create Chapter ID
        c.execute("SELECT id FROM chapters WHERE subject_id = ? AND title = ?", (subject_id, item["chapter_name"]))
        chap_row = c.fetchone()
        if not chap_row:
            c.execute("SELECT coalesce(max(chapter_number), 0) + 1 FROM chapters WHERE subject_id = ?", (subject_id,))
            next_chap_num = c.fetchone()[0]
            c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (subject_id, next_chap_num, item["chapter_name"]))
            chapter_id = c.lastrowid
        else:
            chapter_id = chap_row[0]

        # 3. Upsert Section
        c.execute("""
            INSERT INTO sections (
                chapter_id, section_code, title, applicable_act, tax_year,
                legacy_1961_ref, key_provisions, thresholds_json, common_mistakes, exam_priority
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ON CONFLICT(applicable_act, section_code) DO UPDATE SET
                title = excluded.title,
                key_provisions = excluded.key_provisions,
                thresholds_json = excluded.thresholds_json,
                common_mistakes = excluded.common_mistakes,
                exam_priority = excluded.exam_priority,
                legacy_1961_ref = excluded.legacy_1961_ref
        """, (
            chapter_id,
            item["section_code"],
            item["title"],
            item["applicable_act"],
            item["tax_year"],
            item["legacy_1961_ref"],
            item["key_provisions"],
            json.dumps(item["thresholds"]),
            item["common_mistakes"],
            item["exam_priority"]
        ))
        
        # Get section ID
        c.execute("SELECT id FROM sections WHERE applicable_act = ? AND section_code = ?", (item["applicable_act"], item["section_code"]))
        sec_id = c.fetchone()[0]

        # 4. Upsert Active Recall Card
        c.execute("SELECT id FROM active_recall_cards WHERE section_id = ?", (sec_id,))
        existing_card = c.fetchone()
        if not existing_card:
            c.execute("""
                INSERT INTO active_recall_cards (
                    section_id, scenario_question, model_answer, required_keywords, current_bucket, next_review_date
                ) VALUES (?, ?, ?, ?, 1, ?)
            """, (
                sec_id,
                item["scenario_question"],
                item["model_answer"],
                item["required_keywords"],
                date.today().isoformat()
            ))
        else:
            c.execute("""
                UPDATE active_recall_cards
                SET scenario_question = ?, model_answer = ?, required_keywords = ?
                WHERE id = ?
            """, (item["scenario_question"], item["model_answer"], item["required_keywords"], existing_card[0]))

        seeded_count += 1
        print(f"  ✓ Indexed: [{item['applicable_act']}] {item['section_code']} — {item['title'][:40]}...")

    conn.commit()
    conn.close()
    print(f"\n🎉 Successfully seeded {seeded_count} High-Yield statutory sections and active recall cards into artharecall.db!")

if __name__ == "__main__":
    seed_vault()
