"""
seed_ch1_paper2.py
Populates Chapter 1 (Preliminary & Key Definitions) of Paper 2 (Corporate & Other Laws, Companies Act 2013)
with the complete 15-provision statutory corpus and active recall cards.
"""

import sqlite3
import json

def seed_chapter_1():
    conn = sqlite3.connect("artharecall.db")
    c = conn.cursor()

    # Get Chapter 1 id for PAPER_2
    c.execute("""
    SELECT ch.id FROM chapters ch
    JOIN subjects sub ON ch.subject_id = sub.id
    WHERE sub.paper_code = 'PAPER_2' AND ch.chapter_number = 1
    """)
    ch_row = c.fetchone()
    if not ch_row:
        print("ERROR: Chapter 1 of Paper 2 not found!")
        conn.close()
        return
    chapter_id = ch_row[0]
    print(f"Found Chapter 1 (Paper 2) with ID: {chapter_id}")

    provisions = [
        {
            "section_code": "Sec 1",
            "title": "Short Title, Extent, Commencement and Application of Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 1 of the Companies Act, 2013:\n"
                "(1) This Act may be called the Companies Act, 2013.\n"
                "(2) It extends to the whole of India.\n"
                "(3) This section shall come into force at once and the remaining provisions of this Act "
                "shall come into force on such date as the Central Government may, by notification in the Official Gazette, appoint.\n"
                "(4) The provisions of this Act shall apply to—\n"
                "(a) companies incorporated under this Act or under any previous company law;\n"
                "(b) insurance companies, except in so far as the said provisions are inconsistent with the provisions of the Insurance Act, 1938 or the Insurance Regulatory and Development Authority Act, 1999;\n"
                "(c) banking companies, except in so far as the said provisions are inconsistent with the provisions of the Banking Regulation Act, 1949;\n"
                "(d) companies engaged in the generation or supply of electricity, except in so far as the said provisions are inconsistent with the provisions of the Electricity Act, 2003;\n"
                "(e) any other company governed by any special Act for the time being in force, except in so far as the said provisions are inconsistent with the provisions of such special Act; and\n"
                "(f) such body corporate, incorporated by any Act for the time being in force, as the Central Government may, by notification, specify in this behalf, subject to such exceptions, modifications or adaptation, as may be specified in the notification."
            ),
            "key_provisions": (
                "1. Extent: Extends to the whole of India (including Jammu & Kashmir).\n"
                "2. Entities Governed (Sec 1(4)):\n"
                "   - Standard companies incorporated under 2013 Act or previous laws.\n"
                "   - Special sector companies: Banking, Insurance, Electricity, and Special Act companies.\n"
                "3. Conflict Rule: For Insurance, Banking, and Electricity companies, the SPECIAL ACT PREVAILS over the Companies Act in case of any inconsistency.\n"
                "4. Body Corporates: Central Govt has power to notify specific statutory corporations."
            ),
            "thresholds_json": json.dumps({
                "Territorial Extent": "Whole of India",
                "Special Sectors Covered": "Insurance, Banking, Electricity, Special Act Corporations",
                "Rule of Inconsistency": "Special sector statutes prevail over Companies Act"
            }),
            "mnemonic": "B-I-E-S-C: Banking, Insurance, Electricity, Special Act companies, and General Companies (Special Act prevails if inconsistent)!",
            "common_mistakes": (
                "ICAI Exam Trap: Students often assume Companies Act overrules the Banking Regulation Act or Insurance Act. "
                "Remember: If there is an inconsistency, the SPECIAL ACT (Banking Regulation Act / Insurance Act / Electricity Act) "
                "prevails over the Companies Act!"
            ),
            "card_question": "Explain the applicability of the Companies Act, 2013 under Section 1(4) to Banking, Insurance, and Electricity companies.",
            "card_answer": "Section 1(4) applies the Companies Act to companies under 2013 or previous laws, insurance companies (except where inconsistent with Insurance Act 1938/IRDA Act), banking companies (except where inconsistent with Banking Regulation Act 1949), electricity companies (except where inconsistent with Electricity Act 2003), special act companies, and notified bodies corporate. In all specific sector cases, the special legislation prevails over the Companies Act in case of conflict.",
            "card_keywords": "Section 1(4), whole of India, Insurance Act 1938, Banking Regulation Act 1949, Electricity Act 2003, special Act prevails, inconsistent"
        },
        {
            "section_code": "Sec 2(6)",
            "title": "Definition of Associate Company & Significant Influence",
            "item_type": "CLAUSE",
            "sort_order": 2,
            "is_amended": 1,
            "amendment_note": "Amended to define 'significant influence' as control of at least 20% of total voting power (not total share capital) or control of/participation in business decisions under an agreement.",
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(6) of the Companies Act, 2013:\n"
                "'associate company', in relation to another company, means a company in which that other company has a significant influence, "
                "but which is not a subsidiary company of the company having such influence and includes a joint venture company.\n\n"
                "Explanation.—For the purposes of this clause:—\n"
                "(a) the expression 'significant influence' means control of at least twenty per cent. of total voting power, "
                "or control of or participation in business decisions under an agreement;\n"
                "(b) the expression 'joint venture' means a joint arrangement whereby the parties that have joint control of the arrangement "
                "have rights to the net assets of the arrangement."
            ),
            "key_provisions": (
                "1. Two Cumulative Criteria:\n"
                "   - Significant Influence: Control of at least 20% of 'Total Voting Power' OR control of/participation in business decisions under an agreement.\n"
                "   - Non-Subsidiary Status: The company must NOT be a subsidiary company of the investing company.\n"
                "2. Joint Ventures Included: A joint venture arrangement having rights to net assets is explicitly treated as an associate company.\n"
                "3. Total Voting Power Test: Evaluated based on voting power (poll votes), not mere paid-up capital or preference capital without voting rights."
            ),
            "thresholds_json": json.dumps({
                "Minimum Voting Power": "At least 20% (>= 20%)",
                "Alternative Influence Test": "Control or participation in business decisions under an agreement",
                "Includes": "Joint Venture companies",
                "Excludes": "Subsidiary companies (> 50% voting power)"
            }),
            "mnemonic": "ASSOCIATE = 20% Total Voting Power or Business Decision Control under agreement; Must NOT be a Subsidiary!",
            "common_mistakes": (
                "ICAI Exam Trap: 1. Calculating 20% of 'Paid-up Equity Capital' instead of 'Total Voting Power' (post-amendment, the test is Total Voting Power). "
                "2. If voting power exceeds 50%, it becomes a SUBSIDIARY, not an associate company!"
            ),
            "card_question": "Define an 'Associate Company' under Section 2(6) and state the tests for 'significant influence'.",
            "card_answer": "Under Section 2(6), an associate company in relation to another company means a company in which that other company has significant influence, but which is not a subsidiary company, and includes a joint venture company. Significant influence means control of at least 20% of total voting power, or control of or participation in business decisions under an agreement.",
            "card_keywords": "Section 2(6), significant influence, at least 20% total voting power, business decisions under agreement, not a subsidiary, joint venture"
        },
        {
            "section_code": "Sec 2(20)",
            "title": "Definition of Company",
            "item_type": "CLAUSE",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 2(20) of the Companies Act, 2013:\n"
                "'company' means a company incorporated under this Act or under any previous company law."
            ),
            "key_provisions": (
                "1. Meaning: An artificial juridical person incorporated under the Companies Act, 2013 or any earlier Indian company statutes (1956, 1913, etc.).\n"
                "2. Cardinal Characteristics:\n"
                "   - Separate Legal Personality (Salomon v. Salomon & Co. Ltd., Lee v. Lee's Air Farming Ltd.).\n"
                "   - Perpetual Succession (Members may come and members may go, but company continues).\n"
                "   - Limited Liability of members (limited by shares or guarantee).\n"
                "   - Common Seal is optional (Companies Amendment Act 2015).\n"
                "3. Foreign entities are NOT companies under Sec 2(20) unless incorporated under an Indian company enactment."
            ),
            "thresholds_json": json.dumps({
                "Statutory Basis": "Incorporated under 2013 Act or Previous Company Law",
                "Common Seal Requirement": "Optional post-2015 amendment",
                "Legal Status": "Artificial Juridical Entity with Perpetual Succession"
            }),
            "mnemonic": "C-P-S-L: Company = Creation of law, Perpetual succession, Separate entity, Limited liability!",
            "common_mistakes": (
                "ICAI Exam Trap: An entity incorporated outside India is a 'Foreign Company' under Sec 2(42) or a 'Body Corporate' under Sec 2(11), "
                "but NOT a 'Company' under Section 2(20)!"
            ),
            "card_question": "What is the statutory definition of a 'Company' under Section 2(20), and does it include foreign incorporated companies?",
            "card_answer": "Under Section 2(20), 'company' means a company incorporated under the Companies Act 2013 or under any previous company law. It does NOT include foreign companies incorporated outside India, which are classified as foreign companies under Section 2(42) or bodies corporate under Section 2(11).",
            "card_keywords": "Section 2(20), incorporated under this Act, previous company law, artificial juridical person, excludes foreign companies"
        },
        {
            "section_code": "Sec 2(41)",
            "title": "Definition of Financial Year (Uniform 31st March & Alignment Exception)",
            "item_type": "CLAUSE",
            "sort_order": 4,
            "is_amended": 1,
            "amendment_note": "Power to allow a different financial year for foreign consolidation shifted from NCLT (Tribunal) to Central Government (delegated to Regional Director).",
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(41) of the Companies Act, 2013:\n"
                "'financial year', in relation to any company or body corporate, means the period ending on the 31st day of March every year, "
                "and where it has been incorporated on or after the 1st day of January of a year, the period ending on the 31st day of March "
                "of the following year, in respect whereof financial statement of the company or body corporate is made up:\n\n"
                "Provided that where a company or body corporate, which is a holding company or a subsidiary or associate company of a company "
                "incorporated outside India and is required to follow a different financial year for consolidation of its accounts outside India, "
                "the Central Government may, on an application made by that company or body corporate in such form and manner as may be prescribed, "
                "allow any period as its financial year, whether or not that period is a year."
            ),
            "key_provisions": (
                "1. Uniform Year End: Every company must follow a financial year ending on 31st March.\n"
                "2. First Financial Year Rule for New Incorporations:\n"
                "   - Incorporated between 1st January and 31st March: First FY ends on 31st March of the FOLLOWING calendar year (can extend up to 15 months).\n"
                "   - Incorporated on or before 31st December: First FY ends on 31st March of the SAME financial year.\n"
                "3. Foreign Consolidation Exception: A company that is a holding, subsidiary, or associate of a foreign company may apply to the Central Government (Regional Director) to follow a different financial year (e.g., calendar year Jan-Dec) for consolidation."
            ),
            "thresholds_json": json.dumps({
                "Standard Year-End": "31st March",
                "Incorporation on/after 1st Jan": "First FY ends 31st March of following year (up to 15 months)",
                "Approval Authority for Exemption": "Central Government (Regional Director - RD)"
            }),
            "mnemonic": "FY Rule: Ends 31st March. Jan 1 to Mar 31 incorporation gets bonus year up to next 31st March! Foreign consolidation needs RD nod!",
            "common_mistakes": (
                "ICAI Exam Trap: 1. If incorporated on 15th January 2026, first FY ends on 31st March 2027 (NOT 31st March 2026). "
                "2. Post-amendment, the approval authority for an alternate financial year is the Central Government (Regional Director), "
                "NOT the NCLT (Tribunal)!"
            ),
            "card_question": "Explain the rules governing the first financial year under Section 2(41) for a company incorporated on 10th February 2026, and who can approve a different FY.",
            "card_answer": "Under Section 2(41), since the company was incorporated on or after 1st January (10th February 2026), its first financial year will end on 31st March of the following calendar year, i.e., 31st March 2027. If an Indian holding/subsidiary/associate needs to align with a foreign parent for consolidation, an application must be made to the Central Government (delegated to Regional Director), not the Tribunal.",
            "card_keywords": "Section 2(41), 31st day of March, on or after 1st day of January, following year, Central Government, Regional Director, foreign consolidation"
        },
        {
            "section_code": "Sec 2(42)",
            "title": "Definition of Foreign Company & Electronic Mode Activity",
            "item_type": "CLAUSE",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(42) of the Companies Act, 2013:\n"
                "'foreign company' means any company or body corporate incorporated outside India which—\n"
                "(a) has a place of business in India whether by itself or through an agent, physically or through electronic mode; and\n"
                "(b) conducts any business activity in India in any other manner."
            ),
            "key_provisions": (
                "1. Two Cumulative Tests:\n"
                "   (a) Incorporated outside India; AND\n"
                "   (b) Has a place of business in India (physically or electronically, directly or via agent) AND conducts any business activity in India.\n"
                "2. Electronic Mode Scope (Companies Rules):\n"
                "   - Telemarketing, B2B/B2C transactions, online data sharing, cloud computing, subscriptions, or electronic orders.\n"
                "   - Servers do not need to be located inside India.\n"
                "3. Mere ownership of shares in an Indian company or occasional overseas supplies does NOT make a foreign incorporated entity a 'Foreign Company' under Sec 2(42)."
            ),
            "thresholds_json": json.dumps({
                "Incorporation": "Outside India",
                "Place of Business": "Physical or Electronic mode (by self or agent)",
                "Conduct": "Must conduct business activity in India",
                "Governing Law": "Companies Act Chapter XXII (Sec 379-393)"
            }),
            "mnemonic": "FOREIGN CO = Incorporated Outside India + Place of Business (Physical/Electronic) + Active Business Conducted!",
            "common_mistakes": (
                "ICAI Exam Trap: A foreign entity in Germany merely holding shares in an Indian company is NOT a 'foreign company' "
                "under Sec 2(42) because it lacks a place of business and does not conduct business activity directly in India!"
            ),
            "card_question": "State the twin conditions required under Section 2(42) for an entity to be classified as a 'Foreign Company'.",
            "card_answer": "Under Section 2(42), an entity is a foreign company if: (1) It is incorporated outside India; and (2) It has a place of business in India whether by itself or through an agent, physically or through electronic mode; and conducts any business activity in India in any other manner. Both criteria are cumulative.",
            "card_keywords": "Section 2(42), incorporated outside India, place of business in India, physical or electronic mode, agent, conducts business activity"
        },
        {
            "section_code": "Sec 2(45)",
            "title": "Definition of Government Company & Downstream Subsidiaries",
            "item_type": "CLAUSE",
            "sort_order": 6,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(45) of the Companies Act, 2013:\n"
                "'Government company' means any company in which not less than fifty-one per cent. of the paid-up share capital "
                "is held by the Central Government, or by any State Government or Governments, or partly by the Central Government "
                "and partly by one or more State Governments, and includes a company which is a subsidiary company of a Government company, "
                "as referred to in this clause."
            ),
            "key_provisions": (
                "1. Capital Benchmark: Not less than 51% (>= 51%) of Paid-up Share Capital held by:\n"
                "   - Central Government alone; or\n"
                "   - One or more State Governments alone; or\n"
                "   - Partly by Central Govt and partly by one or more State Governments.\n"
                "2. Downstream Subsidiary Rule: A subsidiary of a Government Company is AUTOMATICALLY deemed to be a Government Company, even if the government directly holds 0% in it!\n"
                "3. Auditor Appointment: Statutory auditors of Government Companies and their subsidiaries are appointed by the Comptroller and Auditor-General of India (CAG) under Sec 139(5)/139(7)."
            ),
            "thresholds_json": json.dumps({
                "Minimum Govt Holding": "Not less than 51% (>= 51%) of Paid-up Share Capital",
                "Qualifying Holders": "Central Govt, State Govt(s), or combination",
                "Downstream Rule": "Subsidiary of a Govt company is deemed a Govt company",
                "Auditor Appointment Authority": "CAG of India (Sec 139(5)/(7))"
            }),
            "mnemonic": "GOVT CO = 51% or more held by CG/SG/Combination + All subsidiaries automatically become Govt Cos!",
            "common_mistakes": (
                "ICAI Exam Trap: 1. Exactly 50% or 50.5% is NOT a government company; it must be 'NOT LESS THAN 51%'. "
                "2. If Govt holds 51% in PSU Ltd, and PSU Ltd holds 60% in Sub Ltd, Sub Ltd is a 100% GOVERNMENT COMPANY subject to CAG audit!"
            ),
            "card_question": "Define Government Company under Section 2(45) and explain the status of a subsidiary of a Government company.",
            "card_answer": "Under Section 2(45), a Government company means any company in which not less than 51% of paid-up share capital is held by Central Government, State Government(s), or partly by CG and SG(s). It explicitly includes any company which is a subsidiary of a Government company. Therefore, all downstream subsidiaries are deemed Government companies.",
            "card_keywords": "Section 2(45), not less than 51%, paid-up share capital, Central Government, State Government, subsidiary of Government company, CAG"
        },
        {
            "section_code": "Sec 2(46)",
            "title": "Definition of Holding Company",
            "item_type": "CLAUSE",
            "sort_order": 7,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 2(46) of the Companies Act, 2013:\n"
                "'holding company', in relation to one or more other companies, means a company of which such companies are subsidiary companies.\n\n"
                "Explanation.—For the purposes of this clause, the expression 'company' includes any body corporate."
            ),
            "key_provisions": (
                "1. Meaning: A company or body corporate that controls one or more subsidiary companies under Section 2(87).\n"
                "2. Body Corporate Scope: Explanation explicitly provides that 'company' includes any body corporate, meaning a foreign parent entity incorporated outside India can be a holding company of an Indian subsidiary.\n"
                "3. Read With: Must be interpreted in conjunction with Section 2(87) (Subsidiary Company)."
            ),
            "thresholds_json": json.dumps({
                "Relationship": "Parent of one or more subsidiaries under Sec 2(87)",
                "Scope": "Includes body corporate incorporated outside India"
            }),
            "mnemonic": "HOLDING CO = Parent entity that owns or controls subsidiaries under Section 2(87)!",
            "common_mistakes": (
                "ICAI Exam Trap: A foreign company incorporated in USA can be a 'Holding Company' of an Indian company because the explanation extends 'company' to any 'body corporate'!"
            ),
            "card_question": "Define a 'Holding Company' under Section 2(46) and explain whether a foreign body corporate can be a holding company.",
            "card_answer": "Under Section 2(46), a holding company, in relation to one or more other companies, means a company of which such companies are subsidiary companies. The Explanation clarifies that 'company' includes any body corporate, thereby allowing a foreign company to be a holding company under the Act.",
            "card_keywords": "Section 2(46), holding company, subsidiary companies, Section 2(87), company includes body corporate, foreign parent"
        },
        {
            "section_code": "Sec 2(52)",
            "title": "Definition of Listed Company & Exclusion of Debt-Listed Private Companies",
            "item_type": "CLAUSE",
            "sort_order": 8,
            "is_amended": 1,
            "amendment_note": "Rule 2A inserted under Section 2(52) proviso: Private companies listing non-convertible debt securities (NCDs) on private placement basis are EXCLUDED and NOT treated as listed companies.",
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(52) of the Companies Act, 2013:\n"
                "'listed company' means a company which has any of its securities listed on any recognised stock exchange:\n"
                "Provided that such class of classes of companies which have listed or intend to list such class of securities, "
                "as may be prescribed in consultation with the Securities and Exchange Board, shall not be considered as listed companies.\n\n"
                "Companies (Specification of definitions details) Rules, 2014 - Rule 2A Exclusions:\n"
                "(a) Public companies which have not listed their equity shares on a recognized stock exchange but have listed their: "
                "(i) non-convertible debt securities issued on private placement basis; or (ii) non-convertible redeemable preference shares;\n"
                "(b) Private companies which have listed their non-convertible debt securities on private placement basis on a recognized stock exchange;\n"
                "(c) Public companies which have not listed their equity shares on a recognized stock exchange but whose equity shares are listed on a stock exchange in a specified foreign jurisdiction."
            ),
            "key_provisions": (
                "1. General Rule: Company having ANY security (equity, preference, debentures) listed on a recognized stock exchange.\n"
                "2. Statutory Exclusion (Rule 2A - High ICAI Priority):\n"
                "   - Private companies that have listed their Non-Convertible Debt Securities (NCDs) on private placement basis are NOT listed companies!\n"
                "   - Public companies with only privately placed NCDs or preference shares listed are NOT listed companies.\n"
                "3. Practical Benefit: Exempts private debt-issuing companies from rigorous listed company regulations (e.g., secretarial audit under Sec 204, independent directors, audit committees)."
            ),
            "thresholds_json": json.dumps({
                "General Rule": "Any security listed on recognized stock exchange",
                "Rule 2A Exclusions": "Private companies with privately placed NCDs; Public companies with unlisted equity and only debt/preference listed",
                "Compliance Relief": "Exempt from listed company governance mandates"
            }),
            "mnemonic": "LISTED CO EXCLUSION: Private company with only listed private NCDs does NOT become a Listed Company!",
            "common_mistakes": (
                "ICAI Exam Trap: ICAI often tests whether a private company issuing and listing debentures on BSE Debt Segment becomes a 'Listed Company'. "
                "The answer is NO! Under Rule 2A read with Sec 2(52) proviso, it is explicitly excluded from being a listed company!"
            ),
            "card_question": "Does a private company that lists its non-convertible debentures on a recognized stock exchange on private placement basis become a 'Listed Company' under Section 2(52)?",
            "card_answer": "No. Under the proviso to Section 2(52) read with Rule 2A of Companies (Specification of definitions details) Rules, private companies which have listed their non-convertible debt securities on private placement basis on a recognized stock exchange shall NOT be considered as listed companies.",
            "card_keywords": "Section 2(52), listed company, proviso, Rule 2A, private placement basis, non-convertible debt securities, NCDs, excluded"
        },
        {
            "section_code": "Sec 2(62)",
            "title": "Definition of One Person Company (OPC) & Eligibility Norms",
            "item_type": "CLAUSE",
            "sort_order": 9,
            "is_amended": 1,
            "amendment_note": "Rule 3 amended: NRI allowed to incorporate OPC; residency threshold in India reduced from 182 days to 120 days in preceding FY; mandatory conversion caps removed.",
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(62) of the Companies Act, 2013:\n"
                "'One Person Company' means a company which has only one person as a member.\n\n"
                "Rule 3 of Companies (Incorporation) Rules, 2014 (as amended):\n"
                "(1) Only a natural person who is an Indian citizen, whether resident in India or otherwise, shall be eligible to incorporate a One Person Company or be a nominee for the sole member.\n"
                "Explanation.—For the purposes of this rule, the term 'resident in India' means a person who has stayed in India for a period of not less than one hundred and twenty days during the immediately preceding financial year.\n"
                "(2) A natural person shall not be member of more than a One Person Company at any given time and the said person shall not be a nominee in more than one such company.\n"
                "(3) Where a natural person, being member in One Person Company becomes a member in another such company by virtue of his being a nominee, he shall meet the eligibility criteria within a period of one hundred and eighty days.\n"
                "(4) No minor shall become member or nominee of the One Person Company or can hold share with beneficial interest.\n"
                "(5) Such company cannot be incorporated or converted into a company under section 8 of the Act or carry out non-banking financial investment activities."
            ),
            "key_provisions": (
                "1. Definition: A private company with strictly one member.\n"
                "2. Eligibility for Member & Nominee:\n"
                "   - Natural person + Indian citizen.\n"
                "   - Resident in India OR Non-Resident Indian (NRI).\n"
                "   - Resident criterion: Stayed in India for >= 120 days during the immediately preceding FY (reduced from 182 days).\n"
                "3. One OPC Rule: One person can form only 1 OPC and be nominee in 1 OPC. If becoming member in 2nd OPC via nomination, must rectify within 180 days.\n"
                "4. Directors: Minimum 1 director, maximum 15 directors (one member can have multiple directors).\n"
                "5. Prohibitions: Minor cannot be member/nominee; cannot convert into Section 8; cannot carry out NBFC activities."
            ),
            "thresholds_json": json.dumps({
                "Member Count": "Strictly 1 Member",
                "Director Limits": "Minimum 1, Maximum 15 directors",
                "Residency Condition": "At least 120 days in preceding FY (NRI permitted)",
                "Rectification Window": "180 days if becoming member of 2 OPCs",
                "Prohibitions": "No minors, No Section 8 conversion, No NBFC activities"
            }),
            "mnemonic": "OPC = 1 Citizen, 120 Days Residency, 1 OPC at a time, Nominee in INC-3, No Section 8 or NBFC!",
            "common_mistakes": (
                "ICAI Exam Trap: 1. Writing that NRIs cannot form an OPC (Rule 3 amended allows NRIs, subject to 120 days stay in preceding FY). "
                "2. Believing an OPC can have only 1 director (OPC has 1 member, but can appoint up to 15 directors!). "
                "3. Minors cannot be members or nominees under any circumstances."
            ),
            "card_question": "Explain the eligibility conditions for a member and nominee of a One Person Company (OPC) under Rule 3, including residency norms.",
            "card_answer": "Under Section 2(62) and Rule 3 of Companies (Incorporation) Rules, only a natural person who is an Indian citizen (resident or otherwise) can incorporate an OPC or be a nominee. 'Resident' means staying in India for at least 120 days in the immediately preceding financial year. A person can be member in only 1 OPC. Minors are barred. OPCs cannot engage in NBFC activities or convert to Section 8.",
            "card_keywords": "Section 2(62), One Person Company, Rule 3, natural person, Indian citizen, 120 days preceding FY, 180 days rectification, no minor, no Section 8"
        },
        {
            "section_code": "Sec 2(68)",
            "title": "Definition of Private Company & The 200 Members Limit",
            "item_type": "CLAUSE",
            "sort_order": 10,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(68) of the Companies Act, 2013:\n"
                "'private company' means a company having a minimum paid-up share capital as may be prescribed, and which by its articles,—\n"
                "(i) restricts the right to transfer its shares;\n"
                "(ii) except in case of One Person Company, limits the number of its members to two hundred:\n"
                "Provided that where two or more persons hold one or more shares in a company jointly, they shall, for the purposes of this clause, be treated as a single member:\n"
                "Provided further that—\n"
                "(A) persons who are in the employment of the company; and\n"
                "(B) persons who, having been formerly in the employment of the company, were members of the company while in that employment "
                "and have continued to be members after the employment ceased,\n"
                "shall not be included in the number of members; and\n"
                "(iii) prohibits any invitation to the public to subscribe for any securities of the company."
            ),
            "key_provisions": (
                "1. Three Mandatory Restrictions in Articles (R-L-P):\n"
                "   (a) Restricts the right to transfer shares;\n"
                "   (b) Limits members to 200 (except OPC);\n"
                "   (c) Prohibits invitation to public to subscribe for any securities.\n"
                "2. Member Counting Rules (Crucial ICAI Trap):\n"
                "   - Joint holders are counted as 1 single member.\n"
                "   - Current employees who are members are EXCLUDED from 200.\n"
                "   - Former employees who were members during employment and continue as members are EXCLUDED from 200.\n"
                "   - Debenture holders / deposit holders are NOT members (not counted).\n"
                "3. Minimum Capital: No minimum paid-up capital prescribed (can be formed with ₹1)."
            ),
            "thresholds_json": json.dumps({
                "Member Limit": "Maximum 200 (excluding employee-members)",
                "Minimum Members": "2 (1 for OPC)",
                "Joint Shareholders": "Treated as 1 single member",
                "Employee Exclusions": "Current employees and former employees who acquired shares during tenure",
                "Public Issue": "Strictly prohibited for all securities"
            }),
            "mnemonic": "PRIVATE CO (R-L-P): Restrict share transfer, Limit members to 200 (exclude employees/past employees; joint=1), Prohibit public invitation!",
            "common_mistakes": (
                "ICAI Exam Trap: 1. Counting debenture holders towards the 200 limit (Debenture holders are creditors, NOT members!). "
                "2. Counting joint holders separately (Always count joint shareholders as ONE). "
                "3. If a past employee acquired shares AFTER leaving employment, they ARE counted in the 200!"
            ),
            "card_question": "Explain the rules for calculating the maximum limit of 200 members in a Private Company under Section 2(68).",
            "card_answer": "Under Section 2(68), a private company limits members to 200. In calculating 200: (1) Joint holders are counted as a single member; (2) Persons in employment of the company who are members are excluded; (3) Persons who were members while in employment and continue to be members after cessation are excluded. Debenture holders are creditors and not counted.",
            "card_keywords": "Section 2(68), private company, 200 members, joint holders as single member, employees excluded, former employees excluded, prohibits public invitation"
        },
        {
            "section_code": "Sec 2(71)",
            "title": "Definition of Public Company & Deemed Public Company Rule",
            "item_type": "CLAUSE",
            "sort_order": 11,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(71) of the Companies Act, 2013:\n"
                "'public company' means a company which—\n"
                "(a) is not a private company; and\n"
                "(b) has a minimum paid-up share capital as may be prescribed:\n"
                "Provided that a company which is a subsidiary of a company, not being a private company, shall be deemed to be public company "
                "for the purposes of this Act even where such subsidiary company continues to be a private company in its articles."
            ),
            "key_provisions": (
                "1. Basic Elements:\n"
                "   - Company which is NOT a private company.\n"
                "   - Minimum 7 members, no maximum limit. Minimum 3 directors.\n"
                "   - Shares are freely transferable.\n"
                "2. DEEMED PUBLIC COMPANY (Sec 2(71) Proviso - ICAI Favorite):\n"
                "   - A private company that is a subsidiary of a public company is DEEMED to be a public company for all purposes of the Act.\n"
                "   - It loses private company exemptions (e.g. loans to directors, managerial remuneration ceilings, board committees), even if its Articles retain the private company clauses under Sec 2(68)!"
            ),
            "thresholds_json": json.dumps({
                "Minimum Members": "7 members",
                "Maximum Members": "No limit",
                "Minimum Directors": "3 directors",
                "Deemed Public Rule": "Private subsidiary of a public company is deemed a public company"
            }),
            "mnemonic": "PUBLIC CO = 7 Members, 3 Directors, Free Transferability; Private Sub of Public is DEEMED PUBLIC!",
            "common_mistakes": (
                "ICAI Exam Trap: Company X is a private company by its articles. However, 60% of its shares are held by Company Y (a public company). "
                "Company X claims it can enjoy private company exemptions. INCORRECT! Under Sec 2(71) proviso, Company X is DEEMED to be a public company!"
            ),
            "card_question": "State the 'Deemed Public Company' rule under Section 2(71) proviso and its legal implications on private company exemptions.",
            "card_answer": "Under the proviso to Section 2(71), a private company which is a subsidiary of a company not being a private company (i.e. a public company) is deemed to be a public company for the purposes of the Act, even if it continues to retain private company restrictions in its articles. It loses all statutory exemptions available to private companies.",
            "card_keywords": "Section 2(71), public company, subsidiary of public company, deemed public company, continues to be private in articles, loses exemptions"
        },
        {
            "section_code": "Sec 2(76)",
            "title": "Definition of Related Party (Ingredients & Nine Categories)",
            "item_type": "CLAUSE",
            "sort_order": 12,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(76) of the Companies Act, 2013:\n"
                "'related party', with reference to a company, means—\n"
                "(i) a director or his relative;\n"
                "(ii) a key managerial personnel or his relative;\n"
                "(iii) a firm, in which a director, manager or his relative is a partner;\n"
                "(iv) a private company in which a director or manager or his relative is a member or director;\n"
                "(v) a public company in which a director or manager is a director and holds along with his relatives, more than two per cent. of its paid-up share capital;\n"
                "(vi) anybody corporate whose Board of Directors, managing director or manager is accustomed to act in accordance with the advice, directions or instructions of a director or manager;\n"
                "(vii) any person on whose advice, directions or instructions a director or manager is accustomed to act:\n"
                "Provided that nothing in sub-clauses (vi) and (vii) shall apply to the advice, directions or instructions given in a professional capacity;\n"
                "(viii) any body corporate which is—\n"
                "(A) a holding, subsidiary or an associate company of such company; or\n"
                "(B) a subsidiary of a holding company to which it is also a subsidiary (fellow subsidiary); or\n"
                "(C) an investing company or the venturer of the company;\n"
                "(ix) such other person as may be prescribed."
            ),
            "key_provisions": (
                "1. Purpose: Identifies entities and persons subject to scrutiny, audit committee approval, and Board/shareholder consent for transactions under Section 188.\n"
                "2. Nine Categories:\n"
                "   - Directors, KMP, and their relatives.\n"
                "   - Partnership firms where director/manager/relative is a partner.\n"
                "   - Private companies where director/manager/relative is member or director.\n"
                "   - Public companies where director/manager is a director AND holds along with relatives > 2% of paid-up capital.\n"
                "   - Holding, subsidiary, associate, and fellow subsidiaries.\n"
                "3. Professional Capacity Carve-Out: Advice given by professionals (e.g. CAs, CSs, advocates) does NOT trigger related party status."
            ),
            "thresholds_json": json.dumps({
                "Public Company Test": "Director/Manager is Director AND holds > 2% paid-up capital with relatives",
                "Private Company Test": "Director/Manager/Relative is Member or Director",
                "Group Entities Included": "Holding, Subsidiary, Associate, Fellow Subsidiary",
                "Professional Carve-Out": "Advice in professional capacity excluded"
            }),
            "mnemonic": "RELATED PARTY: D-K-F-P-P-B-P-G (Director, KMP, Firm, Pvt Co, Public Co >2%, Body Corporate accustomed, Person advice, Group Cos)!",
            "common_mistakes": (
                "ICAI Exam Trap: 1. In a Public Company, mere directorship of a director does NOT make it a related party; the director/manager MUST also hold > 2% of paid-up share capital with relatives! "
                "2. Advice given by an advocate or chartered accountant in a professional capacity is NOT a related party transaction."
            ),
            "card_question": "When does a Public Company become a 'Related Party' to another company under Section 2(76)(v)?",
            "card_answer": "Under Section 2(76)(v), a public company becomes a related party with reference to a company only if a director or manager of the company is a director AND holds along with his relatives more than two per cent (> 2%) of the paid-up share capital of that public company. Mere directorship without the > 2% shareholding threshold does NOT make it a related party.",
            "card_keywords": "Section 2(76)(v), public company, director or manager, holds along with relatives, more than two per cent, paid-up share capital"
        },
        {
            "section_code": "Sec 2(85)",
            "title": "Definition of Small Company [AMENDED: 10 Cr / 100 Cr]",
            "item_type": "CLAUSE",
            "sort_order": 13,
            "is_amended": 1,
            "amendment_note": "Notification G.S.R 880(E) dated 1st Dec 2025: Rule 2(1)(t) substituted. Prescribed limits are now Paid-up Capital <= 10 Crore rupees and Turnover <= 100 Crore rupees.",
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(85) of the Companies Act, 2013 read with Rule 2(1)(t) of Companies (Specification of definition details) Amendment Rules, 2025:\n\n"
                "'small company' means a company, other than a public company,—\n"
                "(i) paid-up share capital of which does not exceed fifty lakh rupees or such higher amount as may be prescribed which shall not be more than ten crore rupees; and\n"
                "(ii) turnover of which as per profit and loss account for the immediately preceding financial year does not exceed two crore rupees or such higher amount as may be prescribed which shall not be more than one hundred crore rupees:\n\n"
                "Provided that nothing in this clause shall apply to—\n"
                "(A) a holding company or a subsidiary company;\n"
                "(B) a company registered under section 8; or\n"
                "(C) a company or body corporate governed by any special Act.\n\n"
                "AS AMENDED BY NOTIFICATION G.S.R 880(E) DATED 1ST DECEMBER 2025:\n"
                "Rule 2(1)(t): Paid up capital and turnover of the small company shall not exceed rupees ten crores and rupees one hundred crores respectively."
            ),
            "key_provisions": (
                "LATEST STATUTORY PROVISIONS (Post 1st Dec 2025 Amendment):\n"
                "1. Only a Private Company: A public company can never be a small company.\n"
                "2. Prescribed Paid-up Share Capital: Maximum 10 Crore Rupees (amended from 4 Cr).\n"
                "3. Prescribed Turnover (Preceding FY): Maximum 100 Crore Rupees (amended from 40 Cr).\n"
                "4. BOTH conditions must be satisfied simultaneously (connected by 'and').\n"
                "5. Absolute Exclusions: Holding company, subsidiary company, Section 8 company, or body corporate governed by special Act."
            ),
            "thresholds_json": json.dumps({
                "Paid-up Capital Limit": "Max 10 Crore Rupees",
                "Turnover Limit": "Max 100 Crore Rupees",
                "Notification": "G.S.R 880(E) dt 01-12-2025",
                "Eligible Entity": "Private Company Only",
                "Excluded Entities": "Holding co, Subsidiary co, Section 8 co, Special Act co"
            }),
            "mnemonic": "Small Company Rule (Amended): Capital max 10 Crore rupees AND Turnover max 100 Crore rupees! Private company only! Holding, Subsidiary and Section 8 can NEVER be small!",
            "common_mistakes": (
                "ICAI Exam Trap: If a private company has capital of 2 Crores and turnover of 30 Crores, but it is a subsidiary of another private company, "
                "it CANNOT be a small company! Status is completely denied because subsidiaries are barred under the proviso."
            ),
            "card_question": "Explain the amended thresholds and non-applicability provisos for a 'Small Company' under Section 2(85) post December 2025 amendment.",
            "card_answer": "Under Section 2(85) read with Rule 2(1)(t) as amended, a small company means a private company whose: (1) Paid-up share capital does not exceed Rs. 10 Crores; AND (2) Turnover as per immediately preceding profit and loss account does not exceed Rs. 100 Crores. Proviso excludes: Holding companies, subsidiary companies, Section 8 companies, and entities governed by special Acts.",
            "card_keywords": "Section 2(85), small company, private company, paid-up capital not exceeding 10 Crores, turnover not exceeding 100 Crores, holding, subsidiary, Section 8 excluded"
        },
        {
            "section_code": "Sec 2(87)",
            "title": "Definition of Subsidiary Company & Two-Layer Restriction",
            "item_type": "CLAUSE",
            "sort_order": 14,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(87) of the Companies Act, 2013:\n"
                "'subsidiary company' or 'subsidiary', in relation to any other company (that is to say the holding company), means a company in which the holding company—\n"
                "(i) controls the composition of the Board of Directors; or\n"
                "(ii) exercises or controls more than one-half of the total voting power either at its own or together with one or more of its subsidiary companies:\n"
                "Provided that such class or classes of holding companies as may be prescribed shall not have layers of subsidiaries beyond such numbers as may be prescribed.\n\n"
                "Explanation.—For the purposes of this clause:—\n"
                "(a) a company shall be deemed to be a subsidiary company of the holding company even if the control referred to in sub-clause (i) or sub-clause (ii) "
                "is of another subsidiary company of the holding company;\n"
                "(b) the composition of a company's Board of Directors shall be deemed to be controlled by another company if that other company by exercise of some power "
                "exercisable by it at its discretion can appoint or remove all or a majority of the directors."
            ),
            "key_provisions": (
                "1. Twin Tests for Subsidiary Status:\n"
                "   (a) Control of Board Composition: Power to appoint or remove majority of directors; OR\n"
                "   (b) Total Voting Power: Exercises or controls MORE THAN ONE-HALF (> 50%) of total voting power.\n"
                "2. Direct or Indirect Control: Voting power can be held either directly OR together with one or more of its subsidiary companies.\n"
                "3. Deemed / Chain Subsidiary: If H controls S1, and S1 controls S2, S2 is automatically a subsidiary of H.\n"
                "4. Restriction on Layers: Holding companies cannot have more than TWO LAYERS of subsidiaries under Companies (Restriction on number of layers) Rules, 2017 (exemptions: banking, insurance, govt cos)."
            ),
            "thresholds_json": json.dumps({
                "Board Control Test": "Controls appointment/removal of majority of directors",
                "Voting Power Test": "More than 50% (> 50%) of total voting power",
                "Combined Exercise": "Can be held directly or together with subsidiaries",
                "Maximum Permissible Layers": "2 Layers under Restriction on Number of Layers Rules, 2017"
            }),
            "mnemonic": "SUBSIDIARY = Control Majority of Board OR >50% Total Voting Power (Direct or via subsidiaries); Max 2 Layers permitted!",
            "common_mistakes": (
                "ICAI Exam Trap: 1. Testing paid-up capital instead of Total Voting Power. "
                "2. Forgetting that S1 and S2 holding together in S3 counts toward H! "
                "3. Exactly 50% is NOT a subsidiary; it must be MORE than one-half (> 50%)."
            ),
            "card_question": "Explain how a company becomes a 'subsidiary' under Section 2(87) and state the restriction on layers of subsidiaries.",
            "card_answer": "Under Section 2(87), a company is a subsidiary if the holding company: (1) Controls the composition of the Board of Directors (power to appoint/remove majority); or (2) Exercises or controls more than one-half (> 50%) of total voting power directly or together with other subsidiaries. Under the Restriction on number of layers Rules 2017, companies cannot have more than two layers of subsidiaries.",
            "card_keywords": "Section 2(87), subsidiary, controls composition of Board, more than one-half, total voting power, deemed subsidiary, maximum two layers"
        },
        {
            "section_code": "Sec 2(91)",
            "title": "Definition of Turnover",
            "item_type": "CLAUSE",
            "sort_order": 15,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 2(91) of the Companies Act, 2013:\n"
                "'turnover' means the aggregate value of the realisation of amount made from the sale, supply or distribution of goods "
                "or on account of services rendered, or both, by a company during a financial year."
            ),
            "key_provisions": (
                "1. Scope: Aggregate value realised from sale/supply/distribution of goods and services rendered during a financial year.\n"
                "2. Critical Threshold Benchmark across Companies Act, 2013:\n"
                "   - Small Company under Sec 2(85): Turnover <= ₹100 Crore.\n"
                "   - CSR applicability under Sec 135: Turnover >= ₹1,000 Crore.\n"
                "   - Audit Committee requirement under Sec 177: Public company turnover >= ₹100 Crore.\n"
                "   - Internal Audit under Sec 138: Unlisted public company turnover >= ₹200 Crore.\n"
                "3. Realization Principle: Relates to operating business activity; other non-operating income (like sale of investments) is excluded."
            ),
            "thresholds_json": json.dumps({
                "Operational Realisation": "Sale, supply, distribution of goods or rendering of services",
                "Accounting Period": "During a financial year",
                "Key Benchmark Impact": "Small Co: <= 100 Cr, CSR: >= 1000 Cr, Audit Committee: >= 100 Cr, Internal Audit: >= 200 Cr"
            }),
            "mnemonic": "TURNOVER = Realisation from sale of goods + supply of services during FY (Determines Small Co, CSR, Audit Committee limits)!",
            "common_mistakes": (
                "ICAI Exam Trap: Confusing 'Turnover' with 'Total Revenue' (which includes other non-operating income like profit on sale of investments). "
                "Section 2(91) strictly refers to realization from sale/supply of goods or services!"
            ),
            "card_question": "Define 'Turnover' under Section 2(91) and mention three statutory thresholds in the Companies Act that depend on it.",
            "card_answer": "Under Section 2(91), turnover means the aggregate value of the realization of amount made from the sale, supply or distribution of goods or on account of services rendered, or both, by a company during a financial year. Key thresholds include: (1) Small Company (Sec 2(85): max 100 Cr); (2) CSR (Sec 135: >= 1000 Cr); (3) Audit Committee (Sec 177: public cos >= 100 Cr).",
            "card_keywords": "Section 2(91), turnover, realization, sale supply distribution of goods, services rendered, small company, CSR, audit committee"
        }
    ]

    for p in provisions:
        # Check if already exists
        c.execute("SELECT id FROM sections WHERE applicable_act = 'Companies Act, 2013' AND section_code = ?", (p['section_code'],))
        row = c.fetchone()
        if row:
            sec_id = row[0]
            print(f"Updating existing section: {p['section_code']} (ID: {sec_id})")
            c.execute("""
            UPDATE sections SET
                chapter_id = ?,
                title = ?,
                applicable_act = 'Companies Act, 2013',
                tax_year = '2026-27',
                key_provisions = ?,
                thresholds_json = ?,
                common_mistakes = ?,
                exam_priority = ?,
                source_verified = 'ICAI_MODULE_VERIFIED',
                item_type = ?,
                mnemonic = ?,
                sort_order = ?,
                bare_act_text = ?,
                is_amended = ?,
                amendment_note = ?,
                updated_at = CURRENT_TIMESTAMP
            WHERE id = ?
            """, (
                chapter_id, p['title'], p['key_provisions'], p['thresholds_json'],
                p['common_mistakes'], p['exam_priority'], p['item_type'], p['mnemonic'],
                p['sort_order'], p['bare_act_text'], p['is_amended'], p['amendment_note'],
                sec_id
            ))
        else:
            print(f"Inserting new section: {p['section_code']}")
            c.execute("""
            INSERT INTO sections (
                chapter_id, section_code, title, applicable_act, tax_year,
                legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                exam_priority, source_verified, item_type, mnemonic, sort_order,
                bare_act_text, is_amended, amendment_note
            ) VALUES (?, ?, ?, 'Companies Act, 2013', '2026-27', NULL, ?, ?, ?, ?, 'ICAI_MODULE_VERIFIED', ?, ?, ?, ?, ?, ?)
            """, (
                chapter_id, p['section_code'], p['title'], p['key_provisions'],
                p['thresholds_json'], p['common_mistakes'], p['exam_priority'],
                p['item_type'], p['mnemonic'], p['sort_order'], p['bare_act_text'],
                p['is_amended'], p['amendment_note']
            ))
            sec_id = c.lastrowid

        # Now handle active_recall_cards
        c.execute("SELECT id FROM active_recall_cards WHERE section_id = ?", (sec_id,))
        card_row = c.fetchone()
        if card_row:
            card_id = card_row[0]
            c.execute("""
            UPDATE active_recall_cards SET
                scenario_question = ?,
                model_answer = ?,
                required_keywords = ?
            WHERE id = ?
            """, (p['card_question'], p['card_answer'], p['card_keywords'], card_id))
        else:
            c.execute("""
            INSERT INTO active_recall_cards (
                section_id, scenario_question, model_answer, required_keywords,
                current_bucket, next_review_date, last_score, total_reviews
            ) VALUES (?, ?, ?, ?, 1, date('now'), 0, 0)
            """, (sec_id, p['card_question'], p['card_answer'], p['card_keywords']))

    conn.commit()
    conn.close()
    print("Chapter 1 seeding complete successfully!")

if __name__ == "__main__":
    seed_chapter_1()
