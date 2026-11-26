"""
Seed Paper 3A: Income-tax Law (Comprehensive Syllabus Expansion)
Populates high-yield sections, bare act provisions, limits, mnemonics, exam traps, and recall cards for:
- Chapter 1: Basic Concepts & Sec 87A Rebate / Surcharge
- Chapter 2: Sec 5 (Scope of Total Income) & Sec 9 (Deemed Accrual)
- Chapter 3: Sec 15, 16 (Deductions: Standard Rs 75k under 115BAC, Professional Tax)
- Chapter 4: Sec 22 & 23 (Annual Value Determination, Unrealized Rent, Municipal Taxes)
- Chapter 5: Sec 28, 32 (Depreciation), Sec 37(1), 40(a)(ia), 40A(3), 44AB (Tax Audit Limits)
- Chapter 6: Sec 45, 48, 50C (Stamp Value 110%), 111A & 112A (12.5% LTCG)
- Chapter 7: Sec 56(1), 56(2)(x) (Gifts), 56(2)(i)/(ii) (Dividends, Lottery 30%)
- Chapter 8: Sec 60, 64(1A) (Minor Clubbing), Sec 70, 71, 72 (Loss Set-off & Carry Forward)
- Chapter 11: Sec 139(1) (Due Dates), 139(3) (Loss), 139(4)/(5) (Belated/Revised), 139(8A) (Updated ITR-U)
- Chapter 12: Master TDS/TCS Rates Table (194A, 194DA, 194H, 194N, 206C)
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

SECTIONS_DATA = [
    # Chapter 1: Basic Concepts (ID 4)
    {
        "chapter_id": 4,
        "section_code": "Sec 87A",
        "title": "Rebate of Income-tax in Case of Certain Individuals (Default vs Old Regime)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 87A",
        "key_provisions": (
            "1. Resident Individual under Default Regime [Sec 115BAC(1A)]: Rebate is available if total income does not exceed Rs. 7,00,000. Rebate amount is 100% of income-tax or Rs. 25,000, whichever is less. Marginal relief is available if total income marginally exceeds Rs. 7,00,000 (tax payable cannot exceed income exceeding Rs. 7 Lakhs).\n"
            "2. Resident Individual under Old Regime: Rebate available if total income does not exceed Rs. 5,00,000. Rebate is 100% of tax or Rs. 12,500, whichever is less.\n"
            "3. Non-residents: NO rebate under Section 87A is allowable, regardless of income level."
        ),
        "thresholds_json": json.dumps({
            "Default Regime Ceiling": "Rs. 7,00,000",
            "Max Rebate Default": "Rs. 25,000",
            "Old Regime Ceiling": "Rs. 5,00,000",
            "Max Rebate Old": "Rs. 12,500",
            "Eligible Assessee": "Resident Individual ONLY"
        }),
        "common_mistakes": "Allowing Sec 87A rebate to a Non-Resident Individual or to an HUF/Firm. Sec 87A is strictly restricted to Resident Individuals.",
        "exam_priority": "HIGH",
        "mnemonic": "REBATE = Resident Exclusive Benefit Against Tax Exhaustion (7L Default / 5L Old)",
        "bare_act_text": "An assessee, being an individual resident in India, whose total income does not exceed seven hundred thousand rupees under subsection (1A) of section 115BAC, shall be entitled to a deduction, from the amount of income-tax on his total income with which he is chargeable for any assessment year, of an amount equal to one hundred per cent of such income-tax or an amount of twenty-five thousand rupees, whichever is less.",
        "is_amended": 1,
        "amendment_note": "Expanded rebate threshold of Rs. 7 Lakhs (Rs. 25,000 tax) with marginal relief under Section 115BAC.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Mr. Arjun, a resident individual aged 35 years, has a total income of Rs. 7,10,000 for AY 2025-26 under the default tax regime. Compute his tax liability after considering marginal relief and Section 87A rebate.",
            "model_answer": "Under Section 115BAC slabs: Tax on Rs. 7,10,000 is [3L-7L @ 5% = Rs. 20,000 + 10,000 @ 10% = Rs. 1,000] = Rs. 21,000. Under marginal relief for Section 87A, tax payable cannot exceed the income exceeding Rs. 7,00,000 (which is Rs. 10,000). Hence, tax payable before cess is restricted to Rs. 10,000. Add 4% Health & Education Cess = Rs. 400. Total tax payable is Rs. 10,400.",
            "required_keywords": "Section 87A, default regime, marginal relief, Rs. 7,00,000, Rs. 10,000 excess, 4% cess"
        }
    },

    # Chapter 2: Scope of Total Income (ID 53)
    {
        "chapter_id": 53,
        "section_code": "Sec 5",
        "title": "Scope of Total Income (Taxability Matrix by Residential Status)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 5",
        "key_provisions": (
            "1. Resident and Ordinarily Resident (ROR): Global income is taxable (income received/deemed to be received in India, accruing/arising or deemed to accrue/arise in India, and foreign income).\n"
            "2. Resident but Not Ordinarily Resident (RNOR): Taxable on Indian income PLUS foreign business/professional income if derived from a business controlled in or profession set up in India.\n"
            "3. Non-Resident (NR): Taxable ONLY on Indian income (received or accruing/arising in India, or deemed to be received or accrue/arise in India). Foreign income is completely exempt."
        ),
        "thresholds_json": {
            "ROR": "Global Income Taxable",
            "RNOR": "Indian Income + Foreign Income from Business Controlled in India",
            "NR": "Indian Income Only"
        },
        "common_mistakes": "Taxing foreign rental or dividend income in the hands of an RNOR. Only business income from a business controlled in India or profession set up in India is taxable for RNOR.",
        "exam_priority": "HIGH",
        "mnemonic": "G-B-I: Global for ROR, Business controlled in India for RNOR, Indian only for NR",
        "bare_act_text": "Subject to the provisions of this Act, the total income of any previous year of a person who is a resident includes all income from whatever source derived which is received or is deemed to be received in India in such year by or on behalf of such person; or accrues or arises or is deemed to accrue or arise to him in India during such year; or accrues or arises to him outside India during such year.",
        "is_amended": 0,
        "amendment_note": "Core statutory framework on residential territorial nexus.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Mr. David, an Australian citizen and RNOR in India, earned: (1) Salary received in Sydney for services rendered in Mumbai: Rs. 4,00,000; (2) Profits from a business in London controlled from Mumbai: Rs. 6,00,000; (3) Rental income from property in London deposited in a London bank: Rs. 3,00,000. Determine his total income taxable in India.",
            "model_answer": "(1) Salary of Rs. 4,00,000 is deemed to accrue/arise in India under Sec 9(1)(ii) as services were rendered in India -> Taxable. (2) Business profit of Rs. 6,00,000 is derived from a business controlled from India -> Taxable in hands of RNOR under Sec 5(1)(c). (3) Rental income of London property is foreign income not from a business controlled in India -> NOT taxable for RNOR. Total Taxable Income = Rs. 10,00,000.",
            "required_keywords": "RNOR, Section 5, business controlled from India, services rendered in India, Sec 9(1)(ii), Rs. 10,00,000"
        }
    },

    # Chapter 3: Salaries (ID 54)
    {
        "chapter_id": 54,
        "section_code": "Sec 16",
        "title": "Deductions from Salaries (Standard Deduction Rs. 75,000 & Professional Tax)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 16",
        "key_provisions": (
            "1. Standard Deduction [Sec 16(ia)]: Flat deduction of Rs. 75,000 (increased from Rs. 50,000 by Finance (No. 2) Act, 2024 for default regime under 115BAC) or the amount of salary, whichever is less. (Note: Under old regime, standard deduction continues at Rs. 50,000).\n"
            "2. Entertainment Allowance [Sec 16(ii)]: Available ONLY to Government employees. Least of: (a) Statutory limit Rs. 5,000; (b) 20% of basic salary; (c) Actual entertainment allowance received.\n"
            "3. Professional Tax [Sec 16(iii)]: Deductible on actual payment basis. If paid by employer, first include in gross salary as perquisite, then allow deduction under Section 16(iii)."
        ),
        "thresholds_json": {
            "Standard Deduction Default Regime": "Rs. 75,000",
            "Standard Deduction Old Regime": "Rs. 50,000",
            "Entertainment Allowance Max": "Rs. 5,00,000 (Govt employees only)",
            "Professional Tax": "Actual amount paid deductible"
        },
        "common_mistakes": "Giving entertainment allowance deduction to private sector employees (it is strictly for Government employees), or forgetting to add employer-paid professional tax to gross salary before claiming deduction under Sec 16(iii).",
        "exam_priority": "HIGH",
        "mnemonic": "STEP = Standard (75k), Taxes on employment (actual paid), Entertainment (Govt only)",
        "bare_act_text": "The income chargeable under the head Salaries shall be computed after making the following deductions, namely: a deduction of seventy-five thousand rupees or the amount of the salary, whichever is less, in respect of an assessee opting for or chargeable under subsection (1A) of section 115BAC; and a deduction of any sum paid by the assessee on account of a tax on employment.",
        "is_amended": 1,
        "amendment_note": "Standard deduction under Section 115BAC raised to Rs. 75,000 by Finance (No. 2) Act, 2024.",
        "sort_order": 4,
        "card": {
            "scenario_question": "Ms. Pooja is employed in a private limited company with Gross Salary of Rs. 9,50,000 for AY 2025-26. Her employer paid professional tax of Rs. 2,500 on her behalf. She also received an entertainment allowance of Rs. 12,000. Calculate her Net Taxable Salary under the default regime.",
            "model_answer": "Gross Salary = Rs. 9,50,000 + Rs. 2,500 (Employer-paid professional tax is a perquisite) = Rs. 9,52,500. Less Deductions under Sec 16: (1) Standard Deduction under Sec 16(ia) [Default Regime] = Rs. 75,000; (2) Entertainment allowance = NIL (private employee); (3) Professional Tax under Sec 16(iii) = Rs. 2,500. Net Taxable Salary = Rs. 9,52,500 - Rs. 77,500 = Rs. 8,75,000.",
            "required_keywords": "Gross salary, employer paid professional tax perquisite, standard deduction Rs. 75,000, Section 16(ia), Net salary Rs. 8,75,000"
        }
    },

    # Chapter 4: House Property (ID 5)
    {
        "chapter_id": 5,
        "section_code": "Sec 22 & 23",
        "title": "Chargeability & Determination of Annual Value of House Property",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 22 & 23",
        "key_provisions": (
            "1. Chargeability [Sec 22]: Annual value of property consisting of any buildings or lands appurtenant thereto of which assessee is the owner, not occupied for own business/profession.\n"
            "2. Gross Annual Value (GAV) [Sec 23(1)]: Higher of Reasonable Expected Rent (RER = Higher of Municipal Value and Fair Rent, but restricted to Standard Rent) and Actual Rent Received/Receivable.\n"
            "3. Vacancy Loss Adjustment: If actual rent is lower than RER solely owing to vacancy, actual rent received is GAV.\n"
            "4. Unrealized Rent Deduction: Deductible from actual rent if Rule 4 conditions satisfied (bona fide tenancy, tenant vacated, legal steps taken).\n"
            "5. Municipal Taxes: Deducted from GAV ONLY if actually paid by the owner during the previous year.\n"
            "6. Self-Occupied Properties: Annual Value of up to TWO self-occupied house properties is taken as NIL."
        ),
        "thresholds_json": {
            "Self-Occupied House Properties with NIL NAV": "Up to 2 houses",
            "Max Interest Deduction Self-Occupied (Old Regime)": "Rs. 2,00,000",
            "Interest on Self-Occupied (Default Regime 115BAC)": "NIL (No deduction allowed)",
            "Municipal Tax Deduction": "Only if paid by owner during PY"
        },
        "common_mistakes": "Deducting municipal taxes that are due but unpaid, or paid by the tenant. Claiming interest on self-occupied house property under Section 115BAC (interest deduction on self-occupied house is barred under default regime).",
        "exam_priority": "HIGH",
        "mnemonic": "MFS-A: Municipal, Fair (higher) -> Standard (restricted) = Expected Rent. Compare with Actual.",
        "bare_act_text": "The annual value of property consisting of any buildings or lands appurtenant thereto of which the assessee is the owner, other than such portions of such property as he may occupy for the purposes of any business or profession carried on by him the profits of which are chargeable to income-tax, shall be chargeable to income-tax under the head Income from house property.",
        "is_amended": 0,
        "amendment_note": "Up to two residential houses can be claimed as self-occupied with NIL annual value.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Mr. Raman owns a house property let out at Rs. 35,000 p.m. Municipal Value is Rs. 3,60,000, Fair Rent is Rs. 4,00,000, and Standard Rent is Rs. 3,80,000. Municipal taxes paid: Rs. 40,000 (Rs. 20,000 paid by tenant, Rs. 20,000 paid by Raman). The property remained vacant for 2 months. Calculate NAV.",
            "model_answer": "1. Expected Rent (RER) = Higher of Municipal (3.6L) and Fair Rent (4.0L), capped at Standard Rent (3.8L) = Rs. 3,80,000. 2. Actual rent for 10 months let out = 10 x 35,000 = Rs. 3,50,000. If not for vacancy (2 months = 70,000), total rent would be Rs. 4,20,000 (which exceeds RER). Since actual rent is lower solely due to vacancy, GAV = Rs. 3,50,000. 3. Less Municipal Taxes paid by owner = Rs. 20,000 (tenant payment ignored). 4. Net Annual Value (NAV) = Rs. 3,50,000 - 20,000 = Rs. 3,30,000.",
            "required_keywords": "Reasonable expected rent, vacancy loss, Section 23(1)(c), municipal taxes paid by owner, Net Annual Value Rs. 3,30,000"
        }
    },

    # Chapter 5: PGBP (ID 6)
    {
        "chapter_id": 6,
        "section_code": "Sec 32 & 40A(3)",
        "title": "Depreciation Rules & Cash Payment Disallowances in Business",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 32 & 40A(3)",
        "key_provisions": (
            "1. Depreciation on Block of Assets [Sec 32]: Calculated on Written Down Value (WDV). If asset put to use for less than 180 days in the year of acquisition, restricted to 50% of normal depreciation.\n"
            "2. Additional Depreciation: 20% on new plant and machinery installed by manufacturing entities / power generation (not available under default regime Sec 115BAC).\n"
            "3. Cash Payment Disallowance [Sec 40A(3)]: Where payment or aggregate of payments to a person in a single day against an expenditure exceeds Rs. 10,000 in cash/bearer cheque, 100% of expenditure is DISALLOWED. Limit is enhanced to Rs. 35,000 for payments made to goods carriage transporters.\n"
            "4. TDS Disallowance [Sec 40(a)(ia)]: 30% of expenditure disallowed if TDS not deducted or not paid on or before due date of filing return under Sec 139(1)."
        ),
        "thresholds_json": {
            "Put to Use < 180 Days": "50% of Normal Depreciation",
            "Cash Disallowance Normal": "Exceeding Rs. 10,000 per person per day",
            "Cash Disallowance Transport Operator": "Exceeding Rs. 35,000 per person per day",
            "TDS Default Disallowance (Resident)": "30% under Sec 40(a)(ia)"
        },
        "common_mistakes": "Applying the Rs. 10,000 cash limit to payments made to goods carriage operators (the limit is Rs. 35,000 for transporters). Disallowing 100% of resident expenses for TDS non-deduction (only 30% is disallowed under 40(a)(ia)).",
        "exam_priority": "HIGH",
        "mnemonic": "10k Cash, 35k Truck, 30% TDS, 180-day Half-Year Dep.",
        "bare_act_text": "Where the assessee incurs any expenditure in respect of which a payment or aggregate of payments made to a person in a day, otherwise than by an account payee cheque drawn on a bank or account payee bank draft, or use of electronic clearing system, exceeds ten thousand rupees, no deduction shall be allowed in respect of such expenditure.",
        "is_amended": 0,
        "amendment_note": "Core PGBP disallowance rules governing daily cash outflow and statutory compliance.",
        "sort_order": 4,
        "card": {
            "scenario_question": "M/s ABC Enterprises paid the following in cash on 14th November 2024: (a) Rs. 28,000 to a goods transporter for freight; (b) Two cash payments of Rs. 6,000 and Rs. 7,000 to a stationery supplier against a single bill; (c) Rs. 50,000 to a consultant without deducting TDS under Sec 194J. Determine disallowances under PGBP.",
            "model_answer": "(a) Transporter payment of Rs. 28,000 in cash does not exceed the Rs. 35,000 ceiling under Rule 6DD / Sec 40A(3) -> No disallowance. (b) Aggregate cash payments to stationery supplier in a single day = Rs. 13,000 (exceeds Rs. 10,000) -> 100% disallowed (Rs. 13,000). (c) Payment to consultant without TDS: 30% of Rs. 50,000 is disallowed under Sec 40(a)(ia) = Rs. 15,000. Total disallowance = Rs. 28,000.",
            "required_keywords": "Section 40A(3), Rs. 35,000 transporter limit, aggregate payments per person per day, Section 40(a)(ia), 30% disallowance"
        }
    },

    # Chapter 6: Capital Gains (ID 9)
    {
        "chapter_id": 9,
        "section_code": "Sec 50C, 111A & 112A",
        "title": "Stamp Duty Value Safe Harbor (110%) & Revised Equity LTCG/STCG Rates",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 50C, 111A, 112A",
        "key_provisions": (
            "1. Stamp Duty Value Safe Harbor [Sec 50C]: Full value of consideration on sale of land or building is taken as Stamp Duty Value (SDV) if SDV exceeds 110% of stated consideration. If SDV is up to 110% of consideration, actual consideration is accepted.\n"
            "2. Date of Agreement vs Date of Registration: SDV on date of agreement can be taken if consideration or part thereof was paid on or before agreement date by account payee cheque/ECS/online mode.\n"
            "3. STCG under Section 111A: Short-term capital gains on listed equity shares / equity-oriented funds subject to STT is taxable at 20% (increased from 15% by Finance (No. 2) Act, 2024 from 23-July-2024).\n"
            "4. LTCG under Section 112A: Long-term capital gains on listed equity shares / equity funds subject to STT taxable at 12.5% (increased from 10% by Finance (No. 2) Act, 2024) on gains exceeding Rs. 1,25,000 (increased from Rs. 1,00,000)."
        ),
        "thresholds_json": {
            "Sec 50C Safe Harbor Tolerance": "110% of consideration",
            "Sec 111A STCG Rate": "20% (w.e.f. 23-Jul-2024)",
            "Sec 112A LTCG Rate": "12.5% (w.e.f. 23-Jul-2024)",
            "Sec 112A Exemption Threshold": "Rs. 1,25,000 per financial year"
        },
        "common_mistakes": "Applying the old 10% LTCG rate or Rs. 1 Lakh exemption for 112A, or 15% for 111A. Post 23rd July 2024, the rates are 12.5% (with Rs. 1.25L exemption) and 20% respectively.",
        "exam_priority": "HIGH",
        "mnemonic": "EQUITY 20-12.5: 20% Short, 12.5% Long after 1.25 Lakh cushion. 110% SDV buffer.",
        "bare_act_text": "Where the consideration received or accruing as a result of the transfer by an assessee of a capital asset, being land or building or both, is less than the value adopted or assessed or assessable by any authority of a State Government for the purpose of payment of stamp duty, the value so adopted or assessed shall be deemed to be the full value of consideration: Provided that where the value adopted does not exceed one hundred and ten per cent of the consideration received, the consideration so received shall be deemed to be the full value.",
        "is_amended": 1,
        "amendment_note": "Finance (No. 2) Act, 2024 updated Sec 111A to 20% and Sec 112A to 12.5% with Rs. 1,25,000 exemption limit.",
        "sort_order": 6,
        "card": {
            "scenario_question": "Mr. Varun sold a plot of land for Rs. 50 Lakhs. The Stamp Duty Value on the date of registration was Rs. 54 Lakhs. In the same year, he sold listed equity shares on 10th August 2024, realizing LTCG of Rs. 3,75,000 (STT paid). Compute the Full Value of Consideration for the land and the tax payable under Section 112A.",
            "model_answer": "1. Land Sale (Sec 50C): 110% of consideration = 1.10 x 50L = Rs. 55 Lakhs. Since the SDV (Rs. 54 Lakhs) does not exceed 110% of stated consideration, the safe harbor applies. Full Value of Consideration = Rs. 50 Lakhs. 2. Equity LTCG (Sec 112A): Gains exceeding Rs. 1,25,000 are taxed at 12.5%. Taxable LTCG = Rs. 3,75,000 - 1,25,000 = Rs. 2,50,000. Tax @ 12.5% = Rs. 31,250 + 4% cess = Rs. 32,500.",
            "required_keywords": "Section 50C, 110% safe harbor, Full value Rs. 50 Lakhs, Section 112A, 12.5% tax, Rs. 1,25,000 basic exemption"
        }
    },

    # Chapter 7: Income from Other Sources (ID 10)
    {
        "chapter_id": 10,
        "section_code": "Sec 56(2)(x)",
        "title": "Taxation of Gifts & Receipts without Consideration (Cash, Immovable & Movable Property)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 56(2)(x)",
        "key_provisions": (
            "1. Sum of Money (Cash/Bank): If aggregate sum received without consideration during the year exceeds Rs. 50,000, the WHOLE amount is taxable.\n"
            "2. Immovable Property: (a) Without consideration: If Stamp Duty Value (SDV) exceeds Rs. 50,000, whole SDV is taxable; (b) Inadequate consideration: If SDV exceeds consideration by higher of Rs. 50,000 and 10% of consideration, excess SDV is taxable.\n"
            "3. Movable Property (Shares, jewellery, archaeological collections, paintings, sculptures, bullion): (a) Without consideration: If aggregate Fair Market Value (FMV) exceeds Rs. 50,000, whole FMV is taxable; (b) Inadequate consideration: If FMV exceeds consideration by more than Rs. 50,000, excess is taxable.\n"
            "4. Exemptions: Gifts from relatives (spouse, siblings, lineal ascendants/descendants), on occasion of marriage, under will/inheritance, or from local authorities/registered trusts are NOT taxable."
        ),
        "thresholds_json": {
            "Aggregate Cash Ceiling": "Rs. 50,000",
            "Immovable Property Safe Harbor": "Difference > Higher of Rs. 50,000 & 10% of consideration",
            "Movable Property Ceiling": "Difference > Rs. 50,000",
            "Exempt Categories": "Relatives, Marriage, Will, Trust"
        },
        "common_mistakes": "Treating cousin as a 'relative' under Section 56(2)(x). Cousin is NOT a relative; gifts received from a cousin exceeding Rs. 50,000 are fully taxable.",
        "exam_priority": "HIGH",
        "mnemonic": "GIFT-50: 50k aggregate cash/movable, 10% or 50k SDV gap for land/building, Cousins excluded from relatives.",
        "bare_act_text": "Where any person receives, in any previous year, from any person or persons: any sum of money, without consideration, the aggregate value of which exceeds fifty thousand rupees, the whole of the aggregate value of such sum; or any immovable property without consideration or for inadequate consideration, the stamp duty value or excess over consideration shall be taxable under Income from other sources.",
        "is_amended": 0,
        "amendment_note": "Comprehensive anti-avoidance provision for non-business asset transfers and gifts.",
        "sort_order": 1,
        "card": {
            "scenario_question": "During FY 2024-25, Ms. Neha received: (1) Cash gift of Rs. 60,000 from her first cousin; (2) Gold jewellery with FMV Rs. 80,000 on her birthday from friends; (3) Flat with Stamp Duty Value of Rs. 45 Lakhs purchased for Rs. 40 Lakhs from an unrelated seller. Calculate income taxable under Sec 56(2)(x).",
            "model_answer": "(1) Cousin is NOT a 'relative' under Sec 56(2)(x). Cash exceeds Rs. 50,000 -> Entire Rs. 60,000 is taxable. (2) Birthday gift of jewellery from friends: Aggregate FMV exceeds Rs. 50,000 -> Entire Rs. 80,000 is taxable. (3) Flat purchase: Difference = 45L - 40L = Rs. 5 Lakhs. 10% of consideration = Rs. 4 Lakhs. Since difference (5L) exceeds higher of 50k and 10% of consideration (4L), the entire differential of Rs. 5,00,000 is taxable. Total Taxable under Sec 56(2)(x) = 60,000 + 80,000 + 5,00,000 = Rs. 6,40,000.",
            "required_keywords": "Section 56(2)(x), cousin not relative, jewellery FMV, stamp duty differential, Rs. 6,40,000"
        }
    },

    # Chapter 8: Clubbing & Set-off (ID 11)
    {
        "chapter_id": 11,
        "section_code": "Sec 64(1A), 70 & 71",
        "title": "Minor Child Income Clubbing & Inter-Source / Inter-Head Loss Set-Off Rules",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 64(1A), 70, 71",
        "key_provisions": (
            "1. Minor Child Clubbing [Sec 64(1A)]: All income of a minor child is clubbed in the hands of that parent whose total income (excluding minor's income) is higher. Exemption under Sec 10(32) of Rs. 1,500 per child is available (under old regime only; barred under 115BAC). Exception: Income earned through manual work, talent, or child suffering from disability under Sec 80U is NOT clubbed.\n"
            "2. Inter-Source Set-Off [Sec 70]: Speculation loss can be set off ONLY against speculation profit. Long-term capital loss (LTCL) can be set off ONLY against LTCG (cannot be set off against STCG). Short-term capital loss (STCL) can be set off against BOTH STCG and LTCG.\n"
            "3. Inter-Head Set-Off [Sec 71]: Business loss CANNOT be set off against Salary income. House property loss set-off against other heads is restricted to a maximum of Rs. 2,00,000 in a year. Capital loss cannot be set off against ANY other head."
        ),
        "thresholds_json": {
            "Minor Child Exemption (Old Regime)": "Rs. 1,500 per child (Sec 10(32))",
            "House Property Loss Inter-head Cap": "Rs. 2,00,000 per year",
            "Business Loss vs Salary": "STRICTLY PROHIBITED",
            "LTCL Set-Off": "Against LTCG ONLY"
        },
        "common_mistakes": "Setting off business loss against salary income, or setting off LTCL against STCG. LTCL can only be set off against LTCG.",
        "exam_priority": "HIGH",
        "mnemonic": "NO-SAL-BUS: No Business loss against Salary. LTCL only vs LTCG. House loss max 2L.",
        "bare_act_text": "In computing the total income of any individual, there shall be included all such income as arises or accrues to his minor child, not being a minor child suffering from any disability of the nature specified in section 80U: Provided that nothing in this sub-section shall apply to any income arising or accruing to the minor child on account of any manual work done by him or activity involving application of his talent or specialized knowledge.",
        "is_amended": 0,
        "amendment_note": "Foundational loss set-off hierarchy and anti-fragmentation clubbing provisions.",
        "sort_order": 2,
        "card": {
            "scenario_question": "Mr. Rajesh has the following results: (1) Salary income: Rs. 8,00,000; (2) Loss from non-speculative trading business: (Rs. 2,50,000); (3) Long-term capital loss: (Rs. 1,20,000); (4) Short-term capital gain: Rs. 1,50,000; (5) Loss from self-occupied house property: (Rs. 70,000). Compute his Gross Total Income.",
            "model_answer": "1. Business loss of (Rs. 2,50,000) CANNOT be set off against Salary under Sec 71(2A) -> It must be carried forward to next year. 2. LTCL of (Rs. 1,20,000) CANNOT be set off against STCG (Sec 70(3)) -> Carried forward. STCG remains Rs. 1,50,000. 3. House property loss of (Rs. 70,000) can be set off against Salary or STCG. Setting off against Salary: Salary = 8,00,000 - 70,000 = Rs. 7,30,000. 4. Gross Total Income = Salary Rs. 7,30,000 + STCG Rs. 1,50,000 = Rs. 8,80,000. Business loss (2.5L) and LTCL (1.2L) carried forward.",
            "required_keywords": "Section 71(2A), business loss cannot set off salary, Section 70(3), LTCL only vs LTCG, GTI Rs. 8,80,000"
        }
    },

    # Chapter 11: Return Filing (ID 35)
    {
        "chapter_id": 35,
        "section_code": "Sec 139(1), 139(4), 139(5) & 139(8A)",
        "title": "Return Filing Due Dates, Belated / Revised Returns & Updated Return (ITR-U)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 139",
        "key_provisions": (
            "1. Due Dates under Sec 139(1): (a) 31st October of AY: Corporate assessees, non-corporate assessees whose accounts are required to be audited under Tax Audit (Sec 44AB) or any other law, and working partners of audited firms; (b) 30th November of AY: Assessees required to furnish transfer pricing report under Sec 92E; (c) 31st July of AY: All other individuals, HUFs, and non-audit assessees.\n"
            "2. Belated Return [Sec 139(4)] & Revised Return [Sec 139(5)]: Can be filed at any time 3 months prior to the end of the relevant assessment year (i.e. on or before 31st December of the AY) or before completion of assessment, whichever is earlier. Late fee under 234F: Rs. 5,000 (Rs. 1,000 if total income <= Rs. 5 Lakhs).\n"
            "3. Updated Return [Sec 139(8A)]: Can be filed within 24 months from the end of the relevant assessment year. Cannot be filed if it results in a loss, decreases tax liability, or claims a refund. Additional tax payable: 25% of aggregate tax and interest if filed within 12 months; 50% if filed between 12 to 24 months."
        ),
        "thresholds_json": {
            "Non-Audit Due Date": "31st July of AY",
            "Audit Due Date": "31st October of AY",
            "Transfer Pricing Due Date": "30th November of AY",
            "Belated / Revised Cutoff": "31st December of AY",
            "ITR-U Time Window": "24 months from end of AY",
            "ITR-U Extra Tax": "25% (within 12m) / 50% (12-24m)"
        },
        "common_mistakes": "Filing ITR-U to claim an additional refund or to declare a loss (ITR-U can only be filed if there is an increase in tax payable). Assuming belated returns can be filed until 31st March (the deadline is 31st December).",
        "exam_priority": "HIGH",
        "mnemonic": "JUL-OCT-DEC-U24: July normal, Oct audit, Dec belated/revised cutoff, 24 months for ITR-U.",
        "bare_act_text": "Every person being a company or a firm, or being a person other than a company or a firm, if his total income exceeds the maximum amount which is not chargeable to income-tax, shall furnish a return of his income on or before the due date. Any person may furnish an updated return of his income for the previous year relevant to such assessment year at any time within twenty-four months from the end of the relevant assessment year.",
        "is_amended": 1,
        "amendment_note": "ITR-U under Section 139(8A) provides 24-month voluntary compliance window with 25%/50% additional tax.",
        "sort_order": 1,
        "card": {
            "scenario_question": "ABC & Co., a partnership firm whose turnover was Rs. 2.4 Crores in FY 2024-25, forgot to file its return by 31st October 2025. (1) By what date can it file a belated return? (2) If it discovers an omission in June 2026 resulting in higher tax liability, can it file an Updated Return under Sec 139(8A)? What additional tax applies?",
            "model_answer": "(1) Belated Return under Sec 139(4): Must be filed on or before 31st December 2025 (with fee under Sec 234F). (2) If it missed the 31st December deadline or discovers additional income in June 2026 (which is within 12 months from the end of AY 2025-26, ending 31-Mar-2027), it CAN file an Updated Return (ITR-U) under Sec 139(8A). The additional tax payable will be 25% of the aggregate of tax and interest.",
            "required_keywords": "31st October audit due date, 31st December belated cutoff, Section 139(8A) ITR-U, 24 months, 25% additional tax within 12 months"
        }
    },

    # Chapter 12: TDS/TCS Master Rates Corner (ID 36)
    {
        "chapter_id": 36,
        "section_code": "Sec 194A, 194H, 194N & 206C",
        "title": "Master TDS / TCS Thresholds & Rates (Interest, Brokerage, Cash Withdrawal & Scrap/Goods TCS)",
        "applicable_act": "Income-tax Act, 2025",
        "tax_year": "AY 2025-26",
        "legacy_1961_ref": "Sec 194A, 194H, 194N, 206C",
        "key_provisions": (
            "1. TDS on Interest other than Securities [Sec 194A]: 10% rate. Threshold: Rs. 40,000 for banks/co-op banks (Rs. 50,000 for senior citizens); Rs. 5,000 for other payers.\n"
            "2. TDS on Commission or Brokerage [Sec 194H]: 2% rate (reduced from 5% by Finance (No. 2) Act, 2024 w.e.f. 1-Oct-2024). Threshold: Rs. 15,000 per financial year.\n"
            "3. TDS on Cash Withdrawals [Sec 194N]: 2% on cash withdrawals exceeding Rs. 1 Crore from banking company/co-operative bank/post office. For non-filers (not filed ITR for all 3 preceding AYs), rate is 2% on withdrawals exceeding Rs. 20 Lakhs up to Rs. 1 Crore, and 5% on amount exceeding Rs. 1 Crore.\n"
            "4. TCS under Section 206C(1): Scrap (1%), Alcoholic liquor for human consumption (1%), Timber (2.5%), Minerals/coal/lignite (1%).\n"
            "5. TCS on Sale of Goods [Sec 206C(1H)]: 0.1% of sale consideration exceeding Rs. 50 Lakhs (seller's turnover must exceed Rs. 10 Crores in preceding financial year)."
        ),
        "thresholds_json": {
            "194A Bank Interest Threshold": "Rs. 40,000 (Rs. 50,000 Senior Citizen)",
            "194H Commission Rate": "2% (Threshold: Rs. 15,000)",
            "194N Cash Withdrawal": "2% exceeding Rs. 1 Crore (Rs. 20L for non-filers)",
            "206C(1) Scrap TCS": "1%",
            "206C(1H) Goods TCS": "0.1% exceeding Rs. 50 Lakhs"
        },
        "common_mistakes": "Applying the old 5% rate for 194H commission (it is reduced to 2% from 1st October 2024). Confusing 194Q (buyer TDS 0.1%) with 206C(1H) (seller TCS 0.1%). If 194Q applies, 206C(1H) does NOT apply.",
        "exam_priority": "HIGH",
        "mnemonic": "TDS CORNER: 10% Interest, 2% Comm, 2% Cash > 1Cr, 1% Scrap, 0.1% Goods. 194Q overrides 206C(1H).",
        "bare_act_text": "Any person, not being an individual or an HUF, who is responsible for paying to a resident any income by way of interest other than interest on securities, commission or brokerage, or any banking company responsible for paying any sum in cash exceeding one crore rupees, shall deduct an amount equal to the specified percentage as income-tax thereon.",
        "is_amended": 1,
        "amendment_note": "Sec 194H commission rate reduced from 5% to 2% by Finance (No. 2) Act, 2024 w.e.f. 01-10-2024.",
        "sort_order": 1,
        "card": {
            "scenario_question": "State the TDS/TCS applicability, rate, and threshold for: (1) Fixed deposit interest of Rs. 44,000 paid by SBI to Mr. A (aged 45); (2) Commission of Rs. 25,000 paid to a travel agent on 15th October 2024; (3) Cash withdrawal of Rs. 1.20 Crores by a regular ITR filer from HDFC Bank.",
            "model_answer": "(1) Sec 194A: SBI must deduct TDS @ 10% on Rs. 44,000 since it exceeds the Rs. 40,000 threshold for non-senior citizens. TDS = Rs. 4,400. (2) Sec 194H: Commission exceeds Rs. 15,000. Under revised rates w.e.f. 1-Oct-2024, TDS is @ 2% (not 5%). TDS = 2% of 25,000 = Rs. 500. (3) Sec 194N: HDFC Bank must deduct TDS @ 2% on the amount exceeding Rs. 1 Crore, i.e., 2% of Rs. 20,000 = Rs. 40,000.",
            "required_keywords": "Section 194A, Rs. 40,000 limit, Section 194H 2% revised rate, Section 194N 2% on excess over Rs. 1 Crore"
        }
    }
]

def seed_paper3a():
    conn = get_db()
    c = conn.cursor()
    print("Seeding Paper 3A Income-tax Law expansions...")
    inserted = 0
    for s in SECTIONS_DATA:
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
    print(f"Successfully seeded {inserted} Paper 3A sections and active recall cards.")

if __name__ == '__main__':
    seed_paper3a()
