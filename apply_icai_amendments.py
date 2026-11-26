"""
apply_icai_amendments.py
Directly applies the official ICAI Corrigendum / Amendments for Corporate & Other Laws (2025-2026 notifications):
1. Sec 2(85) Small Company: Rule 2(1)(t) substituted by G.S.R 880(E) dated 1st Dec 2025 -> Prescribed Capital <= 10 Cr and Turnover <= 100 Cr.
2. Sec 134 & Rule 8 Accounts: G.S.R 357(E) -> Sexual harassment (received, disposed, pending > 90 days) + Maternity Benefit Act statement + e-Forms.
3. Sec 135 & Schedule VII CSR: G.S.R 415(E) & 416(E) dated 27th May 2026 -> Zero Coupon Zero Principal (ZCZP) instruments on Social Stock Exchange (max 10% of CSR spend).
4. Sec 143(12) Fraud Reporting: G.S.R 359(E) dated 30th May 2025 -> Electronic filing in Form ADT-4 (registered post omitted).
"""

import sqlite3
import json

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()

# Ensure is_amended column exists in sections
cols = [col[1] for col in c.execute("PRAGMA table_info(sections)")]
if "is_amended" not in cols:
    c.execute("ALTER TABLE sections ADD COLUMN is_amended INTEGER DEFAULT 0")
if "amendment_note" not in cols:
    c.execute("ALTER TABLE sections ADD COLUMN amendment_note TEXT")

# 1. Update Sec 2(85) Small Company
c.execute("""
UPDATE sections
SET 
    title = 'Definition of Small Company [AMENDED: 10 Cr / 100 Cr]',
    is_amended = 1,
    amendment_note = 'Notification G.S.R 880(E) dated 1st Dec 2025: Rule 2(1)(t) of Companies (Specification of definition details) Rules substituted. The prescribed limits for small company are now Paid-up Capital not exceeding 10 Crore rupees and Turnover not exceeding 100 Crore rupees. (Old limits of 4 Cr / 40 Cr superseded).',
    bare_act_text = 'Section 2(85) of the Companies Act, 2013 read with Rule 2(1)(t) of Companies (Specification of definition details) Amendment Rules, 2025:\n\n"small company" means a company, other than a public company,—\n(i) paid-up share capital of which does not exceed fifty lakh rupees or such higher amount as may be prescribed which shall not be more than ten crore rupees; and\n(ii) turnover of which as per profit and loss account for the immediately preceding financial year does not exceed two crore rupees or such higher amount as may be prescribed which shall not be more than one hundred crore rupees:\n\nProvided that nothing in this clause shall apply to—\n(A) a holding company or a subsidiary company;\n(B) a company registered under section 8; or\n(C) a company or body corporate governed by any special Act.\n\nAS AMENDED BY NOTIFICATION G.S.R 880(E) DATED 1ST DECEMBER 2025:\nRule 2(1)(t): Paid up capital and turnover of the small company shall not exceed rupees ten crores and rupees one hundred crores respectively.',
    key_provisions = 'LATEST STATUTORY PROVISIONS (Post 1st Dec 2025 Amendment):\n1. Only a Private Company: A public company can never be a small company.\n2. Prescribed Paid-up Share Capital: Maximum 10 Crore Rupees (amended from 4 Cr).\n3. Prescribed Turnover (Preceding FY): Maximum 100 Crore Rupees (amended from 40 Cr).\n4. BOTH conditions must be satisfied simultaneously.\n5. Non-applicability: Holding company, subsidiary company, Section 8 company, or body corporate governed by special Act.',
    thresholds_json = '{"Paid-up Capital Limit": "Max 10 Crore Rupees", "Turnover Limit": "Max 100 Crore Rupees", "Notification": "G.S.R 880(E) dt 01-12-2025", "Eligible Entity": "Private Company Only"}',
    mnemonic = 'Small Company Rule (Amended): Capital max 10 Crore rupees AND Turnover max 100 Crore rupees! Private company only! Holding, Subsidiary and Section 8 can NEVER be small!',
    common_mistakes = 'ICAI Exam Trap: If a private company has capital of 2 Crores and turnover of 30 Crores, but it is a subsidiary of another private company, it CANNOT be a small company! Status is completely denied.'
WHERE section_code = 'Sec 2(85)'
""")

# 2. Update Sec 134 Board Report Disclosures
c.execute("""
UPDATE sections
SET 
    title = 'Financial Statements, Board Report and Mandatory Disclosures [AMENDED]',
    is_amended = 1,
    amendment_note = 'Notification G.S.R 357(E) dated 30th May 2025: Board Report must now include details of Sexual Harassment complaints (received, disposed, pending > 90 days) and Maternity Benefit Act compliance. e-Forms AOC-1 & AOC-2 substituted. e-Form Extract of Board & Audit Report required under Rule 12(1C).',
    bare_act_text = 'Section 134 read with Companies (Accounts) Rules, 2014 as amended by G.S.R 357(E) effective 14th July 2025:\n\n1. In Rule 8(5)(x), Board Report must state details of sexual harassment:\n   (a) number of complaints received in the year;\n   (b) number of complaints disposed off during the year; and\n   (c) number of cases pending for more than ninety days.\n2. In Rule 8(5)(xiii), statement by the company regarding compliance with Maternity Benefit Act, 1961.\n3. Rule 12(1C): Along with AOC-4, company must file e-Form Extract of Board Report and Extract of Auditor Report (Standalone & Consolidated).',
    key_provisions = 'Key Requirements & Latest Disclosures in Board Report:\n- Signed by Chairperson (if authorized by Board) OR by two directors including MD (and CEO, CFO, CS wherever appointed).\n- Mandatory disclosure of POSH complaints: Received, Disposed, and Pending for more than 90 days.\n- Statement of compliance with Maternity Benefit Act, 1961.\n- Form AOC-1 & AOC-2 are now e-Form AOC-1 and e-Form AOC-2.',
    thresholds_json = '{"POSH Pending Threshold": "Pending for > 90 Days", "Filing Format": "e-Form AOC-1 and e-Form AOC-2", "Extract Requirement": "e-Form Extract of Board and Auditor Report"}',
    mnemonic = 'Board Report Disclosures: Signed by 2 Directors (including MD) + POSH 90-day pending count + Maternity Benefit statement + e-Forms!'
WHERE section_code = 'Sec 134' OR title LIKE '%Board Report%'
""")

