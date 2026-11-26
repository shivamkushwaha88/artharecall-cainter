"""
seed_paper2_company_law_part2.py
Seeds Chapters 5 through 10 of Paper 2 (Companies Act, 2013) with all
remaining high-yield examination sections.
"""

import sqlite3
import json

def seed_company_law_part2():
    conn = sqlite3.connect("artharecall.db")
    c = conn.cursor()

    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_2'")
    sub_id = c.fetchone()[0]

    c.execute("SELECT chapter_number, id FROM chapters WHERE subject_id = ?", (sub_id,))
    ch_map = {row[0]: row[1] for row in c.fetchall()}

    items = [
        # =====================================================================
        # CHAPTER V: ACCEPTANCE OF DEPOSITS BY COMPANIES (Sec 73 to 76A)
        # =====================================================================
        {
            "chapter_id": ch_map[5],
            "section_code": "Sec 76A",
            "title": "Punishment for Contravention of Section 73 or 76 (Deposits Default)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 76A of the Companies Act, 2013:\n"
                "Where a company accepts or invites or allows or causes any other person to accept or invite on its behalf any deposit in contravention "
                "of the manner or the conditions prescribed under section 73 or section 76 or rules made thereunder or fails to repay the deposit "
                "or part thereof or any interest due thereon within the time specified:—\n"
                "(a) the company shall, in addition to the payment of the amount of deposit or part thereof and the interest due, be punishable with fine "
                "which shall not be less than one crore rupees or twice the amount of deposit accepted by the company, whichever is lower, "
                "which may extend to ten crore rupees; and\n"
                "(b) every officer of the company who is in default shall be punishable with imprisonment which may extend to seven years "
                "and with fine which shall not be less than twenty-five lakh rupees which may extend to two crore rupees:\n"
                "Provided that if it is proved that the officer of the company who is in default, has contravened knowingly or wilfully, "
                "he shall be liable for action under section 447."
            ),
            "key_provisions": (
                "1. Company Sanction: In addition to full repayment of deposit and interest, fine of min ₹1 Crore or twice the deposit amount (whichever lower), up to ₹10 Crore.\n"
                "2. Officer in Default Sanction: Imprisonment up to 7 YEARS AND fine of min ₹25 Lakh up to ₹2 Crore.\n"
                "3. Fraud Intent: If contravention is proved intentional or wilful, the officer faces Section 447 fraud prosecution (cognizable and non-bailable)."
            ),
            "thresholds_json": json.dumps({"Company Fine": "Min 1 Crore (or twice deposit) up to 10 Crore Rupees", "Officer Imprisonment": "Up to 7 Years", "Officer Fine": "Min 25 Lakh up to 2 Crore Rupees", "Fraud Intent": "Section 447 applies"}),
            "mnemonic": "DEPOSIT CONTRAVENTION (SEC 76A): Company = 1 to 10 Cr fine; Officer = up to 7 yrs jail + 25 L to 2 Cr fine!",
            "common_mistakes": "ICAI Trap: Thinking the officer can get away with fine only. Section 76A mandates IMPRISONMENT (up to 7 years) AND FINE (min 25 lakh) cumulatively!",
            "card_question": "State the penal consequences on a company and officer in default under Section 76A for illegal deposit acceptance.",
            "card_answer": "Under Section 76A, the company must repay deposit and interest, and pay a fine of min Rs. 1 Crore (or twice the deposit, whichever lower) up to Rs. 10 Crores. Every officer in default is punishable with imprisonment up to 7 years AND fine of Rs. 25 Lakhs to Rs. 2 Crores. Intentional fraud triggers Section 447.",
            "card_keywords": "Section 76A, deposit contravention, company fine min 1 crore max 10 crore, officer imprisonment up to seven years, fine 25 lakh to 2 crore, Section 447"
        },

        # =====================================================================
        # CHAPTER VI: REGISTRATION OF CHARGES (Sec 77 to 87)
        # =====================================================================
        {
            "chapter_id": ch_map[6],
            "section_code": "Sec 78",
            "title": "Application for Registration of Charge by Charge-Holder",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 78 of the Companies Act, 2013:\n"
                "Where a company fails to register the charge within the period of thirty days specified in sub-section (1) of section 77, "
                "the person in whose favour the charge is created may apply to the Registrar for registration of the charge along with the instrument "
                "created for the charge, accompanied by such form and manner, within such time as may be prescribed, and the Registrar may, on such application, "
                "within a period of fourteen days after giving notice to the company, unless the company itself registers the charge or shows sufficient cause why it should not be registered, "
                "allow such registration on payment of such fees as may be prescribed:\n"
                "Provided that where registration is effected on application of the person in whose favour the charge is created, that person shall be entitled "
                "to recover from the company the amount of any fees or additional fees paid by him to the Registrar."
            ),
            "key_provisions": (
                "1. Trigger: Company fails to register charge within initial 30 days under Section 77.\n"
                "2. Right of Charge-Holder: The lender/bank may apply directly to ROC in Form CHG-1 or CHG-9.\n"
                "3. 14 Days Notice: Registrar gives 14 days notice to the company before registering the charge.\n"
                "4. Cost Recovery: Charge-holder is entitled to recover all filing fees and additional fees from the borrowing company."
            ),
            "thresholds_json": json.dumps({"Trigger": "Company fails within 30 days", "ROC Notice to Co": "14 Days statutory notice", "Fee Recovery": "Charge-holder can recover full fees from company"}),
            "mnemonic": "CHARGE REGISTRATION BY LENDER: Company defaults in 30 days -> Lender applies -> ROC gives 14 days notice -> Lender recovers costs!",
            "common_mistakes": "ICAI Trap: Assuming the lender has to pay the registration fees from its own pocket permanently. Section 78 proviso explicitly gives the lender the statutory right to RECOVER the fees from the company!",
            "card_question": "Explain the right of a charge-holder to apply for registration of a charge under Section 78.",
            "card_answer": "Under Section 78, if a company fails to register a charge within 30 days, the charge-holder may apply to the Registrar. The Registrar gives 14 days notice to the company, and unless cause is shown or the company registers, allows registration. The charge-holder is entitled to recover all fees paid from the company.",
            "card_keywords": "Section 78, charge-holder registration, company fails within thirty days, 14 days notice, recover fees from company"
        },
        {
            "chapter_id": ch_map[6],
            "section_code": "Sec 82",
            "title": "Company to Report Satisfaction of Charge (Form CHG-4 Timelines)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 82 of the Companies Act, 2013:\n"
                "(1) A company shall give intimation to the Registrar in the prescribed form [Form CHG-4], of the payment or satisfaction in full "
                "of any charge registered under this Chapter within a period of thirty days from the date of such payment or satisfaction.\n"
                "Provided that the Registrar may, on an application by the company or the charge holder, allow such intimation of payment or satisfaction "
                "to be made within a period of three hundred days of such payment or satisfaction on payment of such additional fees as may be prescribed."
            ),
            "key_provisions": (
                "1. Statutory Deadline: Give intimation of full satisfaction of charge in Form CHG-4 within 30 DAYS of repayment.\n"
                "2. Extended Period: Registrar may condone delay and allow filing within 300 DAYS on payment of additional fees.\n"
                "3. Notice to Charge-Holder: Registrar sends 14 days show-cause notice to charge-holder before entering memorandum of satisfaction (unless signed by charge-holder)."
            ),
            "thresholds_json": json.dumps({"Standard Intimation": "Within 30 Days of payment/satisfaction", "Extended Deadline": "Up to 300 Days with additional fees", "Form": "Form CHG-4", "ROC Notice": "14 Days to charge-holder"}),
            "mnemonic": "SATISFACTION OF CHARGE: CHG-4 in 30 Days (extendable up to 300 days by ROC with extra fee)!",
            "common_mistakes": "ICAI Trap: Confusing charge creation extension (30 + 30 days) with satisfaction extension (30 + 270 = up to 300 days). Satisfaction can be filed within 300 days under Section 82!",
            "card_question": "State the time limits for intimating satisfaction of a charge to the Registrar under Section 82.",
            "card_answer": "Under Section 82, a company must intimate satisfaction of charge in full in Form CHG-4 within 30 days of payment. The Registrar may allow intimation within an extended period of up to 300 days from satisfaction on payment of additional fees. A 14-day notice is sent to the charge-holder unless they sign the form.",
            "card_keywords": "Section 82, satisfaction of charge, Form CHG-4, within thirty days, extended up to 300 days, additional fees"
        },

        # =====================================================================
        # CHAPTER VII: MANAGEMENT AND ADMINISTRATION (Sec 88 to 122)
        # =====================================================================
        {
            "chapter_id": ch_map[7],
            "section_code": "Sec 88 & 92",
            "title": "Register of Members & Annual Return (Form MGT-7 Deadlines)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 88 & 92 of the Companies Act, 2013:\n"
                "Section 88 (Register of Members): Every company shall keep and maintain a register of members (Form MGT-1), debenture-holders (MGT-2), "
                "and other security holders. Kept at registered office, or at another place where more than 1/10th members reside if approved by special resolution.\n\n"
                "Section 92 (Annual Return): Every company shall prepare an annual return in Form MGT-7 (or MGT-7A for OPC & Small Co) and file it with the Registrar "
                "within sixty days from the date on which the AGM is held or, where no AGM is held, within sixty days from the date on which the AGM ought to have been held, "
                "along with the statement specifying the reasons for not holding the AGM."
            ),
            "key_provisions": (
                "1. Register of Members (Sec 88): Maintained at registered office. Can be kept elsewhere in same city/state where $> 1/10$ (10%) members reside by SPECIAL RESOLUTION.\n"
                "2. Annual Return (Sec 92):\n"
                "   - Standard Form: Form MGT-7 (MGT-7A for Small Co & OPC);\n"
                "   - Filing Deadline: Within 60 DAYS of AGM (or due date of AGM);\n"
                "   - Signing: Director and Company Secretary (or PCS in practice if no CS);\n"
                "   - Certification (Rule 11): Listed company or unlisted company with paid-up capital $\ge 10\text{ Cr}$ or turnover $\ge 50\text{ Cr}$ must be certified by PCS in Form MGT-8."
            ),
            "thresholds_json": json.dumps({"Sec 88 Location Exception": "Where > 1/10th members reside (Special Resolution)", "Annual Return Filing": "Within 60 Days of AGM in Form MGT-7", "PCS Certification (MGT-8)": "Paid-up capital >= 10 Cr OR Turnover >= 50 Cr"}),
            "mnemonic": "MEMBER REG & ANNUAL RETURN: Reg can move where >10% members live (SR); MGT-7 filed within 60 days of AGM!",
            "common_mistakes": "ICAI Trap: 1. If AGM is not held, annual return is STILL due within 60 days of the date AGM OUGHT to have been held! 2. Small companies file Form MGT-7A, not MGT-7.",
            "card_question": "Explain the rules for maintenance of Register of Members under Section 88 and filing of Annual Return under Section 92.",
            "card_answer": "Under Section 88, Register of Members (MGT-1) is kept at registered office or where >10% members reside by Special Resolution. Under Section 92, every company files Annual Return (MGT-7/MGT-7A) with ROC within 60 days of AGM (or due date if not held). Companies with capital >= 10 Cr or turnover >= 50 Cr require PCS certification in MGT-8.",
            "card_keywords": "Section 88, register of members, more than one-tenth members reside, Section 92 annual return MGT-7, within sixty days of AGM, PCS certification MGT-8"
        },
        {
            "chapter_id": ch_map[7],
            "section_code": "Sec 100",
            "title": "Calling of Extraordinary General Meeting (EGM by Requisitionists)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 100 of the Companies Act, 2013:\n"
                "(1) The Board may, whenever it deems fit, call an extraordinary general meeting of the company.\n"
                "(2) The Board shall, at the requisition made by,—\n"
                "(a) in the case of a company having a share capital, members holding not less than one-tenth of such paid-up capital as carries the right of voting;\n"
                "(b) in the case of a company not having a share capital, members holding not less than one-tenth of total voting power;\n"
                "forthwith proceed to call an extraordinary general meeting.\n"
                "(4) If the Board does not, within twenty-one days from the date of receipt of a valid requisition, proceed to call a meeting on a day not later than forty-five days, "
                "the meeting may be called and held by the requisitionists themselves within a period of three months from the date of requisition."
            ),
            "key_provisions": (
                "1. Requisitionist Threshold: Members holding not less than 1/10th (10%) of paid-up capital carrying voting rights (or total voting power).\n"
                "2. Board Action Deadlines:\n"
                "   - Board must proceed to call meeting within 21 DAYS of receiving requisition;\n"
                "   - Meeting date must be held within 45 DAYS from receipt of requisition.\n"
                "3. Requisitionists Calling Meeting Themselves:\n"
                "   - If Board fails within 21 days, requisitionists can call and hold meeting within 3 MONTHS from date of requisition;\n"
                "   - Reasonable expenses incurred by requisitionists must be reimbursed by the company and deducted from fees of defaulting directors!"
            ),
            "thresholds_json": json.dumps({"Requisition Eligibility": "Not less than 1/10th (10%) of voting capital", "Board Action Window": "Proceed within 21 Days to hold within 45 Days", "Requisitionist Fallback Window": "Hold within 3 Months of requisition", "Expense Recovery": "Reimbursed by company, deducted from directors"}),
            "mnemonic": "EGM REQUISITION (10-21-45-3): 10% members demand -> Board calls in 21 days to hold in 45 days -> Else members hold in 3 months!",
            "common_mistakes": "ICAI Exam Favorite: Board ignores requisition. Requisitionists call meeting and incur expenses. Company refuses to pay. ILLEGAL! Under Sec 100(6), company MUST reimburse requisitionists and deduct money from defaulting directors' fees!",
            "card_question": "Explain the procedure, voting threshold, and time limits for calling an EGM on requisition under Section 100.",
            "card_answer": "Under Section 100, members holding at least 1/10th of voting capital can requisition an EGM. The Board must proceed within 21 days to call the meeting for a date within 45 days of requisition. If Board defaults, requisitionists may themselves hold the meeting within 3 months, and company must reimburse their expenses by deducting from defaulting directors.",
            "card_keywords": "Section 100, EGM, extraordinary general meeting, one-tenth voting power, within 21 days, held within 45 days, requisitionists hold within 3 months, reimburse expenses"
        },
        {
            "chapter_id": ch_map[7],
            "section_code": "Sec 105",
            "title": "Proxies (Appointment, Limits, and 48 Hours Deposit Rule)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 105 of the Companies Act, 2013:\n"
                "(1) Any member of a company entitled to attend and vote at a meeting of the company shall be entitled to appoint another person as a proxy to attend and vote at the meeting on his behalf:\n"
                "Provided that a proxy shall not have the right to speak at such meeting and shall not be entitled to vote except on a poll.\n"
                "Provided further that a person appointed as proxy shall act on behalf of such member or number of members not exceeding fifty and such number of shares as may be prescribed.\n"
                "Rule 19: A person can act as proxy on behalf of members not exceeding 50 AND holding in aggregate not more than 10% of total share capital.\n"
                "(4) Any provision in articles requiring deposit of proxy instrument longer than forty-eight hours before meeting shall have effect as if period of forty-eight hours were specified."
            ),
            "key_provisions": (
                "1. Proxy Rights: Can attend and vote ONLY ON A POLL. A proxy has NO RIGHT TO SPEAK at general meetings!\n"
                "2. 50 Members / 10% Capital Rule (Rule 19): A person cannot act as proxy for more than 50 MEMBERS and 10% of total voting capital.\n"
                "   - Single shareholder holding > 10% capital can appoint 1 proxy, but that proxy cannot act for any other person!\n"
                "3. 48-Hour Rule (Sec 105(4)): Proxy form (MGT-11) must be deposited with company at least 48 HOURS before the meeting. Articles cannot stipulate a longer period (e.g. 72 hours is invalid; treated as 48 hours).\n"
                "4. Inspection of Proxies: Members can inspect proxies during 24 hours before meeting till conclusion, giving at least 3 days notice."
            ),
            "thresholds_json": json.dumps({"Speaking Right": "NO RIGHT TO SPEAK", "Voting Right": "Only on a Poll (No show of hands)", "Proxy Limits": "Max 50 Members AND Max 10% Share Capital", "Deposit Window": "At least 48 Hours before meeting"}),
            "mnemonic": "PROXY RULES: No Speech! Votes only on Poll! Deposit 48h before! Max 50 members and 10% capital!",
            "common_mistakes": "ICAI Trap: 1. A proxy demanding a vote on show of hands (proxies cannot vote on show of hands!). 2. Articles stating proxy must be deposited 60 hours prior. Section 105(4) invalidates anything > 48 hours!",
            "card_question": "State the rights, restrictions, and deposit requirements of a 'Proxy' under Section 105 of the Companies Act, 2013.",
            "card_answer": "Under Section 105, any member can appoint a proxy. A proxy can vote only on a poll and has no right to speak. Under Rule 19, a person can act as proxy for at most 50 members holding at most 10% of voting capital. The proxy form (MGT-11) must be deposited at least 48 hours before the meeting; any article requiring longer is overridden.",
            "card_keywords": "Section 105, proxy, no right to speak, vote only on poll, maximum 50 members, not more than 10 percent capital, deposit forty-eight hours before"
        },
        {
            "chapter_id": ch_map[7],
            "section_code": "Sec 108 & 110",
            "title": "E-Voting & Postal Ballot (Mandatory Classes & Thresholds)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 4,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 108 & 110 of the Companies Act, 2013:\n"
                "Section 108 (Voting through Electronic Means): Every company which has its equity shares listed on a recognised stock exchange "
                "and every company having not less than one thousand members shall provide to its members facility to exercise their right to vote "
                "on resolutions proposed to be considered at general meetings by electronic means.\n\n"
                "Section 110 (Postal Ballot): A company shall, in respect of such items of business as Central Govt may by notification declare, "
                "transact only by means of postal ballot instead of transacting at general meeting (OPC and cos having <= 200 members exempt)."
            ),
            "key_provisions": (
                "1. Mandatory E-Voting Applicability (Sec 108 read with Rule 20):\n"
                "   - Every listed company;\n"
                "   - Every company having NOT LESS THAN 1,000 MEMBERS.\n"
                "2. Remote E-Voting Rules: Open for not less than 3 days, closes at 5:00 PM on preceding day; once cast, cannot be changed.\n"
                "3. Postal Ballot (Sec 110): Mandatory for alteration of object clause, change of registered office outside city, issue of shares with DVR, variation of rights, buyback, election of small shareholder director.\n"
                "4. Postal Ballot Exemption: OPCs and companies having up to 200 members are exempt from mandatory postal ballot."
            ),
            "thresholds_json": json.dumps({"E-Voting Applicability": "Every listed co OR any co with >= 1,000 members", "E-Voting Window": "Open min 3 days, closes 5:00 PM preceding day", "Postal Ballot Exemption": "OPCs and companies having <= 200 members"}),
            "mnemonic": "E-VOTING & POSTAL BALLOT: E-Voting for Listed + >=1,000 members! Postal ballot mandatory for big shifts (exemption for <=200 members)!",
            "common_mistakes": "ICAI Trap: Assuming postal ballot is mandatory for all companies. Companies having up to 200 members and One Person Companies are completely EXEMPT from mandatory postal ballot!",
            "card_question": "Which companies are required to provide E-Voting facilities under Section 108, and what items require a Postal Ballot under Section 110?",
            "card_answer": "Under Section 108 and Rule 20, E-voting is mandatory for every listed company and every company with >= 1,000 members. Under Section 110, postal ballot is mandatory for key items (change of objects, registered office shift, buyback, DVR shares) but companies with <= 200 members and OPCs are exempt.",
            "card_keywords": "Section 108, electronic voting, listed company, not less than one thousand members, Section 110 postal ballot, up to 200 members exempt"
        },
        {
            "chapter_id": ch_map[7],
            "section_code": "Sec 114 & 118",
            "title": "Ordinary vs Special Resolutions & Minutes of Meetings (30 Days Rule)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 114 & 118 of the Companies Act, 2013:\n"
                "Section 114:\n"
                "(1) Ordinary Resolution: Votes cast in favour of the resolution exceed the votes cast against the resolution.\n"
                "(2) Special Resolution: Votes cast in favour of the resolution are not less than three times the number of votes cast against it (>= 75%).\n\n"
                "Section 118 (Minutes of Proceedings):\n"
                "(1) Every company shall cause minutes of all proceedings of general meetings, board meetings and committee meetings to be entered "
                "in books kept for that purpose within thirty days of the conclusion of every such meeting.\n"
                "(2) The minutes shall contain a fair and correct summary of the proceedings and be signed in accordance with prescribed rules."
            ),
            "key_provisions": (
                "1. Ordinary Resolution (OR): Simple majority (Votes For $>$ Votes Against). Casting vote of chairman can resolve ties if authorized by AOA.\n"
                "2. Special Resolution (SR): Super-majority where Votes in Favor $\ge 3 \times$ Votes Against (75% majority of votes cast). Notice must specify intention to propose as SR.\n"
                "3. Minutes Recording & Signing (Sec 118):\n"
                "   - Entered in distinct minute books within 30 DAYS of meeting;\n"
                "   - General Meeting minutes signed by Chairman within 30 days (or by director authorized by Board if Chairman dies/incapacitated);\n"
                "   - Minutes are conclusive evidence of proceedings if duly signed."
            ),
            "thresholds_json": json.dumps({"Ordinary Resolution": "Votes in favour > Votes against (> 50%)", "Special Resolution": "Votes in favour >= 3x Votes against (>= 75%)", "Minutes Entry Deadline": "Within 30 Days of meeting", "Minutes Signing": "Within 30 Days by Chairman"}),
            "mnemonic": "RESOLUTIONS & MINUTES: OR = 51%; SR = 75% (3 to 1 ratio)! Minutes written & signed within 30 Days!",
            "common_mistakes": "ICAI Exam Favorite: 100 votes cast: 75 in favor, 25 against. Is SR passed? Yes (75 is exactly $3 \times 25$). If 74 in favor and 26 against, SR fails! In calculating majority, invalid votes and abstentions are EXCLUDED.",
            "card_question": "Distinguish between Ordinary and Special Resolutions under Section 114 and state the rules for minutes under Section 118.",
            "card_answer": "Under Section 114, an Ordinary Resolution requires votes in favor to exceed votes against (> 50%). A Special Resolution requires votes in favor to be at least 3 times votes against (>= 75%), with notice specifying intention. Under Section 118, minutes of all meetings must be entered in books and signed by Chairman within 30 days.",
            "card_keywords": "Section 114, ordinary resolution votes in favour exceed against, special resolution not less than three times, Section 118 minutes within thirty days, fair and correct summary"
        },

        # =====================================================================
        # CHAPTER VIII: DECLARATION AND PAYMENT OF DIVIDEND (Sec 123 to 127)
        # =====================================================================
        {
            "chapter_id": ch_map[8],
            "section_code": "Sec 124 & 125",
            "title": "Unpaid Dividend Account (UDA) & Transfer to IEPF (7 Years Rule)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 124 & 125 of the Companies Act, 2013:\n"
                "Section 124 (Unpaid Dividend Account):\n"
                "(1) Where a dividend has been declared by a company but has not been paid or claimed within thirty days from date of declaration, "
                "the company shall, within seven days from the date of expiry of the said thirty days, transfer the total amount of dividend which remains unpaid "
                "to a special account to be opened by the company in that behalf in any scheduled bank to be called the Unpaid Dividend Account.\n"
                "(3) If any default is made in transferring, interest at 12% per annum shall be paid.\n"
                "(5) Any money transferred to the Unpaid Dividend Account which remains unpaid or unclaimed for a period of seven years from the date of such transfer "
                "shall be transferred by the company along with interest accrued to the Investor Education and Protection Fund (IEPF).\n"
                "(6) All shares in respect of which dividend has not been paid or claimed for seven consecutive years shall also be transferred to IEPF."
            ),
            "key_provisions": (
                "1. 30 Days Dividend Payment Window: Dividend must be paid within 30 days of declaration.\n"
                "2. 7 Days Transfer to UDA: If unpaid/unclaimed after 30 days, transfer to 'Unpaid Dividend Account' within 7 DAYS (Day 37).\n"
                "3. Delay Interest: Default in transferring attracts interest at 12% PER ANNUM from the date of default, credited to shareholders.\n"
                "4. 7 Years Transfer to IEPF: Unclaimed amounts in UDA for 7 YEARS must be transferred to IEPF.\n"
                "5. Share Transfer to IEPF (Sec 124(6)): All shares on which dividend has been unpaid/unclaimed for 7 CONSECUTIVE YEARS are also transferred to IEPF!"
            ),
            "thresholds_json": json.dumps({"Payment to Shareholder": "Within 30 Days of declaration", "Transfer to UDA": "Within 7 Days of 30-day expiry (Day 37)", "Default Interest": "12% per annum", "Transfer to IEPF": "After 7 Years in UDA (Shares + Money)"}),
            "mnemonic": "DIVIDEND ESCALATION: 30 days to pay -> 7 days to Unpaid Dividend Account (12% delay interest) -> 7 years to IEPF (Money + Shares)!",
            "common_mistakes": "ICAI Trap: 1. Transfer to IEPF includes BOTH the unclaimed dividend money AND the underlying shares if dividend is unclaimed for 7 consecutive years! 2. Shareholders can reclaim shares/dividends from IEPF Authority by filing Form IEPF-5.",
            "card_question": "Explain the rules governing the Unpaid Dividend Account (UDA) and transfer of amounts and shares to IEPF under Section 124.",
            "card_answer": "Under Section 124, dividend unpaid within 30 days of declaration must be transferred within 7 days to the Unpaid Dividend Account (UDA) in a scheduled bank. Default attracts 12% p.a. interest. Any amount remaining unclaimed in UDA for 7 years is transferred to IEPF. All shares with dividend unclaimed for 7 consecutive years must also be transferred to IEPF.",
            "card_keywords": "Section 124, unpaid dividend account, thirty days, within seven days, 12 percent per annum interest, seven years to IEPF, shares transferred to IEPF, Section 125"
        },
        {
            "chapter_id": ch_map[8],
            "section_code": "Sec 127",
            "title": "Punishment for Failure to Distribute Dividends (18% Interest & Imprisonment)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 127 of the Companies Act, 2013:\n"
                "Where a dividend has been declared by a company but has not been paid, or the warrant in respect thereof has not been posted "
                "within thirty days from the date of declaration to any shareholder entitled to the payment of the dividend, "
                "every director of the company shall, if he is knowingly a party to the default, be punishable with imprisonment which may extend to two years "
                "and with fine which shall not be less than one thousand rupees for every day during which such default continues "
                "and the company shall be liable to pay simple interest at the rate of eighteen per cent per annum during the period for which such default continues.\n\n"
                "Proviso: Five Exemptions where no offence is deemed to have been committed:\n"
                "(a) operation of any law;\n"
                "(b) shareholder gave directions which cannot be complied with and informed;\n"
                "(c) dispute regarding right to receive dividend;\n"
                "(d) lawfully adjusted by company against sums due from shareholder;\n"
                "(e) failure not due to any default on part of company."
            ),
            "key_provisions": (
                "1. Trigger: Failure to pay dividend or POST dividend warrant within 30 DAYS of declaration.\n"
                "2. Dual Penal Consequences:\n"
                "   - Company Liability: Pay SIMPLE INTEREST AT 18% PER ANNUM for the default period;\n"
                "   - Director Liability: Imprisonment up to 2 YEARS AND fine of min ₹1,000 per day.\n"
                "3. Five Statutory Defences (No Penalty):\n"
                "   - Operation of law (court injunction);\n"
                "   - Shareholder's directions could not be complied with and informed;\n"
                "   - Dispute regarding right to dividend (title dispute);\n"
                "   - Lawfully adjusted against calls in arrears due from shareholder;\n"
                "   - Failure was not due to any default of the company."
            ),
            "thresholds_json": json.dumps({"Time to Pay/Post": "Within 30 Days of declaration", "Company Penalty": "18% p.a. simple interest", "Director Penalty": "Imprisonment up to 2 Years + Fine min Rs. 1,000/day", "Exemptions": "5 Statutory Exceptions"}),
            "mnemonic": "DIVIDEND DEFAULT (SEC 127): Post within 30 days! Else Company pays 18% interest, Director gets up to 2 yrs jail + Rs. 1,000/day fine!",
            "common_mistakes": "ICAI Exam Favorite: 1. Posting the dividend warrant within 30 days is sufficient compliance; delivery to shareholder can take place after 30 days! 2. Adjusting unpaid dividend against calls in arrears owed by the shareholder is 100% legal under exception (d)!",
            "card_question": "What are the penalties under Section 127 for failure to distribute dividend within 30 days, and what are the five statutory exceptions?",
            "card_answer": "Under Section 127, failure to pay or post dividend warrants within 30 days makes directors punishable with imprisonment up to 2 years and fine of min Rs. 1,000/day, and the company liable to pay 18% p.a. simple interest. No offence is committed if: (1) operation of law prevents payment; (2) shareholder directions cannot be complied with; (3) dispute exists; (4) lawfully adjusted against calls in arrears; (5) failure not due to company default.",
            "card_keywords": "Section 127, failure to distribute dividend, thirty days, 18 percent simple interest, imprisonment up to two years, five exceptions, calls in arrears, dispute"
        },

        # =====================================================================
        # CHAPTER IX: ACCOUNTS OF COMPANIES & CSR (Sec 128 to 138)
        # =====================================================================
        {
            "chapter_id": ch_map[9],
            "section_code": "Sec 129",
            "title": "Financial Statements & Consolidated Financial Statements (Form AOC-1)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 129 of the Companies Act, 2013:\n"
                "(1) The financial statements shall give a true and fair view of the state of affairs of the company, comply with the accounting standards "
                "notified under section 133 and shall be in the form or forms as may be provided for different class or classes of companies in Schedule III.\n"
                "(3) Where a company has one or more subsidiaries, including associate company and joint venture, it shall, in addition to financial statements "
                "provided under sub-section (2), prepare a consolidated financial statement of the company and of all the subsidiaries in the same form and manner "
                "as that of its own and also attach along with its financial statement, a separate statement containing the salient features of the financial statement "
                "of its subsidiary or subsidiaries in such form as may be prescribed [Form AOC-1]."
            ),
            "key_provisions": (
                "1. Statutory Ingredients: True and fair view, Schedule III compliance, Accounting Standards (AS/Ind AS) compliance.\n"
                "2. Mandatory Consolidation (CFS - Sec 129(3)):\n"
                "   - Applies to EVERY company having 1 or more subsidiaries, associate companies, or joint ventures;\n"
                "   - Salient features statement in Form AOC-1 must be attached to the financial statements.\n"
                "3. Laying at AGM: Standalone Financial Statements AND Consolidated Financial Statements must be laid before the AGM simultaneously."
            ),
            "thresholds_json": json.dumps({"Format": "Schedule III Division I (AS) or Division II (Ind AS)", "Consolidation Scope": "Subsidiaries, Associates, and Joint Ventures", "Salient Features Form": "Form AOC-1 attached to Balance Sheet"}),
            "mnemonic": "FINANCIAL STATEMENTS: True & Fair View + Schedule III + Mandatory Consolidation (Subs, Associates, JVs) with Form AOC-1!",
            "common_mistakes": "ICAI Trap: Thinking associate companies and joint ventures are excluded from consolidation. Under Section 129(3) Explanation, consolidation explicitly covers subsidiary, associate company, AND joint venture!",
            "card_question": "Explain the requirement for preparation and presentation of Consolidated Financial Statements under Section 129(3).",
            "card_answer": "Under Section 129(3), every company having one or more subsidiaries, associate companies, or joint ventures must prepare Consolidated Financial Statements (CFS) in addition to its standalone financial statements, following Schedule III and Accounting Standards. A separate statement containing salient features of all subsidiaries/associates must be attached in Form AOC-1.",
            "card_keywords": "Section 129, financial statements, true and fair view, Schedule III, consolidated financial statements CFS, Form AOC-1, associate company joint venture"
        },
        {
            "chapter_id": ch_map[9],
            "section_code": "Sec 134",
            "title": "Financial Statement Approval, Board's Report & Directors' Responsibility Statement",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 134 of the Companies Act, 2013:\n"
                "(1) The financial statement, including consolidated financial statement, shall be approved by the Board of Directors before they are signed "
                "on behalf of the Board by chairperson where he is authorised by the Board or by two directors out of which one shall be managing director, "
                "if any, and Chief Executive Officer, the Chief Financial Officer and the company secretary of the company, wherever they are appointed.\n"
                "(5) The Directors' Responsibility Statement referred to in clause (c) of sub-section (3) shall state that—\n"
                "(a) in the preparation of annual accounts, applicable accounting standards had been followed;\n"
                "(b) directors had selected accounting policies and applied them consistently;\n"
                "(c) directors had taken proper and sufficient care for maintenance of adequate accounting records;\n"
                "(d) directors had prepared annual accounts on a going concern basis;\n"
                "(e) internal financial controls laid down and operating effectively (listed cos);\n"
                "(f) systems to ensure compliance with all applicable laws."
            ),
            "key_provisions": (
                "1. Mandatory Signatories on Balance Sheet (Sec 134(1)):\n"
                "   - Chairperson (if authorized by Board), OR\n"
                "   - Two Directors (including MD if any);\n"
                "   - PLUS CEO, CFO, and Company Secretary (CS) wherever appointed.\n"
                "2. Auditor's Report Attachment: Financial statements must be submitted to auditor for report ONLY AFTER Board approval and signature.\n"
                "3. Directors' Responsibility Statement (DRS - 6 Assurances): Accounting standards followed, policies consistent, records maintained, going concern basis, internal financial controls (listed cos), statutory compliance."
            ),
            "thresholds_json": json.dumps({"Signatories": "Chairperson or 2 Directors (including MD) + CEO + CFO + CS", "DRS Inclusions": "6 Statutory assertions (AS, policies, records, going concern, IFC, compliance)"}),
            "mnemonic": "SIGNING FINANCIAL STATEMENTS: Chair or 2 Directors (MD included) + CEO + CFO + CS! DRS contains 6 Golden Assurances!",
            "common_mistakes": "ICAI Trap: Single director signing financial statements in a private company (other than OPC). Private companies have at least 2 directors, and BOTH must sign!",
            "card_question": "Who is required to sign the financial statements of a company under Section 134(1) and what are the contents of the Directors' Responsibility Statement?",
            "card_answer": "Under Section 134(1), financial statements must be signed by the Chairperson (if authorized) or by 2 directors (one being MD if any), and the CEO, CFO, and CS wherever appointed. The Directors' Responsibility Statement (DRS) must affirm: applicable AS followed, consistent policies, adequate records, going concern basis, internal financial controls operating effectively (listed cos), and compliance systems.",
            "card_keywords": "Section 134, signed on behalf of the Board, chairperson, two directors, managing director, CEO CFO CS, Directors Responsibility Statement DRS, going concern"
        },
        {
            "chapter_id": ch_map[9],
            "section_code": "Sec 136 & 137",
            "title": "Circulation of Financial Statements & Filing with ROC (Form AOC-4)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 136 & 137 of the Companies Act, 2013:\n"
                "Section 136 (Circulation of Financial Statements): A copy of financial statements, including consolidated financial statement, "
                "auditor's report and board's report, shall be sent to every member, debenture trustee, and other persons entitled, not less than twenty-one days "
                "before date of meeting. Shorter notice permitted if agreed by majority in number holding not less than 95% of paid-up capital.\n\n"
                "Section 137 (Copy Filed with Registrar): A copy of financial statements, including consolidated financial statement, "
                "adopted at AGM shall be filed with Registrar within thirty days of the date of AGM in Form AOC-4 (or AOC-4 XBRL / AOC-4 CFS)."
            ),
            "key_provisions": (
                "1. Member Circulation (Sec 136): At least 21 CLEAR DAYS before AGM. Shorter notice allowed with consent of 95% of paid-up voting capital (or 95% voting power).\n"
                "2. ROC Filing (Sec 137): File Form AOC-4 within 30 DAYS of AGM.\n"
                "3. If AGM Not Held (Sec 137(1) Proviso): File unadopted financial statements within 30 DAYS of the due date of AGM along with statement of reasons for not holding AGM.\n"
                "4. Separate Subsidiary Accounts: Listed company must place audited accounts of all foreign/domestic subsidiaries on its website."
            ),
            "thresholds_json": json.dumps({"Member Notice": "Not less than 21 Days before AGM", "Shorter Notice Consent": "95% of paid-up share capital / voting power", "ROC Filing Form": "Form AOC-4 / AOC-4 XBRL", "ROC Filing Window": "Within 30 Days of AGM"}),
            "mnemonic": "ACCOUNTS DISPATCH & FILING: Send to members 21 days before AGM; File Form AOC-4 with ROC within 30 days of AGM!",
            "common_mistakes": "ICAI Exam Favorite: AGM could not be held due to litigation. Company delays filing AOC-4 until AGM is held. WRONG! Section 137 mandates filing within 30 days of the due date of AGM regardless of whether AGM took place!",
            "card_question": "Explain the time limits for sending financial statements to members under Section 136 and filing them with the Registrar under Section 137.",
            "card_answer": "Under Section 136, audited financial statements must be sent to members at least 21 days before AGM (shorter notice allowed with 95% consent). Under Section 137, adopted financial statements must be filed with ROC in Form AOC-4 within 30 days of AGM. If AGM is not held, filing must be done within 30 days of the due date with reasons.",
            "card_keywords": "Section 136, circulation of financial statements, 21 days before AGM, shorter notice 95 percent, Section 137, Form AOC-4, within thirty days of AGM, AGM not held"
        },

        # =====================================================================
        # CHAPTER X: AUDIT AND AUDITORS (Sec 139 to 148)
        # =====================================================================
        {
            "chapter_id": ch_map[10],
            "section_code": "Sec 144",
            "title": "Auditor Not to Render Certain Services (The Eight Prohibited Services)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 144 of the Companies Act, 2013:\n"
                "An auditor appointed under this Act shall provide to the company only such other services as are approved by the Board of Directors "
                "or the audit committee, as the case may be, but which shall not include any of the following services (whether rendered directly or indirectly "
                "to the company or its holding company or subsidiary company), namely:—\n"
                "(a) accounting and book keeping services;\n"
                "(b) internal audit;\n"
                "(c) design and implementation of any financial information system;\n"
                "(d) actuarial services;\n"
                "(e) investment advisory services;\n"
                "(f) investment banking services;\n"
                "(g) rendering of outsourced financial services;\n"
                "(h) management services; and\n"
                "(i) any other kind of services as may be prescribed."
            ),
            "key_provisions": (
                "1. Absolute Statutory Prohibition: Statutory auditor CANNOT render any of the 8 prohibited services to:\n"
                "   - The company itself;\n"
                "   - Its holding company; OR\n"
                "   - Its subsidiary company.\n"
                "2. Directly or Indirectly: Rendered through individual, relative, partner, or parent/subsidiary network entity of the audit firm.\n"
                "3. Eight Prohibited Services:\n"
                "   (a) Accounting & bookkeeping;\n"
                "   (b) Internal audit;\n"
                "   (c) Financial information system design/implementation;\n"
                "   (d) Actuarial services;\n"
                "   (e) Investment advisory;\n"
                "   (f) Investment banking;\n"
                "   (g) Outsourced financial services;\n"
                "   (h) Management services."
            ),
            "thresholds_json": json.dumps({"Prohibited Target": "Company, Holding company, and Subsidiary company", "Scope of Ban": "Direct or Indirect (Partner, Relative, Network Firm)", "Number of Banned Services": "8 Specific Prohibitions"}),
            "mnemonic": "PROHIBITED AUDITOR SERVICES (A-I-D-A-I-I-O-M): Accounting, Internal audit, Design IT, Actuarial, Invest Advisory, Invest Banking, Outsourced finance, Management services!",
            "common_mistakes": "ICAI Exam Favorite Trap: 1. Auditor provides internal audit to the subsidiary of the audit client. ILLEGAL! Section 144 covers holding and subsidiary companies. 2. Tax audit and tax consultancy are NOT prohibited under Sec 144 (permitted with Audit Committee approval).",
            "card_question": "List the prohibited services that a statutory auditor cannot render under Section 144 of the Companies Act, 2013.",
            "card_answer": "Under Section 144, an auditor cannot render (directly or indirectly to company, holding, or subsidiary): (1) accounting and bookkeeping; (2) internal audit; (3) financial information system design/implementation; (4) actuarial services; (5) investment advisory; (6) investment banking; (7) outsourced financial services; and (8) management services.",
            "card_keywords": "Section 144, prohibited services, directly or indirectly, holding company subsidiary company, internal audit, accounting bookkeeping, investment banking, management services"
        },
        {
            "chapter_id": ch_map[10],
            "section_code": "Sec 148",
            "title": "Central Government to Specify Audit of Items of Cost (Cost Audit Thresholds)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 148 of the Companies Act, 2013 read with Companies (Cost Records and Audit) Rules, 2014:\n"
                "1. Maintenance of Cost Records (Rule 3): Mandatory for companies engaged in production of goods or providing services in Table A (Regulated) "
                "or Table B (Non-Regulated), if overall turnover from all products/services was ₹35 Crore or more in immediately preceding financial year (Micro/small co exempt).\n"
                "2. Cost Audit Thresholds (Rule 4):\n"
                "- Regulated Sector (Telecomm, Electricity, Petroleum, Drugs, Fertilizers, Sugar): Overall turnover >= ₹50 Crore AND aggregate turnover of specified product >= ₹25 Crore.\n"
                "- Non-Regulated Sector: Overall turnover >= ₹100 Crore AND aggregate turnover of specified product >= ₹35 Crore.\n"
                "3. Cost Auditor Appointment: Practicing Cost Accountant (CMA) appointed within 180 days of start of FY in Form CRA-2."
            ),
            "key_provisions": (
                "1. Cost Records Maintenance (Rule 3): Overall turnover $\ge ₹35\text{ Crore}$ in preceding FY in Form CRA-1.\n"
                "2. Mandatory Cost Audit (Rule 4 - High-Yield Exam Area):\n"
                "   - Regulated Sector: Overall $\ge ₹50\text{ Crore}$ AND Product $\ge ₹25\text{ Crore}$;\n"
                "   - Non-Regulated Sector: Overall $\ge ₹100\text{ Crore}$ AND Product $\ge ₹35\text{ Crore}$.\n"
                "3. Cost Audit Exemptions: Export revenue $> 75\%$ of total turnover, OR operating from a Special Economic Zone (SEZ).\n"
                "4. Cost Auditor Disqualification: Statutory auditor appointed under Sec 139 CANNOT be appointed as Cost Auditor!"
            ),
            "thresholds_json": json.dumps({"Cost Records Maintenance": "Overall turnover >= 35 Crore Rupees in preceding FY", "Cost Audit - Regulated": "Overall >= 50 Cr AND Product >= 25 Cr", "Cost Audit - Non-Regulated": "Overall >= 100 Cr AND Product >= 35 Cr", "Exemptions": "Exports > 75% or Operating in SEZ"}),
            "mnemonic": "COST AUDIT: Records = 35 Cr; Regulated Audit = 50 Cr / 25 Cr; Non-Regulated Audit = 100 Cr / 35 Cr! Exporter >75% & SEZ exempt!",
            "common_mistakes": "ICAI Exam Favorite: 1. A statutory auditor cannot conduct cost audit (must be a separate Cost Accountant in practice). 2. A company in SEZ is completely EXEMPT from cost audit, even if turnover is ₹500 Crore!",
            "card_question": "Explain the turnover thresholds for maintenance of cost records and cost audit under Section 148 of the Companies Act, 2013.",
            "card_answer": "Under Section 148 and Rules: (1) Cost records (CRA-1) required if overall turnover >= Rs. 35 Crore in preceding FY. (2) Cost audit required: for Regulated Sector if overall turnover >= Rs. 50 Cr and product turnover >= Rs. 25 Cr; for Non-Regulated Sector if overall turnover >= Rs. 100 Cr and product turnover >= Rs. 35 Cr. Units in SEZs or with export revenue > 75% are exempt.",
            "card_keywords": "Section 148, cost records CRA-1, turnover 35 crore, cost audit CRA-2, regulated sector 50 crore 25 crore, non-regulated 100 crore 35 crore, SEZ exemption"
        }
    ]

    print(f"\nTotal Company Law Part 2 items to seed: {len(items)}")

    for p in items:
        c.execute("SELECT id FROM sections WHERE applicable_act = ? AND section_code = ?", (p['applicable_act'], p['section_code']))
        row = c.fetchone()
        if row:
            sec_id = row[0]
            print(f"Updating: {p['section_code']}")
            c.execute("""
            UPDATE sections SET
                chapter_id = ?,
                title = ?,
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
                p['chapter_id'], p['title'], p['key_provisions'], p['thresholds_json'],
                p['common_mistakes'], p['exam_priority'], p['item_type'], p['mnemonic'],
                p['sort_order'], p['bare_act_text'], p['is_amended'], p['amendment_note'],
                sec_id
            ))
        else:
            print(f"Inserting: {p['section_code']}")
            c.execute("""
            INSERT INTO sections (
                chapter_id, section_code, title, applicable_act, tax_year,
                legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                exam_priority, source_verified, item_type, mnemonic, sort_order,
                bare_act_text, is_amended, amendment_note
            ) VALUES (?, ?, ?, ?, '2026-27', NULL, ?, ?, ?, ?, 'ICAI_MODULE_VERIFIED', ?, ?, ?, ?, ?, ?)
            """, (
                p['chapter_id'], p['section_code'], p['title'], p['applicable_act'],
                p['key_provisions'], p['thresholds_json'], p['common_mistakes'],
                p['exam_priority'], p['item_type'], p['mnemonic'], p['sort_order'],
                p['bare_act_text'], p['is_amended'], p['amendment_note']
            ))
            sec_id = c.lastrowid

        # Update or Insert active_recall_cards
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
    print("Company Law Part 2 seeding completed successfully!")

if __name__ == "__main__":
    seed_company_law_part2()
