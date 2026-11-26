"""
apply_pedagogical_and_speech_fixes.py
1. Updates Sec 2(85) with clean 10 Crore / 100 Crore limits and Bare Act text.
2. Populates bare_act_text for core Corporate Law and Income Tax sections.
"""

import sqlite3
import json

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()

# 1. Update Sec 2(85) Small Company
c.execute("""
UPDATE sections 
SET 
    title = 'Definition of Small Company',
    bare_act_text = 'Section 2(85) of the Companies Act, 2013:\n"small company" means a company, other than a public company,—\n(i) paid-up share capital of which does not exceed fifty lakh rupees or such higher amount as may be prescribed which shall not be more than ten crore rupees; and\n(ii) turnover of which as per profit and loss account for the immediately preceding financial year does not exceed two crore rupees or such higher amount as may be prescribed which shall not be more than one hundred crore rupees:\n\nProvided that nothing in this clause shall apply to—\n(A) a holding company or a subsidiary company;\n(B) a company registered under section 8; or\n(C) a company or body corporate governed by any special Act.',
    key_provisions = 'Statutory Analysis & Conditions:\n1. Private Company Only: A public company can never qualify as a small company.\n2. Capital Ceiling: Paid-up share capital cannot exceed 10 Crore rupees.\n3. Turnover Ceiling: Turnover as per preceding financial year cannot exceed 100 Crore rupees.\n4. Both criteria must be satisfied together.\n5. Ineligible Entities: Holding companies, subsidiary companies, Section 8 charitable companies, and statutory corporations are strictly excluded.',
    mnemonic = 'Small Company Rule: Private company only! Paid-up capital max 10 Crore rupees AND Turnover max 100 Crore rupees! Holding, Subsidiary and Section 8 are completely barred!',
    thresholds_json = '{"Paid-up Capital": "Max 10 Crore Rupees", "Turnover": "Max 100 Crore Rupees", "Entity Type": "Private Company Only"}',
    common_mistakes = 'ICAI Exam Trap: If a private company is a holding or subsidiary company of any other company, it CANNOT be a small company, even if capital is 1 Lakh and turnover is 10 Lakhs!'
WHERE section_code = 'Sec 2(85)'
""")

# 2. Update Sec 135 CSR
c.execute("""
UPDATE sections
SET
    bare_act_text = 'Section 135(1) of the Companies Act, 2013:\nEvery company having net worth of rupees five hundred crore or more, or turnover of rupees one thousand crore or more or a net profit of rupees five crore or more during the immediately preceding financial year shall constitute a Corporate Social Responsibility Committee of the Board consisting of three or more directors, out of which at least one director shall be an independent director.\n\nSection 135(5):\nThe Board of every company shall ensure that the company spends, in every financial year, at least two per cent of the average net profits of the company made during the three immediately preceding financial years.',
    thresholds_json = '{"Net Worth": "500 Crore Rupees", "Turnover": "1000 Crore Rupees", "Net Profit": "5 Crore Rupees", "CSR Spend Rate": "2 Percent of Average Net Profit"}'
WHERE section_code = 'Sec 135'
""")

# 3. Update Sec 42 Private Placement
c.execute("""
UPDATE sections
SET
    bare_act_text = 'Section 42(2) of the Companies Act, 2013:\nA private placement offer or invitation shall not be made to more than two hundred persons in the aggregate in a financial year, excluding qualified institutional buyers and employees of the company being offered securities under a scheme of employees stock option.\n\nSection 42(6):\nA company making an offer or invitation shall allot its securities within sixty days from the date of receipt of the application money and if the company is not able to allot the securities within that period, it shall repay the application money to the subscribers within fifteen days from the date of completion of sixty days and if the company fails to repay the application money, it shall be liable to repay that money with interest at the rate of twelve per cent per annum from the expiry of the sixtieth day.',
    thresholds_json = '{"Maximum Persons": "200 in a Financial Year", "Allotment Window": "60 Days from Receipt", "Refund Window": "15 Days after 60 Days", "Delayed Interest": "12 Percent per annum"}'
WHERE section_code = 'Sec 42'
""")

# 4. Update Sec 123 Dividend
c.execute("""
UPDATE sections
SET
    bare_act_text = 'Section 123(1) of the Companies Act, 2013:\nNo dividend shall be declared or paid by a company for any financial year except—\n(a) out of the profits of the company for that year arrived at after providing for depreciation, or out of the profits of the company for any previous financial year or years arrived at after providing for depreciation and remaining undistributed, or out of both;\n(b) out of moneys provided by the Central Government or a State Government for the payment of dividend by the company in pursuance of a guarantee given by that Government.\n\nSection 123(4):\nThe amount of the dividend, including interim dividend, shall be deposited in a scheduled bank in a separate account within five days from the date of declaration of such dividend.',
    thresholds_json = '{"Max Withdrawal from Reserves": "10 Percent of Paid-up Capital and Free Reserves", "Residual Reserves": "Min 15 Percent of Capital", "Bank Deposit Window": "5 Days from Declaration"}'
WHERE section_code = 'Sec 123'
""")

# 5. Update Sec 139 Auditor Appointment
c.execute("""
UPDATE sections
SET
    bare_act_text = 'Section 139(1) of the Companies Act, 2013:\nEvery company shall, at the first annual general meeting, appoint an individual or a firm as an auditor who shall hold office from the conclusion of that meeting till the conclusion of its sixth annual general meeting and thereafter till the conclusion of every sixth meeting.\n\nSection 139(2):\nNo listed company or companies as may be prescribed shall appoint or re-appoint—\n(a) an individual as auditor for more than one term of five consecutive years; and\n(b) an audit firm as auditor for more than two terms of five consecutive years.\nProvided that an individual or an audit firm who has completed term shall not be eligible for re-appointment in the same company for five years from the completion of such term.',
    thresholds_json = '{"Individual Auditor Term": "1 Term of 5 Consecutive Years", "Audit Firm Term": "2 Terms of 5 Consecutive Years", "Cooling Period": "5 Years"}'
WHERE section_code = 'Sec 139'
""")

conn.commit()
conn.close()
print("✅ Database statutory text and threshold fixes successfully applied.")
