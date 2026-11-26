"""
seed_paper2_other_laws.py
Exhaustive statutory seeder for CA Intermediate Paper 2 (Other Laws):
- Chapter 11: The General Clauses Act, 1897
- Chapter 12: Interpretation of Statutes
- Chapter 13: Foreign Exchange Management Act, 1999 (FEMA)
"""

import sqlite3
import json

def seed_other_laws():
    conn = sqlite3.connect("artharecall.db")
    c = conn.cursor()

    # Get subject id for PAPER_2
    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_2'")
    sub_row = c.fetchone()
    if not sub_row:
        print("ERROR: PAPER_2 not found!")
        conn.close()
        return
    sub_id = sub_row[0]

    # Map chapter numbers to chapter IDs
    c.execute("SELECT chapter_number, id, title FROM chapters WHERE subject_id = ?", (sub_id,))
    ch_map = {row[0]: (row[1], row[2]) for row in c.fetchall()}

    ch11_id = ch_map[11][0] # General Clauses Act
    ch12_id = ch_map[12][0] # Interpretation of Statutes
    ch13_id = ch_map[13][0] # FEMA 1999

    print(f"Chapter 11 ID: {ch11_id} ({ch_map[11][1]})")
    print(f"Chapter 12 ID: {ch12_id} ({ch_map[12][1]})")
    print(f"Chapter 13 ID: {ch13_id} ({ch_map[13][1]})")

    items = []

    # =========================================================================
    # CHAPTER 11: THE GENERAL CLAUSES ACT, 1897
    # =========================================================================
    gca_items = [
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 3(2)",
            "title": "Definition of Affidavit",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "CLAUSE",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 3(2) of the General Clauses Act, 1897:\n"
                "'Affidavit' shall include affirmation and declaration in the case of persons by law allowed to affirm or declare instead of swearing."
            ),
            "key_provisions": (
                "1. Scope: In legal proceedings, an affidavit is a written sworn statement of fact voluntarily made by an affiant under oath or affirmation.\n"
                "2. Inclusions: Includes solemn affirmation and declarations by individuals who have conscientious religious objections to taking an oath or who are permitted by law to declare.\n"
                "3. Evidentiary Nature: An affidavit is not evidence per se under Section 3 of Indian Evidence Act, 1872 unless specifically permitted by Code of Civil Procedure (Order XIX) or other enactments."
            ),
            "thresholds_json": json.dumps({"Legal Status": "Sworn statement under oath or affirmation", "Includes": "Affirmations and declarations"}),
            "mnemonic": "AFFIDAVIT = Oath + Affirmation + Legal Declaration where swearing is excused!",
            "common_mistakes": "ICAI Trap: Assuming affidavits are substantive evidence under the Evidence Act. Affidavits become evidence only when specifically allowed by procedural rules or court orders.",
            "card_question": "Define 'Affidavit' under Section 3(2) of the General Clauses Act, 1897 and state its evidentiary scope.",
            "card_answer": "Under Section 3(2), 'affidavit' includes affirmation and declaration in the case of persons by law allowed to affirm or declare instead of swearing. It covers written statements made under solemn affirmation, but does not constitute evidence under the Evidence Act unless ordered by a court or permitted by law.",
            "card_keywords": "Section 3(2), affidavit, affirmation, declaration, oath, swearing"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 3(18)",
            "title": "Definition of Document",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "CLAUSE",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 3(18) of the General Clauses Act, 1897:\n"
                "'Document' shall include any matter written, expressed or described upon any substance by means of letters, figures or marks, "
                "or by more than one of those means which is intended to be used, or which may be used, for the purpose of recording that matter."
            ),
            "key_provisions": (
                "1. Three Inherent Ingredients:\n"
                "   (a) Matter written, expressed, or described;\n"
                "   (b) Upon any substance (paper, stone, wood, metal, cloth, or digital media);\n"
                "   (c) By letters, figures, marks, or more than one of them, intended or usable for recording that matter.\n"
                "2. Broad Scope: Includes maps, plans, caricatures, inscriptions on tombstones/trees, photographs, and electronic records."
            ),
            "thresholds_json": json.dumps({"Form": "Letters, figures, or marks", "Substance": "Any material or medium", "Purpose": "Recording of matter"}),
            "mnemonic": "DOCUMENT = Matter + Any Substance + Letters/Figures/Marks intended to record information!",
            "common_mistakes": "ICAI Trap: Thinking documents are restricted to paper or formal writings. Inscriptions on stones, metallic plates, wood, caricatures, and maps are 100% documents under Section 3(18)!",
            "card_question": "What constitutes a 'Document' under Section 3(18) of the General Clauses Act, 1897?",
            "card_answer": "Under Section 3(18), 'document' includes any matter written, expressed or described upon any substance by means of letters, figures or marks, or by more than one of those means, which is intended to be used, or which may be used, for the purpose of recording that matter. It encompasses paper, stones, inscriptions, drawings, and electronic media.",
            "card_keywords": "Section 3(18), document, any matter, any substance, letters figures marks, recording matter"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 3(23)",
            "title": "Definition of Financial Year",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "CLAUSE",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 3(23) of the General Clauses Act, 1897:\n"
                "'Financial year' shall mean the year commencing on the first day of April."
            ),
            "key_provisions": (
                "1. Statutory Definition: A period of 12 months commencing on 1st April and ending on 31st March of the following calendar year.\n"
                "2. Default Application: Applies to all Central Acts and Regulations unless a specific Act defines financial year differently.\n"
                "3. Comparison: Companies Act 2013 Section 2(41) specifies the period ending on 31st March (and allows up to 15 months for incorporations on/after 1st January)."
            ),
            "thresholds_json": json.dumps({"Start Date": "1st Day of April", "End Date": "31st Day of March", "Duration": "12 Consecutive Months"}),
            "mnemonic": "FINANCIAL YEAR (GCA) = Commences on 1st April!",
            "common_mistakes": "ICAI Trap: Confusing Calendar Year (1st January to 31st December per British calendar) with Financial Year (1st April to 31st March per Section 3(23)).",
            "card_question": "How is 'Financial Year' defined under Section 3(23) of the General Clauses Act, 1897?",
            "card_answer": "Under Section 3(23) of the General Clauses Act, 1897, 'financial year' means the year commencing on the first day of April. It represents the standard 12-month accounting period ending on 31st March across Indian statutes unless expressly modified.",
            "card_keywords": "Section 3(23), financial year, year commencing, first day of April, 31st March"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 3(26)",
            "title": "Definition of Good Faith (The Negligence Distinction)",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "CLAUSE",
            "sort_order": 4,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 3(26) of the General Clauses Act, 1897:\n"
                "A thing shall be deemed to be done in 'good faith' where it is in fact done honestly, whether it is done negligently or not."
            ),
            "key_provisions": (
                "1. Sole Criterion - Honesty: Focuses strictly on subjective honesty in fact ('pure heart and an empty head' doctrine).\n"
                "2. Negligence is Excused: Even if an act is done carelessly or with gross negligence, it is still in 'good faith' under GCA if it was done honestly without deceit.\n"
                "3. Critical ICAI Comparison Trap:\n"
                "   - GCA 1897 (Sec 3(26)): Honesty in fact, whether done negligently or not.\n"
                "   - IPC 1860 (Sec 52) / Limitation Act 1963: Requires 'due care and attention'. An act done negligently is NOT in good faith under IPC, but IS in good faith under GCA!"
            ),
            "thresholds_json": json.dumps({"Core Test": "Honesty in Fact", "Negligence Impact": "Does NOT destroy good faith under GCA", "Contrast with IPC": "IPC requires due care & attention, GCA does not"}),
            "mnemonic": "GOOD FAITH (GCA) = Honesty ONLY! Even if negligent, it is Good Faith! (IPC requires due care)!",
            "common_mistakes": "ICAI Exam Favorite Trap: ICAI asks whether a person who bought stolen goods honestly without checking the seller's title acted in 'good faith'. Under GCA Sec 3(26), YES (done honestly, negligence doesn't invalidate good faith). Under IPC Sec 52, NO (due care and attention was missing).",
            "card_question": "Explain the concept of 'Good Faith' under Section 3(26) of the General Clauses Act, 1897 and contrast it with the Indian Penal Code.",
            "card_answer": "Under Section 3(26) of GCA, a thing is deemed to be done in good faith where it is in fact done honestly, whether it is done negligently or not. In sharp contrast, Section 52 of IPC states that nothing is done in good faith which is done without due care and attention. Thus, GCA emphasizes subjective honesty, excusing negligence.",
            "card_keywords": "Section 3(26), good faith, honestly, whether negligently or not, Indian Penal Code Section 52, due care and attention"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 3(36)",
            "title": "Definition of Immovable Property",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "CLAUSE",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 3(36) of the General Clauses Act, 1897:\n"
                "'Immovable property' shall include land, benefits to arise out of land, and things attached to the earth, or permanently fastened to anything attached to the earth."
            ),
            "key_provisions": (
                "1. Four Category Inclusions:\n"
                "   (a) Land (surface, subsoil, minerals, buildings);\n"
                "   (b) Benefits to arise out of land (profits a prendre, right to catch fish, right to collect rent/tolls, ferry rights);\n"
                "   (c) Things attached to the earth (trees, shrubs, walls, buildings);\n"
                "   (d) Things permanently fastened to anything attached to the earth (machinery embedded in foundation for permanent beneficial enjoyment).\n"
                "2. Standing Timber vs Trees: Standing timber (grown to be severed for wood), growing crops, and grass are movable property, but fruit-bearing trees embedded in earth are immovable property."
            ),
            "thresholds_json": json.dumps({"Four Elements": "Land, benefits arising out of land, attached to earth, permanently fastened", "Exclusions": "Standing timber, growing crops, and grass (Movable)"}),
            "mnemonic": "IMMOVABLE = Land + Benefits from land (rent/fishery) + Attached to earth + Permanently fastened!",
            "common_mistakes": "ICAI Trap: 1. Right to collect market dues, ferry tolls, or fishery rights are IMMOVABLE property (benefits arising out of land). 2. Growing crops and standing timber to be cut down are MOVABLE property.",
            "card_question": "What is included in 'Immovable Property' under Section 3(36) of the General Clauses Act, 1897?",
            "card_answer": "Under Section 3(36), immovable property includes: (1) Land; (2) Benefits to arise out of land (rent, fisheries, mineral rights); (3) Things attached to the earth (buildings, trees); and (4) Things permanently fastened to anything attached to the earth (embedded machinery). It excludes standing timber, growing crops, and grass.",
            "card_keywords": "Section 3(36), immovable property, land, benefits to arise out of land, attached to the earth, permanently fastened"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 3(42)",
            "title": "Definition of Person",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "CLAUSE",
            "sort_order": 6,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 3(42) of the General Clauses Act, 1897:\n"
                "'Person' shall include any company or association or body of individuals, whether incorporated or not."
            ),
            "key_provisions": (
                "1. Inclusions: Extends beyond natural individuals to include corporate and unincorporated bodies:\n"
                "   - Companies (incorporated entities);\n"
                "   - Associations and Clubs;\n"
                "   - Bodies of individuals (unincorporated syndicates, trusts, partnership firms).\n"
                "2. Firm as a Person: A partnership firm is not a separate legal entity, but under GCA it is a 'person' for the purposes of statutory rights and duties."
            ),
            "thresholds_json": json.dumps({"Scope": "Natural persons + Artificial and Unincorporated entities", "Includes": "Company, Association, Body of individuals"}),
            "mnemonic": "PERSON = Natural Individuals + Companies + Associations + Unincorporated Bodies!",
            "common_mistakes": "ICAI Trap: Believing an unregistered firm or association is not a 'Person'. Under Sec 3(42), an association or body of individuals is a person 'WHETHER INCORPORATED OR NOT'!",
            "card_question": "Define 'Person' under Section 3(42) of the General Clauses Act, 1897.",
            "card_answer": "Under Section 3(42), 'person' includes any company or association or body of individuals, whether incorporated or not. This encompasses natural human beings, artificial corporate bodies, partnership firms, and unincorporated societies.",
            "card_keywords": "Section 3(42), person, company, association, body of individuals, whether incorporated or not"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 5",
            "title": "Coming into Operation of Enactments & Midnight Rule",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 7,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 5 of the General Clauses Act, 1897:\n"
                "(1) Where any Central Act is not expressed to come into operation on a particular day, then it shall come into operation "
                "on the day on which it receives the assent,—\n"
                "(a) in the case of a Central Act made before the commencement of the Constitution, of the Governor-General, and\n"
                "(b) in the case of an Act of Parliament, of the President.\n"
                "(3) Unless the contrary is expressed, a Central Act or Regulation shall come into operation immediately on the expiration "
                "of the day preceding its commencement."
            ),
            "key_provisions": (
                "1. Default Commencement Date: If no specific date is mentioned in the statute, the Act comes into operation on the date it receives the assent of the President of India.\n"
                "2. The Midnight Rule (Sec 5(3)): An Act comes into operation immediately on the expiration of the day preceding its commencement (i.e. at 12:00 midnight at the start of that day).\n"
                "3. Judicial Impact: An enactment is presumed to be in force for the whole day of its commencement. Any act done on that day after 12:00 AM is governed by the new Act."
            ),
            "thresholds_json": json.dumps({"Default Date": "Date of President's Assent", "Time of Commencement": "12:00 Midnight (Expiration of preceding day)", "Enactment Level": "Central Acts and Regulations"}),
            "mnemonic": "SEC 5: Assent of President = Effective Date; Starts at 12:00 Midnight of preceding day!",
            "common_mistakes": "ICAI Trap: If an Act receives President's assent on 15th March, students assume it takes effect from the working hours. It is effective from 12:00 midnight (the very beginning) of 15th March!",
            "card_question": "When does a Central Act come into operation if no specific date is appointed under Section 5?",
            "card_answer": "Under Section 5(1), if no specific commencement date is stated, a Central Act comes into operation on the day it receives the assent of the President. Under Section 5(3), it comes into force immediately upon the expiration of the day preceding its commencement (i.e., at 12:00 midnight at the beginning of that day).",
            "card_keywords": "Section 5, comes into operation, assent of the President, expiration of the day preceding, midnight"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 6",
            "title": "Effect of Repeal (Five Statutory Protections)",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 8,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 6 of the General Clauses Act, 1897:\n"
                "Where this Act, or any Central Act or Regulation made after the commencement of this Act, repeals any enactment hitherto made or hereafter to be made, "
                "then, unless a different intention appears, the repeal shall not—\n"
                "(a) revive anything not in force or existing at the time at which the repeal takes effect; or\n"
                "(b) affect the previous operation of any enactment so repealed or anything duly done or suffered thereunder; or\n"
                "(c) affect any right, privilege, obligation or liability acquired, accrued or incurred under any enactment so repealed; or\n"
                "(d) affect any penalty, forfeiture or punishment incurred in respect of any offence committed against any enactment so repealed; or\n"
                "(e) affect any investigation, legal proceeding or remedy in respect of any such right, privilege, obligation, liability, penalty, forfeiture or punishment as aforesaid;\n"
                "and any such investigation, legal proceeding or remedy may be instituted, continued or enforced, and any such penalty, forfeiture or punishment "
                "may be imposed as if the repealing Act or Regulation had not been passed."
            ),
            "key_provisions": (
                "1. Core Doctrine: Repeal of an Act obliterates it from the statute book, but Section 6 saves vested rights and liabilities unless a contrary intention appears.\n"
                "2. Five Pillars of Protection (Unless contrary intention appears):\n"
                "   (a) Does not revive dead laws/customs;\n"
                "   (b) Does not affect previous operation or past transactions;\n"
                "   (c) Does not destroy acquired/accrued rights or incurred liabilities;\n"
                "   (d) Does not wipe out past offences, penalties, or forfeitures;\n"
                "   (e) Does not affect pending investigations or legal proceedings (proceedings continue as if the repealing Act had not been passed!)."
            ),
            "thresholds_json": json.dumps({"Five Protections": "No revival, past operation intact, accrued rights safe, penalties intact, pending proceedings continue", "Condition": "Unless a different intention appears"}),
            "mnemonic": "EFFECT OF REPEAL (R-O-R-P-I): No Revival, Operation past valid, Rights accrued safe, Penalties remain, Investigations continue!",
            "common_mistakes": "ICAI Exam Favorite: An assessee commits tax fraud under an Act that is subsequently repealed. Assessee claims criminal case must stop because Act is dead. INCORRECT! Under Sec 6(d) & (e), investigation, prosecution, and punishment continue as if repealing Act had not been passed!",
            "card_question": "Explain the legal consequences of repeal of a Central Act under Section 6 of the General Clauses Act, 1897.",
            "card_answer": "Under Section 6, unless a different intention appears, repeal does not: (1) revive anything not in force; (2) affect previous operation; (3) affect accrued rights or incurred liabilities; (4) affect penalties for past offences; (5) affect pending investigations/legal proceedings. Legal proceedings may be instituted or continued, and penalties imposed, as if the repealing Act had not been passed.",
            "card_keywords": "Section 6, effect of repeal, different intention appears, revive, previous operation, right privilege accrued, penalty forfeiture, legal proceeding continued"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 6A",
            "title": "Repeal of Act Making Textual Amendment in Enactment",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 9,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 6A of the General Clauses Act, 1897:\n"
                "Where any Central Act or Regulation made after the commencement of this Act repeals any enactment by which the text of any Central Act "
                "or Regulation was amended by the express omission, insertion or substitution of any matter, then, unless a different intention appears, "
                "the repeal shall not affect the continuance of any such amendment made by the enactment so repealed and in operation at the time of such repeal."
            ),
            "key_provisions": (
                "1. Rationale: When an Amending Act inserts, omits, or substitutes words into a Principal Act, the amendment becomes part of the Principal Act.\n"
                "2. Survival of Amendments: If Parliament subsequently repeals the Amending Act (e.g. through a Periodic Repealing and Amending Act), the textual changes in the Principal Act DO NOT DIE; they continue in full force."
            ),
            "thresholds_json": json.dumps({"Principle": "Textual amendments survive repeal of amending Act", "Scope": "Omission, insertion, or substitution in Principal Act"}),
            "mnemonic": "SEC 6A: Once text is inserted into Principal Act, repealing the amending Act leaves the inserted text ALIVE!",
            "common_mistakes": "ICAI Trap: Thinking that when the Companies (Amendment) Act 2020 is repealed, all its amendments disappear. Under Sec 6A, the textual changes already grafted into the Companies Act 2013 survive!",
            "card_question": "What is the legal effect under Section 6A when an Act making textual amendments to another enactment is repealed?",
            "card_answer": "Under Section 6A, where an Act repeals an enactment that made textual amendments (omissions, insertions, substitutions) to a principal statute, the repeal does not affect the continuance of those amendments. The amended text continues in the principal Act unless a contrary intention appears.",
            "card_keywords": "Section 6A, textual amendment, omission insertion substitution, continuance of amendment, principal Act survives"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 9",
            "title": "Commencement and Termination of Time ('From' and 'To')",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 10,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 9 of the General Clauses Act, 1897:\n"
                "(1) In any Central Act or Regulation made after the commencement of this Act, it shall be sufficient, for the purpose of excluding the first in a series of days or any other period of time, "
                "to use the word 'from', and, for the purpose of including the last in a series of days or any other period of time, to use the word 'to'."
            ),
            "key_provisions": (
                "1. Word 'From' $\rightarrow$ EXCLUDES the First Day:\n"
                "   - If a notice states 'within 30 days from 10th May', 10th May is excluded; Day 1 is 11th May.\n"
                "2. Word 'To' $\rightarrow$ INCLUDES the Last Day:\n"
                "   - If an exemption runs 'from 1st April to 30th September', 30th September is included.\n"
                "3. Standard Drafting Rule: Solves statutory disputes regarding calculation of time limits and limitation periods."
            ),
            "thresholds_json": json.dumps({"Word 'From'": "EXCLUDES the first day", "Word 'To'": "INCLUDES the last day"}),
            "mnemonic": "TIME COMPUTATION: 'FROM' kicks out the first day; 'TO' hugs and keeps the last day!",
            "common_mistakes": "ICAI Trap: If an order is passed on 1st June and appeal must be filed 'within 30 days from the date of order', 1st June is EXCLUDED. The 30 days start counting from 2nd June!",
            "card_question": "Explain the rules for commencement and termination of time under Section 9 of the General Clauses Act, 1897.",
            "card_answer": "Under Section 9(1), for the purpose of excluding the first day in a series of days or period of time, it is sufficient to use the word 'from'; and for the purpose of including the last day in a series of days, it is sufficient to use the word 'to'. Thus, 'from' excludes the starting date and 'to' includes the end date.",
            "card_keywords": "Section 9, commencement of time, termination of time, word from excludes first day, word to includes last day"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 10",
            "title": "Computation of Time (Office Closed on Last Day)",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 11,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 10 of the General Clauses Act, 1897:\n"
                "(1) Where, by any Central Act or Regulation made after the commencement of this Act, any act or proceeding is directed or allowed to be done or taken in any Court or office "
                "on a certain day or within a prescribed period, then, if the Court or office is closed on that day or the last day of the prescribed period, "
                "the act or proceeding shall be considered as done or taken in due time if it is done or taken on the next day afterwards on which the Court or office is open:\n"
                "Provided that nothing in this section shall apply to any act or proceeding to which the Indian Limitation Act, 1877 applies."
            ),
            "key_provisions": (
                "1. General Maxim: Lex non cogit ad impossibilia (the law does not compel a man to do that which he cannot possibly perform).\n"
                "2. Rule: If the last day of a limitation period falls on a Sunday, public holiday, or day when the court/registry is closed, the act done on the NEXT IMMEDIATELY FOLLOWING OPEN DAY is valid in law.\n"
                "3. Entire Day Closed: Applies even if the office was closed for only part of the day during normal business hours."
            ),
            "thresholds_json": json.dumps({"Trigger": "Court/Office closed on final day", "Remedy": "Valid if done on next opening day", "Maxim": "Lex non cogit ad impossibilia"}),
            "mnemonic": "SEC 10: Office shut on deadline day? Submit next opening day and you are 100% on time!",
            "common_mistakes": "ICAI Trap: The 30th day to file a charge under Companies Act falls on a national holiday (26th Jan). Filing done on 27th Jan is valid and within time under Section 10!",
            "card_question": "State the rule under Section 10 of the General Clauses Act, 1897 when the last day of a prescribed period falls on a holiday.",
            "card_answer": "Under Section 10, where any act or proceeding is directed or allowed to be done in any court or office within a prescribed period, and the court or office is closed on the last day, the act is considered done in due time if done on the next day on which the court or office is open.",
            "card_keywords": "Section 10, computation of time, court or office closed, next day open, due time, holiday"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 13",
            "title": "Gender and Number Interpretation",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 12,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "MEDIUM",
            "bare_act_text": (
                "Section 13 of the General Clauses Act, 1897:\n"
                "In all Central Acts and Regulations, unless there is anything repugnant in the subject or context—\n"
                "(1) words importing the masculine gender shall be taken to include females; and\n"
                "(2) words in the singular shall include the plural, and words in the plural shall include the singular."
            ),
            "key_provisions": (
                "1. Masculine includes Feminine: References to 'he', 'him', or 'man' automatically include women unless the context specifically restricts it.\n"
                "2. Singular includes Plural (and Vice Versa): 'Person' includes 'persons'; 'member' includes 'members'.\n"
                "3. Overriding Caveat: Applies UNLESS there is anything repugnant in the subject or context (e.g. rape laws under IPC or women director mandates)."
            ),
            "thresholds_json": json.dumps({"Gender": "Masculine includes female", "Number": "Singular includes plural and plural includes singular", "Exception": "Unless repugnant in context"}),
            "mnemonic": "SEC 13: 'He' includes 'She'; 'One' includes 'Many'; 'Many' includes 'One'!",
            "common_mistakes": "ICAI Trap: Claiming a penal section saying 'any person who fails to pay shall be liable to fine... he shall' does not apply to a female director. Under Sec 13(1), 'he' includes females!",
            "card_question": "Explain the rules regarding gender and number under Section 13 of the General Clauses Act, 1897.",
            "card_answer": "Under Section 13, unless there is anything repugnant in the subject or context: (1) words importing the masculine gender include females; and (2) words in the singular include the plural, and words in the plural include the singular.",
            "card_keywords": "Section 13, masculine gender includes females, singular includes plural, plural includes singular, repugnant in context"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 26",
            "title": "Offences Punishable Under Two or More Enactments (Double Jeopardy)",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 13,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 26 of the General Clauses Act, 1897:\n"
                "Where an act or omission constitutes an offence under two or more enactments, then the offender shall be liable to be prosecuted "
                "and punished under either or any of those enactments, but shall not be liable to be punished twice for the same offence."
            ),
            "key_provisions": (
                "1. Statutory Codification of Double Jeopardy: Aligned with Article 20(2) of the Constitution of India and Section 300 of CrPC.\n"
                "2. Prosecution Option: Prosecution may be initiated under either Act (e.g. Indian Penal Code and Companies Act / Prevention of Corruption Act).\n"
                "3. Punishment Ban: The offender CANNOT be punished twice for the exact same criminal act/omission.\n"
                "4. Distinct Ingredients Exception: If the two offences have different essential ingredients (e.g., criminal breach of trust under IPC vs dishonour of cheque under NI Act Sec 138), separate punishments do not violate Sec 26."
            ),
            "thresholds_json": json.dumps({"Core Rule": "Prosecuted under either enactment, but NOT punished twice", "Constitutional Anchor": "Article 20(2) of the Constitution"}),
            "mnemonic": "DOUBLE JEOPARDY (SEC 26): Prosecute under Act A or Act B, but PUNISH ONLY ONCE!",
            "common_mistakes": "ICAI Trap: An accused is convicted under Section 409 IPC (Criminal breach of trust) and prosecuted under Companies Act for misapplication of funds. If the offences are identical in ingredients, he cannot be punished twice!",
            "card_question": "State the rule laid down in Section 26 of the General Clauses Act, 1897 regarding offences under multiple enactments.",
            "card_answer": "Under Section 26, where an act or omission constitutes an offence under two or more enactments, the offender is liable to be prosecuted and punished under either or any of those enactments, but shall not be liable to be punished twice for the same offence (Doctrine of Double Jeopardy).",
            "card_keywords": "Section 26, offence under two or more enactments, prosecuted under either, not punished twice, double jeopardy"
        },
        {
            "chapter_id": ch11_id,
            "section_code": "Sec 27",
            "title": "Meaning of Service by Post & Rebuttable Presumption",
            "applicable_act": "The General Clauses Act, 1897",
            "item_type": "SECTION",
            "sort_order": 14,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 27 of the General Clauses Act, 1897:\n"
                "Where any Central Act or Regulation made after the commencement of this Act authorizes or requires any document to be served by post, "
                "whether the expression 'serve' or either of the expressions 'give' or 'send' or any other expression is used, then, unless a different intention appears, "
                "the service shall be deemed to be effected by properly addressing, pre-paying and posting by registered post, a letter containing the document, "
                "and, unless the contrary is proved, to have been effected at the time at which the letter would be delivered in the ordinary course of post."
            ),
            "key_provisions": (
                "1. Three Mandatory Pre-requisites for Valid Service:\n"
                "   (a) Properly addressing the letter;\n"
                "   (b) Pre-paying the postage charges;\n"
                "   (c) Posting by registered post.\n"
                "2. Legal Effect - Statutory Fiction: Once all 3 pre-requisites are satisfied, service is DEEMED to have been effected in the ordinary course of post.\n"
                "3. Rebuttable Presumption: It is a rebuttable presumption. The burden of proof shifts to the addressee to prove that the letter was never delivered or that postal endorsement was fraudulent."
            ),
            "thresholds_json": json.dumps({"Three Conditions": "Proper address, pre-paid, registered post", "Presumption": "Deemed delivered in ordinary course of post", "Nature": "Rebuttable Presumption"}),
            "mnemonic": "SERVICE BY POST (A-P-R): Correct Address + Pre-pay + Registered Post = Deemed Served!",
            "common_mistakes": "ICAI Exam Favorite: Notice sent under Sec 27 is returned with endorsement 'Refused by Addressee'. Addressee claims notice was never served. WRONG! Deliberate refusal of a registered post letter is deemed to be valid service in law!",
            "card_question": "Explain the conditions and presumption of 'Service by Post' under Section 27 of the General Clauses Act, 1897.",
            "card_answer": "Under Section 27, service by post is deemed effective if: (1) the letter is properly addressed; (2) postage is pre-paid; and (3) it is sent by registered post. Unless the contrary is proved, service is deemed to have occurred at the time the letter would be delivered in ordinary course of post. Deliberate refusal is deemed valid service.",
            "card_keywords": "Section 27, service by post, properly addressing, pre-paying, registered post, ordinary course of post, rebuttable presumption"
        }
    ]
    items.extend(gca_items)

    # =========================================================================
    # CHAPTER 12: INTERPRETATION OF STATUTES
    # =========================================================================
    ios_items = [
        {
            "chapter_id": ch12_id,
            "section_code": "Rule 1",
            "title": "Primary Rule: Literal / Grammatical Construction",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "RULE",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Cardinal Principle of Statutory Construction:\n"
                "'Absoluta sententia expositore non indiget' (when the language of an enactment is clear, it needs no interpretation).\n\n"
                "The words of a statute are first understood in their natural, ordinary, popular and grammatical meaning. "
                "If the words of the statute are plain and unambiguous, courts must give effect to that meaning regardless of consequences."
            ),
            "key_provisions": (
                "1. Fundamental Rule: Words of a statute are given their natural, plain, ordinary, and grammatical meaning.\n"
                "2. Principle of Non-Interference: Judges are not allowed to guess the legislative intent when the statutory words are clear.\n"
                "3. Hardship Irrelevant: Hardship, inconvenience, or anomaly cannot be a ground for departing from the literal language of an unambiguous statute.\n"
                "4. Exact Maxim: 'Litera scripta manet' & 'Absoluta sententia expositore non indiget'."
            ),
            "thresholds_json": json.dumps({"Core Test": "Natural, ordinary, plain grammatical meaning", "Maxim": "Absoluta sententia expositore non indiget", "Consequence": "Hardship does not alter plain words"}),
            "mnemonic": "LITERAL RULE = Plain, Ordinary, Natural meaning! No guessing if words are clear!",
            "common_mistakes": "ICAI Trap: Arguing that literal interpretation causes hardship to a taxpayer and should be rewritten by court. Courts cannot supply a casus omissus under the guise of interpretation if statutory words are clear!",
            "card_question": "Explain the Primary Rule of Literal Construction and state the maxim 'Absoluta sententia expositore non indiget'.",
            "card_answer": "The Rule of Literal Construction dictates that statutory words must be given their natural, ordinary, and grammatical meaning. Under the maxim 'Absoluta sententia expositore non indiget', clear language requires no external interpretation. When words are unambiguous, courts must enforce them regardless of hardship or harsh consequences.",
            "card_keywords": "Literal construction, grammatical meaning, natural ordinary meaning, Absoluta sententia expositore non indiget, unambiguous, hardship irrelevant"
        },
        {
            "chapter_id": ch12_id,
            "section_code": "Rule 2",
            "title": "The Golden Rule (Modifying Grammatical Meaning to Avoid Absurdity)",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "RULE",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "The Golden Rule of Interpretation (Lord Wensleydale in Grey v. Pearson - 1857):\n"
                "'The grammatical and ordinary sense of the words is to be adhered to, unless that would lead to some absurdity, "
                "or some repugnance or inconsistency with the rest of the instrument, in which case the grammatical and ordinary sense "
                "of the words may be modified, so as to avoid that absurdity and inconsistency, but no farther.'"
            ),
            "key_provisions": (
                "1. Purpose: A modification of the Literal Rule used when literal interpretation leads to a manifest absurdity, injustice, or repugnance.\n"
                "2. Landmark Authority: Formulated by Lord Wensleydale in Grey v. Pearson.\n"
                "3. Scope of Modification: The court may modify the grammatical meaning only to the extent necessary to avoid absurdity, but no farther.\n"
                "4. Classic Example: A law prohibiting 'carrying weapons on the street' would absurdly punish an unarmed policeman escorting a prisoner with a seized rifle; Golden rule modifies literal meaning to avoid absurdity."
            ),
            "thresholds_json": json.dumps({"Authority": "Grey v. Pearson (Lord Wensleydale)", "Trigger": "Absurdity, repugnance, or inconsistency", "Scope of Modification": "Only so far as to eliminate absurdity"}),
            "mnemonic": "GOLDEN RULE = Literal meaning modified ONLY when literal leads to ridiculous absurdity!",
            "common_mistakes": "ICAI Trap: Confusing Golden Rule with Mischief Rule. The Golden Rule merely modifies grammatical words to avoid absurdity; the Mischief Rule looks at pre-existing common law defects and legislative remedies.",
            "card_question": "State the Golden Rule of Interpretation as formulated in Grey v. Pearson.",
            "card_answer": "As laid down by Lord Wensleydale in Grey v. Pearson, the grammatical and ordinary sense of the words is to be adhered to, unless that would lead to some absurdity, repugnance, or inconsistency, in which case the grammatical sense may be modified to avoid that absurdity, but no further.",
            "card_keywords": "Golden rule, Grey v. Pearson, Lord Wensleydale, absurdity, repugnance inconsistency, modified so as to avoid absurdity"
        },
        {
            "chapter_id": ch12_id,
            "section_code": "Rule 3",
            "title": "The Mischief Rule / Rule in Heydon's Case (Purposive Construction)",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "RULE",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "The Rule in Heydon's Case (1584):\n"
                "For the sure and true interpretation of all statutes in general, four things are to be discerned and considered:\n"
                "1st. What was the common law before the making of the Act?\n"
                "2nd. What was the mischief and defect for which the common law did not provide?\n"
                "3rd. What remedy the Parliament hath resolved and appointed to cure the disease of the commonwealth?\n"
                "4th. The true reason of the remedy;\n"
                "And then the office of all the Judges is always to make such construction as shall suppress the mischief, and advance the remedy."
            ),
            "key_provisions": (
                "1. Purposive Interpretation: Enables courts to look behind the statute to identify the problem Parliament sought to eliminate.\n"
                "2. Four Cardinal Inquiries:\n"
                "   (a) Law existing prior to enactment;\n"
                "   (b) The mischief/defect not provided for;\n"
                "   (c) The remedy enacted by legislature;\n"
                "   (d) The true reason for that remedy.\n"
                "3. Judicial Mandate: Judges must construct the statute to SUPPRESS the mischief and ADVANCE the remedy."
            ),
            "thresholds_json": json.dumps({"Case Law": "Heydon's Case (1584)", "Four Questions": "Old law, mischief, parliamentary remedy, true reason", "Judicial Goal": "Suppress mischief, advance remedy"}),
            "mnemonic": "MISCHIEF RULE (Heydon): 4 Questions -> Old Law? Mischief? Remedy? True Reason? -> Suppress Mischief, Advance Remedy!",
            "common_mistakes": "ICAI Trap: Forgetting to list all 4 questions from Heydon's case. ICAI marking schemes award marks specifically for each of the 4 individual questions!",
            "card_question": "Explain the four matters to be considered under the Rule in Heydon's Case (Mischief Rule).",
            "card_answer": "Under the Rule in Heydon's Case (1584), the court must consider: (1) What was the law before the Act; (2) What was the mischief and defect for which previous law did not provide; (3) What remedy Parliament resolved to cure the disease; and (4) The true reason of the remedy. Judges must construe the Act to suppress the mischief and advance the remedy.",
            "card_keywords": "Heydon's Case, mischief rule, common law before, mischief and defect, remedy Parliament resolved, suppress mischief advance remedy"
        },
        {
            "chapter_id": ch12_id,
            "section_code": "Rule 4",
            "title": "Rule of Harmonious Construction",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "RULE",
            "sort_order": 4,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Principle of Harmonious Construction:\n"
                "'A statute must be read as a whole and one provision of the Act should be construed with reference to other provisions in the same Act "
                "so as to make a consistent enactment of the whole statute.'\n\n"
                "When there is an apparent conflict between two statutory provisions, they should, if possible, be so interpreted that effect is given to both, "
                "and no provision is rendered redundant, nugatory, or dead letter."
            ),
            "key_provisions": (
                "1. Fundamental Premise: Legislature does not intend to contradict itself or enact redundant provisions.\n"
                "2. Core Technique: Where two sections appear mutually contradictory, courts must harmonize them so both can survive together.\n"
                "3. General vs Special Provision: If conflict cannot be reconciled, the SPECIAL provision prevails over the GENERAL provision (Generalia specialibus non derogant)."
            ),
            "thresholds_json": json.dumps({"Objective": "Give effect to both conflicting provisions", "Rule": "Statute read as a whole; no provision rendered redundant", "Maxim": "Generalia specialibus non derogant"}),
            "mnemonic": "HARMONIOUS CONSTRUCTION: Reconcile conflict so BOTH sections survive; nothing is declared dead!",
            "common_mistakes": "ICAI Trap: Declaring one section unconstitutional or void when two sections conflict. The first duty of the court is always to HARMONIZE and give life to both provisions!",
            "card_question": "What is the Rule of Harmonious Construction and how is an apparent conflict between two statutory sections resolved?",
            "card_answer": "Under the Rule of Harmonious Construction, a statute must be read as a whole to give effect to all its parts. Where two provisions conflict, they must be interpreted harmoniously so that effect is given to both, without rendering either redundant. If irreconcilable, a special provision prevails over a general one (Generalia specialibus non derogant).",
            "card_keywords": "Harmonious construction, read as a whole, apparent conflict, effect given to both, redundant nugatory, Generalia specialibus non derogant"
        },
        {
            "chapter_id": ch12_id,
            "section_code": "Rule 8",
            "title": "Rule of Noscitur A Sociis (Associated Words)",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "RULE",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Maxim: 'Noscitur a Sociis'\n"
                "The meaning of a doubtful word may be ascertained by reference to the meaning of words associated with it.\n\n"
                "When two or more words which are susceptible of analogous meaning are coupled together, they take colour from each other."
            ),
            "key_provisions": (
                "1. Conceptual Meaning: 'It is known by its associates'. Words take their color and scope from the company they keep.\n"
                "2. Application: Used when a word in a statute has multiple meanings; its intended meaning is derived from the adjacent surrounding words.\n"
                "3. Distinction from Ejusdem Generis: Noscitur a Sociis is a broad rule of association between coupling words; Ejusdem Generis is a specific subset requiring a preceding class/genus followed by general words."
            ),
            "thresholds_json": json.dumps({"Maxim": "Noscitur a sociis", "Meaning": "Known by its companions", "Scope": "Words coupled together take color from each other"}),
            "mnemonic": "NOSCITUR A SOCIIS = Word is judged by the company it keeps!",
            "common_mistakes": "ICAI Trap: Confusing Noscitur a Sociis with Ejusdem Generis. Noscitur a Sociis applies to any associated words; Ejusdem Generis strictly requires specific words followed by a general term.",
            "card_question": "Explain the rule of interpretation expressed by the maxim 'Noscitur a Sociis'.",
            "card_answer": "The maxim 'Noscitur a Sociis' means that the meaning of an unclear or ambiguous word is judged by the company it keeps. When words of analogous meaning are coupled together, they take color from one another, restricting their scope to the context of the associated words.",
            "card_keywords": "Noscitur a sociis, known by its associates, words coupled together, take color from each other, analogous meaning"
        },
        {
            "chapter_id": ch12_id,
            "section_code": "Rule 9",
            "title": "Rule of Ejusdem Generis (Of the Same Kind/Genus)",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "RULE",
            "sort_order": 6,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Maxim: 'Ejusdem Generis' (Of the same kind or nature)\n"
                "Where particular words belonging to a distinct class, category or genus are followed by general words, "
                "the general words are to be construed as limited to things of the same kind or genus as those specified."
            ),
            "key_provisions": (
                "1. Five Mandatory Conditions for Application:\n"
                "   (a) Statute contains an enumeration of specific words;\n"
                "   (b) The subjects of enumeration constitute a distinct class, category or genus;\n"
                "   (c) The genus is not exhausted by the enumeration;\n"
                "   (d) The specific words are followed by general words (e.g., 'and other things', 'or any other');\n"
                "   (e) There is no contrary legislative intention.\n"
                "2. Classic Example: A statute mentioning 'arms, ammunition, gunpowder or other goods' - the general words 'other goods' are restricted to other military or explosive goods, not clothes or food!"
            ),
            "thresholds_json": json.dumps({"Maxim": "Ejusdem Generis", "Meaning": "Of the same kind/genus", "Essential": "Distinct genus + specific words followed by general words"}),
            "mnemonic": "EJUSDEM GENERIS: Specific words (Cats, Dogs, Horses) + General words (and other animals) -> Means DOMESTIC animals only!",
            "common_mistakes": "ICAI Exam Favorite: If specific words do not form a single distinct genus (e.g. 'cows, tables, and other items'), Ejusdem Generis CANNOT apply. General words then receive their wide natural meaning!",
            "card_question": "State the conditions required for applying the Rule of 'Ejusdem Generis'.",
            "card_answer": "For Ejusdem Generis to apply: (1) There must be an enumeration of specific words; (2) The enumerated items must constitute a distinct category or genus; (3) The category must not be exhausted by the enumeration; (4) The specific words must be followed by general terms; and (5) There must be no contrary legislative intention.",
            "card_keywords": "Ejusdem Generis, of the same kind, distinct genus, specific words, followed by general words, not exhausted"
        },
        {
            "chapter_id": ch12_id,
            "section_code": "Aid 4",
            "title": "Internal Aid: Definitional Clauses ('Means' vs 'Includes')",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "AID",
            "sort_order": 7,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Interpretation of Definitional / Interpretation Clauses in Statutes:\n"
                "1. 'Means' $\rightarrow$ Exhaustive, restrictive and exclusive definition.\n"
                "2. 'Includes' $\rightarrow$ Expansive, illustrative and non-exhaustive definition.\n"
                "3. 'Means and Includes' $\rightarrow$ Exhaustive definition covering both the direct meaning and specific enumerated extensions."
            ),
            "key_provisions": (
                "1. 'Means': Confines the term strictly to what is stated. No other meaning can be imported (e.g., Sec 2(20) 'Company means...').\n"
                "2. 'Includes': Enlarges the ordinary meaning to cover additional items that might not otherwise fit (e.g., Sec 2(11) 'Body Corporate includes...').\n"
                "3. 'Means and Includes': Used by parliamentary draftsmen to make an exhaustive list while removing all ambiguity about specific borderline items."
            ),
            "thresholds_json": json.dumps({"Word 'Means'": "Exhaustive / Restrictive", "Word 'Includes'": "Expansive / Non-exhaustive", "Combined": "Exhaustive and expansive"}),
            "mnemonic": "MEANS = Hard Boundary (Exhaustive); INCLUDES = Open Door (Expansive)!",
            "common_mistakes": "ICAI Trap: Treating a definition with 'includes' as exhaustive. When 'includes' is used, natural items outside the statutory list can also qualify if they satisfy the basic concept!",
            "card_question": "Distinguish between the use of the words 'Means' and 'Includes' in a statutory definition clause.",
            "card_answer": "When a definition uses the word 'Means', it is exhaustive, restrictive, and exclusive; no other meaning can be assigned. When it uses 'Includes', the definition is extensive and non-exhaustive; it enlarges the ordinary meaning to bring in specified items without excluding other items falling within natural meaning.",
            "card_keywords": "Means vs Includes, definition clause, exhaustive restrictive, expansive non-exhaustive, ordinary meaning"
        },
        {
            "chapter_id": ch12_id,
            "section_code": "Aid 5",
            "title": "Internal Aid: Provisos, Explanations and Non-Obstante Clauses",
            "applicable_act": "Interpretation of Statutes",
            "item_type": "AID",
            "sort_order": 8,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Function of Provisos, Explanations, and Non-Obstante Clauses:\n"
                "1. Proviso ('Provided that...'): Qualifies, restricts, or carves out an exception from the general enactments preceding it.\n"
                "2. Explanation: Clarifies ambiguity, explains meaning, or removes doubt without expanding the substantive scope.\n"
                "3. Non-Obstante Clause ('Notwithstanding anything contained...'): Gives overriding effect to the provision over conflicting enactments."
            ),
            "key_provisions": (
                "1. Proviso Limits: A proviso cannot be construed as enlarging the scope of the main enactment unless clearly intended.\n"
                "2. Explanation: Added to clear up any vagueness in the main provision. Should not be read as adding a new cause of action.\n"
                "3. Non-Obstante Clause: Super-clause that trumps any contrary law mentioned in it ('Notwithstanding anything contained in...')."
            ),
            "thresholds_json": json.dumps({"Proviso": "Carves exception to main section", "Explanation": "Clarifies doubt without adding new law", "Non-obstante": "Overriding effect over conflicting laws"}),
            "mnemonic": "PROVISO = Carves Exception; EXPLANATION = Clears Doubts; NON-OBSTANTE = Overrides All!",
            "common_mistakes": "ICAI Trap: Treating a proviso as completely independent of the main section. A proviso must always be construed in relation to the principal matter to which it is appended!",
            "card_question": "Explain the legal function of a 'Proviso' and a 'Non-Obstante Clause' in statutory drafting.",
            "card_answer": "A 'Proviso' qualifies or carves out an exception to the enacting clause preceding it, restricting the general operation of the section. A 'Non-Obstante Clause' ('Notwithstanding anything contained in...') gives the provision overriding effect over any contrary law or section mentioned therein.",
            "card_keywords": "Proviso, exception qualification, main enacting clause, non-obstante clause, overriding effect, notwithstanding"
        }
    ]
    items.extend(ios_items)

    # =========================================================================
    # CHAPTER 13: FOREIGN EXCHANGE MANAGEMENT ACT, 1999 (FEMA)
    # =========================================================================
    fema_items = [
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 2(e)",
            "title": "Definition of Capital Account Transaction",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "CLAUSE",
            "sort_order": 1,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(e) of the Foreign Exchange Management Act, 1999:\n"
                "'capital account transaction' means a transaction which alters the assets or liabilities, including contingent liabilities, "
                "outside India of persons resident in India or assets or liabilities in India of persons resident outside India, "
                "and includes transactions referred to in sub-section (3) of section 6."
            ),
            "key_provisions": (
                "1. Definitional Test (Two-Way Balance Sheet Alteration):\n"
                "   (a) For Person Resident in India (PRII): Alters assets or liabilities (including contingent liabilities) OUTSIDE India;\n"
                "   (b) For Person Resident Outside India (PROI): Alters assets or liabilities IN India.\n"
                "2. Regulatory Regime: Permissible ONLY to the extent permitted by RBI / Central Government regulations under Section 6 (unlike current account transactions, which are free unless restricted)."
            ),
            "thresholds_json": json.dumps({"PRII Impact": "Alters assets/liabilities outside India", "PROI Impact": "Alters assets/liabilities in India", "Regulatory Stance": "Prohibited unless specifically permitted"}),
            "mnemonic": "CAPITAL ACCOUNT = Changes Balance Sheet assets/liabilities of PRII abroad OR of PROI in India!",
            "common_mistakes": "ICAI Exam Favorite: Buying real estate in London by an Indian resident alters assets outside India $\rightarrow$ 100% CAPITAL ACCOUNT transaction under Sec 2(e). Exporting goods on credit is a CURRENT account transaction, not capital!",
            "card_question": "Define 'Capital Account Transaction' under Section 2(e) of FEMA, 1999.",
            "card_answer": "Under Section 2(e), a capital account transaction means a transaction that alters the assets or liabilities (including contingent liabilities) outside India of persons resident in India, or assets or liabilities in India of persons resident outside India, and includes transactions specified in Section 6(3).",
            "card_keywords": "Section 2(e), capital account transaction, alters assets or liabilities, contingent liabilities, outside India of PRII, in India of PROI"
        },
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 2(j)",
            "title": "Definition of Current Account Transaction",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "CLAUSE",
            "sort_order": 2,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(j) of the Foreign Exchange Management Act, 1999:\n"
                "'current account transaction' means a transaction other than a capital account transaction and without prejudice to the generality "
                "of the foregoing such transaction includes:—\n"
                "(i) payments due in connection with foreign trade, other current business, services, and short-term banking and credit facilities in the ordinary course of business,\n"
                "(ii) payments due as interest on loans and as net income from investments,\n"
                "(iii) payments by way of remittances for living expenses of parents, spouse and children residing abroad, and\n"
                "(iv) expenses in connection with foreign travel, education and medical care of parents, spouse and children."
            ),
            "key_provisions": (
                "1. Negative + Inclusive Definition: Any transaction that is NOT a capital account transaction.\n"
                "2. Four Enumerated Categories:\n"
                "   (a) Foreign trade, short-term banking credit in ordinary course;\n"
                "   (b) Interest on loans and investment income (dividends);\n"
                "   (c) Living expenses remittances for family abroad;\n"
                "   (d) Foreign travel, medical treatment, and overseas education.\n"
                "3. Freedom of Current Account (Sec 5): Any person may sell or draw foreign exchange for current account transactions unless restricted under Current Account Rules."
            ),
            "thresholds_json": json.dumps({"Definition Type": "Residual + 4 Specific Categories", "Includes": "Trade, interest, dividends, living expenses, education, medical, travel", "Regulatory Stance": "Generally free subject to Rules"}),
            "mnemonic": "CURRENT ACCOUNT (T-I-L-E): Trade & services, Interest/dividends, Living expenses for family, Education/medical/travel!",
            "common_mistakes": "ICAI Trap: Confusing payment of loan principal with interest. Interest on overseas loan is a CURRENT account transaction under Sec 2(j)(ii); repayment of loan principal is a CAPITAL account transaction!",
            "card_question": "What is a 'Current Account Transaction' under Section 2(j) of FEMA, 1999?",
            "card_answer": "Under Section 2(j), a current account transaction means a transaction other than a capital account transaction, including: (1) payments for foreign trade, services, short-term banking facilities; (2) interest on loans and net income from investments; (3) remittances for living expenses of parents, spouse, children abroad; and (4) expenses for foreign travel, education, and medical care.",
            "card_keywords": "Section 2(j), current account transaction, other than capital account, foreign trade, interest on loans, net income from investments, living expenses, travel education medical"
        },
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 2(v)",
            "title": "Definition of Person Resident in India (PRII) - The 182 Days Rule",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "CLAUSE",
            "sort_order": 3,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 2(v) of the Foreign Exchange Management Act, 1999:\n"
                "'person resident in India' means—\n"
                "(i) a person residing in India for more than one hundred and eighty-two days during the course of the preceding financial year "
                "but does not include—\n"
                "(A) a person who has gone out of India or who stays outside India, in either case—\n"
                "   (a) for or on taking up employment outside India, or\n"
                "   (b) for carrying on outside India a business or vocation outside India, or\n"
                "   (c) for any other purpose, in such circumstances as would indicate his intention to stay outside India for an uncertain period;\n"
                "(B) a person who has come to or stays in India, in either case, otherwise than—\n"
                "   (a) for or on taking up employment in India, or\n"
                "   (b) for carrying on in India a business or vocation in India, or\n"
                "   (c) for any other purpose, in such circumstances as would indicate his intention to stay in India for an uncertain period;\n"
                "(ii) any person or body corporate incorporated or registered in India,\n"
                "(iii) an office, branch or agency in India owned or controlled by a person resident outside India,\n"
                "(iv) an office, branch or agency outside India owned or controlled by a person resident in India."
            ),
            "key_provisions": (
                "1. Quantitative Gateway: Must reside in India for MORE THAN 182 DAYS (> 182 days) in the PRECEDING financial year.\n"
                "2. Three Departure Disqualifications (Becomes PROI immediately on leaving):\n"
                "   - Employment outside India;\n"
                "   - Carrying on business/vocation outside India;\n"
                "   - Uncertain period intention outside India.\n"
                "3. Inward Coming Exception (Becomes PRII immediately on arrival):\n"
                "   - Coming for employment in India;\n"
                "   - Coming for business/vocation in India;\n"
                "   - Coming with intention to stay for an uncertain period in India.\n"
                "4. Corporate Entities: Any body corporate incorporated in India is AUTOMATICALLY a PRII."
            ),
            "thresholds_json": json.dumps({"Quantitative Test": "More than 182 days in preceding financial year", "Departure Exceptions": "Employment, Business, Uncertain stay abroad", "Corporate Rule": "Incorporated in India = PRII"}),
            "mnemonic": "PRII = >182 Days in Preceding FY! BUT leaving for job/business/uncertain stay abroad makes you PROI immediately!",
            "common_mistakes": "ICAI Exam Favorite Trap: Mr. A lived in India for 365 days in FY 2024-25. On 10th May 2025, he leaves India for employment in Dubai. Assessee claims he is PRII for FY 2025-26 because of >182 days in preceding year. WRONG! Under Sec 2(v)(i)(A)(a), the moment he leaves for employment abroad, he ceases to be PRII and becomes PROI from the date of departure!",
            "card_question": "Explain the conditions for determining 'Person Resident in India' (PRII) under Section 2(v) of FEMA, 1999.",
            "card_answer": "Under Section 2(v), a person residing in India for > 182 days during the preceding financial year is a PRII. However, a person who leaves India for employment, business/vocation, or uncertain period abroad is EXCLUDED (becomes PROI immediately). Conversely, a person coming to India for employment, business, or uncertain stay becomes PRII. Indian incorporated bodies are always PRII.",
            "card_keywords": "Section 2(v), person resident in India, PRII, more than 182 days, preceding financial year, employment outside, business outside, uncertain period"
        },
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 5",
            "title": "Current Account Transactions & The 3 Schedules",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "SECTION",
            "sort_order": 4,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 5 of the Foreign Exchange Management Act, 1999 read with Current Account Transactions Rules, 2000:\n"
                "Any person may sell or draw foreign exchange to or from an authorised person if such sale or drawal is a current account transaction:\n"
                "Provided that the Central Government may, in public interest and in consultation with the Reserve Bank, impose reasonable restrictions.\n\n"
                "Rule 3 & Schedule I: Fully PROHIBITED Transactions (Lottery winnings, racing/riding, sweepstakes, banned magazines, football pools).\n"
                "Rule 4 & Schedule II: Prior APPROVAL OF CENTRAL GOVERNMENT Required (Cultural tours, foreign media ads by State Govt/PSUs, freight vessel).\n"
                "Rule 5 & Schedule III: Prior APPROVAL OF RBI Required (Transactions exceeding Liberalised Remittance Scheme (LRS) limit of USD 250,000 per financial year)."
            ),
            "key_provisions": (
                "1. General Freedom: Drawal of foreign exchange for current account transactions is permitted unless specifically restricted.\n"
                "2. Three Schedules under 2000 Rules:\n"
                "   - Schedule I: Absolute Prohibitions (lottery, racing, sweepstakes, commission on Rupee State Credit Route).\n"
                "   - Schedule II: Central Government Prior Approval (cultural tour, advertisement in foreign print media by state government or PSU, prize money/sponsorship exceeding USD 100,000).\n"
                "   - Schedule III: RBI Prior Approval for remittances exceeding LRS USD 250,000 per financial year (private visits, gift/donation, employment abroad, emigration, maintenance of relatives, studies abroad)."
            ),
            "thresholds_json": json.dumps({"Schedule I": "Prohibited (Lottery, Racing, Sweepstakes)", "Schedule II": "Prior Central Govt Approval (Cultural, Foreign Media Ads, Sports > $100k)", "Schedule III (LRS Limit)": "USD 250,000 per FY (RBI approval if exceeding)"}),
            "mnemonic": "CURRENT ACCOUNT RULES: Sched I = Banned (Lottery); Sched II = Govt Nod; Sched III = LRS USD 250,000 (RBI Nod if exceeded)!",
            "common_mistakes": "ICAI Trap: 1. Remittance for overseas medical treatment or education can EXCEED USD 250,000 without RBI approval IF supported by an estimate from the doctor/university! 2. Remitting lottery winnings is 100% prohibited under Schedule I.",
            "card_question": "Explain the three schedules governing Current Account Transactions under FEMA Rules, 2000 and state the LRS threshold.",
            "card_answer": "Under Section 5 and Current Account Transactions Rules 2000: Schedule I covers prohibited transactions (lottery, racing, banned magazines); Schedule II requires prior Central Government approval (cultural tours, PSU ads in foreign media, prize sponsorship > $100,000); Schedule III requires RBI approval for remittances exceeding the LRS limit of USD 250,000 per FY.",
            "card_keywords": "Section 5, Current Account Transactions Rules 2000, Schedule I prohibited, Schedule II Central Government approval, Schedule III RBI approval, USD 250,000, LRS"
        },
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 6",
            "title": "Capital Account Transactions & Permissible Regulations",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "SECTION",
            "sort_order": 5,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 6 of the Foreign Exchange Management Act, 1999:\n"
                "(1) Subject to the provisions of sub-section (2), any person may sell or draw foreign exchange to or from an authorised person "
                "for a capital account transaction.\n"
                "(2) The Reserve Bank may, in consultation with the Central Government, specify any class or classes of capital account transactions "
                "involving debt instruments which are permissible.\n"
                "(2A) The Central Government may, in consultation with the Reserve Bank, prescribe any class or classes of capital account transactions, "
                "not involving debt instruments, which are permissible.\n"
                "(4) A person resident in India may hold, own, transfer or invest in foreign currency, foreign security or any immovable property situated outside India "
                "if such currency, security or property was acquired, held or owned by such person when he was resident outside India or inherited from a person who was resident outside India."
            ),
            "key_provisions": (
                "1. Regulatory Division (Amended):\n"
                "   - Debt Instruments: Regulated by the Reserve Bank of India (RBI).\n"
                "   - Non-Debt Instruments (Equity, Real Estate): Regulated by the Central Government.\n"
                "2. Retaining Foreign Assets (Sec 6(4)): An Indian resident who acquired foreign property/currency while living abroad as a PROI (or inherited it) can freely retain, hold, own, transfer, or reinvest it outside India!\n"
                "3. Retaining Indian Assets (Sec 6(5)): A non-resident who acquired Indian property while living in India can continue to hold it."
            ),
            "thresholds_json": json.dumps({"Debt Instruments Regulator": "Reserve Bank of India (RBI)", "Non-Debt Regulator": "Central Government", "Sec 6(4) Benefit": "PRII can freely hold foreign assets acquired when PROI"}),
            "mnemonic": "CAPITAL REGULATION: Debt = RBI; Non-Debt = Central Govt; Foreign assets acquired when NRI can be kept forever under 6(4)!",
            "common_mistakes": "ICAI Trap: An NRI returns to India permanently with savings of \$100,000 in a US bank. ICAI asks if he must compulsorily bring the money to India. NO! Under Section 6(4), he can hold and reinvest it abroad because it was acquired when he was resident outside India!",
            "card_question": "State the provisions of Section 6(4) of FEMA regarding holding of foreign assets by a Person Resident in India.",
            "card_answer": "Under Section 6(4), a Person Resident in India (PRII) may hold, own, transfer, or invest in foreign currency, foreign securities, or immovable property situated outside India if such currency, security, or property was acquired, held, or owned when he was a person resident outside India (PROI), or inherited from a PROI.",
            "card_keywords": "Section 6(4), hold own transfer invest, foreign currency foreign security immovable property, acquired when PROI, inherited from PROI"
        },
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 7 & 8",
            "title": "Export of Goods & Mandatory Realisation and Repatriation (9 Months Rule)",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "SECTION",
            "sort_order": 6,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 7 & 8 of FEMA, 1999 read with Export of Goods and Services Regulations:\n"
                "Section 7: Every exporter of goods shall furnish to the Reserve Bank or specified authority a declaration containing true and correct "
                "material particulars including the full export value.\n"
                "Section 8: Where any amount of foreign exchange is due to any person resident in India, such person shall take all reasonable steps "
                "to realise and repatriate to India such foreign exchange within such period and in such manner as may be specified by the Reserve Bank.\n\n"
                "Prescribed Realisation Period: Full value of export of goods/services must be realised and repatriated to India within 9 months from the date of export "
                "(extendable for warehouse exports to 15 months)."
            ),
            "key_provisions": (
                "1. Full Value Declaration: Exporter must declare full commercial value in EDPMS / export declaration form.\n"
                "2. Standard Realisation Deadline: 9 MONTHS from the date of export.\n"
                "3. Warehouse Exports: If goods are exported to a warehouse established outside India with RBI approval, period is 15 MONTHS.\n"
                "4. Duty of Realisation: PRII holding foreign receivables must take all reasonable steps to realise and bring foreign exchange into India without delay."
            ),
            "thresholds_json": json.dumps({"Standard Realisation Period": "9 Months from date of export", "Warehouse Exports": "15 Months from date of export", "Statutory Duty": "Mandatory realisation and repatriation to India"}),
            "mnemonic": "EXPORT REALISATION: Realise & Repatriate within 9 Months! (15 Months for overseas warehouse)!",
            "common_mistakes": "ICAI Trap: Thinking the realization period is 6 months or 1 year. The statutory deadline under FEMA regulations is exactly 9 MONTHS from the date of export!",
            "card_question": "What is the time limit for realisation and repatriation of export proceeds under Section 7 and 8 of FEMA, 1999?",
            "card_answer": "Under Sections 7 and 8 read with RBI regulations, the full export value of goods or software exported must be realised and repatriated to India within 9 months from the date of export. For goods exported to an approved overseas warehouse, the period is 15 months.",
            "card_keywords": "Section 7, Section 8, export declaration, realise and repatriate, 9 months from date of export, warehouse 15 months"
        },
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 13",
            "title": "Penalties for Contravention of FEMA Provisions",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "SECTION",
            "sort_order": 7,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 13 of the Foreign Exchange Management Act, 1999:\n"
                "(1) If any person contravenes any provision of this Act, or any rule, regulation, notification, direction or order issued in exercise of the powers under this Act, "
                "or contravenes any condition subject to which an authorization is issued by the Reserve Bank, he shall, upon adjudication, be liable to a penalty "
                "up to thrice the sum involved in such contravention where such amount is quantifiable, or up to two lakh rupees where the amount is not quantifiable, "
                "and where such contravention is a continuing one, further penalty which may extend to five thousand rupees for every day after the first day during which the contravention continues."
            ),
            "key_provisions": (
                "1. Quantifiable Contravention: Penalty up to THREE TIMES (3x) the sum involved.\n"
                "2. Non-Quantifiable Contravention: Penalty up to ₹2,00,000 (Two Lakh Rupees).\n"
                "3. Continuing Contravention: Further penalty up to ₹5,000 per day after the first day during which contravention continues.\n"
                "4. Additional Confiscation: Adjudicating Authority may confiscate any currency, security or property in respect of which contravention took place."
            ),
            "thresholds_json": json.dumps({"Quantifiable Penalty": "Up to 3 times (3x) the sum involved", "Non-quantifiable Penalty": "Up to Rs. 2,00,000", "Continuing Penalty": "Up to Rs. 5,000 per day"}),
            "mnemonic": "FEMA PENALTY: 3x the amount (or Rs. 2 Lakh if unquantifiable) + Rs. 5,000 per day continuing fine!",
            "common_mistakes": "ICAI Trap: Thinking FEMA is a criminal statute where you go to jail immediately. FEMA is civil in nature; initial punishment is monetary penalty (3x or 2 Lakhs). Imprisonment under Sec 14 happens ONLY if you fail to pay the penalty within 90 days!",
            "card_question": "State the penalties for contravention of FEMA provisions under Section 13.",
            "card_answer": "Under Section 13, for contravention of any provision of FEMA, rules, or directions: (1) if quantifiable, penalty is up to thrice (3x) the sum involved; (2) if not quantifiable, penalty is up to Rs. 2,00,000; and (3) for continuing contravention, an additional penalty up to Rs. 5,00,000 per day may be levied.",
            "card_keywords": "Section 13, penalty, thrice the sum involved, up to two lakh rupees, continuing five thousand rupees per day"
        },
        {
            "chapter_id": ch13_id,
            "section_code": "Sec 14 & 15",
            "title": "Enforcement of Orders, Civil Imprisonment & Compounding",
            "applicable_act": "Foreign Exchange Management Act, 1999",
            "item_type": "SECTION",
            "sort_order": 8,
            "is_amended": 0,
            "amendment_note": None,
            "exam_priority": "HIGH",
            "bare_act_text": (
                "Section 14 & 15 of the Foreign Exchange Management Act, 1999:\n"
                "Section 14 (Enforcement & Civil Imprisonment): If any person fails to pay full penalty within ninety days from date of notice of demand, "
                "he shall be liable to civil imprisonment in civil prison:\n"
                "- where demand exceeds one crore rupees: detention for up to three years;\n"
                "- in any other case: detention for up to six months.\n\n"
                "Section 15 (Compounding of Contraventions): Any contravention under Section 13 may, on application made by the person, "
                "be compounded within one hundred and eighty days by the Reserve Bank / Central Government. "
                "Once compounded, no further proceedings shall be continued or initiated against such person."
            ),
            "key_provisions": (
                "1. Default Trigger for Arrest: Failure to pay penalty within 90 DAYS of demand notice.\n"
                "2. Civil Imprisonment Ceilings:\n"
                "   - Penalty $> ₹1\text{ Crore}$: Detention up to 3 YEARS.\n"
                "   - Penalty $\le ₹1\text{ Crore}$: Detention up to 6 MONTHS.\n"
                "3. Compounding under Section 15:\n"
                "   - Done within 180 DAYS of application.\n"
                "   - Complete settlement: once compounded and payment made, no prosecution or further inquiry can be held for that contravention."
            ),
            "thresholds_json": json.dumps({"Grace Period to Pay Penalty": "90 Days from notice", "Imprisonment (> 1 Crore)": "Up to 3 Years", "Imprisonment (<= 1 Crore)": "Up to 6 Months", "Compounding Window": "Within 180 Days"}),
            "mnemonic": "FEMA ENFORCEMENT: 90 days to pay -> If unpaid: >1 Cr = up to 3 yrs civil prison, <=1 Cr = 6 months. Compounding done in 180 days!",
            "common_mistakes": "ICAI Trap: Assuming compounding can be done at any time. A person who committed a contravention cannot apply for compounding for a similar contravention within 3 years from the date of previous compounding!",
            "card_question": "Explain the provisions relating to civil imprisonment under Section 14 and compounding under Section 15 of FEMA, 1999.",
            "card_answer": "Under Section 14, if penalty is unpaid within 90 days, civil imprisonment may be ordered: up to 3 years if penalty > Rs. 1 Crore, and up to 6 months in other cases. Under Section 15, any contravention can be compounded by RBI/authorized officer within 180 days of application, concluding all proceedings upon payment.",
            "card_keywords": "Section 14, Section 15, 90 days default, civil prison up to 3 years, up to 6 months, compounding within 180 days"
        }
    ]
    items.extend(fema_items)

    print(f"\nTotal Other Laws items to insert/update: {len(items)}")

    for p in items:
        # Check if exists
        c.execute("SELECT id FROM sections WHERE applicable_act = ? AND section_code = ?", (p['applicable_act'], p['section_code']))
        row = c.fetchone()
        if row:
            sec_id = row[0]
            print(f"Updating: {p['section_code']} ({p['applicable_act']})")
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
            print(f"Inserting: {p['section_code']} ({p['applicable_act']})")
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
    print("\nOther Laws seeding completed successfully!")

if __name__ == "__main__":
    seed_other_laws()
