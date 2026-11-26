"""
Seed Paper 5: Auditing and Ethics (Comprehensive Syllabus Expansion)
Populates:
- Chapter 8: SA 610 (Using the Work of Internal Auditors)
- Chapter 10: Audit of Banks (NPA Prudential Classification, Provisioning Norms & Drawing Power Computation)
- Chapter 11: Professional Ethics & Threats to Independence (Fundamental Principles, 5 Threats & Safeguards)
"""

import sqlite3
import json

def get_db():
    conn = sqlite3.connect('artharecall.db')
    conn.row_factory = sqlite3.Row
    return conn

AUDIT_SECTIONS = [
    # Chapter 8: Special Audit (ID 71)
    {
        "chapter_id": 71,
        "section_code": "SA 610",
        "title": "Using the Work of Internal Auditors & Prohibition on Direct Assistance",
        "applicable_act": "Standards on Auditing (SAs)",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "SA 610 (Revised)",
        "key_provisions": (
            "1. Two Ways of Using Internal Audit:\n"
            "   (a) Using the work of internal audit function;\n"
            "   (b) Using internal auditors to provide direct assistance (under external auditor's direction, supervision, and review).\n"
            "2. Evaluating Internal Audit Function: External auditor must evaluate: (i) Objectivity of internal auditors (organizational status, reporting to TCWG); (ii) Level of competence; (iii) Systematic and disciplined approach (quality control).\n"
            "3. Matters where Direct Assistance CANNOT be Used: In areas involving: (a) Significant judgments; (b) Higher assessed risk of material misstatement; (c) Areas where internal auditors were involved in internal control design or implementation; (d) Decisions regarding external auditor's own reporting.\n"
            "4. Sole Responsibility: The external auditor has sole responsibility for the audit opinion expressed, which is NOT reduced by using the internal audit function or direct assistance."
        ),
        "thresholds_json": json.dumps({
            "Sole Responsibility": "External Auditor alone (never shared with internal auditor)",
            "Direct Assistance Restrictions": "Prohibited in significant judgment and high-risk areas",
            "Core Evaluation Criteria": "Objectivity, Competence, Systematic & Disciplined Approach"
        }),
        "common_mistakes": "Referring to the internal auditor's work or direct assistance in an unmodified audit report. SA 610 prohibits referencing internal audit in unmodified reports as it would imply shared responsibility.",
        "exam_priority": "HIGH",
        "mnemonic": "O-C-S: Objectivity, Competence, Systematic Approach. External auditor bears 100% sole responsibility.",
        "bare_act_text": "The external auditor has sole responsibility for the audit opinion expressed, and that responsibility is not reduced by the external auditor's use of the work of the internal audit function or internal auditors to provide direct assistance on the engagement. The external auditor shall not use internal auditors to provide direct assistance to perform procedures that involve making significant judgments in the audit.",
        "is_amended": 0,
        "amendment_note": "Rigorous standard defining boundaries between statutory assurance and internal audit reliance.",
        "sort_order": 2,
        "card": {
            "scenario_question": "During the statutory audit of Apex Ltd., the audit partner assigned the internal audit staff to evaluate the reasonableness of the accounting estimates for complex warranty provisions and goodwill impairment under direct assistance. Does this comply with SA 610?",
            "model_answer": "No. Under SA 610 (Revised), an external auditor is expressly prohibited from using internal auditors to provide direct assistance in performing procedures that involve making significant judgments (such as evaluating accounting estimates, goodwill impairment, or going concern assessments) or areas with higher assessed risks of material misstatement. Significant judgments must be performed directly by the external audit team.",
            "required_keywords": "SA 610 (Revised), direct assistance prohibited, significant judgments, accounting estimates, sole responsibility of external auditor"
        }
    },

    # Chapter 10: Audit of Banks (ID 73)
    {
        "chapter_id": 73,
        "section_code": "Bank Audit & NPAs",
        "title": "Audit of Banks — NPA Classification, RBI Provisioning Norms & Drawing Power Computation",
        "applicable_act": "Standards on Auditing (SAs)",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "RBI Prudential Norms",
        "key_provisions": (
            "1. NPA Criteria: An asset becomes non-performing when it ceases to generate income. Term Loan: Interest/installment overdue > 90 days. CC/OD: Out of order > 90 days (balance > limit or insufficient credits). Agricultural Loan: Overdue for 2 crop seasons (short duration) or 1 crop season (long duration).\n"
            "2. Asset Classification Categories:\n"
            "   (a) Standard Asset: Not an NPA, normal servicing.\n"
            "   (b) Sub-standard Asset: Remained NPA for <= 12 months.\n"
            "   (c) Doubtful Asset: Remained in sub-standard category for > 12 months. Subdivided into: D1 (up to 1 yr doubtful), D2 (1-3 yrs doubtful), D3 (> 3 yrs doubtful).\n"
            "   (d) Loss Asset: Uncollectible or identified as loss by bank/auditor/RBI, not written off.\n"
            "3. RBI Provisioning Percentages:\n"
            "   - Standard Assets: Agriculture/SME (0.25%), Commercial Real Estate - Residential (0.75%), Other CRE (1.00%), Other general loans (0.40%).\n"
            "   - Sub-standard: 15% (Secured) / 25% (Unsecured; 20% for infrastructure).\n"
            "   - Doubtful (Secured Portion): D1 = 25%, D2 = 40%, D3 = 100%.\n"
            "   - Doubtful (Unsecured Portion): 100% for all D1, D2, D3.\n"
            "   - Loss Asset: 100% provision.\n"
            "4. Drawing Power (DP) Calculation:\n"
            "   - DP = [Eligible Paid Stock (Stock - Unpaid Stock/Creditors) x (1 - Margin)] + [Eligible Book Debts (< 90 days or sanctioned tenor) x (1 - Margin)].\n"
            "   - A borrower can draw funds up to the LOWER of Sanctioned Limit and Drawing Power."
        ),
        "thresholds_json": json.dumps({
            "NPA Overdue Threshold": "90 Days",
            "Sub-standard Duration": "Up to 12 Months as NPA",
            "Sub-standard Provision": "15% (Secured) / 25% (Unsecured)",
            "Doubtful Secured Provision": "D1 (25%), D2 (40%), D3 (100%)",
            "Doubtful Unsecured Provision": "100%",
            "Loss Asset Provision": "100%",
            "General Standard Loan Provision": "0.40%"
        }),
        "common_mistakes": "Applying doubtful secured provision rates to the unsecured portion. In Doubtful assets, the unsecured portion ALWAYS attracts 100% provision, regardless of whether it is D1, D2, or D3.",
        "exam_priority": "HIGH",
        "mnemonic": "90-DAY-PROV: 90 days = NPA. Sub 15%, D1 25%, D2 40%, D3 100%, Loss 100%. Unsecured in Doubtful is always 100%.",
        "bare_act_text": "An asset, including a lease asset, becomes non-performing when it ceases to generate income for the bank. Banks should classify their advances into four broad categories, viz., Standard Assets, Sub-standard Assets, Doubtful Assets and Loss Assets. Banks are required to make provisions against each category in accordance with the prudential norms specified by the Reserve Bank of India.",
        "is_amended": 0,
        "amendment_note": "Governs statutory prudential reporting and provisioning verification in bank branch audits.",
        "sort_order": 1,
        "card": {
            "scenario_question": "A bank advance has an outstanding balance of Rs. 100 Lakhs and has remained doubtful for 2 years (D2 category). The value of tangible security held is Rs. 60 Lakhs. Calculate the total provision required to be created as per RBI Prudential Norms.",
            "model_answer": "1. Classification: The advance is in Doubtful Category 2 (D2). 2. Split between Secured and Unsecured: (a) Secured portion = Value of security = Rs. 60 Lakhs; (b) Unsecured portion = Total balance - Security = 100L - 60L = Rs. 40 Lakhs. 3. Provision on Secured Portion for D2: 40% of Rs. 60 Lakhs = Rs. 24 Lakhs. 4. Provision on Unsecured Portion: 100% of Rs. 40 Lakhs = Rs. 40 Lakhs. 5. Total Provision Required = Rs. 24 Lakhs + Rs. 40 Lakhs = Rs. 64 Lakhs.",
            "required_keywords": "Doubtful Category 2 (D2), secured portion Rs. 60 Lakhs @ 40%, unsecured portion Rs. 40 Lakhs @ 100%, total provision Rs. 64 Lakhs"
        }
    },

    # Chapter 11: Ethics (ID 74)
    {
        "chapter_id": 74,
        "section_code": "Ethics & Independence",
        "title": "Code of Ethics — Fundamental Principles, Threats to Independence & Safeguards",
        "applicable_act": "Standards on Auditing (SAs)",
        "tax_year": "CA Inter New Scheme",
        "legacy_1961_ref": "ICAI Code of Ethics 2020",
        "key_provisions": (
            "1. Five Fundamental Principles of Professional Ethics:\n"
            "   (a) Integrity: Straightforward, honest, and fair in all professional relationships.\n"
            "   (b) Objectivity: Not to compromise professional judgment because of bias, conflict of interest, or undue influence.\n"
            "   (c) Professional Competence and Due Care: Maintain professional knowledge and skill at required level, act diligently.\n"
            "   (d) Confidentiality: Respect confidentiality of acquired information; no disclosure without specific authority unless legal duty.\n"
            "   (e) Professional Behaviour: Comply with relevant laws and avoid any conduct that discredits the profession.\n"
            "2. Five Threats to Independence:\n"
            "   (a) Self-Interest Threat: Financial interest in client (holding shares, undue fee dependence, contingent fees).\n"
            "   (b) Self-Review Threat: Evaluating the results of a previous judgment made or other service performed by the auditor (auditing books prepared by own firm).\n"
            "   (c) Advocacy Threat: Promoting client's position to point of compromising objectivity (representing client in litigation/share underwriting).\n"
            "   (d) Familiarity Threat: Sympathetic or close relationship due to long association (family member in key role at client, long tenure of partner).\n"
            "   (e) Intimidation Threat: Deterred from acting objectively by threats, actual or perceived (threat of replacement, litigation pressure)."
        ),
        "thresholds_json": json.dumps({
            "Core Principles": "Integrity, Objectivity, Competence, Confidentiality, Professional Behaviour",
            "Threat Categories": "Self-Interest, Self-Review, Advocacy, Familiarity, Intimidation",
            "Mandatory Safeguard": "Reduce threats to an acceptably low level or decline/withdraw"
        }),
        "common_mistakes": "Classifying an audit firm representing a client as an expert witness in court as a familiarity threat. It is strictly an ADVOCACY threat because the auditor is promoting the client's position.",
        "exam_priority": "HIGH",
        "mnemonic": "I-O-C-C-P (Principles) & S-S-A-F-I (Threats: Self-interest, Self-review, Advocacy, Familiarity, Intimidation).",
        "bare_act_text": "A professional accountant shall comply with each of the fundamental principles: Integrity, Objectivity, Professional Competence and Due Care, Confidentiality, and Professional Behaviour. A professional accountant shall identify threats to compliance with the fundamental principles, evaluate them, and address them by eliminating the threats or applying safeguards to reduce them to an acceptably low level.",
        "is_amended": 0,
        "amendment_note": "ICAI Code of Ethics framework aligned with IESBA International Code.",
        "sort_order": 1,
        "card": {
            "scenario_question": "CA Suresh was appointed statutory auditor of Speed Motors Ltd. Suresh's real brother is the Chief Financial Officer (CFO) of Speed Motors Ltd., and Suresh's firm also receives 65% of its total gross revenue from this single client. Identify the threats to independence and the required action under the ICAI Code of Ethics.",
            "model_answer": "1. Identified Threats: (a) Familiarity Threat: Suresh's brother is the CFO (a person with significant accounting influence), creating a close personal relationship where the auditor may be too sympathetic to client interests. (b) Self-Interest Threat: 65% of the audit firm's total revenue comes from this single client, creating undue financial dependence on client retention. 2. Required Action: These threats are so significant that no safeguards can reduce them to an acceptably low level. CA Suresh must decline or withdraw from the statutory audit engagement.",
            "required_keywords": "ICAI Code of Ethics, Familiarity threat, CFO brother, Self-interest threat, undue fee dependence 65%, decline or withdraw from engagement"
        }
    }
]

def seed_paper5():
    conn = get_db()
    c = conn.cursor()
    print("Seeding Paper 5 Auditing expansions...")
    inserted = 0
    for s in AUDIT_SECTIONS:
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
        print(f"  + Added Auditing: {s['section_code']} - {s['title']}")

    conn.commit()
    conn.close()
    print(f"Successfully seeded {inserted} Paper 5 sections and active recall cards.")

if __name__ == '__main__':
    seed_paper5()
