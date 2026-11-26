import sqlite3
import json

def update_may2027_corrigenda_and_updates():
    conn = sqlite3.connect("artharecall.db")
    c = conn.cursor()

    # 1. Update/Insert in PAPER_3A (Income Tax - May 2027 updates)
    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_3A'")
    p3a_id = c.fetchone()[0]

    # Find or create Chapter 3 (Salaries)
    c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = 3", (p3a_id,))
    row = c.fetchone()
    if not row:
        c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, 3, 'Chapter 3: Salaries (Income-tax Act, 2025)')", (p3a_id,))
        ch3_salaries_id = c.lastrowid
    else:
        ch3_salaries_id = row[0]

    # Find or create Chapter 6 (Deductions)
    c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = 6", (p3a_id,))
    row = c.fetchone()
    if not row:
        c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, 6, 'Chapter 6: Deductions from Gross Total Income (Income-tax Act, 2025)')", (p3a_id,))
        ch6_deductions_id = row[0]
    else:
        ch6_deductions_id = row[0]

    # Find or create Chapter 8 (TDS, TCS & Return Filing)
    c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = 8", (p3a_id,))
    row = c.fetchone()
    if not row:
        c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, 8, 'Chapter 8: TDS, TCS and Filing of Return of Income')", (p3a_id,))
        ch8_tds_id = row[0]
    else:
        ch8_tds_id = row[0]

    items_dt = [
        {
            "chapter_id": ch3_salaries_id,
            "section_code": "Sec 17(2)(iii) & Rule 3C",
            "legacy_ref": "17(2)(iii)",
            "applicable_act": "Income-tax Act, 2025",
            "tax_year": "2026-27",
            "title": "Specified Class of Employees — Revised Salary Threshold under Rule 3C",
            "item_type": "RULE",
            "bare_act_text": """Section 17(2)(iii): The value of any benefit or amenity granted or provided free of cost or at concessional rate in any of the following cases:
(a) by a company to an employee who is a director thereof;
(b) by a company to an employee being a person who has a substantial interest in the company;
(c) by any employer (including a company) to an employee to whom the provisions of paragraphs (a) and (b) do not apply and whose income chargeable under the head 'Salaries' (exclusive of the value of all benefits or amenities not provided for by way of monetary payment), exceeds such amount as may be prescribed.

Rule 3C (Notification No. 133/2025 dated 18.08.2025):
For the purposes of clause (c) of sub-clause (iii) of clause (2) of section 17, the prescribed salary limit shall be rupees 4,00,000.""",
            "key_provisions": "Specified non-monetary perquisites (motor car, gas/electricity/water, domestic servants, education facilities) are taxable ONLY in the hands of a 'Specified Employee'. A specified employee is: (1) Director employee, (2) Employee holding substantial interest (>=20% voting power), or (3) Any employee whose monetary salary income under 'Salaries' exceeds Rs. 4,00,000 (raised from legacy limit of Rs. 50,000 via Notification 133/2025). Non-monetary perquisites are NOT taxable in hands of non-specified employees!",
            "thresholds": json.dumps({"specified_employee_salary_limit_inr": 400000, "legacy_threshold_inr": 50000, "voting_power_substantial_interest_pct": 20}),
            "mnemonic": "SPEC-400: Salary > 4 Lakhs monetary, Director, or 20% Substantial voting power!",
            "common_mistakes": "ICAI Trap: Do NOT apply the old Rs. 50,000 limit! The new limit under Rule 3C for May 2027 is Rs. 4,00,000. In computing this Rs. 4,00,000, exclude all non-monetary benefits and deductions under section 16(ia) standard deduction.",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "Notification No. 133/2025 dated 18.08.2025 inserted Rule 3C prescribing salary limit of Rs. 4,00,000 for Section 17(2)(iii) (superseding legacy Rs. 50,000).",
            "sort_order": 1
        },
        {
            "chapter_id": ch3_salaries_id,
            "section_code": "Sec 17(2) Proviso (iv) & Rule 3D",
            "legacy_ref": "17(2) Proviso",
            "applicable_act": "Income-tax Act, 2025",
            "tax_year": "2026-27",
            "title": "Medical Treatment Abroad — Travel Expenditure Exemption Ceiling under Rule 3D",
            "item_type": "RULE",
            "bare_act_text": """Proviso to Section 17(2), Clause (iv):
Any expenditure incurred by the employer on:
(i) medical treatment of the employee or any member of the family outside India;
(ii) travel and stay abroad of the employee or family member for medical treatment; and
(iii) travel and stay abroad of one attendant who accompanies the patient:
Provided that expenditure on medical treatment and stay abroad shall be exempt only to the extent permitted by the Reserve Bank of India:
Provided further that expenditure in respect of travel of patient and attendant shall be exempt if the employee's gross total income, as computed before including the said expenditure, does not exceed the prescribed amount.

Rule 3D (Notification No. 133/2025 dated 18.08.2025):
For the purposes of clause (iv) of the proviso to clause (2) of section 17, the prescribed gross total income limit shall be rupees 8,00,000.""",
            "key_provisions": "1. Medical treatment and stay abroad for patient and one attendant: Exempt up to the ceiling permitted by Reserve Bank of India (RBI).\n2. Travel expenditure abroad for patient and one attendant: 100% EXEMPT ONLY IF employee's Gross Total Income (GTI) before adding travel expenditure does NOT exceed Rs. 8,00,000. If GTI exceeds Rs. 8,00,000, the ENTIRE travel expenditure becomes a taxable perquisite!",
            "thresholds": json.dumps({"max_gti_for_exempt_travel_inr": 800000, "treatment_stay_abroad_limit": "Permitted by RBI", "attendants_allowed": 1}),
            "mnemonic": "MED-800: Travel abroad exempt ONLY IF GTI <= 8 Lakhs! Treatment & stay exempt up to RBI permit!",
            "common_mistakes": "ICAI Trap: If GTI before travel expenditure is Rs. 8,00,001, the entire travel expenditure is taxable, NOT just the excess over 8 Lakhs! However, medical treatment and stay abroad remain exempt up to RBI limits regardless of GTI.",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "Notification No. 133/2025 dated 18.08.2025 inserted Rule 3D prescribing Gross Total Income limit of Rs. 8,00,000 for exempt travel expenditure abroad.",
            "sort_order": 2
        },
        {
            "chapter_id": ch3_salaries_id,
            "section_code": "Rule 3(7)(i) Corrigendum",
            "legacy_ref": "Rule 3(7)(i)",
            "applicable_act": "Income-tax Act, 2025",
            "tax_year": "2026-27",
            "title": "Valuation of Perquisite on Interest-Free or Concessional Loans (ICAI Corrigendum)",
            "item_type": "RULE",
            "bare_act_text": """Rule 3(7)(i) Perquisite Valuation:
The value of the perquisite relating to interest-free or concessional loan provided by the employer shall be determined as the interest calculated at the rate charged by State Bank of India as on the 1st day of the relevant previous year in respect of loans for the same purpose on the maximum outstanding monthly balance as reduced by the interest, if any, actually paid by the employee:
Provided that nothing contained herein shall apply to loans for treatment of specified diseases or loans where aggregate amount does not exceed Rs. 20,000.""",
            "key_provisions": "Interest perquisite = (SBI Interest Rate as on 1st day of Tax Year) × (Maximum Outstanding Monthly Balance on the last day of each month) - (Interest actually recovered by employer). Exemption: (1) Loans for specified diseases (Rule 3A) unless reimbursed by insurance, or (2) Petty loans where aggregate amount does not exceed Rs. 20,000.",
            "thresholds": json.dumps({"petty_loan_exemption_inr": 20000, "interest_benchmark": "SBI Lending Rate as on 1st April of Tax Year", "calculation_basis": "Maximum outstanding monthly balance on last day of each month"}),
            "mnemonic": "LOAN-20: Petty loans <= 20,000 exempt! Perquisite = SBI rate on 1st April on month-end balance minus recovery!",
            "common_mistakes": "ICAI Corrigendum (June 2026 Ed Q8 p3.142-3.144): Apply interest rate charged by SBI as on 1st day of the previous year on maximum outstanding monthly balance. If total loan exceeds Rs. 20,000 (even by Re 1), entire interest is taxable!",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "ICAI June 2026 Edition Corrigendum: Updated solution to Q8 p3.142-3.144 for concessional loan interest valuation.",
            "sort_order": 3
        },
        {
            "chapter_id": ch6_deductions_id,
            "section_code": "Sec 80CCD(3A) & Sec 10(12AA)/(12AB)",
            "legacy_ref": "80CCD(3A)",
            "applicable_act": "Income-tax Act, 2025",
            "tax_year": "2026-27",
            "title": "Unified Pension Scheme (UPS) Tax Alignment & Exemptions",
            "item_type": "SECTION",
            "bare_act_text": """Section 80CCD(3A) [Inserted by Taxation Law (Amendment) Act, 2025]:
The amount standing to the credit of the assessee, being a subscriber to the Unified Pension Scheme (UPS), in his account and accretions received by him or his nominee on account of superannuation or voluntary retirement shall be deemed to be income in the year of receipt:
Provided that under Section 80CCD(6), assessee is deemed NOT to have received any amount if transferred to the pool corpus from individual corpus.

Section 10(12AA): Any payment from the NPS Trust to an assessee, being a subscriber to UPS, at the time of superannuation or voluntary retirement, to the extent it does not exceed 60% of the individual's corpus, shall be EXEMPT from income-tax.

Section 10(12AB): Any sum received as a lump sum amount (10% of monthly Basic + DA for every completed 6 months of service) by a subscriber to UPS on superannuation shall be EXEMPT from tax.""",
            "key_provisions": "1. Introduced for Central Government employees as an option under NPS for assured pension payout.\n2. Sec 80CCD(3A): Balance received on superannuation deemed income, BUT transfer from individual corpus to pool corpus is NOT treated as receipt [Sec 80CCD(6)].\n3. Sec 10(12AA): Up to 60% of individual corpus paid from NPS Trust on superannuation/VR is 100% EXEMPT.\n4. Sec 10(12AB): Superannuation lump sum (10% of monthly Basic Pay + DA per 6-month service) is 100% EXEMPT.",
            "thresholds": json.dumps({"exempt_corpus_pct": 60, "superannuation_lump_sum_rate": "10% of monthly Basic+DA per 6 months service", "transfer_to_pool_corpus": "Exempt from deemed receipt"}),
            "mnemonic": "UPS-60: Unified Pension Scheme 60% corpus exempt under 10(12AA), Lump sum superannuation exempt under 10(12AB)!",
            "common_mistakes": "ICAI Trap: Candidates often confuse NPS and UPS. Under UPS, the transfer of funds from individual corpus to the pooled corpus for guaranteed monthly payout is specifically NOT taxable under Section 80CCD(6).",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "Taxation Law (Amendment) Act, 2025 inserted Sec 80CCD(3A), Sec 80CCD(6), Sec 10(12AA), and Sec 10(12AB) to align UPS tax treatment with NPS.",
            "sort_order": 1
        },
        {
            "chapter_id": ch8_tds_id,
            "section_code": "Circular 9/2025 (TDS/TCS)",
            "legacy_ref": "206AA / 206CC",
            "applicable_act": "Income-tax Act, 2025",
            "tax_year": "2026-27",
            "title": "Relief to Deductors from Higher TDS/TCS for Inoperative PAN linked with Aadhaar",
            "item_type": "CIRCULAR",
            "bare_act_text": """CBDT Circular No. 9/2025 dated 21.07.2025:
Relief to deductors/collectors from applicability of higher rates of TDS under Section 206AA and TCS under Section 206CC where PAN was inoperative due to non-linkage with Aadhaar:
(a) Where payment made from 01.04.2024 to 31.07.2025 and PAN is made operative on or before 30.09.2025.
(b) Where payment made on or after 01.08.2025 and PAN is made operative within 2 months from the end of the month in which amount was paid or credited.""",
            "key_provisions": "If a deductee's PAN is inoperative (not linked with Aadhaar), Section 206AA mandates higher TDS (20% or 5%). Circular 9/2025 protects deductors from default/notice if deductee links Aadhaar and makes PAN operative within 2 months from the end of the month in which transaction occurred.",
            "thresholds": json.dumps({"higher_tds_rate_pct": 20, "grace_period_months": 2, "relief_condition": "PAN made operative within 2 months from end of month of payment"}),
            "mnemonic": "PAN-2M: Deductor protected from higher 20% TDS if PAN linked within 2 months from month end!",
            "common_mistakes": "ICAI Trap: Higher TDS rate does NOT apply retrospectively to penalize the deductor if the deductee links PAN within 2 months from the end of the month of payment/credit.",
            "exam_priority": "MEDIUM",
            "is_amended": 1,
            "amendment_note": "CBDT Circular No. 9/2025 dated 21.07.2025 provided a 2-month window for inoperative PAN linkage relief.",
            "sort_order": 1
        }
    ]

    for item in items_dt:
        c.execute("SELECT id FROM sections WHERE section_code = ?", (item["section_code"],))
        existing = c.fetchone()
        if existing:
            c.execute("""
            UPDATE sections SET
                chapter_id = ?, legacy_1961_ref = ?, applicable_act = ?, tax_year = ?, title = ?,
                item_type = ?, bare_act_text = ?, key_provisions = ?, thresholds_json = ?, mnemonic = ?,
                common_mistakes = ?, exam_priority = ?, is_amended = ?, amendment_note = ?, sort_order = ?
            WHERE id = ?
            """, (
                item["chapter_id"], item["legacy_ref"], item["applicable_act"], item["tax_year"],
                item["title"], item["item_type"], item["bare_act_text"], item["key_provisions"], item["thresholds"],
                item["mnemonic"], item["common_mistakes"], item["exam_priority"], item["is_amended"], item["amendment_note"],
                item["sort_order"], existing[0]
            ))
        else:
            c.execute("""
            INSERT INTO sections (chapter_id, section_code, legacy_1961_ref, applicable_act, tax_year, title, item_type,
                                  bare_act_text, key_provisions, thresholds_json, mnemonic, common_mistakes, exam_priority,
                                  is_amended, amendment_note, sort_order)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """, (
                item["chapter_id"], item["section_code"], item["legacy_ref"], item["applicable_act"], item["tax_year"],
                item["title"], item["item_type"], item["bare_act_text"], item["key_provisions"], item["thresholds"],
                item["mnemonic"], item["common_mistakes"], item["exam_priority"], item["is_amended"], item["amendment_note"],
                item["sort_order"]
            ))

    # 2. Update/Insert in PAPER_3B (GST - May 2027 statutory updates and corrigenda)
    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_3B'")
    p3b_id = c.fetchone()[0]

    # Create canonical GST chapters for May 2027
    gst_chapters = [
        (3, "Chapter 3: Charge of GST & E-Commerce Operator (Sec 9)"),
        (5, "Chapter 5: Exemptions from GST"),
        (7, "Chapter 7: Value of Supply & Secondary Discounts (Sec 15)"),
        (8, "Chapter 8: Input Tax Credit & Restrictions (Sec 16, 17, Rule 86B)"),
        (9, "Chapter 9: Registration & Automated Low-Risk Process (Sec 22-24, Rule 9A)"),
        (15, "Chapter 15: Returns & Annual Exemption (Sec 37-44)")
    ]
    gst_ch_map = {}
    for num, title in gst_chapters:
        c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?", (p3b_id, num))
        row = c.fetchone()
        if not row:
            c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (p3b_id, num, title))
            gst_ch_map[num] = c.lastrowid
        else:
            c.execute("UPDATE chapters SET title = ? WHERE id = ?", (title, row[0]))
            gst_ch_map[num] = row[0]

    items_gst = [
        {
            "chapter_id": gst_ch_map[3],
            "section_code": "Sec 9(5) CGST",
            "applicable_act": "CGST Act, 2017",
            "tax_year": "2026-27",
            "title": "Electronic Commerce Operator (ECO) Reverse Charge Supplies & Specified Premises",
            "item_type": "SECTION",
            "bare_act_text": """Section 9(5) CGST Act, 2017:
The Government may, on recommendations of the Council, notify categories of services the tax on intra-State supplies of which shall be paid by the electronic commerce operator (ECO) if such services are supplied through it, and all the provisions of this Act shall apply to such electronic commerce operator as if he is the supplier liable for paying the tax in relation to the supply of such services.

Notified Services under Notification No. 17/2017 CT(R) as amended for May 2027:
1. Passenger transportation by radio-taxi, motorcab, maxicab, motorcycle, or any other motor vehicle (except omnibus where supplier is a company).
2. Accommodation in hotels, inns, guest houses, clubs, campsites (except where supplier is liable for registration under Sec 22(1)).
   * Corrigendum (July 2026 Edition): 'Specified Premises' means a place from where hotel accommodation services are being supplied or are to be supplied.
3. Housekeeping services like plumbing, carpentering (except where supplier is registered under Sec 22(1)).
4. Restaurant services (other than services supplied by restaurant at 'specified premises' having declared room tariff exceeding Rs. 7,500/night).""",
            "key_provisions": "Under Sec 9(5), ECO is deemed supplier liable to pay GST on 4 notified services: (1) Passenger transport via motor vehicle, (2) Hotel accommodation (if supplier unregistered), (3) Housekeeping (if supplier unregistered), (4) Restaurant services (except 5-star hotels with room tariff > Rs. 7,500). Even if ECO has no physical presence in taxable territory, any person representing the ECO or an appointed agent in India must discharge the GST liability.",
            "thresholds": json.dumps({"hotel_tariff_specified_premises_inr": 7500, "notified_service_categories": 4, "mandatory_registration": "ECO must register under Sec 24(iv) regardless of threshold"}),
            "mnemonic": "PARH-9(5): Passenger, Accommodation, Restaurant, Housekeeping! ECO pays GST as deemed supplier!",
            "common_mistakes": "ICAI Trap: For passenger transport by motor vehicle (e.g. Uber/Ola), ECO pays GST REGARDLESS of whether the driver is registered or unregistered. But for hotel and housekeeping, ECO pays ONLY IF the actual provider is unregistered!",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "Corrigendum July 2026 Edition (p 3.43) added Explanations 1 & 2 to 'Specified Premises' for hotel accommodation; Statutory update clarifies omnibus and restaurant service scope.",
            "sort_order": 1
        },
        {
            "chapter_id": gst_ch_map[7],
            "section_code": "Sec 15 & Circular 251/08/2025",
            "applicable_act": "CGST Act, 2017",
            "tax_year": "2026-27",
            "title": "Treatment of Secondary / Post-Sale Discounts & Commercial Credit Notes on ITC",
            "item_type": "CIRCULAR",
            "bare_act_text": """Section 15(3)(b) CGST Act, 2017:
The value of supply shall not include any discount which is given after the supply has been effected, if:
(i) such discount is established in terms of an agreement entered into at or before the time of such supply and specifically linked to relevant invoices; and
(ii) input tax credit as is attributable to the discount on the basis of document issued by the supplier has been reversed by the recipient of the supply.

Circular No. 251/08/2025-GST dated 12.09.2025:
Clarification on Secondary / Post-sale discounts via Financial / Commercial Credit Notes:
1. Issue: Does recipient have to reverse ITC under Section 16(1) when receiving financial credit notes?
2. Clarification: Section 16(1) provides ITC of tax charged to the recipient. Issue of financial/commercial credit note without GST does NOT reduce the original tax charged by the supplier. Therefore, recipient is NOT required to reverse any input tax credit in respect of commercial credit notes, as full tax charged was originally paid to government.""",
            "key_provisions": "1. Post-sale discounts reduce supplier's GST liability ONLY IF agreed before/at time of supply AND recipient reverses proportionate ITC under Sec 15(3)(b).\n2. If post-sale discount was NOT pre-agreed, supplier issues a Financial/Commercial Credit Note (without GST adjustment).\n3. Circular 251 clarifies: When a commercial credit note is issued, the buyer DOES NOT have to reverse any ITC! The full original ITC remains available to the buyer because the seller already remitted the full original tax to the government.",
            "thresholds": json.dumps({"sec_15_3_b_pre_agreement_required": True, "commercial_cn_itc_reversal": "NO REVERSAL REQUIRED by buyer", "gst_credit_note_timeline": "30th November following end of FY or annual return date"}),
            "mnemonic": "COMM-NOTE: Commercial credit note has NO GST reduction for seller, hence NO ITC reversal for buyer!",
            "common_mistakes": "ICAI Trap: Examiners love testing whether a buyer paying net of commercial credit note has violated the second proviso to Section 16(2) (180-day payment rule). Circular 251 settles this: Payment net of commercial discount satisfies Section 16(2) and NO ITC reversal is needed!",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "Circular No. 251/08/2025-GST dated 12.09.2025 settled the pan-India dispute on secondary discounts and commercial credit notes.",
            "sort_order": 1
        },
        {
            "chapter_id": gst_ch_map[8],
            "section_code": "Rule 86B CGST",
            "applicable_act": "CGST Act, 2017",
            "tax_year": "2026-27",
            "title": "Restrictions on Electronic Credit Ledger Utilization (99% ITC Cap) & Exceptions",
            "item_type": "RULE",
            "bare_act_text": """Rule 86B CGST Rules, 2017:
Notwithstanding anything contained in these rules, the registered person shall not use the amount available in electronic credit ledger to discharge his liability towards output tax in excess of ninety-nine per cent of such tax liability, in cases where the value of taxable supply other than exempt supply and zero-rated supply, in a month exceeds fifty lakh rupees:
Provided that the said restriction shall not apply where:
(a) the said person or proprietor or any two partners or whole-time director has paid more than one lakh rupees as income-tax under Income-tax Act in each of the last two financial years;
(b) registered person has received refund > Rs. 1 Lakh on account of unutilised ITC under Sec 54(3);
(c) registered person has paid cumulative output tax through electronic cash ledger in excess of 1% of total output tax up to said month in current FY;
(d) Government departments, PSUs, local authorities or statutory bodies.""",
            "key_provisions": "Rule 86B mandates that high-turnover taxpayers (taxable supplies exceeding Rs. 50 Lakhs in a month) must pay at least 1% of their output tax liability in CASH through electronic cash ledger (maximum 99% can be settled via ITC). 4 Key Exceptions where 1% cash rule is waived: (1) Paid Income-tax > Rs. 1 Lakh in each of last 2 FYs, (2) Received export/inverted duty refund > Rs. 1 Lakh, (3) Cumulative cash tax paid > 1% in current year, (4) Government / PSU.",
            "thresholds": json.dumps({"monthly_taxable_turnover_trigger_inr": 5000000, "max_itc_usage_pct": 99, "mandatory_cash_payment_pct": 1, "income_tax_paid_exception_inr": 100000}),
            "mnemonic": "CASH-1%: Taxable sales > 50 Lakhs/month -> Must pay 1% cash unless Income Tax > 1 Lakh paid!",
            "common_mistakes": "ICAI Trap: Rule 86B does NOT apply if monthly taxable turnover is Rs. 50 Lakhs or less. Furthermore, exempt supplies and zero-rated supplies are EXCLUDED when calculating the Rs. 50 Lakh threshold.",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "Statutory update for May 2027 incorporates recent amendments to Rule 86B exceptions and compliance parameters.",
            "sort_order": 1
        },
        {
            "chapter_id": gst_ch_map[9],
            "section_code": "Rule 9A CGST",
            "applicable_act": "CGST Act, 2017",
            "tax_year": "2026-27",
            "title": "Automatic Electronically Granted GST Registration for Low-Risk Applicants",
            "item_type": "RULE",
            "bare_act_text": """Rule 9A CGST Rules, 2017 [Newly Inserted]:
Notwithstanding anything contained in rule 9, where an applicant who has submitted an application for registration has undergone authentication of Aadhaar number and has been identified as a low risk applicant based on data analysis and risk parameters as approved by the Council, the registration shall be deemed to be approved and granted electronically by the Common Portal immediately upon submission of application, without transmission to the proper officer.""",
            "key_provisions": "Automated fast-track registration system introduced to make GST onboarding seamless for honest, low-risk applicants. If applicant: (1) Successfully authenticates Aadhaar, AND (2) Portal risk rating engine classifies profile as 'low-risk' based on PAN and tax history, registration is deemed approved and granted instantly by portal without manual officer intervention.",
            "thresholds": json.dumps({"aadhaar_authentication_mandatory": True, "officer_intervention": "Zero (Immediate Portal Grant)", "risk_classification": "Low Risk via Council parameters"}),
            "mnemonic": "AUTO-REG: Low Risk + Aadhaar verified = Instant electronic GSTIN under Rule 9A!",
            "common_mistakes": "ICAI Trap: If applicant fails Aadhaar authentication or is flagged as high-risk by system algorithms, Rule 9A does NOT apply; physical site verification under Rule 25 or 30-day officer notice procedure will apply instead.",
            "exam_priority": "MEDIUM",
            "is_amended": 1,
            "amendment_note": "Rule 9A inserted to provide automatic instant electronic registration for low-risk taxpayers.",
            "sort_order": 1
        },
        {
            "chapter_id": gst_ch_map[15],
            "section_code": "Sec 44(1) GSTR-9 Exemption",
            "applicable_act": "CGST Act, 2017",
            "tax_year": "2026-27",
            "title": "Annual Return (Form GSTR-9) Exemption for Turnover Up to Rs. 2 Crores",
            "item_type": "SECTION",
            "bare_act_text": """Section 44(1) CGST Act, 2017:
Every registered person, other than an Input Service Distributor, a person paying tax under section 51 or section 52, a casual taxable person and a non-resident taxable person, shall furnish an annual return which may include a self-certified reconciliation statement, reconciling the value of supplies declared in the return furnished for the financial year, with the audited annual financial statement for every financial year on or before the thirty-first day of December following the end of such financial year.
Notification Issued under Section 44(1) for FY 2024-25 onwards:
The Commissioner, on recommendations of the Council, exempts registered persons whose aggregate turnover in any financial year is up to two crore rupees, from filing annual return (Form GSTR-9).""",
            "key_provisions": "1. Section 44 mandates filing Annual Return (GSTR-9) by 31st December following the end of the financial year.\n2. Exemption: Any registered person having Aggregate Turnover up to Rs. 2 Crores in the financial year is EXEMPT from filing Form GSTR-9.\n3. Note: Self-certified reconciliation statement in Form GSTR-9C is mandatory ONLY if Aggregate Turnover exceeds Rs. 5 Crores.",
            "thresholds": json.dumps({"gstr_9_exemption_turnover_inr": 20000000, "gstr_9c_reconciliation_threshold_inr": 50000000, "statutory_due_date": "31st December following FY end"}),
            "mnemonic": "ANNUAL-2-5: Turnover <= 2 Cr NO GSTR-9! Turnover > 5 Cr mandatory GSTR-9C reconciliation!",
            "common_mistakes": "ICAI Trap: Candidates mix up the 2 Crore and 5 Crore thresholds! Turnover up to Rs. 2 Crore is exempt from GSTR-9. Between 2 Cr and 5 Cr, GSTR-9 is required, but GSTR-9C is NOT required. Above 5 Cr, BOTH GSTR-9 and GSTR-9C are mandatory.",
            "exam_priority": "HIGH",
            "is_amended": 1,
            "amendment_note": "Notification issued under Section 44(1) exempts taxpayers with aggregate turnover up to Rs. 2 Crore from filing annual return for FY 2024-25 onwards.",
            "sort_order": 1
        }
    ]

    for item in items_gst:
        c.execute("SELECT id FROM sections WHERE section_code = ?", (item["section_code"],))
        existing = c.fetchone()
        if existing:
            c.execute("""
            UPDATE sections SET
                chapter_id = ?, applicable_act = ?, tax_year = ?, title = ?,
                item_type = ?, bare_act_text = ?, key_provisions = ?, thresholds_json = ?, mnemonic = ?,
                common_mistakes = ?, exam_priority = ?, is_amended = ?, amendment_note = ?, sort_order = ?
            WHERE id = ?
            """, (
                item["chapter_id"], item["applicable_act"], item["tax_year"],
                item["title"], item["item_type"], item["bare_act_text"], item["key_provisions"], item["thresholds"],
                item["mnemonic"], item["common_mistakes"], item["exam_priority"], item["is_amended"], item["amendment_note"],
                item["sort_order"], existing[0]
            ))
        else:
            c.execute("""
            INSERT INTO sections (chapter_id, section_code, legacy_1961_ref, applicable_act, tax_year, title, item_type,
                                  bare_act_text, key_provisions, thresholds_json, mnemonic, common_mistakes, exam_priority,
                                  is_amended, amendment_note, sort_order)
            VALUES (?, ?, NULL, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            """, (
                item["chapter_id"], item["section_code"], item["applicable_act"], item["tax_year"],
                item["title"], item["item_type"], item["bare_act_text"], item["key_provisions"], item["thresholds"],
                item["mnemonic"], item["common_mistakes"], item["exam_priority"], item["is_amended"], item["amendment_note"],
                item["sort_order"]
            ))

    # Link active recall cards
    c.execute("""
    SELECT s.id, s.section_code, s.title, s.key_provisions, s.thresholds_json, s.mnemonic, s.common_mistakes
    FROM sections s
    LEFT JOIN active_recall_cards c ON s.id = c.section_id
    WHERE c.id IS NULL
    """)
    unlinked = c.fetchall()
    print(f"Generating active recall cards for {len(unlinked)} unlinked sections...")
    for row in unlinked:
        sec_id, code, title, prov, th, mnem, trap = row
        q = f"As a CA student advising a client for the May 2027 examination attempt, state the statutory rules, numerical thresholds, and common exam traps regarding {code} — {title}."
        ans = f"Under {code}, {prov} Key thresholds: {th}. Remember: {trap}"
        kw = f"{code}, May 2027, {title[:20]}"
        c.execute("""
        INSERT INTO active_recall_cards (section_id, scenario_question, model_answer, required_keywords, current_bucket, next_review_date)
        VALUES (?, ?, ?, ?, 1, date('now'))
        """, (sec_id, q, ans, kw))

    # Rebuild FTS
    c.execute("DELETE FROM vault_fts")
    c.execute("""
    INSERT INTO vault_fts (rowid, section_code, title, key_provisions, applicable_act)
    SELECT id, section_code, title, key_provisions, applicable_act FROM sections
    """)

    conn.commit()
    conn.close()
    print("May 2027 Corrigenda & Statutory Updates successfully ingested into master SQLite database!")

if __name__ == "__main__":
    update_may2027_corrigenda_and_updates()
