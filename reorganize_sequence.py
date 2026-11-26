"""
reorganize_sequence.py
Restructures artharecall.db into a strict hierarchical sequence:
Subject -> Chapter (in official syllabus sequence) -> Section (in exact numerical sequence).
Adds sort_order column to sections and links each item cleanly.
"""

import sqlite3
import re

def get_db():
    conn = sqlite3.connect("artharecall.db")
    conn.row_factory = sqlite3.Row
    return conn

def reorganize():
    conn = get_db()
    c = conn.cursor()

    print("🔧 Adding sort_order to sections if not present...")
    cols = [col[1] for col in c.execute("PRAGMA table_info(sections)")]
    if "sort_order" not in cols:
        c.execute("ALTER TABLE sections ADD COLUMN sort_order INTEGER DEFAULT 0")
        conn.commit()

    print("📚 Creating Canonical Chapter Structure for all G1 & G2 Subjects...")

    # Canonical Chapters Definition: (paper_code, chapter_num, chapter_title)
    CANONICAL_CHAPTERS = [
        # Paper 1: Advanced Accounting
        ("PAPER_1", 1, "Framework for Preparation and Presentation of Financial Statements"),
        ("PAPER_1", 2, "Applicability of Accounting Standards (SMC vs Non-SMC)"),
        ("PAPER_1", 3, "Presentation and Disclosure Standards (AS 1, AS 3, AS 17, AS 18, AS 20, AS 24, AS 25)"),
        ("PAPER_1", 4, "Asset Based Standards (AS 2, AS 10, AS 13, AS 16, AS 19, AS 26, AS 28)"),
        ("PAPER_1", 5, "Liability and Revenue Standards (AS 7, AS 9, AS 15, AS 29)"),
        ("PAPER_1", 6, "Specialized Accounting Standards (AS 4, AS 5, AS 11, AS 12, AS 14, AS 22)"),
        ("PAPER_1", 7, "Consolidation Standards (AS 21, AS 23, AS 27)"),
        ("PAPER_1", 8, "Financial Statements of Companies (Schedule III Division I)"),
        ("PAPER_1", 9, "Buy Back of Securities & Differential Rights"),
        ("PAPER_1", 10, "Accounting for Internal Reconstruction"),
        ("PAPER_1", 11, "Branch Accounting"),

        # Paper 2: Corporate and Other Laws
        ("PAPER_2", 1, "Chapter I: Preliminary & Key Definitions (Sec 1 to 2)"),
        ("PAPER_2", 2, "Chapter II: Incorporation of Company and Matters Incidental (Sec 3 to 22)"),
        ("PAPER_2", 3, "Chapter III: Prospectus and Allotment of Securities (Sec 23 to 42)"),
        ("PAPER_2", 4, "Chapter IV: Share Capital and Debentures (Sec 43 to 72)"),
        ("PAPER_2", 5, "Chapter V: Acceptance of Deposits by Companies (Sec 73 to 76A)"),
        ("PAPER_2", 6, "Chapter VI: Registration of Charges (Sec 77 to 87)"),
        ("PAPER_2", 7, "Chapter VII: Management and Administration (Sec 88 to 122)"),
        ("PAPER_2", 8, "Chapter VIII: Declaration and Payment of Dividend (Sec 123 to 127)"),
        ("PAPER_2", 9, "Chapter IX: Accounts of Companies & CSR (Sec 128 to 138)"),
        ("PAPER_2", 10, "Chapter X: Audit and Auditors (Sec 139 to 148)"),
        ("PAPER_2", 11, "The General Clauses Act, 1897"),
        ("PAPER_2", 12, "Interpretation of Statutes"),
        ("PAPER_2", 13, "Foreign Exchange Management Act, 1999 (FEMA)"),

        # Paper 3A: Income-tax Law (Income-tax Act, 2025)
        ("PAPER_3A", 1, "Chapter 1: Basic Concepts & Tax Rates (New Default vs Concessional)"),
        ("PAPER_3A", 2, "Chapter 2: Residential Status and Scope of Total Income"),
        ("PAPER_3A", 3, "Chapter 3: Salaries (Computation & Exemptions Sec 10)"),
        ("PAPER_3A", 4, "Chapter 4: Income from House Property"),
        ("PAPER_3A", 5, "Chapter 5: Profits and Gains of Business or Profession (PGBP)"),
        ("PAPER_3A", 6, "Chapter 6: Capital Gains (2025 Act: Sec 67-91 / Legacy 54 Series)"),
        ("PAPER_3A", 7, "Chapter 7: Income from Other Sources"),
        ("PAPER_3A", 8, "Chapter 8: Clubbing of Income and Set-off / Carry Forward of Losses"),
        ("PAPER_3A", 9, "Chapter 9: Deductions from Gross Total Income (Chapter VI-A / VIII)"),
        ("PAPER_3A", 10, "Chapter 10: Advance Tax, TDS and TCS"),
        ("PAPER_3A", 11, "Chapter 11: Provisions for Return Filing and Self-Assessment"),

        # Paper 3B: Goods and Services Tax (CGST/IGST Act)
        ("PAPER_3B", 1, "Chapter 1: GST in India - An Introduction"),
        ("PAPER_3B", 2, "Chapter 2: Supply under GST (Sec 7 & 8, Schedule I, II, III)"),
        ("PAPER_3B", 3, "Chapter 3: Charge of GST and Composition Levy (Sec 9 & 10)"),
        ("PAPER_3B", 4, "Chapter 4: Place of Supply (IGST Act)"),
        ("PAPER_3B", 5, "Chapter 5: Exemptions from GST"),
        ("PAPER_3B", 6, "Chapter 6: Time and Value of Supply (Sec 12, 13, 15)"),
        ("PAPER_3B", 7, "Chapter 7: Input Tax Credit & Blocked Credit (Sec 16 & 17(5))"),
        ("PAPER_3B", 8, "Chapter 8: Registration under GST (Sec 22, 23, 24)"),
        ("PAPER_3B", 9, "Chapter 9: Tax Invoice, Credit & Debit Notes, E-Way Bill (Sec 31, Rule 138)"),
        ("PAPER_3B", 10, "Chapter 10: Accounts, Records, Payment of Tax and Returns"),

        # Paper 4: Cost and Management Accounting
        ("PAPER_4", 1, "Chapter 1: Introduction to Cost and Management Accounting"),
        ("PAPER_4", 2, "Chapter 2: Material Cost (EOQ, Levels, Inventory Control)"),
        ("PAPER_4", 3, "Chapter 3: Employee Cost and Direct Expenses (Halsey, Rowan)"),
        ("PAPER_4", 4, "Chapter 4: Overheads: Absorption Costing Method"),
        ("PAPER_4", 5, "Chapter 5: Activity Based Costing (ABC)"),
        ("PAPER_4", 6, "Chapter 6: Cost Sheet"),
        ("PAPER_4", 7, "Chapter 7: Cost Accounting Systems (Integrated & Non-Integrated)"),
        ("PAPER_4", 8, "Chapter 8: Unit & Batch Costing, Job Costing, Contract Costing"),
        ("PAPER_4", 9, "Chapter 9: Process Costing & Joint Products / By-Products"),
        ("PAPER_4", 10, "Chapter 10: Service / Operating Costing"),
        ("PAPER_4", 11, "Chapter 11: Standard Costing and Variance Analysis"),
        ("PAPER_4", 12, "Chapter 12: Marginal Costing and CVP Analysis"),
        ("PAPER_4", 13, "Chapter 13: Budget and Budgetary Control"),

        # Paper 5: Auditing and Ethics
        ("PAPER_5", 1, "Chapter 1: Nature, Objective and Scope of Audit (SQC 1, SA 200, SA 210, SA 220)"),
        ("PAPER_5", 2, "Chapter 2: Audit Strategy, Planning and Programme (SA 300)"),
        ("PAPER_5", 3, "Chapter 3: Risk Assessment and Internal Control (SA 315, SA 320, SA 330, SA 265)"),
        ("PAPER_5", 4, "Chapter 4: Audit Evidence & Sampling (SA 500, SA 501, SA 505, SA 510, SA 520, SA 530, SA 550)"),
        ("PAPER_5", 5, "Chapter 5: Audit Documentation (SA 230)"),
        ("PAPER_5", 6, "Chapter 6: Completion and Review (SA 450, SA 560, SA 570, SA 580, SA 260)"),
        ("PAPER_5", 7, "Chapter 7: Audit Report and Opinions (SA 700, SA 701, SA 705, SA 706, SA 710, SA 720)"),
        ("PAPER_5", 8, "Chapter 8: Special Audit & Joint Audit (SA 299, SA 610)"),
        ("PAPER_5", 9, "Chapter 9: Audit of Companies (Sec 139 to 148 of Companies Act, 2013)"),
        ("PAPER_5", 10, "Chapter 10: Audit of Banks"),
        ("PAPER_5", 11, "Chapter 11: Ethics and Terms of Audit Engagements"),

        # Paper 6A: Financial Management
        ("PAPER_6A", 1, "Chapter 1: Scope and Objectives of Financial Management"),
        ("PAPER_6A", 2, "Chapter 2: Types of Financing"),
        ("PAPER_6A", 3, "Chapter 3: Financial Analysis and Planning - Ratio Analysis"),
        ("PAPER_6A", 4, "Chapter 4: Cost of Capital (Ke, Kd, Kp, WACC)"),
        ("PAPER_6A", 5, "Chapter 5: Financing Decisions - Capital Structure"),
        ("PAPER_6A", 6, "Chapter 6: Financing Decisions - Leverages (DOL, DFL, DCL)"),
        ("PAPER_6A", 7, "Chapter 7: Investment Decisions - Capital Budgeting (NPV, PI, IRR)"),
        ("PAPER_6A", 8, "Chapter 8: Dividend Decisions"),
        ("PAPER_6A", 9, "Chapter 9: Management of Working Capital"),

        # Paper 6B: Strategic Management
        ("PAPER_6B", 1, "Chapter 1: Introduction to Strategic Management"),
        ("PAPER_6B", 2, "Chapter 2: Strategic Analysis: External Environment (Porter 5 Forces, PESTLE)"),
        ("PAPER_6B", 3, "Chapter 3: Strategic Analysis: Internal Environment (SWOT, TOWS, Value Chain)"),
        ("PAPER_6B", 4, "Chapter 4: Strategic Choices: Portfolio Analysis (BCG Matrix, Ansoff Grid)"),
        ("PAPER_6B", 5, "Chapter 5: Strategy Implementation and Control")
    ]

    # Map Subjects
    c.execute("SELECT id, paper_code FROM subjects")
    sub_map = {row['paper_code']: row['id'] for row in c.fetchall()}

    # Insert Canonical Chapters
    chap_cache = {}
    for p_code, ch_num, ch_title in CANONICAL_CHAPTERS:
        sub_id = sub_map[p_code]
        c.execute("SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = ?", (sub_id, ch_num))
        existing = c.fetchone()
        if existing:
            c.execute("UPDATE chapters SET title = ? WHERE id = ?", (ch_title, existing['id']))
            chap_cache[(p_code, ch_num)] = existing['id']
        else:
            c.execute("INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (sub_id, ch_num, ch_title))
            chap_cache[(p_code, ch_num)] = c.lastrowid
    conn.commit()
    print("  ✓ Canonical chapter hierarchy established.")

    # Numerical sorting helper for section code
    def extract_sort_order(sec_code):
        # Extract first integer found in code
        nums = re.findall(r'\d+', sec_code)
        if nums:
            return int(nums[0])
        if "SQC" in sec_code:
            return 1
        return 999

    # Re-link every section to the exact canonical chapter and assign sort_order
    c.execute("SELECT id, section_code, title, applicable_act, item_type, legacy_1961_ref FROM sections")
    all_sections = c.fetchall()

    relinked = 0
    for sec in all_sections:
        s_id = sec['id']
        code = sec['section_code']
        act = sec['applicable_act']
        itype = sec['item_type']
        sort_num = extract_sort_order(code)

        target_pcode = None
        target_chnum = 1

        # 1. Auditing SAs
        if act == "Standards on Auditing (SAs)":
            target_pcode = "PAPER_5"
            if "SQC" in code or code in ["SA 200", "SA 210", "SA 220"]:
                target_chnum = 1
            elif code == "SA 300":
                target_chnum = 2
            elif code in ["SA 315", "SA 320", "SA 330", "SA 265"]:
                target_chnum = 3
            elif code in ["SA 500", "SA 501", "SA 505", "SA 510", "SA 520", "SA 530", "SA 550"]:
                target_chnum = 4
            elif code == "SA 230":
                target_chnum = 5
            elif code in ["SA 450", "SA 560", "SA 570", "SA 580", "SA 260"]:
                target_chnum = 6
            elif code in ["SA 700", "SA 701", "SA 705", "SA 706", "SA 710", "SA 720"]:
                target_chnum = 7
            elif code in ["SA 299", "SA 610"]:
                target_chnum = 8

        # 2. Accounting Standards
        elif act == "Accounting Standards":
            target_pcode = "PAPER_1"
            if code in ["AS 1", "AS 3", "AS 17", "AS 18", "AS 20", "AS 24", "AS 25"]:
                target_chnum = 3
            elif code in ["AS 2", "AS 10", "AS 13", "AS 16", "AS 19", "AS 26", "AS 28"]:
                target_chnum = 4
            elif code in ["AS 7", "AS 9", "AS 15", "AS 29"]:
                target_chnum = 5
            elif code in ["AS 4", "AS 5", "AS 11", "AS 12", "AS 14", "AS 22"]:
                target_chnum = 6
            elif code in ["AS 21", "AS 23", "AS 27"]:
                target_chnum = 7

        # 3. Companies Act
        elif act == "Companies Act, 2013":
            target_pcode = "PAPER_2"
            if sort_num <= 2:
                target_chnum = 1
            elif sort_num <= 22:
                target_chnum = 2
            elif sort_num <= 42:
                target_chnum = 3
            elif sort_num <= 72:
                target_chnum = 4
            elif sort_num <= 76:
                target_chnum = 5
            elif sort_num <= 87:
                target_chnum = 6
            elif sort_num <= 122:
                target_chnum = 7
            elif sort_num <= 127:
                target_chnum = 8
            elif sort_num <= 138:
                target_chnum = 9
            elif sort_num <= 148:
                target_chnum = 10

        # 4. Income-tax Act, 2025
        elif act == "Income-tax Act, 2025":
            target_pcode = "PAPER_3A"
            if "80" in code or itype == "DEDUCTION":
                target_chnum = 9
            elif "194" in code or "192" in code or itype == "TDS_RATE":
                target_chnum = 10
            elif "10(" in code or "76" in code or "78" in code or "54" in str(sec['legacy_1961_ref']):
                target_chnum = 6
            elif "51" in code or "49" in code or "50" in code or "44" in str(sec['legacy_1961_ref']):
                target_chnum = 5
            elif "125" in code:
                target_chnum = 9

        # 5. CGST Act
        elif act == "CGST Act, 2017":
            target_pcode = "PAPER_3B"
            if "10" in code:
                target_chnum = 3
            elif "16" in code or "17" in code:
                target_chnum = 7
            elif "22" in code or "24" in code:
                target_chnum = 8

        # 6. Costing Formulas
        elif act == "Cost Accounting Standards":
            target_pcode = "PAPER_4"
            if "EOQ" in code:
                target_chnum = 2
            elif "MARGINAL" in code:
                target_chnum = 12
            elif "VARIANCE" in code:
                target_chnum = 11

        # 7. FM Principles
        elif act == "Financial Management Principles":
            target_pcode = "PAPER_6A"
            if "LEVERAGE" in code:
                target_chnum = 6
            elif "CAPBUDGET" in code:
                target_chnum = 7

        # 8. SM Frameworks
        elif act == "Strategic Management Frameworks":
            target_pcode = "PAPER_6B"
            if "PORTFOLIO" in code:
                target_chnum = 4
            elif "COMPETITIVE" in code:
                target_chnum = 2

        if target_pcode and (target_pcode, target_chnum) in chap_cache:
            real_chap_id = chap_cache[(target_pcode, target_chnum)]
            c.execute("UPDATE sections SET chapter_id = ?, sort_order = ? WHERE id = ?", (real_chap_id, sort_num, s_id))
            relinked += 1

    conn.commit()
    conn.close()
    print(f"🎉 Re-linked {relinked} sections to official canonical chapters with strict numerical sort_order!")

if __name__ == "__main__":
    reorganize()