# 3. Update Sec 135 CSR for Social Stock Exchange & ZCZP Instruments
c.execute("""
UPDATE sections
SET 
    title = 'Corporate Social Responsibility (CSR) & ZCZP Instruments [AMENDED]',
    is_amended = 1,
    amendment_note = 'Notification G.S.R 415(E) & 416(E) dated 27th May 2026: Companies can now implement CSR through Zero Coupon Zero Principal (ZCZP) instruments issued by NPOs registered on Social Stock Exchange (SSE). Schedule VII Item (xiii) added. Capped at 10% of total CSR spend.',
    bare_act_text = 'Section 135 read with CSR Amendment Rules, 2026 and Schedule VII Item (xiii):\n\nRule 4A: CSR implementation through zero coupon zero principal instrument:\n(1) A company may carry out CSR activities through zero coupon zero principal instrument:\nProvided that expenditure incurred shall NOT exceed 10% of total CSR expenditure of such company for that financial year.\n(2) Company subscribing to ZCZP is EXEMPTED from undertaking impact assessment for that project.\n(3) NPO issuing ZCZP must undertake project of duration not more than 3 succeeding financial years.\nSchedule VII Item (xiii): "Subscription to zero coupon zero principal instruments on Social Stock Exchange."',
    key_provisions = 'LATEST CSR AMENDMENTS (Effective May 2026):\n1. Applicability: Net Worth >= 500 Cr, Turnover >= 1000 Cr, Net Profit >= 5 Cr.\n2. Mandatory Spend: 2% of average net profit of 3 preceding FYs.\n3. NEW CSR AVENUE: Subscription to Zero Coupon Zero Principal (ZCZP) instruments on Social Stock Exchange (Schedule VII Item xiii).\n4. CEILING ON ZCZP: Cannot exceed 10% of total CSR expenditure for the year.\n5. BENEFIT: Exempted from mandatory impact assessment for that project!\n6. NPO Project Duration: Maximum 3 succeeding financial years.',
    thresholds_json = '{"Net Worth": "500 Crore Rupees", "Turnover": "1000 Crore Rupees", "Net Profit": "5 Crore Rupees", "CSR Spend Rate": "2 Percent of Avg Net Profit", "ZCZP Instrument Cap": "Max 10 Percent of CSR Expenditure", "ZCZP Project Duration": "Max 3 Financial Years"}',
    mnemonic = 'CSR Master Rule: 500 Net Worth / 1000 Turnover / 5 Net Profit! Spend 2%! NEW: ZCZP on Social Stock Exchange capped at 10% with Zero Impact Assessment!'
WHERE section_code = 'Sec 135'
""")

# 4. Update Sec 143(12) Fraud Reporting - 100% Electronic Filing
c.execute("""
UPDATE sections
SET 
    title = 'Powers, Duties of Auditors and Fraud Reporting [AMENDED: Electronic ADT-4]',
    is_amended = 1,
    amendment_note = 'Notification G.S.R 359(E) dated 30th May 2025: In Rule 13(2)(d), the fraud report shall be filed ELECTRONICALLY in Form ADT-4 with MCA. Physical submission by registered post or speed post is completely OMITTED.',
    bare_act_text = 'Section 143(12) read with Rule 13 of Companies (Audit and Auditors) Rules, 2014 as amended by Notification G.S.R 359(E):\n\nIn rule 13, in sub-rule (2), for clause (d), the following shall be substituted:\n"(d) the report shall be filed electronically in form ADT-4."\nClauses (e) and (f) requiring physical registered post / speed post in sealed cover are OMITTED.',
    key_provisions = 'FRAUD REPORTING (Section 143(12) read with Rule 13 Amended):\n1. Threshold: Fraud involving 1 Crore rupees or more against the company by its officers/employees.\n2. Procedure:\n   - Report to Board/Audit Committee within 2 days seeking reply within 45 days.\n   - On receiving reply (or after 45 days), file report ELECTRONICALLY in Form ADT-4 with the Central Government (MCA) within 15 days.\n3. Physical post requirements have been completely abolished in favor of 100% electronic filing in Form ADT-4.',
    thresholds_json = '{"Fraud Threshold": "1 Crore Rupees or More", "Report to Board": "Within 2 Days", "Board Reply Window": "45 Days", "Filing with Central Govt": "Within 15 Days", "Filing Mode": "100 Percent Electronic Form ADT-4"}',
    mnemonic = 'Fraud 143(12): 1 Crore or more = 2 days to Board, 45 days reply, 15 days ELECTRONIC Form ADT-4 to Central Government!'
WHERE section_code = 'Sec 143' OR section_code = 'Sec 143(12)'
""")

conn.commit()
conn.close()
print("🎉 All 4 Official ICAI Corrigendum Amendments (G.S.R 880(E), G.S.R 357(E), G.S.R 415/416(E), G.S.R 359(E)) successfully applied into artharecall.db!")
