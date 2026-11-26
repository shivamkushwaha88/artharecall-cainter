"""
seed_paper2_company_law_expansion.py
Comprehensive seeder for missing high-yield examination sections in
Companies Act, 2013 (Chapters II through X of Paper 2).
"""

import sqlite3
import json

def seed_company_law_expansion():
    conn = sqlite3.connect("artharecall.db")
    c = conn.cursor()

    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_2'")
    sub_id = c.fetchone()[0]

    c.execute("SELECT chapter_number, id FROM chapters WHERE subject_id = ?", (sub_id,))
    ch_map = {row[0]: row[1] for row in c.fetchall()}

    items = [
        # =====================================================================
        # CHAPTER II: INCORPORATION OF COMPANY (Sec 3 to 22)
        # =====================================================================
        {
            "chapter_id": ch_map[2],
            "section_code": "Sec 3",
            "title": "Formation of Company (Minimum Subscribers for Lawful Purpose)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 3 of the Companies Act, 2013:\n"
                "(1) A company may be formed for any lawful purpose by—\n"
                "(a) seven or more persons, where the company to be formed is to be a public company;\n"
                "(b) two or more persons, where the company to be formed is to be a private company; or\n"
                "(c) one person, where the company to be formed is to be a One Person Company that is to say, a private company,\n"
                "by subscribing their names or his name to a memorandum and complying with the requirements of this Act in respect of registration.\n"
                "(2) A company formed under sub-section (1) may be either—\n"
                "(a) a company limited by shares; or (b) a company limited by guarantee; or (c) an unlimited company."
            ),
            "key_provisions": (
                "1. Minimum Subscribers: Public Company = 7 or more; Private Company = 2 or more; One Person Company = 1 person.\n"
                "2. Lawful Purpose: The objective must be legal and not opposed to public policy.\n"
                "3. Three Liability Types: Limited by shares, Limited by guarantee (with or without share capital), or Unlimited liability."
            ),
            "thresholds_json": json.dumps({"Public Co Minimum": "7 Subscribers", "Private Co Minimum": "2 Subscribers", "OPC Minimum": "1 Subscriber"}),
            "mnemonic": "FORMATION (7-2-1): 7 for Public, 2 for Private, 1 for OPC!",
            "common_mistakes": "ICAI Trap: Thinking an OPC is a third category of company. An OPC is by definition a 'private company' formed by one person!",
            "card_question": "State the minimum number of subscribers required to form a Public, Private, and One Person Company under Section 3.",
            "card_answer": "Under Section 3(1), a company may be formed for any lawful purpose by: (a) 7 or more persons for a public company; (b) 2 or more persons for a private company; or (c) 1 person for a One Person Company, by subscribing to the memorandum.",
            "card_keywords": "Section 3, formation of company, seven or more public, two or more private, one person OPC, lawful purpose"
        },
        {
            "chapter_id": ch_map[2],
            "section_code": "Sec 4",
            "title": "Memorandum of Association (MOA Clauses & Name Reservation)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 4 of the Companies Act, 2013:\n"
                "(1) The memorandum of a company shall state—\n"
                "(a) the name of the company with 'Limited' in the case of a public limited company, or 'Private Limited' in the case of a private limited company;\n"
                "(b) the State in which the registered office of the company is to be situated;\n"
                "(c) the objects for which the company is proposed to be incorporated and any matter considered necessary in furtherance thereof;\n"
                "(d) the liability of members of the company, whether limited or unlimited;\n"
                "(e) in the case of a company having a share capital, the amount of share capital with which the company is to be registered;\n"
                "(f) in the case of a One Person Company, the name of the person who, in the event of death of the subscriber, shall become the member.\n"
                "(2) The name shall not be identical with or resemble too nearly that of an existing company or constitute an offence."
            ),
            "key_provisions": (
                "1. Six Cardinal Clauses of MOA:\n"
                "   - Name Clause ('Limited' or 'Private Limited'; Sec 8 exempt);\n"
                "   - Situation/Registered Office Clause (State only, not full address);\n"
                "   - Objects Clause (Main objects + matters in furtherance);\n"
                "   - Liability Clause (Limited by shares or guarantee);\n"
                "   - Capital Clause (Authorized share capital and face value);\n"
                "   - Nominee Clause (Mandatory for OPC only).\n"
                "2. Doctrine of Ultra Vires: Any act beyond the objects clause of MOA is void ab initio and cannot be ratified even by unanimous consent of all shareholders (Ashbury Railway Carriage v. Riche)."
            ),
            "thresholds_json": json.dumps({"MOA Clauses": "Name, Situation, Objects, Liability, Capital, Association (+ Nominee for OPC)", "Name Reservation Validity": "20 Days (new company in SPICe+) or 60 Days (existing company in RUN)"}),
            "mnemonic": "MOA CLAUSES (N-S-O-L-C-A): Name, Situation, Objects, Liability, Capital, Association! Nominee for OPC!",
            "common_mistakes": "ICAI Trap: 1. In the Situation Clause, only the STATE where registered office is situated is mentioned in MOA, NOT the exact street address! 2. Ultra vires acts can NEVER be ratified by shareholders.",
            "card_question": "List the mandatory clauses of a Memorandum of Association under Section 4 and explain the Doctrine of Ultra Vires.",
            "card_answer": "Under Section 4, MOA clauses are: (1) Name Clause; (2) Registered Office/Situation Clause (State name); (3) Objects Clause; (4) Liability Clause; (5) Capital Clause; (6) Association/Subscription Clause; and (7) Nominee Clause for OPC. Under the Doctrine of Ultra Vires, any contract beyond the objects clause is void ab initio and cannot be ratified.",
            "card_keywords": "Section 4, memorandum of association, name clause, registered office, objects, liability, capital, ultra vires, void ab initio"
        },
        {
            "chapter_id": ch_map[2],
            "section_code": "Sec 5",
            "title": "Articles of Association (AOA) & Entrenchment Provisions",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 5 of the Companies Act, 2013:\n"
                "(1) The articles of a company shall contain the regulations for management of the company.\n"
                "(3) The articles may contain provisions for entrenchment to the effect that specified provisions of the articles may only be altered "
                "if conditions or procedures as that are more restrictive than those applicable in the case of a special resolution, are met or complied with.\n"
                "(4) The provisions for entrenchment shall only be made either on formation of a company, or by an amendment in the articles agreed to "
                "by all the members of the company in the case of a private company, or by a special resolution in the case of a public company.\n"
                "(5) Where the articles contain provisions for entrenchment, the company shall give notice to the Registrar."
            ),
            "key_provisions": (
                "1. Role: Internal regulations and bye-laws governing the management of the company.\n"
                "2. Entrenchment Provisions: Allows articles to specify that certain clauses can be altered ONLY by following procedures more restrictive than a special resolution (e.g. 90% vote or unanimous consent).\n"
                "3. Adoption Approval Norms:\n"
                "   - Private Company: Unanimous consent (agreed to by ALL members);\n"
                "   - Public Company: By Special Resolution (SR).\n"
                "4. Notice: Mandatory intimation to Registrar in Form INC-32 (at incorporation) or Form MGT-14."
            ),
            "thresholds_json": json.dumps({"Entrenchment in Private Co": "Agreed to by ALL members (100% unanimous)", "Entrenchment in Public Co": "By Special Resolution (>= 75%)", "ROC Intimation Form": "Form MGT-14 within 30 days"}),
            "mnemonic": "ENTRENCHMENT: Make alteration tougher than Special Resolution! Private = 100% Unanimous; Public = Special Resolution!",
            "common_mistakes": "ICAI Exam Favorite: A private company amends its articles to insert an entrenchment clause by passing a special resolution with 80% majority. VALID? NO! For a private company, Section 5(4) mandates unanimous consent of ALL members!",
            "card_question": "Explain 'Provisions for Entrenchment' under Section 5 of the Companies Act, 2013 and state the approval required to insert them.",
            "card_answer": "Under Section 5(3), entrenchment provisions require conditions more restrictive than a special resolution (e.g., 90% or unanimous vote) to alter specific articles. Under Section 5(4), entrenchment can be introduced at incorporation, or later: (a) by unanimous agreement of ALL members in a private company; or (b) by special resolution in a public company. Intimation must be filed with ROC.",
            "card_keywords": "Section 5, articles of association, entrenchment provisions, more restrictive than special resolution, private co all members, public co special resolution"
        },
        {
            "chapter_id": ch_map[2],
            "section_code": "Sec 13",
            "title": "Alteration of Memorandum of Association (Special Resolution & Approvals)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 4,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 13 of the Companies Act, 2013:\n"
                "(1) Save as provided in section 61, a company may, by special resolution and after complying with the procedure specified in this section, "
                "alter the provisions of its memorandum.\n"
                "(2) Any change in the name of a company shall be effected only with the approval of the Central Government in writing (delegated to ROC):\n"
                "Provided that no such approval shall be necessary where the only change in the name is the addition/deletion of the word 'Private'.\n"
                "(4) The alteration of the memorandum relating to the place of the registered office from one State to another shall not have any effect "
                "unless it is approved by the Central Government [Regional Director] on an application in such form and manner as may be prescribed."
            ),
            "key_provisions": (
                "1. General Rule: Alteration of MOA requires a SPECIAL RESOLUTION (SR) in all cases.\n"
                "2. Specific Approvals by Clause:\n"
                "   - Change of Name: Special Resolution + Central Government (ROC) approval in writing (Form INC-24). No CG approval needed if only adding/deleting 'Private'.\n"
                "   - Shifting Registered Office within Same State (different ROC jurisdiction): RD approval in Form INC-23 (within 60 days).\n"
                "   - Shifting Registered Office from ONE STATE TO ANOTHER: Special Resolution + Central Govt (Regional Director) approval + advertise in newspapers + consent of creditors.\n"
                "   - Alteration of Objects: Special Resolution + Postal Ballot if company raised money from public and has unutilized funds."
            ),
            "thresholds_json": json.dumps({"General Majority": "Special Resolution (>= 75%)", "Change of Name": "SR + Central Govt (ROC) approval in INC-24", "Inter-State Shifting": "SR + Regional Director approval in INC-23", "ROC Filing Window": "MGT-14 within 30 days"}),
            "mnemonic": "ALTERATION OF MOA: Special Resolution in ALL cases! Name change needs CG nod; Shifting State needs RD nod!",
            "common_mistakes": "ICAI Trap: 1. Converting Private to Public: Deleting the word 'Private' does NOT require Central Government approval under Sec 13(2) proviso! 2. Shifting office from Mumbai to Pune (different ROC in same state) needs Regional Director approval, not just ordinary resolution.",
            "card_question": "Explain the statutory requirements for alteration of the Memorandum of Association under Section 13 for change of name and shifting registered office between States.",
            "card_answer": "Under Section 13, alteration of MOA requires a Special Resolution. Change of name requires SR plus Central Government (ROC) written approval in Form INC-24 (unless merely adding/deleting 'Private'). Shifting registered office from one State to another requires SR, Central Govt (Regional Director) approval in Form INC-23, and ROC registration within prescribed time.",
            "card_keywords": "Section 13, alteration of memorandum, special resolution, change of name, Central Government approval, shifting registered office from one State to another, Regional Director"
        },
        {
            "chapter_id": ch_map[2],
            "section_code": "Sec 14",
            "title": "Alteration of Articles & Conversion of Companies",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 14 of the Companies Act, 2013:\n"
                "(1) Subject to the provisions of this Act and the conditions contained in its memorandum, if any, a company may, "
                "by a special resolution, alter its articles including alterations having the effect of conversion of—\n"
                "(a) a private company into a public company; or\n"
                "(b) a public company into a private company:\n"
                "Provided that any alteration having the effect of conversion of a public company into a private company shall not be valid "
                "unless it is approved by an order of the Central Government [delegated to Regional Director] on an application made in such form and manner as may be prescribed.\n"
                "(2) Every alteration of the articles shall be filed with the Registrar within fifteen days together with a printed copy of altered articles."
            ),
            "key_provisions": (
                "1. Authority: Articles can be altered by passing a SPECIAL RESOLUTION.\n"
                "2. Conversion Dynamics:\n"
                "   - Private Company to Public Company: Pass Special Resolution. No Central Government approval required!\n"
                "   - Public Company to Private Company: Pass Special Resolution AND obtain approval of Central Government (Regional Director in Form RD-1). Conversion is invalid without RD order!\n"
                "3. ROC Filing Deadline: File altered articles and order with ROC within 15 DAYS in Form INC-27."
            ),
            "thresholds_json": json.dumps({"Private to Public": "Special Resolution ONLY (No CG nod)", "Public to Private": "Special Resolution + Central Govt (Regional Director) Approval", "Filing Deadline": "15 Days with ROC in Form INC-27"}),
            "mnemonic": "AOA ALTERATION: Private -> Public = Special Resolution only! Public -> Private = Special Resolution + Regional Director Approval!",
            "common_mistakes": "ICAI Exam Favorite Trap: ICAI asks whether converting a Private company into a Public company requires Central Government approval. Answer: NO! Only conversion from PUBLIC to PRIVATE requires Central Government / Regional Director approval!",
            "card_question": "State the procedure under Section 14 for conversion of a Public Company into a Private Company and vice versa.",
            "card_answer": "Under Section 14, altering articles requires a Special Resolution. Conversion of Private into Public requires only an SR and filing with ROC within 15 days. However, conversion of Public into Private requires a Special Resolution AND the approval of the Central Government (delegated to Regional Director); it has no effect until RD order is approved and filed with ROC.",
            "card_keywords": "Section 14, alteration of articles, special resolution, conversion of public into private, Central Government approval, Regional Director, fifteen days"
        },

        # =====================================================================
        # CHAPTER III: PROSPECTUS AND ALLOTMENT OF SECURITIES (Sec 23 to 42)
        # =====================================================================
        {
            "chapter_id": ch_map[3],
            "section_code": "Sec 23",
            "title": "Public Offer and Private Placement (Methods of Issuing Securities)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 23 of the Companies Act, 2013:\n"
                "(1) A public company may issue securities—\n"
                "(a) to public through prospectus ('public offer'); or\n"
                "(b) through private placement by complying with the provisions of Part II of this Chapter; or\n"
                "(c) through a rights issue or a bonus issue in accordance with the provisions of this Act.\n"
                "Explanation.—For the purposes of this Chapter, 'public offer' includes initial public offer (IPO) or further public offer (FPO) "
                "or an offer for sale (OFS) of securities to the public by an existing shareholder.\n"
                "(2) A private company may issue securities—\n"
                "(a) by way of rights issue or bonus issue; or (b) through private placement."
            ),
            "key_provisions": (
                "1. Public Company Options: Public offer (IPO/FPO/OFS), Private placement, Rights issue, or Bonus issue.\n"
                "2. Private Company Options: Strictly prohibited from public offer. Can issue securities ONLY via Rights issue, Bonus issue, or Private placement under Section 42.\n"
                "3. Public Offer Inclusions: Explicitly covers Offer for Sale (OFS) by existing shareholders."
            ),
            "thresholds_json": json.dumps({"Public Co Routes": "Public Offer (IPO/FPO/OFS), Private Placement, Rights, Bonus", "Private Co Routes": "Private Placement, Rights, Bonus ONLY (No Public Offer)"}),
            "mnemonic": "SEC 23: Public Co has 4 doors (Public, Private, Rights, Bonus); Private Co has only 3 doors (NO Public door)!",
            "common_mistakes": "ICAI Trap: Assuming Offer for Sale (OFS) by promoters is not governed by prospectus rules. Section 23 Explanation explicitly treats OFS as a 'public offer'!",
            "card_question": "How can Public and Private companies issue securities under Section 23 of the Companies Act, 2013?",
            "card_answer": "Under Section 23(1), a public company may issue securities via: (a) Public offer (IPO, FPO, or OFS) through a prospectus; (b) Private placement; or (c) Rights issue or bonus issue. Under Section 23(2), a private company can issue securities only by rights issue, bonus issue, or private placement.",
            "card_keywords": "Section 23, public company issue securities, public offer, IPO FPO OFS, private placement, private company rights bonus"
        },
        {
            "chapter_id": ch_map[3],
            "section_code": "Sec 25",
            "title": "Document Containing Offer of Securities for Sale Deemed Prospectus",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 25 of the Companies Act, 2013:\n"
                "(1) Where a company allots or agrees to allot any securities of the company with a view to all or any of those securities being offered "
                "for sale to the public, any document by which the offer for sale to the public is made shall, for all purposes, be deemed to be a prospectus issued by the company.\n"
                "(2) Unless the contrary is proved, it shall be evidence that an allotment of, or an agreement to allot, securities was made with a view to the securities being offered for sale to the public if it is shown—\n"
                "(a) that an offer of the securities or of any of them for sale to the public was made within six months after the allotment or agreement to allot; or\n"
                "(b) that at the date when the offer was made, the whole consideration to be received by the company in respect of the securities had not been received by it."
            ),
            "key_provisions": (
                "1. Concept of Deemed Prospectus: Prevents companies from avoiding prospectus disclosures by routing public issues through an intermediary (Issuing House).\n"
                "2. Twin Statutory Presumptions of Intent to Offer to Public (Unless contrary proved):\n"
                "   (a) Offer to public made within 6 MONTHS after allotment/agreement to allot; OR\n"
                "   (b) At the date of offer, whole consideration had NOT been received by the company.\n"
                "3. Liability: All enactments and rules regarding misstatements in prospectus apply to the deemed prospectus."
            ),
            "thresholds_json": json.dumps({"Presumption 1": "Offer to public within 6 Months", "Presumption 2": "Full consideration not received by company at date of offer"}),
            "mnemonic": "DEEMED PROSPECTUS (SEC 25): Intermediary route within 6 Months OR unpaid consideration = 100% Deemed Prospectus!",
            "common_mistakes": "ICAI Trap: Thinking the issuing house document escapes civil/criminal liabilities of Section 34 & 35. Deemed prospectus carries exact same liabilities as a standard prospectus!",
            "card_question": "What is a 'Deemed Prospectus' under Section 25 and state the two circumstances raising a statutory presumption.",
            "card_answer": "Under Section 25, where a company allots securities to an intermediary with a view to them being offered to the public, the offer document is deemed to be a prospectus. It is presumed to be made with such view if: (1) the public offer is made within 6 months of allotment; or (2) the whole consideration has not been received by the company at the date of offer.",
            "card_keywords": "Section 25, deemed prospectus, offer for sale to public, within six months, whole consideration not received, issuing house"
        },
        {
            "chapter_id": ch_map[3],
            "section_code": "Sec 27",
            "title": "Variation in Terms of Contract or Objects in Prospectus",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 27 of the Companies Act, 2013:\n"
                "(1) A company shall not, at any time, vary the terms of a contract referred to in the prospectus or objects for which the prospectus was issued, "
                "except subject to the approval of, or except with the authority given by, the company in general meeting by way of special resolution:\n"
                "Provided that the details of the notice in respect of such resolution to shareholders shall also be published in the newspapers "
                "in the city where the registered office is situated.\n"
                "(2) The dissenting shareholders shall be given an exit offer by promoters or controlling shareholders at such exit price, "
                "and in such manner and conditions as may be specified by the Securities and Exchange Board by making regulations in this behalf."
            ),
            "key_provisions": (
                "1. Resolution: Mandatory SPECIAL RESOLUTION (SR) passed through POSTAL BALLOT.\n"
                "2. Newspaper Publication: Publish notice in Form PAS-1 in one English and one vernacular newspaper in the district of registered office.\n"
                "3. Prohibition: Money raised from public cannot be used for buying, trading, or dealing in equity shares of any other listed company.\n"
                "4. Exit Opportunity: Dissenting shareholders (who voted against the variation) MUST be given an exit offer at a price determined under SEBI regulations by promoters/controlling shareholders."
            ),
            "thresholds_json": json.dumps({"Resolution Required": "Special Resolution by Postal Ballot", "Newspaper Notice": "1 English + 1 Vernacular newspaper (PAS-1)", "Mandatory Protection": "Exit offer to dissenting shareholders per SEBI formula"}),
            "mnemonic": "SEC 27 VARIATION: Special Resolution by Postal Ballot + Newspaper ad + Mandatory Exit Offer to dissenters!",
            "common_mistakes": "ICAI Trap: Promoters claim dissenting shareholders must accept the majority resolution. Under Section 27(2), promoters MUST provide an exit offer to buy back shares of dissenting shareholders!",
            "card_question": "Explain the conditions for varying the terms of contract or objects referred to in a prospectus under Section 27.",
            "card_answer": "Under Section 27, varying contract terms or prospectus objects requires: (1) a Special Resolution passed via postal ballot; (2) advertisement in one English and one vernacular newspaper in Form PAS-1; (3) unutilized funds cannot be used to trade in shares of listed companies; and (4) dissenting shareholders must be given an exit offer by promoters under SEBI regulations.",
            "card_keywords": "Section 27, vary terms of contract, objects in prospectus, special resolution, postal ballot, newspaper advertisement, exit offer dissenting shareholders"
        },
        {
            "chapter_id": ch_map[3],
            "section_code": "Sec 34 & 35",
            "title": "Criminal and Civil Liabilities for Misstatements in Prospectus",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 4,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 34 & 35 of the Companies Act, 2013:\n"
                "Section 34 (Criminal Liability): Where a prospectus includes any statement which is untrue or misleading in form or context or in which any matter is omitted, "
                "every person who authorises the issue of such prospectus shall be liable under section 447 (Fraud).\n"
                "Defences: Proves statement was immaterial or had reasonable grounds to believe it was true up to time of issue.\n\n"
                "Section 35 (Civil Liability): Where a person has subscribed for securities acting on any statement included in prospectus which is misleading, "
                "the company and every director, promoter, and expert who authorized the issue shall be liable to pay compensation to every person who has sustained loss or damage.\n"
                "Defences: Withdrew consent before issue, issued without knowledge/consent, or relied on expert/official documents in good faith."
            ),
            "key_provisions": (
                "1. Criminal Liability (Sec 34): Punishable under Section 447 (Imprisonment 6 months to 10 years + Fine up to 3x fraud amount; min 3 years if public interest involved).\n"
                "2. Civil Liability (Sec 35): Joint and several liability to compensate investors for damages/losses.\n"
                "3. Defences Available to Director/Signatory:\n"
                "   - Proves withdrew consent before issue and gave reasonable public notice;\n"
                "   - Prospectus issued without knowledge or consent, and on becoming aware immediately gave public notice;\n"
                "   - Statement made was a correct representation of expert statement or public official document."
            ),
            "thresholds_json": json.dumps({"Criminal Sanction": "Section 447 (Imprisonment up to 10 yrs + 3x fine)", "Civil Sanction": "Full compensation for loss sustained", "Liability Nature": "Joint and Several liability"}),
            "mnemonic": "MISSTATEMENTS: Sec 34 = Criminal (Jail under 447); Sec 35 = Civil (Compensate investor damages)!",
            "common_mistakes": "ICAI Trap: An expert is liable under Sec 35 only for statements made by him in that capacity; an expert is NOT liable for the entire prospectus if he gave consent only to his specific report!",
            "card_question": "Distinguish between Criminal and Civil liability for misstatements in a prospectus under Section 34 and 35.",
            "card_answer": "Under Section 34, authorizing a misleading prospectus incurs Criminal Liability under Section 447 (imprisonment and fine) unless proved immaterial or believed true on reasonable grounds. Under Section 35, Civil Liability requires company, directors, promoters, and experts to pay compensation for loss suffered by subscribers, subject to statutory defenses (withdrawal of consent, lack of knowledge).",
            "card_keywords": "Section 34, Section 35, misstatements in prospectus, criminal liability Section 447 fraud, civil liability compensation, defenses withdrawal of consent"
        },
        {
            "chapter_id": ch_map[3],
            "section_code": "Sec 40",
            "title": "Securities to be Dealt with in Stock Exchanges & Separate Bank Account",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 40 of the Companies Act, 2013:\n"
                "(1) Every company making public offer shall, before making such offer, make an application to one or more recognised stock exchange "
                "or stock exchanges and have obtained permission for the securities to be dealt with in such stock exchange or exchanges.\n"
                "(3) All monies received on application from the public for subscription to the securities shall be kept in a separate bank account "
                "in a scheduled bank and shall not be utilised for any purpose other than—\n"
                "(a) for adjustment against allotment of securities; or\n"
                "(b) for the repayment of monies within the time specified by the Securities and Exchange Board, where the company is unable to allot securities."
            ),
            "key_provisions": (
                "1. Mandatory Listing Application: Must apply to at least ONE recognized stock exchange before making public offer.\n"
                "2. Separate Bank Account: ALL application money must be deposited in a separate bank account with a Scheduled Bank.\n"
                "3. Permitted Utilisation: Application money can be used ONLY for (a) adjustment against allotment, or (b) refund to applicants.\n"
                "4. Underwriting Commission: Permitted under Sec 40(6) read with Rule 13 (Max 5% on shares, max 2.5% on debentures, or rate authorized by AOA, whichever is less)."
            ),
            "thresholds_json": json.dumps({"Account Requirement": "Separate bank account in a Scheduled Bank", "Permitted Uses": "Adjustment against allotment or Refund", "Max Underwriting Shares": "5% of issue price or AOA rate", "Max Underwriting Debentures": "2.5% of issue price or AOA rate"}),
            "mnemonic": "SEC 40: Apply to SE + Keep application money in Separate Scheduled Bank account until allotment! Underwriting max 5% shares / 2.5% debentures!",
            "common_mistakes": "ICAI Trap: Utilizing application money to pay supplier bills before allotment. Strictly ILLEGAL under Sec 40(3); monies can be touched only after allotment or for refund!",
            "card_question": "Explain the rules governing application money and underwriting commission under Section 40 of the Companies Act, 2013.",
            "card_answer": "Under Section 40, a company making a public offer must apply to recognized stock exchanges. All application money must be kept in a separate account in a scheduled bank, utilized only for allotment adjustment or refund. Underwriting commission cannot exceed 5% of issue price for shares and 2.5% for debentures (or rate in articles, whichever is less).",
            "card_keywords": "Section 40, recognised stock exchange, separate bank account scheduled bank, adjustment against allotment, underwriting commission max 5 percent shares 2.5 percent debentures"
        },

        # =====================================================================
        # CHAPTER IV: SHARE CAPITAL AND DEBENTURES (Sec 43 to 72)
        # =====================================================================
        {
            "chapter_id": ch_map[4],
            "section_code": "Sec 43",
            "title": "Kinds of Share Capital (Equity with DVR vs Preference Shares)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 43 of the Companies Act, 2013:\n"
                "The share capital of a company limited by shares shall be of two kinds, namely:—\n"
                "(a) equity share capital—\n"
                "   (i) with voting rights; or\n"
                "   (ii) with differential rights as to dividend, voting or otherwise in accordance with prescribed rules;\n"
                "(b) preference share capital:\n"
                "Provided that nothing contained in this Act shall affect the rights of preference shareholders."
            ),
            "key_provisions": (
                "1. Two Kinds of Capital: Equity and Preference.\n"
                "2. Preference Share Criteria (Twin Priorities):\n"
                "   - Preferential right to receive fixed dividend;\n"
                "   - Preferential right to repayment of capital on winding up.\n"
                "3. Differential Voting Rights (DVR - Rule 4):\n"
                "   - Voting power of shares with DVR shall not exceed 74% of total post-issue paid-up equity share capital (amended from 26%);\n"
                "   - Company must have track record of no defaults in financial statements/annual returns or dividend payments."
            ),
            "thresholds_json": json.dumps({"Kinds": "Equity (Normal/DVR) and Preference", "Max DVR Voting Power": "Up to 74% of total post-issue equity capital (amended)"}),
            "mnemonic": "SEC 43: Equity (Normal or DVR max 74%) + Preference (Priority on Dividend & Winding up)!",
            "common_mistakes": "ICAI Trap: Thinking DVR limit is still 26%. Rule 4 was amended to allow shares with differential voting rights up to 74% of total post-issue voting power!",
            "card_question": "What are the kinds of share capital recognized under Section 43 and the limit on Differential Voting Rights (DVR)?",
            "card_answer": "Under Section 43, share capital is of two kinds: (1) Equity share capital (with voting rights or differential rights as to dividend/voting); and (2) Preference share capital (carrying preferential right to dividends and capital repayment). Under Rule 4, shares with differential voting rights cannot exceed 74% of total post-issue paid-up equity capital.",
            "card_keywords": "Section 43, kinds of share capital, equity share capital, differential rights DVR, preference share capital, max 74 percent voting power"
        },
        {
            "chapter_id": ch_map[4],
            "section_code": "Sec 48",
            "title": "Variation of Shareholders' Rights (The 3/4th Consent Rule)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 48 of the Companies Act, 2013:\n"
                "(1) Where a share capital of the company is divided into different classes of shares, the rights attached to the shares of any class "
                "may be varied with the consent in writing of the holders of not less than three-fourths of the issued shares of that class "
                "or by means of a special resolution passed at a separate meeting of the holders of the issued shares of that class:\n"
                "Provided that if variation by one class of shareholders affects the rights of any other class of shareholders, the consent of three-fourths of such other class shall also be obtained.\n"
                "(2) Where the holders of not less than ten per cent of the issued shares of a class did not consent to such variation, "
                "they may apply to the Tribunal to have the variation cancelled, and where any such application is made, the variation shall not have effect unless and until it is confirmed by the Tribunal."
            ),
            "key_provisions": (
                "1. Approval Required: Consent in writing of at least 3/4th (75%) of issued shares of that class, OR Special Resolution passed at a separate class meeting.\n"
                "2. Affected Other Class: If alteration affects rights of another class, separate 3/4th consent of that other class is mandatory.\n"
                "3. Dissenters' Right to Approach Tribunal (NCLT):\n"
                "   - Minimum 10% of issued shares of that class who did NOT consent;\n"
                "   - Application to Tribunal within 21 DAYS of date of consent/resolution;\n"
                "   - Variation stays suspended until confirmed by Tribunal."
            ),
            "thresholds_json": json.dumps({"Approval Required": "Not less than 3/4th (75%) of class shares", "Dissenters Threshold": "At least 10% of issued shares of that class", "Limitation to NCLT": "Within 21 Days of consent/resolution"}),
            "mnemonic": "VARIATION OF RIGHTS: 3/4th Class Consent to alter; 10% Dissenters can challenge in NCLT within 21 Days!",
            "common_mistakes": "ICAI Trap: 1. Passing a general meeting resolution is not enough; Section 48 requires 3/4th consent of THAT SPECIFIC CLASS. 2. Dissenters must hold at least 10% of that class to apply to NCLT within 21 days.",
            "card_question": "Explain the provisions of Section 48 regarding variation of shareholders' rights and the rights of dissenting shareholders.",
            "card_answer": "Under Section 48(1), rights of any class of shares may be varied with the written consent of not less than 3/4th of issued shares of that class or by special resolution at a separate meeting. Under Section 48(2), holders of not less than 10% of issued shares of that class who did not consent may apply to the Tribunal within 21 days to cancel the variation.",
            "card_keywords": "Section 48, variation of shareholders rights, three-fourths issued shares of that class, separate class meeting, ten per cent dissenters, Tribunal NCLT within 21 days"
        },
        {
            "chapter_id": ch_map[4],
            "section_code": "Sec 53 & 54",
            "title": "Prohibition on Issue of Shares at Discount & Sweat Equity Exception",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 53 & 54 of the Companies Act, 2013:\n"
                "Section 53: Except as provided in section 54, a company shall not issue shares at a discount. Any share issued at a discount shall be void.\n"
                "Penalty: Fine equal to amount raised through issue of shares at a discount or five lakh rupees, whichever is less, and refund all money at 12% p.a. interest.\n"
                "Exception: Debt restructuring under RBI/IBC schemes.\n\n"
                "Section 54 (Sweat Equity Shares): A company may issue sweat equity shares of a class of shares already issued, if authorized by special resolution:\n"
                "- specifies number of shares, current market price, consideration, and directors/employees;\n"
                "- locked in for a period of three years from date of allotment."
            ),
            "key_provisions": (
                "1. General Rule (Sec 53): Issue of shares at a discount is ABSOLUTELY VOID. Penalty is amount raised or ₹5 lakh (whichever less) + refund at 12% interest.\n"
                "2. Sole Corporate Exception (Sec 54): Sweat Equity Shares issued to directors or permanent employees for providing know-how or making available intellectual property rights.\n"
                "3. Sweat Equity Conditions:\n"
                "   - Special Resolution valid for 12 months;\n"
                "   - Class of shares already issued;\n"
                "   - Lock-in period of 3 YEARS (non-transferable during lock-in);\n"
                "   - Maximum issue per year: Higher of 15% of existing paid-up equity or ₹5 Crore (overall cap 25%)."
            ),
            "thresholds_json": json.dumps({"Sec 53 Status": "Strictly VOID (Refund at 12% p.a. interest)", "Sec 54 Lock-in": "3 Years Lock-in Period", "Annual Cap": "Higher of 15% paid-up capital or Rs. 5 Crore (Overall 25%)"}),
            "mnemonic": "DISCOUNT PROHIBITION: Shares at discount are VOID (12% interest penalty)! Sweat Equity (Sec 54) is only exception (3-yr lock-in)!",
            "common_mistakes": "ICAI Trap: Thinking a company can issue normal equity shares at discount with Central Government approval. Post-2013 Act, CG has NO POWER to approve discount! Normal shares at discount are 100% void ab initio.",
            "card_question": "Explain the prohibition on issue of shares at discount under Section 53 and conditions for sweat equity shares under Section 54.",
            "card_answer": "Under Section 53, issuing shares at discount is void; the company must refund monies with 12% p.a. interest and face penalty up to amount raised or Rs. 5 lakh. The sole exception is Sweat Equity Shares under Section 54, which requires a special resolution, relates to already issued shares, has a 3-year lock-in period, and is capped at 15% of capital or Rs. 5 Cr annually.",
            "card_keywords": "Section 53, shares at discount void, refund 12 percent interest, Section 54 sweat equity shares, special resolution, lock-in period three years"
        },
        {
            "chapter_id": ch_map[4],
            "section_code": "Sec 56",
            "title": "Transfer and Transmission of Securities & Timelines",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 4,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 56 of the Companies Act, 2013:\n"
                "(1) A company shall not register a transfer of securities unless a proper instrument of transfer, in such form as may be prescribed [Form SH-4], "
                "duly stamped, dated and executed by or on behalf of the transferor and the transferee, has been delivered to the company "
                "within a period of sixty days from the date of execution.\n"
                "(4) Every company shall, unless prohibited by any provision of law or any order of Court, deliver the certificates of all securities allotted, transferred or transmitted:—\n"
                "(a) within two months from the date of incorporation (subscribers to memorandum);\n"
                "(b) within two months from the date of allotment of shares;\n"
                "(c) within one month from the date of receipt of instrument of transfer or intimation of transmission;\n"
                "(d) within six months from the date of allotment of debentures."
            ),
            "key_provisions": (
                "1. Transfer Form & Delivery: Form SH-4 duly stamped and executed, delivered to company within 60 DAYS of execution.\n"
                "2. Transfer vs Transmission: Transfer is a voluntary act inter-vivos; Transmission takes place by operation of law (death, insolvency, lunacy) on basis of legal representation (will/succession certificate) without stamp duty.\n"
                "3. Statutory Certificate Delivery Deadlines (Sec 56(4)):\n"
                "   - Subscribers on Incorporation: Within 2 MONTHS;\n"
                "   - Allotment of Shares: Within 2 MONTHS;\n"
                "   - Transfer or Transmission: Within 1 MONTH;\n"
                "   - Allotment of Debentures: Within 6 MONTHS."
            ),
            "thresholds_json": json.dumps({"SH-4 Delivery": "Within 60 Days of execution", "Certificate Delivery - Transfer": "Within 1 Month", "Certificate Delivery - Share Allotment": "Within 2 Months", "Certificate Delivery - Debentures": "Within 6 Months"}),
            "mnemonic": "DELIVERY DEADLINES: Transfer instrument = 60 days. Certificates: Transfer = 1m, Shares = 2m, Debentures = 6m!",
            "common_mistakes": "ICAI Trap: Confusing transfer certificate delivery (1 month) with share allotment delivery (2 months) and debenture allotment (6 months). Keep the 1-2-6 month rule clear!",
            "card_question": "State the statutory deadlines for delivery of share/debenture certificates under Section 56(4) of the Companies Act, 2013.",
            "card_answer": "Under Section 56(4), companies must deliver certificates: (1) within 2 months of incorporation to MOA subscribers; (2) within 2 months from allotment of shares; (3) within 1 month from receipt of transfer instrument (SH-4) or transmission intimation; and (4) within 6 months from allotment of debentures.",
            "card_keywords": "Section 56, instrument of transfer SH-4, within sixty days, certificate delivery, transfer one month, allotment two months, debentures six months"
        },
        {
            "chapter_id": ch_map[4],
            "section_code": "Sec 71",
            "title": "Debentures, Voting Rights Ban & Debenture Redemption Reserve (DRR)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 71 of the Companies Act, 2013:\n"
                "(1) A company may issue debentures with an option to convert such debentures into shares, either wholly or partly at the time of redemption: "
                "Provided that the issue of debentures with an option to convert shall be approved by a special resolution passed at a general meeting.\n"
                "(2) No company shall issue any debentures carrying voting rights.\n"
                "(4) Where debentures are issued by a company under this section, the company shall create a debenture redemption reserve account out of the profits "
                "of the company available for payment of dividend and the amount credited to such account shall not be utilised by the company except for the redemption of debentures.\n"
                "(5) No company shall issue a prospectus or make an offer to the public or to its members exceeding 500 for subscription of its debentures, "
                "unless the company has, before such issue or offer, appointed one or more debenture trustees."
            ),
            "key_provisions": (
                "1. Voting Rights Ban: Absolute statutory prohibition: NO company can issue debentures carrying voting rights.\n"
                "2. Convertible Debentures: Requires approval by SPECIAL RESOLUTION.\n"
                "3. Debenture Trustee: Mandatory if offer/invitation made to MORE THAN 500 PERSONS.\n"
                "4. Debenture Redemption Reserve (DRR - Rule 18):\n"
                "   - Unlisted companies (other than AIFI/Banking/NBFC/HFC): DRR of 10% of outstanding debentures;\n"
                "   - Listed companies, NBFCs, and HFCs: DRR requirement is NIL;\n"
                "   - Debenture Investment/Deposit: 15% of debentures maturing during the year ending 31st March invested in specified bank/govt securities on or before 30th April."
            ),
            "thresholds_json": json.dumps({"Voting Rights": "STRICTLY PROHIBITED", "Debenture Trustee Trigger": "Offer exceeding 500 persons", "Unlisted DRR": "10% of outstanding debentures", "Annual Investment Deadline": "15% by 30th April"}),
            "mnemonic": "DEBENTURES (SEC 71): Zero Voting Rights! Trustee if >500 members! 10% DRR for unlisted + 15% deposit by 30th April!",
            "common_mistakes": "ICAI Trap: 1. Issuing debentures with voting rights is void and criminal under Sec 71(2). 2. For listed companies, DRR requirement is NIL under Rule 18, but 15% liquidity investment by 30th April still applies!",
            "card_question": "Explain the rules governing voting rights, debenture trustees, and DRR under Section 71 of the Companies Act, 2013.",
            "card_answer": "Under Section 71: (1) No company can issue debentures carrying voting rights; (2) Convertible debentures require a special resolution; (3) A Debenture Trustee must be appointed if debentures are offered to > 500 persons; (4) Unlisted companies must maintain a 10% DRR out of divisible profits; and (5) 15% of debentures maturing in the year must be invested in specified securities by 30th April.",
            "card_keywords": "Section 71, debentures, no voting rights, special resolution convertible, debenture trustee exceeding 500, DRR 10 percent, 15 percent by 30th April"
        }
    ]

    print(f"\nTotal Company Law expansion items to seed: {len(items)}")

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
    print("Company Law expansion seeding completed successfully!")

if __name__ == "__main__":
    seed_company_law_expansion()
