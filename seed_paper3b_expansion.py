"""
Seed Paper 3B: Goods and Services Tax (Comprehensive Syllabus Expansion)
Populates high-yield sections, key principles, threshold criteria, mnemonics, exam traps, and recall cards for:
- Chapter 1: Constitutional framework (Art 246A, 269A, 279A GST Council)
- Chapter 2: Scope of Supply (Sec 7, Schedule I deemed supply, Schedule II classification, Schedule III negative list, Sec 8 composite/mixed)
- Chapter 3: Reverse Charge Mechanism (Sec 9(3) GTA, Legal services, Director, Sponsorship)
- Chapter 4: Place of Supply under IGST Act (Sec 10/11 Goods, Sec 12/13 Services)
- Chapter 5: Mega Exemptions (Health care, Education, Residential dwelling renting)
- Chapter 6: Time of Supply (Sec 12 Goods, Sec 13 Services)
- Chapter 10: Payment of Tax & ITC Utilization Hierarchy (Sec 49, 49A, 49B, Sec 50 interest)
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

GST_SECTIONS = [
    # Chapter 1: Introduction (ID 7)
    {
        "chapter_id": 7,
        "section_code": "Art 246A, 269A & 279A",
        "title": "Constitutional Framework of GST & GST Council Governance",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Constitution of India",
        "key_provisions": (
            "1. Article 246A: Confers concurrent powers upon Parliament and State Legislatures to make laws with respect to GST. Parliament has exclusive power for inter-State supplies.\n"
            "2. Article 269A: Levy and collection of IGST on inter-State supply; apportioned between Union and States as per GST Council recommendations. Import of goods/services deemed inter-State supply.\n"
            "3. Article 279A: Empowers President to constitute GST Council. Decision-making requires 3/4th majority of weighted votes (Union: 1/3rd weight; all States combined: 2/3rd weight)."
        ),
        "thresholds_json": json.dumps({
            "GST Council Quorum": "Half of total members",
            "Majority Required for Decision": "Three-fourth weighted majority",
            "Central Govt Vote Weight": "One-third (33.33%)",
            "State Govts Vote Weight": "Two-thirds (66.67%)"
        }),
        "common_mistakes": "Assuming simple majority is sufficient for GST Council decisions. A 75% weighted majority is mandatory, giving both Centre and States effective veto power.",
        "exam_priority": "HIGH",
        "mnemonic": "TRI-ART: 246A Power, 269A Interstate/Import, 279A Council (3/4th vote).",
        "bare_act_text": "Notwithstanding anything contained in articles 246 and 254, Parliament, and, subject to clause (2), the Legislature of every State, have power to make laws with respect to goods and services tax imposed by the Union or by such State. Every decision of the Goods and Services Tax Council shall be taken at a meeting by a majority of not less than three-fourths of the weighted votes of the members present and voting.",
        "is_amended": 0,
        "amendment_note": "Foundational constitutional architecture underpinning the dual GST regime.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Explain the voting weight distribution and decision-making threshold in the GST Council under Article 279A. Can the Central Government unilaterally pass a resolution if all States oppose it?",
            "model_answer": "Under Article 279A, decisions require a 3/4th (75%) weighted majority of members present and voting. The Central Government holds 1/3rd (33.33%) weight, while all State Governments combined hold 2/3rd (66.67%) weight. Therefore, the Central Government cannot unilaterally pass any resolution without State support, nor can States pass resolutions without Central concurrence.",
            "required_keywords": "Article 279A, 3/4th weighted majority, 75%, Central Govt 1/3rd, State Govts 2/3rd, quorum half"
        }
    },

    # Chapter 2: Supply under GST (ID 8)
    {
        "chapter_id": 8,
        "section_code": "Sec 7(1) & Schedule I",
        "title": "Scope of Supply & Activities Treated as Supply without Consideration",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 7, Sch I",
        "key_provisions": (
            "1. Four pillars of Supply without Consideration (Schedule I):\n"
            "   (a) Permanent transfer/disposal of business assets where ITC has been availed on such assets.\n"
            "   (b) Supply of goods or services between related persons or distinct persons (branches/units with distinct registrations under Sec 25) in course or furtherance of business. (Gifts by employer to employee up to Rs. 50,000 in a FY are not treated as supply).\n"
            "   (c) Supply of goods between Principal and Agent where agent undertakes to receive or supply goods on behalf of principal.\n"
            "   (d) Import of services by a taxable person from a related person or from any of his other establishments outside India, in the course or furtherance of business."
        ),
        "thresholds_json": json.dumps({
            "Employer to Employee Gift Exemption": "Up to Rs. 50,000 per financial year",
            "Distinct Persons Criteria": "Separate GSTINs under same PAN",
            "Import from Related Person": "Must be in furtherance of business to qualify under Schedule I"
        }),
        "common_mistakes": "Treating disposal of business assets as supply without consideration even when NO Input Tax Credit was availed on them. Schedule I Entry 1 strictly requires ITC to have been availed.",
        "exam_priority": "HIGH",
        "mnemonic": "PARA: Permanent transfer with ITC, Agent-Principal, Related persons / Distinct units, Abroad import from related entity.",
        "bare_act_text": "Supply includes all forms of supply of goods or services or both such as sale, transfer, barter, exchange, licence, rental, lease or disposal made or agreed to be made for a consideration by a person in the course or furtherance of business, and the activities specified in Schedule I, made or agreed to be made without a consideration.",
        "is_amended": 0,
        "amendment_note": "Governs the boundary between commercial transactions and statutory deemed supplies.",
        "sort_order": 1,
        "card": {
            "scenario_question": "M/s Zen Electronics transferred 20 laptops from its Delhi head office to its Haryana branch office without consideration. Both branches have distinct GSTINs under the same PAN. In the same month, Zen gifted a gold coin worth Rs. 42,000 to an employee on Diwali. Examine the GST liability.",
            "model_answer": "1. Branch transfer: Distinct persons under Section 25(4). As per Schedule I (Entry 2), supply between distinct persons in the course of business without consideration is deemed a supply and subject to GST (IGST on branch transfer value). 2. Gift to employee: As per proviso to Entry 2 of Schedule I, gifts by an employer to an employee not exceeding Rs. 50,000 in a financial year are not treated as supply. Value is Rs. 42,000, hence exempt from GST.",
            "required_keywords": "Schedule I, distinct persons, Section 25(4), inter-state branch transfer, employer-employee gift ceiling Rs. 50,000"
        }
    },

    # Chapter 2: Schedule III & Sec 8 (ID 8)
    {
        "chapter_id": 8,
        "section_code": "Sec 7(2), Sch III & Sec 8",
        "title": "Negative List (Non-Supplies) & Composite vs Mixed Supplies",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 7(2), 8, Sch III",
        "key_provisions": (
            "1. Schedule III (Negative List - Neither Supply of Goods nor Services):\n"
            "   (a) Services by an employee to employer in the course of or in relation to employment.\n"
            "   (b) Services by any court or tribunal established under any law.\n"
            "   (c) Functions performed by MPs, MLAs, and members of local authorities.\n"
            "   (d) Services of funeral, burial, crematorium or mortuary including transportation of the deceased.\n"
            "   (e) Sale of land and, subject to clause (b) of paragraph 5 of Schedule II, sale of building where completion certificate is issued or first occupation has occurred.\n"
            "   (f) Actionable claims (other than specified actionable claims: lottery, betting, gambling, horse racing, online money gaming).\n"
            "2. Composite Supply [Sec 8(a)]: Two or more taxable supplies naturally bundled and supplied in conjunction with each other in ordinary course of business, one being principal supply. Taxed at rate of PRINCIPAL SUPPLY.\n"
            "3. Mixed Supply [Sec 8(b)]: Two or more individual supplies bundled together for a single price, not naturally bundled. Taxed at HIGHEST RATE among the components."
        ),
        "thresholds_json": json.dumps({
            "Composite Supply Rate": "Rate applicable to Principal Supply",
            "Mixed Supply Rate": "Highest applicable rate among bundled items",
            "Building Sale Exclusion": "Full consideration received after Completion Certificate"
        }),
        "common_mistakes": "Classifying a naturally bundled contract (e.g., flight ticket with complimentary in-flight meal) as a mixed supply. It is a composite supply taxed at the flight passenger service rate.",
        "exam_priority": "HIGH",
        "mnemonic": "COMP-NAT-PRIN vs MIX-ART-HIGH: Composite = Naturally bundled -> Principal rate. Mixed = Artificially bundled -> Highest rate.",
        "bare_act_text": "Activities specified in Schedule III shall be treated neither as a supply of goods nor a supply of services. The tax liability on a composite or a mixed supply shall be determined in the following manner, namely: a composite supply shall be treated as a supply of such principal supply; and a mixed supply shall be treated as a supply of that particular supply which attracts the highest rate of tax.",
        "is_amended": 0,
        "amendment_note": "Governs classification and tax rate applicability for multi-item commercial packages.",
        "sort_order": 2,
        "card": {
            "scenario_question": "A dry fruit vendor sells a festive gift hamper for Rs. 2,000 containing: walnuts (taxable @ 5%), canned fruit juices (taxable @ 12%), and luxury confectionery (taxable @ 18%), all packed in a decorative basket for a single combined price. Can this be treated as a composite supply? What rate applies?",
            "model_answer": "No. These items can be sold independently and are not naturally bundled in the ordinary course of business. Since they are bundled together for a single price, it constitutes a 'Mixed Supply' under Section 2(74) and Section 8(b) of the CGST Act. Under Section 8(b), the entire package is taxable at the highest rate among the individual items, which is 18% (rate of confectionery).",
            "required_keywords": "Mixed supply, Section 8(b), single price, not naturally bundled, highest rate of tax, 18%"
        }
    },

    # Chapter 3: Reverse Charge Mechanism (ID 13)
    {
        "chapter_id": 13,
        "section_code": "Sec 9(3) RCM",
        "title": "Reverse Charge Mechanism on Specified Goods & Services (GTA, Legal, Director, Sponsorship)",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 9(3)",
        "key_provisions": (
            "1. Goods Transport Agency (GTA):\n"
            "   (a) GTA not paying tax under forward charge (5% RCM): Recipient (factory, registered society, co-op society, body corporate, registered person) pays 5% under RCM.\n"
            "   (b) GTA exercising forward charge option (pays 5% without ITC or 12% with ITC): Forward charge applies, recipient does NOT pay under RCM.\n"
            "2. Legal Services by Advocate / Firm of Advocates: Supplied to any business entity with turnover exceeding registration threshold -> Recipient business entity pays under RCM.\n"
            "3. Services by Director to Body Corporate: Services supplied by a director (in independent capacity, not as employee receiving salary subject to TDS u/s 192) to company -> Company pays under RCM.\n"
            "4. Sponsorship Services: Supplied to any body corporate or partnership firm -> Recipient pays under RCM.\n"
            "5. RCM Payment Rule: Tax liability under RCM must be discharged in CASH ONLY (cannot utilize Electronic Credit Ledger). ITC of RCM tax paid can be availed subsequently."
        ),
        "thresholds_json": json.dumps({
            "GTA RCM Rate": "5% (CGST 2.5% + SGST 2.5% or IGST 5%)",
            "RCM Discharge Mode": "Electronic Cash Ledger ONLY (No ITC credit utilization)",
            "Advocate Legal RCM": "Recipient is Business Entity exceeding threshold limit",
            "Sponsorship Recipient": "Body Corporate or Partnership Firm"
        }),
        "common_mistakes": "Utilizing ITC balance from Electronic Credit Ledger to pay RCM tax liability. RCM tax must be paid in CASH through Electronic Cash Ledger.",
        "exam_priority": "HIGH",
        "mnemonic": "GLAD-S: Goods transport, Legal by advocate, Agency / director, Sponsorship -> RCM cash payment.",
        "bare_act_text": "The Government may specify categories of supply of goods or services or both, the tax on which shall be paid on reverse charge basis by the recipient of such goods or services or both, and all the provisions of this Act shall apply to such recipient as if he were the person liable for paying the tax in relation to the supply of such goods or services or both.",
        "is_amended": 0,
        "amendment_note": "Governs statutory tax incidence shift from supplier to registered recipient.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Apex Ltd. availed legal services from a Senior Advocate for Rs. 2,00,000 in December 2024. Its turnover in the preceding year was Rs. 85 Lakhs. Apex Ltd. has an unutilized ITC balance of Rs. 50,000 in its Electronic Credit Ledger. Can Apex Ltd. utilize this ITC to pay the GST on legal services?",
            "model_answer": "No. Under Section 9(3) read with Notification No. 13/2017-CT(R), legal services supplied by an advocate to a business entity are taxable under Reverse Charge Mechanism (RCM). As per Section 49(4) of the CGST Act, ITC can only be utilized for output tax liability. RCM liability is not an output tax of the recipient; hence, it must be paid strictly in CASH via the Electronic Cash Ledger. Apex Ltd. can, however, claim ITC of the tax so paid in the subsequent period.",
            "required_keywords": "Section 9(3), legal services by advocate, reverse charge mechanism, Section 49(4), payment in cash only, cannot use ITC"
        }
    },

    # Chapter 4: Place of Supply (ID 14)
    {
        "chapter_id": 14,
        "section_code": "Sec 10 & 12 IGST",
        "title": "Place of Supply for Goods & Services within India (General vs Immovable Property Rules)",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "IGST Act Sec 10 & 12",
        "key_provisions": (
            "1. Place of Supply of Goods (Sec 10 IGST):\n"
            "   (a) Movement involved: Location of goods at the time at which movement terminates for delivery to recipient.\n"
            "   (b) Bill-to Ship-to: Deemed to be the principal place of business of the third party on whose direction goods are delivered.\n"
            "   (c) No movement: Location of goods at the time of delivery to the recipient.\n"
            "   (d) Installation/Assembly: Place where goods are installed or assembled.\n"
            "2. Place of Supply of Services (Sec 12 IGST - Supplier & Recipient in India):\n"
            "   (a) General Rule [Sec 12(2)]: (i) Made to registered person (B2B): Location of recipient; (ii) Made to unregistered person (B2C): Location of recipient if address on record exists, else location of supplier.\n"
            "   (b) Immovable Property [Sec 12(3)]: Place where the immovable property is located or intended to be located (architects, interior decorators, hotel lodging).\n"
            "   (c) Event Admission [Sec 12(6)]: Place where the event is actually held."
        ),
        "thresholds_json": json.dumps({
            "Goods Movement POS": "Termination of movement for delivery",
            "Bill-to Ship-to POS": "Principal place of 3rd party directing shipment",
            "B2B Services POS": "Location of Registered Recipient",
            "Immovable Property POS": "Location of the Property"
        }),
        "common_mistakes": "Applying the registered recipient's home state location for hotel accommodation. Lodging services are directly tethered to the location of the immovable property under Section 12(3).",
        "exam_priority": "HIGH",
        "mnemonic": "TERM-DIR-LOC: Terminus for goods, Direction for bill-to ship-to, Location of property for immovable.",
        "bare_act_text": "The place of supply of goods, where the supply involves movement of goods, shall be the location of the goods at the time at which the movement of goods terminates for delivery to the recipient. The place of supply of services made to a registered person shall be the location of such person; and in relation to an immovable property, shall be the location at which the property is located.",
        "is_amended": 0,
        "amendment_note": "Governs the critical determination of Intra-State (CGST+SGST) vs Inter-State (IGST) tax classification.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Mr. Roy, registered in Kolkata (West Bengal), travels to Mumbai (Maharashtra) for a business meeting and stays at a luxury hotel in Mumbai for 3 days. The hotel bills Roy with his Kolkata GSTIN. Is the supply inter-State (IGST) or intra-State (CGST+SGST)? What is the place of supply?",
            "model_answer": "As per Section 12(3)(b) of the IGST Act, the place of supply of services by way of lodging accommodation by a hotel is the location at which the immovable property is located. Here, the hotel is located in Mumbai (Maharashtra). Since both the location of supplier (hotel in Mumbai) and place of supply (Mumbai) are in Maharashtra, it is an Intra-State supply. The hotel must charge CGST and Maharashtra SGST. Mr. Roy cannot take ITC in West Bengal as it is intra-state tax of another state.",
            "required_keywords": "Section 12(3)(b) IGST Act, immovable property location, Mumbai Maharashtra, intra-State supply, CGST + SGST"
        }
    },

    # Chapter 5: Exemptions (ID 55)
    {
        "chapter_id": 55,
        "section_code": "Notification 12/2017",
        "title": "Mega Exemptions under GST (Healthcare, Educational Institutions & Residential Tenancy)",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Notification No. 12/2017-CT(R)",
        "key_provisions": (
            "1. Healthcare Services: Clinical establishments / authorized medical practitioners / paramedics providing healthcare diagnosis, treatment, or care for illness, injury, deformity, or pregnancy are EXEMPT. (Exceptions: Room rent exceeding Rs. 5,000 per day per patient other than ICU/CCU is TAXABLE; cosmetic or hair transplant surgery is TAXABLE unless post-trauma reconstruction).\n"
            "2. Educational Institutions: Services provided: (a) By an educational institution to its students, faculty, and staff are EXEMPT; (b) To an educational institution: Transportation, catering, security/cleaning/housekeeping are exempt up to Higher Secondary School level only; examination conduct services are exempt for all institutions.\n"
            "3. Residential Dwelling Renting: Renting of residential dwelling for use as residence is EXEMPT if let to an UNREGISTERED person. If let to a REGISTERED person, it is TAXABLE under Reverse Charge Mechanism (Sec 9(3))."
        ),
        "thresholds_json": json.dumps({
            "Hospital Room Rent Taxable Threshold": "Exceeding Rs. 5,000 per day (non-ICU)",
            "School Bus & Catering Exemption": "Up to Higher Secondary level only",
            "Residential Tenancy RCM": "Taxable under RCM if tenant is a Registered Person"
        }),
        "common_mistakes": "Treating hospital room rent above Rs. 5,000 as fully exempt. Non-ICU hospital room charges exceeding Rs. 5,000 per day attract 5% GST without ITC.",
        "exam_priority": "HIGH",
        "mnemonic": "HERO-EXEMPT: Health (except >5k room), Education (catering to school only), Residential to unregistered.",
        "bare_act_text": "In exercise of powers conferred by sub-section (1) of section 11 of the Central Goods and Services Tax Act, 2017, the Central Government exempts intra-State supplies of services of healthcare by a clinical establishment or authorized medical practitioner, education by educational institutions, and residential dwelling for use as residence, from the whole of the central tax leviable thereon.",
        "is_amended": 1,
        "amendment_note": "Includes hospital room rent ceiling of Rs. 5,000 and RCM on residential dwelling rented to registered entities.",
        "sort_order": 1,
        "card": {
            "scenario_question": "City Hospital charges the following from patients: (1) Patient X: ICU room charges of Rs. 9,000 per day; (2) Patient Y: Deluxe room charges of Rs. 7,500 per day (non-ICU); (3) Consultation fees: Rs. 1,500. Which services are exempt and which attract GST?",
            "model_answer": "1. ICU Room Charges (Rs. 9,000/day): Specifically excluded from the room rent tax ceiling -> Fully EXEMPT. 2. Deluxe Non-ICU Room (Rs. 7,500/day): Exceeds the statutory ceiling of Rs. 5,000 per day per patient -> TAXABLE @ 5% without ITC. 3. Doctor's consultation fees: Healthcare service by an authorized medical practitioner -> Fully EXEMPT.",
            "required_keywords": "Notification 12/2017, healthcare exemption, ICU exempt, non-ICU room exceeding Rs. 5,000 per day taxable, consultation exempt"
        }
    },

    # Chapter 6: Time of Supply (ID 56)
    {
        "chapter_id": 56,
        "section_code": "Sec 12 & 13 CGST",
        "title": "Time of Supply of Goods and Services (Invoice vs Payment Criteria)",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 12 & 13",
        "key_provisions": (
            "1. Time of Supply of Goods (Sec 12 read with Notification No. 66/2017-CT):\n"
            "   - Under forward charge, tax on goods is payable on the date of issue of invoice or the last date on which invoice ought to have been issued under Sec 31(1) (i.e. removal/delivery of goods).\n"
            "   - Note: Advances received for supply of goods are EXEMPT from GST at the time of receipt; tax is payable only upon invoice issuance.\n"
            "2. Time of Supply of Services (Sec 13):\n"
            "   (a) Invoice issued within 30 days of supply: Earlier of date of issue of invoice OR date of receipt of payment.\n"
            "   (b) Invoice NOT issued within 30 days: Earlier of date of completion of service OR date of receipt of payment.\n"
            "   - Note: Advances received for services are TAXABLE immediately on receipt basis."
        ),
        "thresholds_json": json.dumps({
            "Advance on Goods": "No GST at advance stage (Notif 66/2017)",
            "Advance on Services": "GST payable immediately on receipt date",
            "Service Invoice Issuance Window": "30 days from provision of service (45 days for banks/NBFCs)"
        }),
        "common_mistakes": "Applying the exemption on advance receipts to service contracts. Advances for services are taxable immediately in the month received; only goods advances are deferred.",
        "exam_priority": "HIGH",
        "mnemonic": "INV-PAY-30: Goods = Invoice date only. Services = Earlier of Invoice/Payment if issued in 30 days, else Completion/Payment.",
        "bare_act_text": "The liability to pay tax on goods shall arise at the time of supply as determined in accordance with the provisions of this section, being the date of issue of invoice by the supplier or the last date on which he is required to issue the invoice. The time of supply of services shall be the date of issue of invoice if issued within the period prescribed or date of receipt of payment, whichever is earlier.",
        "is_amended": 0,
        "amendment_note": "Governs the exact tax period in which output tax liability falls due for remittance.",
        "sort_order": 1,
        "card": {
            "scenario_question": "Alpha Consultants completed a management advisory service on 10th May 2024. They received an advance payment of Rs. 1,00,000 on 2nd May 2024. The invoice for Rs. 3,00,000 was issued on 25th June 2024, and the balance Rs. 2,00,000 was received on 30th June 2024. Determine the Time of Supply for the entire consideration.",
            "model_answer": "1. For the advance of Rs. 1,00,000: Time of supply is the date of receipt of payment, i.e., 2nd May 2024 (advances for services attract GST immediately). 2. For the balance Rs. 2,00,000: The invoice was issued on 25th June 2024, which is beyond 30 days from completion of service (10th May). Under Sec 13(2)(b), time of supply is earlier of completion date (10th May) or payment date (30th June). Therefore, TOS is 10th May 2024 for the remaining Rs. 2,00,000.",
            "required_keywords": "Section 13, advance on services taxable, 30 days invoice rule, date of completion of service, 10th May, 2nd May"
        }
    },

    # Chapter 10: Accounts, Payment & Returns (ID 60)
    {
        "chapter_id": 60,
        "section_code": "Sec 49, 49A, 49B & Sec 50",
        "title": "Electronic Ledgers, Mandatory ITC Utilization Order & Interest on Delayed Tax",
        "applicable_act": "CGST Act, 2017",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 49, 49A, 49B, 50",
        "key_provisions": (
            "1. Electronic Ledgers under GST:\n"
            "   - Electronic Cash Ledger: Reflects cash deposited via NEFT/RTGS/UPI; used to pay tax, interest, penalty, fees, and RCM liability.\n"
            "   - Electronic Credit Ledger: Reflects eligible self-assessed ITC; can be used ONLY for payment of output tax under forward charge.\n"
            "   - Electronic Liability Register: Summarizes all total tax, interest, penalty, and late fee dues.\n"
            "2. Statutory Order of ITC Utilization (Rule 88A read with Sec 49A & 49B):\n"
            "   - Step 1: IGST credit must be COMPLETELY EXHAUSTED first against IGST liability, and then against CGST and SGST/UTGST liabilities in any order and proportion.\n"
            "   - Step 2: Only after IGST credit is NIL, CGST credit can be utilized against CGST, then IGST. (CGST credit can NEVER be utilized against SGST).\n"
            "   - Step 3: SGST credit can be utilized against SGST, then IGST. (SGST credit can NEVER be utilized against CGST).\n"
            "3. Interest on Delayed Payment [Sec 50]:\n"
            "   - Sec 50(1): 18% p.a. calculated on the NET CASH TAX LIABILITY (discharged through Electronic Cash Ledger) when return is filed belatedly.\n"
            "   - Sec 50(3): 24% p.a. where ITC has been wrongly availed AND utilized."
        ),
        "thresholds_json": json.dumps({
            "Sec 50(1) Normal Interest Rate": "18% p.a. on Net Cash Liability",
            "Sec 50(3) Wrong ITC Utilized Rate": "24% p.a.",
            "Cross-utilization of CGST & SGST": "STRICTLY PROHIBITED",
            "IGST Utilization Priority": "Mandatory 100% exhaustion before using CGST/SGST"
        }),
        "common_mistakes": "Cross-utilizing CGST credit against SGST or vice versa, or computing Sec 50(1) interest on gross tax when the delay occurred in filing GSTR-3B (interest is strictly on net cash liability).",
        "exam_priority": "HIGH",
        "mnemonic": "IGST-FIRST: IGST must be zero before CGST/SGST touch anything. Never cross CGST with SGST. 18% on net cash.",
        "bare_act_text": "The input tax credit on account of central tax, State tax or Union territory tax shall be utilised towards payment of integrated tax, central tax, State tax or Union territory tax only after the input tax credit on account of integrated tax has first been utilised fully. A person who is liable to pay tax, but fails to pay the tax to the Government within the period prescribed, shall pay interest at such rate not exceeding eighteen per cent on the net tax paid in cash.",
        "is_amended": 0,
        "amendment_note": "Rule 88A flexibility allows remaining IGST credit to be apportioned between CGST and SGST in optimal ratios.",
        "sort_order": 1,
        "card": {
            "scenario_question": "A registered dealer has Output Liabilities: IGST Rs. 40,000, CGST Rs. 30,000, SGST Rs. 30,000. He has Input Tax Credits: IGST Rs. 60,000, CGST Rs. 20,000, SGST Rs. 20,000. Determine the minimum cash payable and the optimal utilization order under Rule 88A.",
            "model_answer": "1. Step 1: Exhaust IGST credit (Rs. 60,000): First against IGST liability = Rs. 40,000 (IGST credit balance = Rs. 20,000). 2. Apportion remaining IGST credit (Rs. 20,000) equally or optimally between CGST and SGST: e.g., Rs. 10,000 against CGST and Rs. 10,000 against SGST. (IGST credit is now completely NIL). 3. Step 2: Use CGST credit (Rs. 20,000) against remaining CGST liability (Rs. 30,000 - 10,000 = Rs. 20,000) -> CGST liability becomes NIL. 4. Step 3: Use SGST credit (Rs. 20,000) against remaining SGST liability (Rs. 30,000 - 10,000 = Rs. 20,000) -> SGST liability becomes NIL. Net cash payable = NIL. No credits cross-utilized.",
            "required_keywords": "Rule 88A, IGST credit exhausted first, equal apportionment, Section 49A, Section 49B, net cash payable NIL"
        }
    }
]

def seed_paper3b():
    conn = get_db()
    c = conn.cursor()
    print("Seeding Paper 3B GST expansions...")
    inserted = 0
    for s in GST_SECTIONS:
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
        print(f"  + Added GST: {s['section_code']} - {s['title']}")

    conn.commit()
    conn.close()
    print(f"Successfully seeded {inserted} Paper 3B sections and active recall cards.")

if __name__ == '__main__':
    seed_paper3b()
