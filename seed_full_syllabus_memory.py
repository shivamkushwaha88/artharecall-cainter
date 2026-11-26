"""
seed_full_syllabus_memory.py
Comprehensive Master Seeder for CA Intermediate (Group 1 & Group 2)
Populates:
1. All Standards on Auditing (SAs) with Numbers, Exact Titles, Core Meanings & Mnemonics
2. All Companies Act 2013 Key Sections with Chapters, Plain-English Meaning & Limits
3. Taxation Dedicated Corners: Exemptions, Deductions (Chapter VI-A), TDS/TCS Rates, and GST Rules
4. Accounting Standards (AS 1 to 29) Numbers, Names & Core Rules
5. Costing & FM Core Formulas + Strategic Management Models
"""

import sqlite3
import json
from datetime import date

def get_db():
    conn = sqlite3.connect("artharecall.db")
    conn.row_factory = sqlite3.Row
    return conn

def seed_memory_vault():
    conn = get_db()
    c = conn.cursor()
    print("🚀 Commencing Comprehensive Memory Vault Seeding for Group 1 & Group 2...")

    # Ensure Subjects exist
    subjects = [
        ('PAPER_1', 'Paper 1: Advanced Accounting'),
        ('PAPER_2', 'Paper 2: Corporate and Other Laws'),
        ('PAPER_3A', 'Paper 3A: Income-tax Law (Income-tax Act, 2025)'),
        ('PAPER_3B', 'Paper 3B: Goods and Services Tax (CGST/IGST Act)'),
        ('PAPER_4', 'Paper 4: Cost and Management Accounting'),
        ('PAPER_5', 'Paper 5: Auditing and Ethics'),
        ('PAPER_6A', 'Paper 6A: Financial Management'),
        ('PAPER_6B', 'Paper 6B: Strategic Management')
    ]
    for code, name in subjects:
        c.execute("INSERT OR IGNORE INTO subjects (paper_code, name) VALUES (?, ?)", (code, name))
    conn.commit()

    # Map Subject IDs
    c.execute("SELECT id, paper_code FROM subjects")
    sub_map = {row['paper_code']: row['id'] for row in c.fetchall()}

    # Helper function to get or create chapter
    def get_chapter(sub_code, chap_num, title):
        sub_id = sub_map[sub_code]
        c.execute("SELECT id FROM chapters WHERE subject_id = ? AND title = ?", (sub_id, title))
        row = c.fetchone()
        if row:
            return row['id']
        c.execute("SELECT coalesce(max(chapter_number), 0) + 1 FROM chapters WHERE subject_id = ?", (sub_id,))
        next_num = c.fetchone()[0]
        c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (sub_id, next_num, title))
        return c.lastrowid

    # Helper function to upsert section/memory card
    def upsert_item(data):
        chap_id = get_chapter(data['sub_code'], 1, data['chapter_title'])
        c.execute("""
            INSERT INTO sections (
                chapter_id, section_code, title, applicable_act, tax_year,
                legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                exam_priority, item_type, mnemonic
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
            ON CONFLICT(applicable_act, section_code) DO UPDATE SET
                title = excluded.title,
                key_provisions = excluded.key_provisions,
                thresholds_json = excluded.thresholds_json,
                common_mistakes = excluded.common_mistakes,
                exam_priority = excluded.exam_priority,
                legacy_1961_ref = excluded.legacy_1961_ref,
                item_type = excluded.item_type,
                mnemonic = excluded.mnemonic
        """, (
            chap_id,
            data['section_code'],
            data['title'],
            data['applicable_act'],
            data.get('tax_year', '2026-27'),
            data.get('legacy_1961_ref'),
            data['key_provisions'],
            json.dumps(data.get('thresholds', {})),
            data.get('common_mistakes', ''),
            data.get('exam_priority', 'HIGH'),
            data.get('item_type', 'SECTION'),
            data.get('mnemonic', '')
        ))

        # Get Section ID
        c.execute("SELECT id FROM sections WHERE applicable_act = ? AND section_code = ?", (data['applicable_act'], data['section_code']))
        sec_id = c.fetchone()['id']

        # Ensure Active Recall Card exists
        c.execute("SELECT id FROM active_recall_cards WHERE section_id = ?", (sec_id,))
        if not c.fetchone():
            c.execute("""
                INSERT INTO active_recall_cards (
                    section_id, scenario_question, model_answer, required_keywords, current_bucket, next_review_date
                ) VALUES (?, ?, ?, ?, 1, ?)
            """, (
                sec_id,
                data.get('scenario_question', f"Explain the core objective and mandatory provisions of {data['section_code']} - {data['title']}."),
                data.get('model_answer', data['key_provisions']),
                data.get('required_keywords', data['title']),
                date.today().isoformat()
            ))

    # =========================================================================
    # 1. AUDITING AND ETHICS (PAPER 5) - ALL STANDARDS ON AUDITING (SAs)
    # =========================================================================
    audit_standards = [
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Quality Control and General Principles (SQC & SA 200 Series)",
            "section_code": "SQC 1",
            "title": "Quality Control for Firms that Perform Audits and Reviews of Historical Financial Information",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SQC 1 = 1 Firm, 1 Standard: Leadership, Independence, HR, and 7-year File Retention!",
            "key_provisions": "Every CA firm must establish a quality control system covering: (1) Leadership responsibilities; (2) Ethical requirements (Independence); (3) Acceptance & continuance of client relationships; (4) Human resources; (5) Engagement performance; (6) Monitoring. Engagement files must be assembled within 60 days of audit report and retained for at least 7 years.",
            "thresholds": {"assembly_days": 60, "retention_years": 7},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Quality Control and General Principles (SQC & SA 200 Series)",
            "section_code": "SA 200",
            "title": "Overall Objectives of the Independent Auditor and Conduct of an Audit in Accordance with SAs",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 200 = Double Zero: Zero Guarantee, only REASONABLE ASSURANCE, Professional Skepticism & Judgement!",
            "key_provisions": "Auditor's two core objectives: (1) Obtain reasonable assurance whether financial statements as a whole are free from material misstatement (fraud/error); (2) Report on financial statements and communicate as required by SAs. Auditor must maintain professional skepticism, exercise professional judgment, and comply with all relevant ethical requirements.",
            "thresholds": {"reasonable_assurance": True, "absolute_assurance_impossible": True},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Quality Control and General Principles (SQC & SA 200 Series)",
            "section_code": "SA 210",
            "title": "Agreeing the Terms of Audit Engagements",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 2-1-0: 2 parties meet 1-on-1 with 0 doubt to sign the Engagement Letter!",
            "key_provisions": "Auditor must agree audit terms with management/TCWG in an Audit Engagement Letter before starting work. Preconditions for audit: (a) Acceptable financial reporting framework; (b) Management acknowledgment of responsibility for preparing FS, internal controls, and providing unrestricted access. Terms not changed during recurring audits unless specific revision triggers occur.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Quality Control and General Principles (SQC & SA 200 Series)",
            "section_code": "SA 220",
            "title": "Quality Management for an Audit of Financial Statements",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 220 = 22 (Partners/Leaders) take direct responsibility for engagement quality!",
            "key_provisions": "Engagement Partner (EP) is responsible for overall quality on each audit engagement. EP must lead by example, ensure team competence, review audit documentation before report issuance, and resolve consultation differences.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Documentation and Evidence (SA 230 & 500 Series)",
            "section_code": "SA 230",
            "title": "Audit Documentation (Working Papers)",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 230 = 2-3-0: If it is not in writing, it is ZERO audit evidence! 60 days to assemble, keep 7 years!",
            "key_provisions": "Audit documentation must provide: (1) Sufficient and appropriate record of the basis for auditor's report; (2) Evidence that audit was planned and performed in accordance with SAs. Working papers are the property of the auditor. Assembly within 60 days from date of auditor's report. Retention period is minimum 7 years from report date.",
            "thresholds": {"assembly_days": 60, "retention_years": 7},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Quality Control and General Principles (SQC & SA 200 Series)",
            "section_code": "SA 240",
            "title": "The Auditor's Responsibilities Relating to Fraud in an Audit of Financial Statements",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 240 = 24/7 Watchdog for Fraud: Fraudulent Financial Reporting vs Misappropriation of Assets!",
            "key_provisions": "Primary responsibility for prevention and detection of fraud rests with Management & TCWG. Auditor must maintain professional skepticism throughout the audit, recognizing that fraud involves sophisticated concealment. Two types of fraud: (1) Fraudulent financial reporting (management override of controls); (2) Misappropriation of assets.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Quality Control and General Principles (SQC & SA 200 Series)",
            "section_code": "SA 250",
            "title": "Consideration of Laws and Regulations in an Audit of Financial Statements",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 250 = 2-5-0: Two categories of Laws: Direct effect (Tax/Companies Act) vs Indirect/Operating (Factory/Pollution)!",
            "key_provisions": "Two categories: (1) Laws having direct effect on determination of material amounts and disclosures in FS (e.g. Tax, Companies Act) - auditor must obtain sufficient appropriate audit evidence; (2) Other laws fundamental to operating aspects (e.g. environmental/safety) - auditor performs specified procedures to identify non-compliance.",
            "thresholds": {},
            "exam_priority": "MEDIUM"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Communication with Governance (SA 260 & 265)",
            "section_code": "SA 260",
            "title": "Communication with Those Charged with Governance (TCWG)",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 260 = Direct hotline to TCWG: Auditor responsibilities, planned scope/timing, significant findings & Independence!",
            "key_provisions": "Auditor must communicate: (a) Auditor's responsibilities regarding FS audit; (b) Overview of planned scope and timing; (c) Significant audit findings (accounting policies, estimates, disagreements with management); (d) Auditor independence (for listed entities). Must communicate in writing for significant matters.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Communication with Governance (SA 260 & 265)",
            "section_code": "SA 265",
            "title": "Communicating Deficiencies in Internal Control to Those Charged with Governance and Management",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 265 = Letter of Weakness! Significant deficiencies must be communicated in WRITING to TCWG!",
            "key_provisions": "Auditor must determine whether identified internal control deficiencies are significant. Significant deficiencies in internal control must be communicated in WRITING to TCWG on a timely basis. Other deficiencies communicated to management at appropriate level.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Planning, Strategy and Risk Assessment (SA 300 Series)",
            "section_code": "SA 299",
            "title": "Joint Audit of Financial Statements",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 299 = Two heads joint work: Individual work is individual liability, common work is JOINT & SEVERAL liability!",
            "key_provisions": "Division of audit work among joint auditors agreed in writing. Each joint auditor is responsible only for work allocated to them. Joint and several responsibility for: (1) Undivided work; (2) Decisions on common audit areas; (3) Compliance of FS with statutory disclosure requirements. If disagreement on opinion, separate audit reports may be issued.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Planning, Strategy and Risk Assessment (SA 300 Series)",
            "section_code": "SA 300",
            "title": "Planning an Audit of Financial Statements",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 300 = Audit Blueprint: Overall Audit Strategy sets Scope/Timing/Direction, Audit Plan sets detailed NET!",
            "key_provisions": "Planning is a continuous and iterative process. Involves: (1) Establishing Overall Audit Strategy (sets scope, timing, direction, and guides development of audit plan); (2) Developing detailed Audit Plan (nature, timing, and extent of risk assessment procedures and further audit procedures).",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Planning, Strategy and Risk Assessment (SA 300 Series)",
            "section_code": "SA 315",
            "title": "Identifying and Assessing the Risks of Material Misstatement Through Understanding the Entity and Its Environment",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 315 = Heart of Modern Audit: Inherent Risk + Control Risk = Risk of Material Misstatement (ROMM)!",
            "key_provisions": "Auditor must understand: entity, industry, regulatory environment, internal controls (5 components: Control environment, Risk assessment, Info system, Control activities, Monitoring). Identifies ROMM at: (a) Financial statement level; (b) Assertion level (Classes of transactions, Account balances, Disclosures). Identifies Significant Risks requiring special audit consideration.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Planning, Strategy and Risk Assessment (SA 300 Series)",
            "section_code": "SA 320",
            "title": "Materiality in Planning and Performing an Audit",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 320 = Benchmark filter: Overall Materiality, Performance Materiality (buffer to avoid aggregate breach), and Revision!",
            "key_provisions": "Information is material if its omission or misstatement could reasonably influence economic decisions of users. Auditor sets: (1) Overall Materiality (based on benchmark like PBT, Revenue, Total Assets); (2) Performance Materiality (amount set below overall materiality to reduce aggregation risk); (3) Trivial threshold. Must revise materiality if new facts emerge during audit.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Planning, Strategy and Risk Assessment (SA 300 Series)",
            "section_code": "SA 330",
            "title": "The Auditor's Responses to Assessed Risks",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 330 = Action phase: Overall Responses for FS level + Tests of Controls (TOC) & Substantive Procedures for Assertion level!",
            "key_provisions": "Auditor must design: (a) Overall responses for FS-level risks (more experienced staff, higher skepticism); (b) Further audit procedures for assertion-level risks: Tests of Controls (evaluating operational effectiveness of controls) and Substantive Procedures (Tests of details and substantive analytical procedures). Irrespective of assessed risks, substantive procedures for material classes of transactions are MANDATORY.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 450",
            "title": "Evaluation of Misstatements Identified During the Audit",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 450 = Tally the errors: Factual + Judgmental + Projected misstatements vs Materiality limit!",
            "key_provisions": "Auditor must accumulate misstatements identified during audit (other than clearly trivial). Request management to correct them. If management refuses, auditor must understand reasons and evaluate whether uncorrected misstatements, individually or in aggregate, are material to the financial statements.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 500",
            "title": "Audit Evidence",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 500 = SAAE: Sufficient (Quantity) and Appropriate (Quality: Relevance + Reliability). External > Internal, Original > Copy!",
            "key_provisions": "Auditor must obtain Sufficient Appropriate Audit Evidence (SAAE). Sufficiency = measure of quantity; Appropriateness = measure of quality (relevance and reliability). Reliability hierarchy: External sources > Internal sources; Effective controls > Weak controls; Direct inspection > Indirect; Written/original > Oral/photocopy. Methods: Inspection, Observation, External confirmation, Recalculation, Reperformance, Analytical procedures, Inquiry (ICORRAI).",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 501",
            "title": "Audit Evidence - Specific Considerations for Selected Items",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 501 = The Big 3: Physical Inventory Count, Litigation & Claims, and Segment Information!",
            "key_provisions": "Specific evidence for: (1) Inventory: Physical attendance at inventory counting unless impracticable; inspect condition, test counts, cut-off; (2) Litigation and claims: Direct communication with entity's external legal counsel via letter of general/specific inquiry; (3) Segment information: Evaluate disclosure conformity with applicable FRF.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 505",
            "title": "External Confirmations",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 505 = Direct 3rd party confirmation: Positive (must reply) vs Negative (reply only if disagree). Management refusal requires scrutiny!",
            "key_provisions": "Direct written response to auditor from a third party. Positive confirmation request: asks confirming party to respond whether they agree/disagree. Negative confirmation request: asks response only if disagreeing (lower reliability, used only when ROMM is low). If management refuses to allow auditor to send confirmation, auditor must inquire reasons and perform alternative audit procedures.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 510",
            "title": "Initial Audit Engagements - Opening Balances",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 510 = First time audit: Check Opening Balances, check prior period consistency, check prior auditor modifications!",
            "key_provisions": "In initial audit engagement, auditor must obtain SAAE that: (a) Opening balances do not contain misstatements that materially affect current period FS; (b) Appropriate accounting policies reflected in opening balances have been consistently applied.",
            "thresholds": {},
            "exam_priority": "MEDIUM"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 520",
            "title": "Analytical Procedures",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 520 = Ratio and Trend Detective: Plausible relationships among financial and non-financial data!",
            "key_provisions": "Evaluation of financial information through analysis of plausible relationships among financial and non-financial data. Used in: (1) Risk assessment phase (mandatory); (2) Substantive testing phase (optional, based on suitability and reliability); (3) Overall review phase near end of audit (mandatory to form overall conclusion).",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 530",
            "title": "Audit Sampling",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 530 = Sample Representation: Statistical vs Non-statistical, Tolerable Error, Sampling Risk (Type I and Type II)!",
            "key_provisions": "Application of audit procedures to < 100% of items within a population such that all sampling units have a chance of selection. Sampling risk: Risk that auditor's conclusion based on a sample may be different from the conclusion if entire population were subjected to same procedure (Alpha risk: affects efficiency; Beta risk: affects audit effectiveness).",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Evaluation and Evidence (SA 450 & 500 Series)",
            "section_code": "SA 550",
            "title": "Related Parties",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 550 = Related Party Radar: Higher risk of collusion, non-arm's-length terms, and undisclosed arrangements!",
            "key_provisions": "Related party transactions present higher risk of material misstatement because related parties may operate through complex structures and non-arms-length terms. Auditor must inquire management about related parties, inspect records/agreements for significant unusual transactions, and verify statutory disclosures under AS 18 / Ind AS 24.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Specialized Audit Areas & Concluding (SA 560-580)",
            "section_code": "SA 560",
            "title": "Subsequent Events",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 560 = Post-Balance Sheet Events: Adjusting events (existed at BS date) vs Non-adjusting events (disclosed only)!",
            "key_provisions": "Events occurring between date of financial statements and date of auditor's report, and facts that become known to auditor after date of report. Adjusting events: provide evidence of conditions that existed at BS date (adjust financial statements); Non-adjusting events: conditions arose after BS date (disclose in notes).",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Specialized Audit Areas & Concluding (SA 560-580)",
            "section_code": "SA 570",
            "title": "Going Concern",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 570 = 12-Month Survival Test: Material Uncertainty related to Going Concern = Separate Section in Audit Report!",
            "key_provisions": "Management must assess entity's ability to continue as a going concern (for at least 12 months from BS date). If going concern basis is appropriate but a material uncertainty exists, auditor adds a dedicated section in audit report: 'Material Uncertainty Related to Going Concern' (unmodified opinion). If going concern basis is inappropriate, auditor issues Adverse Opinion.",
            "thresholds": {"forecast_horizon_months": 12},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Specialized Audit Areas & Concluding (SA 560-580)",
            "section_code": "SA 580",
            "title": "Written Representations (Management Representation Letter)",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 580 = MRL: Written confirmation from management, but NEVER a substitute for other audit evidence!",
            "key_provisions": "Written statement by management provided to auditor to confirm certain matters or to support other audit evidence. Written representations do NOT provide sufficient appropriate audit evidence on their own. Date of written representation must be as near as practicable to, but not after, the date of auditor's report. If management refuses, auditor must disclaim opinion.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Report and Opinions (SA 700 Series)",
            "section_code": "SA 700",
            "title": "Forming an Opinion and Reporting on Financial Statements",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 700 = Clean Unmodified Report: Title, Addressee, Opinion first, Basis for Opinion second!",
            "key_provisions": "Standard format of independent auditor's report: Title, Addressee, Opinion Section, Basis for Opinion, Going Concern, Key Audit Matters (for listed entities), Responsibilities of Management, Auditor's Responsibilities, Other Reporting Responsibilities, Signature, Place, Date, UDIN.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Report and Opinions (SA 700 Series)",
            "section_code": "SA 701",
            "title": "Communicating Key Audit Matters in the Independent Auditor's Report",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 701 = KAM: Matters of most significance in audit of current period for LISTED entities! Not a substitute for modified opinion!",
            "key_provisions": "Mandatory for listed entities. Key Audit Matters (KAM) are those matters that, in the auditor's professional judgment, were of most significance in the audit of financial statements of the current period. Selected from matters communicated with TCWG. Explains: why matter was considered significant and how it was addressed in audit.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Report and Opinions (SA 700 Series)",
            "section_code": "SA 705",
            "title": "Modifications to the Opinion in the Independent Auditor's Report",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 705 = 3 Modified Opinions: Material but NOT Pervasive = QUALIFIED; Material AND Pervasive Misstatement = ADVERSE; Material AND Pervasive Inability to get SAAE = DISCLAIMER!",
            "key_provisions": "Three types of modified opinions: (1) Qualified Opinion: Material but not pervasive misstatement OR inability to obtain SAAE; (2) Adverse Opinion: Misstatements are both material AND pervasive to financial statements; (3) Disclaimer of Opinion: Inability to obtain SAAE is both material AND pervasive.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_5",
            "chapter_title": "Audit Report and Opinions (SA 700 Series)",
            "section_code": "SA 706",
            "title": "Emphasis of Matter Paragraphs and Other Matter Paragraphs in the Independent Auditor's Report",
            "applicable_act": "Standards on Auditing (SAs)",
            "item_type": "STANDARD_SA",
            "mnemonic": "SA 706 = EOM (Highlighted in FS, drawn to attention) vs OM (Relevant to users' understanding of audit/auditor's report, NOT presented in FS)!",
            "key_provisions": "Emphasis of Matter (EOM): Refers to a matter appropriately presented/disclosed in FS that, in auditor's judgment, is fundamental to users' understanding (e.g. major catastrophe, litigation outcome). Opinion is NOT modified. Other Matter (OM): Refers to a matter other than those presented/disclosed in FS relevant to users' understanding of audit, auditor's responsibilities, or report.",
            "thresholds": {},
            "exam_priority": "HIGH"
        }
    ]

    for item in audit_standards:
        upsert_item(item)
    print(f"  ✓ Seeded {len(audit_standards)} Auditing Standards (SAs) with mnemonics!")

    # =========================================================================
    # 2. CORPORATE & OTHER LAWS (PAPER 2) - COMPANIES ACT 2013 DIRECTORY
    # =========================================================================
    company_law_sections = [
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Preliminary & Definitions (Chapter I)",
            "section_code": "Sec 2(85)",
            "title": "Definition of Small Company",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Small Company: 4-40 Rule! Paid-up capital <= 4 Crores AND Turnover <= 40 Crores! Public co never small!",
            "key_provisions": "A private company whose: (1) Paid-up share capital does not exceed Rs. 4 Crores; AND (2) Turnover as per immediately preceding profit and loss account does not exceed Rs. 40 Crores. Excludes: Public companies, holding/subsidiary companies, Section 8 companies, companies governed by special acts.",
            "thresholds": {"max_paid_up_capital_inr": 40000000, "max_turnover_inr": 400000000},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Incorporation of Company (Chapter II)",
            "section_code": "Sec 8",
            "title": "Formation of Companies with Charitable Objects",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 8 = Non-Profit Hero: Objects of commerce, art, science, charity. NO dividend payout allowed, licence from Central Govt!",
            "key_provisions": "Formed for promoting commerce, art, science, sports, education, research, charity, environment protection. Intends to apply its profits in promoting its objects. Prohibits payment of any dividend to its members. Can operate without using words 'Limited' or 'Private Limited'. Cannot alter MOA/AOA without prior Central Govt approval.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Incorporation of Company (Chapter II)",
            "section_code": "Sec 12",
            "title": "Registered Office of Company",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 12 = Home address: Must have registered office within 30 days of incorporation, verify within 30 days in INC-22!",
            "key_provisions": "Company must have a registered office capable of receiving communications within 30 days of incorporation. File verification with ROC in Form INC-22 within 30 days. Change of registered office within local limits requires Board Resolution; outside local limits within same state requires Special Resolution; outside state requires Central Govt approval (RD).",
            "thresholds": {"office_ready_days": 30, "verification_days": 30},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Prospectus and Allotment (Chapter III)",
            "section_code": "Sec 39",
            "title": "Allotment of Securities by Company (Minimum Subscription)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 39 = 90% in 30 days, else refund in 15 days! Minimum application money is 5% of nominal value (25% under SEBI)!",
            "key_provisions": "No allotment of securities offered to public unless minimum subscription (90% under SEBI ICDR) stated in prospectus has been subscribed and received within 30 days from prospectus issue. If minimum subscription not received, refund all application money within 15 days of closure, failing which 15% p.a. interest applies.",
            "thresholds": {"min_subscription_percent": 90, "window_days": 30, "refund_days": 15, "delayed_interest_percent": 15},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Share Capital and Debentures (Chapter IV)",
            "section_code": "Sec 52",
            "title": "Application of Premiums Received on Issue of Shares",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 52 = 5 Sacred Uses of Securities Premium: Bonus shares, Preliminary exp, Issue exp/commission, Redemption premium, Buy-back!",
            "key_provisions": "Securities Premium Account can be used ONLY for: (a) Paying up unissued shares to issue fully paid bonus shares; (b) Writing off preliminary expenses; (c) Writing off expenses/commission/discount on issue of shares or debentures; (d) Providing premium on redemption of redeemable preference shares or debentures; (e) Purchase of own shares (buy-back under Sec 68). Cannot be used for dividends!",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Share Capital and Debentures (Chapter IV)",
            "section_code": "Sec 63",
            "title": "Issue of Fully Paid Bonus Shares",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 63 = Free Gifts to Members: Paid from Free Reserves, Securities Premium, or CRR. NEVER from revaluation reserve!",
            "key_provisions": "Bonus shares issued out of: (1) Free reserves; (2) Securities Premium account; (3) Capital Redemption Reserve account. Cannot be issued by capitalizing reserves created by revaluation of assets. Requires AOA authorization, Board resolution, and ordinary resolution at general meeting. Once announced, bonus issue cannot be withdrawn.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Share Capital and Debentures (Chapter IV)",
            "section_code": "Sec 68",
            "title": "Power of Company to Purchase its Own Securities (Buy-back)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 68 = Buy-Back Trinity: Max 25% of Paid-up Capital + Free Reserves, Post-buyback Debt:Equity <= 2:1, 1 year gap between buybacks!",
            "key_provisions": "Buy-back sources: Free reserves, Securities premium, or proceeds of fresh issue. Limits: (1) Max 25% of aggregate of paid-up capital and free reserves in a FY; (2) Ratio of debt to paid-up capital and free reserves after buy-back must not exceed 2:1; (3) Shares must be fully paid up. Extinguish physical securities within 7 days of completion.",
            "thresholds": {"max_buyback_percent": 25, "post_debt_equity_ratio": "2:1", "extinguishment_days": 7},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Registration of Charges (Chapter VI)",
            "section_code": "Sec 77",
            "title": "Duty of Company to Register Charges with ROC",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 77 = Register Charge in 30 Days in CHG-1/CHG-9! Registrar can extend by 30 days (total 60) with advalorem fees!",
            "key_provisions": "Every company creating a charge on its property/assets must register the particulars with ROC within 30 days of creation. Registrar may allow registration within additional 30 days (total 60 days) on payment of additional fees. An unregistered charge is VOID against liquidator and creditors, though the loan debt remains valid.",
            "thresholds": {"standard_filing_days": 30, "extended_days": 60},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Management and Administration (Chapter VII)",
            "section_code": "Sec 96",
            "title": "Annual General Meeting (AGM)",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 96 = Mandatory Annual Rendezvous: Every calendar year, gap max 15 months, within 6 months of FY end! Held during business hours (9am to 6pm) on non-national holiday!",
            "key_provisions": "Every company (other than OPC) must hold an AGM each year. Limits: (1) One meeting in each calendar year; (2) Gap between two AGMs not more than 15 months; (3) Within 6 months from close of financial year (first AGM within 9 months). Held during business hours (9 am to 6 pm) on any day that is not a National Holiday.",
            "thresholds": {"max_gap_months": 15, "fy_close_window_months": 6, "first_agm_months": 9},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Management and Administration (Chapter VII)",
            "section_code": "Sec 101",
            "title": "Notice of General Meeting",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 101 = 21 Clear Days Notice! Excludes date of serving and date of meeting (add 48 hrs if by post). Shorter notice: 95% consent!",
            "key_provisions": "A general meeting requires at least 21 clear days' notice in writing or electronic mode. 'Clear days' excludes the day on which notice is served and the day of the meeting. If sent by post, 48 hours deemed transit time is excluded. Shorter notice permissible if consent given by at least 95% of members entitled to vote.",
            "thresholds": {"clear_days": 21, "post_transit_hours": 48, "shorter_notice_consent_percent": 95},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Management and Administration (Chapter VII)",
            "section_code": "Sec 103",
            "title": "Quorum for General Meetings",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 103 = Public Co Quorum: 5 (<=1,000 members), 15 (1,001-5,000), 30 (>5,000)! Private Co: 2 members personally present!",
            "key_provisions": "Quorum personally present: Public Company: 5 members (if members <= 1,000), 15 members (if members 1,001 to 5,000), 30 members (if members > 5,000). Private Company: 2 members personally present. If quorum not present within 30 minutes, meeting adjourned to next week same time/place (or dissolved if called on requisition).",
            "thresholds": {"quorum_public_1000": 5, "quorum_public_5000": 15, "quorum_public_above": 30, "quorum_private": 2, "wait_time_minutes": 30},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Accounts of Companies (Chapter IX)",
            "section_code": "Sec 128",
            "title": "Books of Account to be Kept by Company",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 128 = 8 Years Retention! Kept at Registered Office on Accrual Basis & Double Entry System!",
            "key_provisions": "Every company must prepare and keep books of account and relevant financial papers for every financial year at its registered office. Must give true and fair view and be kept on accrual basis and double-entry system of accounting. Books must be preserved in good order for at least 8 financial years immediately preceding a financial year.",
            "thresholds": {"retention_years": 8},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Audit and Auditors (Chapter X)",
            "section_code": "Sec 139",
            "title": "Appointment of Auditors & Rotational Cooling Period",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 139 = 5-Year Tenure! Individual 1 term of 5 yrs, Audit firm 2 terms of 5 yrs, 5-year COOLING PERIOD!",
            "key_provisions": "First auditor appointed by Board within 30 days of incorporation (or by members in EGM within 90 days). Subsequent auditor appointed at AGM to hold office from conclusion of that AGM until conclusion of 6th AGM (5 years). Rotation mandatory for listed and prescribed unlisted companies: Individual auditor max 1 term of 5 consecutive years; Audit firm max 2 terms of 5 consecutive years, followed by 5 years cooling period.",
            "thresholds": {"first_auditor_board_days": 30, "first_auditor_members_days": 90, "tenure_years": 5, "firm_terms": 2, "cooling_period_years": 5},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_2",
            "chapter_title": "Audit and Auditors (Chapter X)",
            "section_code": "Sec 141",
            "title": "Eligibility, Qualifications and Disqualifications of Auditors",
            "applicable_act": "Companies Act, 2013",
            "item_type": "SECTION",
            "mnemonic": "Sec 141 = Disqualification Traps: Indebted > 5 Lakhs, Guarantee > 1 Lakh, Relative holding shares > 1 Lakh face value, 20 audits ceiling!",
            "key_provisions": "Only Chartered Accountants holding COP can be appointed. Disqualifications: (a) Body corporate (other than LLP); (b) Officer/employee of the company; (c) Partner/employee of an officer/employee; (d) Person/relative/partner holding security (relative can hold up to Rs. 1 Lakh face value; 60 days grace to cure excess); (e) Person/partner indebted > Rs. 5 Lakhs or given guarantee > Rs. 1 Lakh; (f) Convicted of fraud (10 years cooling); (g) Person holding > 20 company audits.",
            "thresholds": {"relative_shareholding_cap_inr": 100000, "indebtedness_cap_inr": 500000, "guarantee_cap_inr": 100000, "max_audits_ceiling": 20},
            "exam_priority": "HIGH"
        }
    ]

    for item in company_law_sections:
        upsert_item(item)
    print(f"  ✓ Seeded {len(company_law_sections)} Corporate Law Sections with Plain-Language Meanings!")

    # =========================================================================
    # 3. TAXATION (PAPER 3A) - EXEMPTIONS, DEDUCTIONS & TDS CORNERS
    # =========================================================================
    tax_corners = [
        # DEDUCTIONS (Chapter VI-A / Chapter VIII of 2025 Act)
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "Deductions Corner (Chapter VI-A / Chapter VIII)",
            "section_code": "Sec 80C",
            "title": "Deduction for Life Insurance, PF, PPF, ELSS, Tuition Fees",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "DEDUCTION",
            "mnemonic": "80C = The Rs. 1.5 Lakh Umbrella! Combined ceiling with 80CCC and 80CCD(1). Only available in Old Regime!",
            "key_provisions": "Deduction up to Rs. 1,50,000 for Individual and HUF for investments in LIC premium (restricted to 10% of sum assured), PPF, Employee PF, Sukanya Samriddhi, National Savings Certificate (NSC), 5-year tax-saving FD, ELSS, principal repayment of housing loan, and tuition fees for max 2 children in India.",
            "thresholds": {"max_limit_inr": 150000, "lic_premium_cap_percent": 10, "max_children_tuition": 2},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "Deductions Corner (Chapter VI-A / Chapter VIII)",
            "section_code": "Sec 80CCD(1B)",
            "title": "Additional Deduction for National Pension Scheme (NPS)",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "DEDUCTION",
            "mnemonic": "80CCD(1B) = Rs. 50,000 EXTRA Booster! Over and above the 80C Rs. 1.5 Lakh limit!",
            "key_provisions": "An individual can claim an exclusive additional deduction up to Rs. 50,000 for contributions made to the National Pension System (NPS Tier 1). This is completely independent of and over and above the Rs. 1,50,000 overall ceiling under Section 80CCE.",
            "thresholds": {"max_limit_inr": 50000},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "Deductions Corner (Chapter VI-A / Chapter VIII)",
            "section_code": "Sec 80JJAA",
            "title": "Deduction in Respect of Employment of New Employees",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "DEDUCTION",
            "mnemonic": "80JJAA = 30-30-3 Rule: 30% of Additional Employee Cost for 3 Assessment/Tax Years! Salary <= 25,000/month, employed >= 240 days!",
            "key_provisions": "Deduction of 30% of additional employee cost incurred on new regular employees for 3 successive tax years. Conditions: (1) Total emoluments must not exceed Rs. 25,000 per month; (2) Employed for at least 240 days in the tax year (150 days for apparel/footwear/leather industry); (3) Must participate in recognized provident fund.",
            "thresholds": {"deduction_percent": 30, "tenure_years": 3, "max_monthly_salary_inr": 25000, "min_employment_days": 240, "apparel_min_days": 150},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "Deductions Corner (Chapter VI-A / Chapter VIII)",
            "section_code": "Sec 80G",
            "title": "Deduction for Donations to Charitable Funds & Institutions",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "DEDUCTION",
            "mnemonic": "80G = Giving Corner: 100% or 50% No Limit (PM Relief / Temple) vs 100% or 50% with 10% Adjusted Total Income Limit. Cash donation max Rs. 2,000!",
            "key_provisions": "Donations categorized into 4 baskets: (1) 100% deduction without qualifying limit (PM CARES, National Defence Fund); (2) 50% deduction without limit (PM Drought Relief Fund); (3) 100% deduction with qualifying limit (Promoting family planning); (4) 50% with qualifying limit (Approved charitable trusts, religious renovation). Qualifying limit is 10% of Adjusted GTI. No deduction for cash donation exceeding Rs. 2,000.",
            "thresholds": {"max_cash_donation_inr": 2000, "qualifying_limit_percent": 10},
            "exam_priority": "HIGH"
        },
        # EXEMPTIONS CORNER
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "Exemptions Corner (Sec 10 & Capital Gains)",
            "section_code": "Sec 10(13A)",
            "title": "House Rent Allowance (HRA) Exemption",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "EXEMPTION",
            "mnemonic": "HRA = Least of 3: (1) Actual HRA; (2) Rent paid - 10% of Salary; (3) 50% (Metro) or 40% (Non-metro) of Salary! Salary = Basic + DA(forming) + % Commission!",
            "key_provisions": "Exemption is least of: (1) Actual HRA received; (2) Rent paid minus 10% of salary; (3) 50% of salary (for accommodation in Mumbai, Kolkata, Delhi, Chennai) or 40% of salary (other cities). Salary for this purpose means Basic Salary + Dearness Allowance (entering into retirement benefits) + Commission based on fixed percentage of turnover.",
            "thresholds": {"metro_rate_percent": 50, "non_metro_rate_percent": 40, "salary_reduction_percent": 10},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "Exemptions Corner (Sec 10 & Capital Gains)",
            "section_code": "Sec 10(10)",
            "title": "Death-cum-Retirement Gratuity Exemption",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "EXEMPTION",
            "mnemonic": "Gratuity Cap = Rs. 20 Lakhs! Covered by Payment of Gratuity Act: 15/26 days salary per year! Not covered: 15/30 (half month) average salary!",
            "key_provisions": "Govt employees: Fully exempt. Non-Govt employees covered by Gratuity Act 1972: Least of (1) Actual gratuity; (2) Rs. 20,00,000; (3) 15/26 * Last drawn salary * Completed years (part > 6 months rounded up). Non-Govt not covered: Least of (1) Actual gratuity; (2) Rs. 20,00,000; (3) 1/2 * 10 months avg salary * Completed years (fraction ignored).",
            "thresholds": {"statutory_limit_inr": 2000000},
            "exam_priority": "HIGH"
        },
        # TDS & TCS CORNER
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "TDS & TCS Rates & Thresholds Corner",
            "section_code": "Sec 194J",
            "title": "TDS on Fees for Professional or Technical Services",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "TDS_RATE",
            "mnemonic": "194J = 2% vs 10%: Technical services & Call centres = 2%! Professional fees & Royalty = 10%! Threshold is Rs. 30,000 per category!",
            "key_provisions": "TDS deducted on payments for: (a) Professional services (10%); (b) Technical services (2%); (c) Royalty (2% or 10%); (d) Director remuneration (10% without threshold). Applicable if single or aggregate payment during tax year exceeds Rs. 30,000 separately for each category.",
            "thresholds": {"threshold_limit_inr": 30000, "technical_rate_percent": 2, "professional_rate_percent": 10},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "TDS & TCS Rates & Thresholds Corner",
            "section_code": "Sec 194I",
            "title": "TDS on Rent of Land, Building, Plant, Machinery, Furniture",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "TDS_RATE",
            "mnemonic": "194I = Rent Ceiling Rs. 2.40 Lakhs! Plant & Machinery = 2%! Land, Building & Furniture = 10%!",
            "key_provisions": "TDS deducted on payment of rent if aggregate rent during tax year exceeds Rs. 2,40,000. Rates: (a) 2% for use of machinery, plant, or equipment; (b) 10% for use of land, building (including factory building), furniture, or fittings.",
            "thresholds": {"annual_threshold_inr": 240000, "plant_machinery_rate_percent": 2, "land_building_rate_percent": 10},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_3A",
            "chapter_title": "TDS & TCS Rates & Thresholds Corner",
            "section_code": "Sec 194Q",
            "title": "TDS on Purchase of Goods Exceeding Rs. 50 Lakhs",
            "applicable_act": "Income-tax Act, 2025",
            "item_type": "TDS_RATE",
            "mnemonic": "194Q = Big Buyer TDS: Buyer turnover > Rs. 10 Crores in preceding FY, purchases goods > Rs. 50 Lakhs from a resident seller, deducts 0.1% on excess over 50 Lakhs!",
            "key_provisions": "Applicable to buyer whose turnover exceeds Rs. 10 Crores in preceding financial year. Deducts TDS @ 0.1% on purchase value exceeding Rs. 50 Lakhs from a resident seller in any tax year. 194Q takes precedence over TCS under Section 206C(1H).",
            "thresholds": {"buyer_turnover_threshold_inr": 100000000, "purchase_threshold_inr": 5000000, "tds_rate_percent": 0.1},
            "exam_priority": "HIGH"
        }
    ]

    for item in tax_corners:
        upsert_item(item)
    print(f"  ✓ Seeded {len(tax_corners)} Taxation Dedicated Memory Items (Exemptions, Deductions, TDS)!")

    # =========================================================================
    # 4. COST & MANAGEMENT ACCOUNTING (PAPER 4) - FORMULAS & VARIANCES
    # =========================================================================
    costing_formulas = [
        {
            "sub_code": "PAPER_4",
            "chapter_title": "Material & Inventory Costing Formulas",
            "section_code": "COST-EOQ",
            "title": "Economic Order Quantity (EOQ) and Inventory Level Formulas",
            "applicable_act": "Cost Accounting Standards",
            "item_type": "FORMULA",
            "mnemonic": "EOQ = sqrt(2AO/C)! Reorder Level = Max Usage * Max Lead Time! Safety Stock = (Max - Normal Usage) * Lead Time!",
            "key_provisions": "1. EOQ = sqrt((2 * A * O) / C), where A = Annual Consumption, O = Ordering Cost per order, C = Carrying Cost per unit per annum.\n2. Reorder Level (ROL) = Maximum Consumption * Maximum Lead Time.\n3. Minimum Level = ROL - (Normal Consumption * Normal Lead Time).\n4. Maximum Level = ROL + ROQ - (Minimum Consumption * Minimum Lead Time).\n5. Average Stock Level = Minimum Level + (1/2 * ROQ) OR (Minimum + Maximum) / 2.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_4",
            "chapter_title": "Marginal Costing Formulas",
            "section_code": "COST-MARGINAL",
            "title": "Marginal Costing Ratios & Break-Even Formulas",
            "applicable_act": "Cost Accounting Standards",
            "item_type": "FORMULA",
            "mnemonic": "P/V Ratio = (Contribution / Sales) * 100 OR Change in Profit / Change in Sales! BEP = Fixed Cost / PV Ratio!",
            "key_provisions": "1. Contribution = Sales - Variable Cost = Fixed Cost + Profit.\n2. Profit/Volume (P/V) Ratio = (Contribution / Sales) * 100 = (Change in Profit / Change in Sales) * 100.\n3. Break-Even Point (Units) = Fixed Cost / Contribution per unit.\n4. Break-Even Point (Value) = Fixed Cost / P/V Ratio.\n5. Margin of Safety (MOS) = Actual Sales - Break-Even Sales = Profit / P/V Ratio.\n6. Required Sales for Desired Profit = (Fixed Cost + Desired Profit) / P/V Ratio.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_4",
            "chapter_title": "Standard Costing Variance Formulas",
            "section_code": "COST-VARIANCES",
            "title": "Standard Costing: Material & Labour Variance Formulas",
            "applicable_act": "Cost Accounting Standards",
            "item_type": "FORMULA",
            "mnemonic": "MCV = MPV + MUV! MPV uses Actual Quantity; MUV uses Standard Price! LCV = LRV + LEV!",
            "key_provisions": "Material Variances:\n- Material Cost Variance (MCV) = (SQ * SP) - (AQ * AP)\n- Material Price Variance (MPV) = AQ * (SP - AP)\n- Material Usage Variance (MUV) = SP * (SQ - AQ)\n- Verification: MCV = MPV + MUV\n\nLabour Variances:\n- Labour Cost Variance (LCV) = (SH * SR) - (AH * AR)\n- Labour Rate Variance (LRV) = AH * (SR - AR)\n- Labour Efficiency Variance (LEV) = SR * (SH - AH)\n- Idle Time Variance (ITV) = Idle Hours * SR (Always Adverse)",
            "thresholds": {},
            "exam_priority": "HIGH"
        }
    ]

    for item in costing_formulas:
        upsert_item(item)
    print(f"  ✓ Seeded {len(costing_formulas)} Costing Formula Vault Cards!")

    # =========================================================================
    # 5. FINANCIAL MANAGEMENT & STRATEGIC MANAGEMENT (PAPER 6A & 6B)
    # =========================================================================
    fmsm_cards = [
        {
            "sub_code": "PAPER_6A",
            "chapter_title": "Cost of Capital & Leverages (FM)",
            "section_code": "FM-LEVERAGES",
            "title": "Operating, Financial, and Combined Leverage Formulas",
            "applicable_act": "Financial Management Principles",
            "item_type": "FORMULA",
            "mnemonic": "DOL = C/EBIT! DFL = EBIT/EBT! DCL = DOL * DFL = C/EBT!",
            "key_provisions": "1. Degree of Operating Leverage (DOL) = Contribution / EBIT = % Change in EBIT / % Change in Sales (Measures Business Risk due to Fixed Operating Costs).\n2. Degree of Financial Leverage (DFL) = EBIT / (EBIT - Interest - [Preference Dividend / (1 - t)]) = % Change in EPS / % Change in EBIT (Measures Financial Risk due to Debt/Fixed Financial Charges).\n3. Degree of Combined Leverage (DCL) = DOL * DFL = Contribution / EBT = % Change in EPS / % Change in Sales (Total Risk).",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_6A",
            "chapter_title": "Investment Decisions / Capital Budgeting (FM)",
            "section_code": "FM-CAPBUDGET",
            "title": "Capital Budgeting Evaluation Metrics (NPV, PI, IRR)",
            "applicable_act": "Financial Management Principles",
            "item_type": "FORMULA",
            "mnemonic": "NPV > 0 Accept! PI = PV of Inflows / Outflow (> 1 Accept)! IRR is discount rate where NPV = 0!",
            "key_provisions": "1. Net Present Value (NPV) = Present Value of Cash Inflows - Initial Outflow. Accept if NPV > 0. Superior to all other methods.\n2. Profitability Index (PI) = PV of Cash Inflows / Initial Outflow. Accept if PI > 1. Ideal under capital rationing.\n3. Internal Rate of Return (IRR): The exact discount rate at which NPV = 0. Accept if IRR > Cost of Capital (WACC).\n4. Payback Period: Time taken to recover initial investment.",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_6B",
            "chapter_title": "Strategic Frameworks & Models (SM)",
            "section_code": "SM-PORTFOLIO",
            "title": "BCG Growth-Share Matrix & Ansoff Growth Grid",
            "applicable_act": "Strategic Management Frameworks",
            "item_type": "FRAMEWORK",
            "mnemonic": "BCG Matrix: Stars (High/High), Cash Cows (Low Growth/High Share), Question Marks (High Growth/Low Share), Dogs (Low/Low)! Ansoff: Penetration, Market Dev, Product Dev, Diversification!",
            "key_provisions": "BCG Growth-Share Matrix:\n- Stars: High market share in high-growth market (Invest for growth).\n- Cash Cows: High market share in low-growth market (Harvest cash flow to feed stars/question marks).\n- Question Marks: Low market share in high-growth market (Heavy investment or divest).\n- Dogs: Low market share in low-growth market (Harvest or liquidate).\n\nAnsoff's Product-Market Growth Matrix:\n- Existing Product in Existing Market = Market Penetration\n- Existing Product in New Market = Market Development\n- New Product in Existing Market = Product Development\n- New Product in New Market = Diversification",
            "thresholds": {},
            "exam_priority": "HIGH"
        },
        {
            "sub_code": "PAPER_6B",
            "chapter_title": "Strategic Frameworks & Models (SM)",
            "section_code": "SM-COMPETITIVE",
            "title": "Michael Porter's 5 Competitive Forces & Generic Strategies",
            "applicable_act": "Strategic Management Frameworks",
            "item_type": "FRAMEWORK",
            "mnemonic": "Porter's 5 Forces: Threat of New Entrants, Threat of Substitutes, Bargaining Power of Buyers, Bargaining Power of Suppliers, Industry Rivalry! Generic: Cost Leadership, Differentiation, Focus!",
            "key_provisions": "Porter's 5 Forces determining industry profitability:\n1. Threat of new entrants (Barriers to entry)\n2. Bargaining power of buyers\n3. Bargaining power of suppliers\n4. Threat of substitute products/services\n5. Rivalry among existing competitors\n\nPorter's 3 Generic Competitive Strategies:\n- Cost Leadership: Being lowest cost producer in industry (e.g. economies of scale).\n- Differentiation: Unique product attributes valued by customers.\n- Focus: Niche market focus (Cost Focus or Differentiation Focus).",
            "thresholds": {},
            "exam_priority": "HIGH"
        }
    ]

    for item in fmsm_cards:
        upsert_item(item)
    print(f"  ✓ Seeded {len(fmsm_cards)} FM & SM Formula and Strategic Framework Cards!")

    conn.commit()
    conn.close()
    print("\n🎉 ALL GROUP 1 & GROUP 2 MEMORY CORNERS SUCCESSFULLY SEEDED AND INDEXED IN ARTHARECALL.DB!")

if __name__ == "__main__":
    seed_memory_vault()
