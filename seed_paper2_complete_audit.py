"""
seed_paper2_complete_audit.py
Comprehensive ICAI May 2027 / Jan 2027 audit, amendment sync, and full statutory
expansion strictly for CA Intermediate Paper 2: Corporate and Other Laws.

Idempotent: safe to re-run without duplicating sections or active_recall_cards.
"""
import json
import os
import re
import sqlite3
import pymupdf
from init_db import get_db

EXTRACTED_JSON = r"C:\Users\shiva\.gemini\antigravity\brain\68db8cd0-69a7-410b-8a8b-a4fe30557360\scratch\ca_extracted.json"


def clean_pdf_bare_act(txt: str) -> str:
    """Normalize PDF-extracted Companies Act 2013 bare text for clean display & TTS."""
    if not txt:
        return ""
    txt = txt.replace("\u2014", "—").replace("\u2013", "-").replace("\u2018", "'").replace("\u2019", "'")
    txt = txt.replace("\u201c", '"').replace("\u201d", '"').replace("\u201f", '"')
    txt = re.sub(r"(\w)-\s*\n\s*(\w)", r"\1\2", txt)
    lines = [ln.strip() for ln in txt.splitlines()]
    cleaned = []
    for ln in lines:
        if not ln:
            continue
        if re.fullmatch(r"\d{1,3}", ln):
            continue
        if ln.upper() in ("THE COMPANIES ACT, 2013", "ARRANGEMENT OF SECTIONS", "SECTIONS"):
            continue
        cleaned.append(ln)
    out = "\n".join(cleaned)
    out = re.sub(r"\n{3,}", "\n\n", out)
    # Remove bracketed footnote digits like 1[ or 2* before words while keeping [Substituted...]
    out = re.sub(r"(?<!\w)\d+\[", "[", out)
    return out.strip()


def load_pdf_extracts() -> dict:
    data = {"sec2": {}, "ops": {}}
    if os.path.exists(EXTRACTED_JSON):
        with open(EXTRACTED_JSON, "r", encoding="utf-8") as f:
            data = json.load(f)
    # Also extract any missing Ch XXII (385, 388, 389, 390) directly from companiesact2013.pdf body
    if os.path.exists("companiesact2013.pdf"):
        doc = pymupdf.open("companiesact2013.pdf")
        # Body text starts well past TOC (page 25+)
        body_text = "\n".join(doc[p].get_text() for p in range(25, len(doc)))
        doc.close()
        for sec, nxt in [("385", "386"), ("388", "389"), ("389", "390"), ("390", "391")]:
            if sec not in data["ops"] or len(data["ops"].get(sec, "")) < 60:
                m = re.search(rf"(?:^|\n)\s*{sec}\.\s+.*?(?=\n\s*{nxt}\.)", body_text, re.S)
                if m:
                    data["ops"][sec] = m.group(0).strip()
    return data


def upsert_section(
    c: sqlite3.Cursor,
    chapter_id: int,
    section_code: str,
    title: str,
    applicable_act: str,
    key_provisions: str,
    thresholds_json: str,
    common_mistakes: str,
    mnemonic: str,
    bare_act_text: str,
    exam_priority: str = "MEDIUM",
    is_amended: int = 0,
    amendment_note: str | None = None,
    scenario_question: str | None = None,
    model_answer: str | None = None,
    required_keywords: str | None = None,
) -> int:
    c.execute(
        "SELECT id FROM sections WHERE chapter_id = ? AND section_code = ?",
        (chapter_id, section_code),
    )
    row = c.fetchone()
    if row:
        sec_id = row[0]
        c.execute(
            """
            UPDATE sections
            SET title=?, applicable_act=?, key_provisions=?, thresholds_json=?,
                common_mistakes=?, mnemonic=?, bare_act_text=?, exam_priority=?,
                is_amended=?, amendment_note=?, source_verified='ICAI_MODULE_VERIFIED',
                updated_at=CURRENT_TIMESTAMP
            WHERE id=?
            """,
            (
                title,
                applicable_act,
                key_provisions,
                thresholds_json,
                common_mistakes,
                mnemonic,
                bare_act_text,
                exam_priority,
                is_amended,
                amendment_note,
                sec_id,
            ),
        )
    else:
        c.execute(
            """
            INSERT INTO sections (
                chapter_id, section_code, title, applicable_act, tax_year,
                key_provisions, thresholds_json, common_mistakes, exam_priority,
                source_verified, item_type, mnemonic, sort_order,
                bare_act_text, is_amended, amendment_note
            )
            VALUES (?, ?, ?, ?, '2026-27', ?, ?, ?, ?, 'ICAI_MODULE_VERIFIED', 'SECTION', ?, 999, ?, ?, ?)
            """,
            (
                chapter_id,
                section_code,
                title,
                applicable_act,
                key_provisions,
                thresholds_json,
                common_mistakes,
                exam_priority,
                mnemonic,
                bare_act_text,
                is_amended,
                amendment_note,
            ),
        )
        sec_id = c.lastrowid

    c.execute("SELECT id FROM active_recall_cards WHERE section_id = ?", (sec_id,))
    card = c.fetchone()
    q_prompt = scenario_question or f"State the statutory provisions, conditions, timelines, and ICAI exam traps under {section_code} ({title})."
    ans = model_answer or f"{key_provisions}\n\nICAI Exam Trap: {common_mistakes}\nMemory Hook: {mnemonic}"
    kw = required_keywords or f"{section_code}, {title}"
    if not card:
        c.execute(
            """
            INSERT INTO active_recall_cards (
                section_id, scenario_question, model_answer, required_keywords,
                current_bucket, next_review_date, last_score, total_reviews
            )
            VALUES (?, ?, ?, ?, 1, date('now'), 0, 0)
            """,
            (sec_id, q_prompt, ans, kw),
        )
    return sec_id


def apply_all_paper2_updates():
    extracts = load_pdf_extracts()
    sec2_map = extracts.get("sec2", {})
    ops_map = extracts.get("ops", {})

    conn = get_db()
    c = conn.cursor()

    # 0. Ensure Chapter 15 (Foreign Companies Sec 379-393A) exists under PAPER_2 (subject_id=2)
    c.execute("SELECT id FROM subjects WHERE paper_code = 'PAPER_2'")
    p2_sub_id = c.fetchone()[0]
    c.execute(
        "SELECT id FROM chapters WHERE subject_id = ? AND chapter_number = 15",
        (p2_sub_id,),
    )
    ch15_row = c.fetchone()
    if ch15_row:
        ch15_id = ch15_row[0]
    else:
        c.execute(
            "INSERT INTO chapters (subject_id, chapter_number, title) VALUES (?, 15, ?)",
            (p2_sub_id, "Chapter XXII: Companies Incorporated Outside India (Sec 379 to 393A)"),
        )
        ch15_id = c.lastrowid

    # Map chapter_number -> chapter_id for PAPER_2
    ch_ids = {}
    for r in c.execute("SELECT id, chapter_number FROM chapters WHERE subject_id = ?", (p2_sub_id,)):
        ch_ids[r[1]] = r[0]

    # -----------------------------------------------------------------
    # 1. CRITICAL STATUTORY AMENDMENTS & FIXES (ICAI Jan / May 2027)
    # -----------------------------------------------------------------
    # 1A. Sec 2(85) Small Company (G.S.R 880(E) dated 01-12-2025 -> Rs. 10 Cr / Rs. 100 Cr)
    upsert_section(
        c,
        chapter_id=ch_ids[1],
        section_code="Sec 2(85)",
        title="Definition and Criteria of Small Company [AMENDED: 10 Cr / 100 Cr]",
        applicable_act="Companies Act, 2013",
        bare_act_text=(
            "Section 2(85) of the Companies Act, 2013 read with Rule 2(1)(t) of the Companies (Specification of definition details) Amendment Rules, 2025:\n\n"
            "'small company' means a company, other than a public company,—\n"
            "(i) paid-up share capital of which does not exceed fifty lakh rupees or such higher amount as may be prescribed which shall not be more than ten crore rupees; and\n"
            "(ii) turnover of which as per profit and loss account for the immediately preceding financial year does not exceed two crore rupees or such higher amount as may be prescribed which shall not be more than one hundred crore rupees:\n\n"
            "Provided that nothing in this clause shall apply to—\n"
            "(A) a holding company or a subsidiary company;\n"
            "(B) a company registered under section 8; or\n"
            "(C) a company or body corporate governed by any special Act.\n\n"
            "AMENDED RULE 2(1)(t) (Notification G.S.R 880(E) dated 1st December, 2025):\n"
            "Paid-up share capital and turnover of a small company shall not exceed rupees ten crores (Rs. 10 Crore) and rupees one hundred crores (Rs. 100 Crore) respectively."
        ),
        key_provisions=(
            "A Small Company means a company OTHER than a public company fulfilling BOTH cumulative conditions (AND):\n"
            "1. Paid-up Share Capital: Does NOT exceed ₹10 Crore (amended upwards from ₹4 Crore vide Notification G.S.R 880(E) dated 01-12-2025).\n"
            "2. Turnover (immediately preceding FY as per P&L Account): Does NOT exceed ₹100 Crore (amended upwards from ₹40 Crore vide G.S.R 880(E)).\n\n"
            "Absolute Statutory Exclusions (NEVER a Small Company even if capital <= ₹10 Cr and turnover <= ₹100 Cr):\n"
            "- Public Company;\n"
            "- Holding company or a Subsidiary company;\n"
            "- Section 8 Non-Profit Company;\n"
            "- Company or body corporate governed by any Special Act."
        ),
        thresholds_json=json.dumps({
            "Paid-up Share Capital Limit (Amended G.S.R 880(E))": "Does not exceed INR 10 Crore",
            "Turnover Limit (Amended G.S.R 880(E))": "Does not exceed INR 100 Crore",
            "Excluded Entities": "Public Co, Holding, Subsidiary, Sec 8, Special Act Co"
        }),
        common_mistakes=(
            "ICAI Exam Trap: (1) Writing old ₹4 Crore / ₹40 Crore limits instead of the amended ₹10 Crore / ₹100 Crore limits notified via G.S.R 880(E) dated 01-12-2025! "
            "(2) Treating a Private Company that is a subsidiary or holding company as a small company — Clause (A) proviso strictly bars BOTH holding and subsidiary companies even if small."
        ),
        mnemonic="10-100 RULE (G.S.R 880(E)): Max ₹10 Cr Paid-up Capital AND Max ₹100 Cr Turnover! Excludes P-H-S-8-S (Public, Holding, Subsidiary, Sec 8, Special Act).",
        exam_priority="HIGH",
        is_amended=1,
        amendment_note="G.S.R 880(E) dated 01-12-2025 substituted Rule 2(1)(t): Paid-up capital raised from Rs. 4 Cr to Rs. 10 Cr and Turnover from Rs. 40 Cr to Rs. 100 Cr.",
    )
    # Also fix the existing stale active recall card on Sec 2(85)
    c.execute(
        """
        UPDATE active_recall_cards
        SET scenario_question = ?, model_answer = ?, required_keywords = ?
        WHERE section_id = (
            SELECT s.id FROM sections s WHERE s.chapter_id = ? AND s.section_code = 'Sec 2(85)'
        )
        """,
        (
            "ABC Private Limited has a paid-up share capital of ₹8.50 Crores and turnover of ₹85 Crores as per the last P&L account. XYZ Limited (a public company) holds 51% equity in ABC Private Limited. Directors contend ABC Private Limited qualifies as a Small Company under the amended G.S.R 880(E) limits. Examine.",
            "1. Statutory Definition [Section 2(85) read with Rule 2(1)(t) as amended by G.S.R 880(E) dated 01-12-2025]: A small company is a company, other than a public company, having paid-up capital not exceeding ₹10 Crore AND turnover not exceeding ₹100 Crore.\n"
            "2. Proviso Exclusion & Deemed Public Company [Section 2(71)]: Even though ABC Pvt Ltd meets the amended ₹10 Cr / ₹100 Cr thresholds, Section 2(85) Proviso explicitly excludes a holding company or a subsidiary company. Moreover, being a subsidiary of XYZ Limited (public company), ABC Pvt Ltd is deemed a public company under Section 2(71).\n"
            "3. Conclusion: Contention of directors is invalid; ABC Private Limited cannot be a Small Company.",
            "Small company, Section 2(85), G.S.R 880(E), 10 Crore, 100 Crore, Holding, Subsidiary, Section 2(71)",
            ch_ids[1],
        ),
    )

    # 1B. Fix mislabeled Sec 2(10) -> Board of Directors, AND add Sec 2(19) -> CFO
    sec2_10_bare = clean_pdf_bare_act(sec2_map.get("10", "")) or (
        "Clause (10) of Section 2 of the Companies Act, 2013:\n"
        '"Board of Directors" or "Board", in relation to a company, means the collective body of the directors of the company.'
    )
    c.execute(
        """
        UPDATE sections
        SET title=?, key_provisions=?, thresholds_json=?, common_mistakes=?, mnemonic=?,
            bare_act_text=?, exam_priority='MEDIUM', source_verified='ICAI_MODULE_VERIFIED',
            updated_at=CURRENT_TIMESTAMP
        WHERE id=266 AND section_code='Sec 2(10)'
        """,
        (
            'Definition of "Board of Directors" or "Board"',
            "1. Meaning [Sec 2(10)]: 'Board of Directors' or 'Board' means the COLLECTIVE BODY of the directors of the company.\n"
            "2. Legal Significance: Individual directors cannot bind the company unless delegated authority by a valid Board Resolution or Articles. Statutory powers under Sec 179 belong to the Board acting collectively at duly convened Board Meetings (or via circular resolution u/s 175 where permitted).",
            json.dumps({
                "Nature": "Collective Body of Directors",
                "Minimum Directors": "Public: 3 | Private: 2 | OPC: 1",
                "Key Allied Sections": "Sec 149 (Constitution) & Sec 179 (Powers)"
            }),
            "ICAI Trap: Confusing Sec 2(10) (Board of Directors = collective body) with a single Managing Director or Chief Financial Officer (CFO is Sec 2(19)). A single director has NO inherent authority to act for the Board unless specifically authorized.",
            "SEC 2(10) = 10 Directors Sitting Together as a COLLECTIVE BODY = Board!",
            sec2_10_bare,
        ),
    )
    c.execute(
        """
        UPDATE active_recall_cards
        SET scenario_question=?, model_answer=?, required_keywords=?
        WHERE section_id=266
        """,
        (
            'Define "Board of Directors" or "Board" under Section 2(10) of the Companies Act, 2013 and explain whether an individual director can exercise Board powers unilaterally.',
            'Under Section 2(10), "Board of Directors" or "Board" means the collective body of the directors of the company. Because authority vests in the collective body, an individual director cannot exercise Board powers unilaterally unless empowered by a Board Resolution, general meeting authorization, or the Articles of Association.',
            "Section 2(10), Board of Directors, collective body, directors",
        ),
    )

    upsert_section(
        c,
        chapter_id=ch_ids[1],
        section_code="Sec 2(19)",
        title="Definition of Chief Financial Officer (CFO)",
        applicable_act="Companies Act, 2013",
        bare_act_text=(
            "Clause (19) of Section 2 of the Companies Act, 2013:\n"
            '"Chief Financial Officer" means a person appointed as the Chief Financial Officer of a company.'
        ),
        key_provisions=(
            "1. Statutory Definition [Sec 2(19)]: Means a person specifically appointed as Chief Financial Officer of the company.\n"
            "2. Key Managerial Personnel (KMP) Status [Sec 2(51)]: CFO is a whole-time KMP mandated under Sec 203 for listed companies and public companies having paid-up share capital >= Rs. 10 Crore.\n"
            "3. Signing of Financial Statements [Sec 134(1)]: Wherever appointed, the CFO MUST sign the balance sheet/financial statements alongside Chairperson/Directors, CEO, and CS.\n"
            "4. Officer in Default [Sec 2(60)]: CFO is a whole-time KMP treated as Officer in Default for non-compliances."
        ),
        thresholds_json=json.dumps({
            "KMP Mandate (Sec 203)": "Listed Co & Public Co with Paid-up Capital >= INR 10 Cr",
            "Sec 134(1) Duty": "Mandatory Signatory to Financial Statements wherever appointed"
        }),
        common_mistakes="ICAI Trap: Citing Sec 2(10) for CFO (Sec 2(10) is Board of Directors; CFO is Sec 2(19)), or claiming CFO need not sign financials under Sec 134(1) when not a director.",
        mnemonic="SEC 2(19) = CFO (19 -> KMP financial captain who signs u/s 134(1)!)",
        exam_priority="MEDIUM",
    )

    # 1C. Sec 129 (G.S.R 357(E) e-Form AOC-1)
    upsert_section(
        c,
        chapter_id=ch_ids[9],
        section_code="Sec 129",
        title="Financial Statements & Consolidated Financial Statements [AMENDED: e-Form AOC-1]",
        applicable_act="Companies Act, 2013",
        bare_act_text=(
            "Section 129 of the Companies Act, 2013 read with Rule 5 of Companies (Accounts) Rules, 2014 [Amended by Notification G.S.R 357(E) dated 30-05-2025, w.e.f. 14-07-2025]:\n"
            "(1) The financial statements shall give a true and fair view of the state of affairs of the company, comply with accounting standards notified under section 133 and be in Schedule III format.\n"
            "(2) At every AGM, Board shall lay before the company financial statements for the financial year.\n"
            "(3) Where a company has one or more subsidiaries or associate companies, it shall prepare consolidated financial statements (CFS) and also attach a separate statement containing salient features in e-Form AOC-1 (substituted for 'Form AOC-1' via G.S.R 357(E) w.e.f. 14-07-2025)."
        ),
        key_provisions=(
            "1. True & Fair View & Compliance [Sec 129(1)]: Comply with Schedule III and Accounting Standards u/s 133.\n"
            "2. Mandatory Consolidation (CFS) [Sec 129(3)]:\n"
            "   - Applies to EVERY company having 1 or more Subsidiaries, Associate Companies, or Joint Ventures (Explanation clarifies subsidiary includes associate & JV);\n"
            "   - AMENDED [Notification G.S.R 357(E) w.e.f. 14-07-2025]: Salient features of Subsidiaries/Associates/JVs under Rule 5 MUST be attached in electronic form **e-Form AOC-1** (replacing physical 'Form AOC-1').\n"
            "3. Laying at AGM [Sec 129(2) & (4)]: Standalone AND Consolidated Financial Statements must be laid before the AGM simultaneously.\n"
            "4. Deviations Disclosure [Sec 129(5)]: Disclose deviations from Accounting Standards, reasons, and financial effects."
        ),
        thresholds_json=json.dumps({
            "Format": "Schedule III Div I (AS) / Div II (Ind AS) / Div III (NBFC)",
            "Consolidation Scope": "Subsidiaries + Associates + Joint Ventures",
            "Salient Features Form (Amended w.e.f. 14-07-2025)": "e-Form AOC-1 (G.S.R 357(E))",
            "Penalty u/s 129(7)": "MD/WTD/CFO/Directors: Up to 1 yr jail or Rs. 50K to 5L fine"
        }),
        common_mistakes=(
            "ICAI Traps: (1) Excluding Associates or Joint Ventures from CFS u/s 129(3) — Explanation explicitly includes BOTH; "
            "(2) Writing old 'Form AOC-1' instead of amended **e-Form AOC-1** under Rule 5 (G.S.R 357(E), w.e.f. 14-07-2025)."
        ),
        mnemonic="SEC 129 = True & Fair + Schedule III + CFS (Sub + Assoc + JV) + e-Form AOC-1!",
        exam_priority="HIGH",
        is_amended=1,
        amendment_note="G.S.R 357(E) dated 30-05-2025 (w.e.f. 14-07-2025) amended Rule 5: 'Form AOC-1' substituted with 'e-Form AOC-1'.",
    )

    # 1D. Sec 134 (G.S.R 357(E) e-Form AOC-2, POSH 90-day disclosure, Maternity Benefit Act)
    upsert_section(
        c,
        chapter_id=ch_ids[9],
        section_code="Sec 134",
        title="Approval of Financials & Board's Report [AMENDED: e-Form AOC-2, POSH & Maternity]",
        applicable_act="Companies Act, 2013",
        bare_act_text=(
            "Section 134 of the Companies Act, 2013 read with Rule 8 of Companies (Accounts) Rules, 2014 [Amended by Notification G.S.R 357(E) dated 30-05-2025, w.e.f. 14-07-2025]:\n"
            "(1) Financial statement (incl. CFS) approved by Board, signed by Chairperson (if authorised) or 2 directors (one being MD if any), plus CEO, CFO and CS wherever appointed.\n"
            "(3) Board's Report clauses (a) to (q), incl. Sec 188 RPTs and Directors' Responsibility Statement u/s 134(5).\n"
            "AMENDED RULE 8(2) & 8(5) [G.S.R 357(E) w.e.f. 14-07-2025]:\n"
            "- Rule 8(2): RPT particulars u/s 188(1) in **e-Form AOC-2** (substituted for 'Form AOC-2').\n"
            "- Rule 8(5)(x): Sexual Harassment (POSH Act, 2013) Internal Committee compliance PLUS: (a) complaints received in year; (b) complaints disposed off during year; (c) cases pending for > 90 days.\n"
            "- NEW Rule 8(5)(xiii): Statement by the company regarding compliance with the Maternity Benefit Act, 1961."
        ),
        key_provisions=(
            "1. Mandatory Signatories [Sec 134(1)]: Board approval BEFORE audit submission. Signed by Chairperson (if authorized) OR 2 Directors (including MD), PLUS CEO, CFO, and CS wherever appointed.\n"
            "2. Directors' Responsibility Statement [Sec 134(5) — 6 Statutory Assurances]: (a) AS followed; (b) consistent accounting policies; (c) proper accounting records & fraud safeguards; (d) going concern basis; (e) IFC adequate & operating effectively (listed cos); (f) systems for compliance with all applicable laws.\n"
            "3. MAJOR AMENDMENTS TO BOARD'S REPORT [Notification G.S.R 357(E), w.e.f. 14-07-2025]:\n"
            "   - **e-Form AOC-2** [Rule 8(2)]: Particulars of Sec 188(1) Related Party Transactions now in e-Form AOC-2 (replacing Form AOC-2);\n"
            "   - **Enhanced POSH Disclosure** [Rule 8(5)(x)]: Must state POSH Act 2013 IC constitution PLUS exact counts of (a) complaints received, (b) complaints disposed off, and (c) cases pending > 90 days;\n"
            "   - **NEW Maternity Benefit Compliance** [Rule 8(5)(xiii)]: Mandatory statement regarding compliance with the **Maternity Benefit Act, 1961**.\n"
            "4. OPC Relief: OPC Board's report contains only explanations/comments on every qualification/reservation in Auditor's Report."
        ),
        thresholds_json=json.dumps({
            "Signatories": "Chair (or 2 Dirs incl MD) + CEO + CFO + CS",
            "DRS Clauses": "6 Assurances (Sec 134(5)(a)-(f))",
            "RPT Form (Amended)": "e-Form AOC-2 (G.S.R 357(E))",
            "New Board Report Clauses": "POSH >90-day pending stats & Maternity Benefit Act 1961"
        }),
        common_mistakes=(
            "ICAI Traps: (1) Letting a single director sign in a 2-director private company — BOTH must sign unless Chairperson is Board-authorised! "
            "(2) Missing the 14-07-2025 Board's Report amendments: **e-Form AOC-2**, POSH 3-part stats (received, disposed, pending > 90 days), and Maternity Benefit Act, 1961 compliance statement!"
        ),
        mnemonic="SEC 134 = Chair/2 Dirs + CEO/CFO/CS! Board Report AMENDS (E-P-M): e-Form AOC-2, POSH 90-days stats, Maternity Benefit Act!",
        exam_priority="HIGH",
        is_amended=1,
        amendment_note="G.S.R 357(E) dated 30-05-2025 (w.e.f. 14-07-2025): Rule 8(2) -> e-Form AOC-2; Rule 8(5)(x) -> POSH received/disposed/>90 days pending counts; Rule 8(5)(xiii) -> Maternity Benefit Act 1961 compliance statement.",
    )

    # 1E. Sec 136 & 137 (G.S.R 357(E) Rule 12(1C) Extracts + G.S.R 371(E) Rule 3(1A) XBRL PDF)
    upsert_section(
        c,
        chapter_id=ch_ids[9],
        section_code="Sec 136 & 137",
        title="Circulation & ROC Filing of Financial Statements [AMENDED: Extracts & XBRL PDF]",
        applicable_act="Companies Act, 2013",
        bare_act_text=(
            "Sections 136 & 137 of the Companies Act, 2013 read with Rule 12(1C) of Companies (Accounts) Rules, 2014 [G.S.R 357(E)] and Rule 3(1A) of XBRL Rules, 2015 [G.S.R 371(E)], w.e.f. 14-07-2025:\n"
            "Sec 136: Audited financial statements (incl. CFS, auditor's report & Board's report) sent to every member, debenture trustee & entitled persons not less than 21 clear days before AGM (shorter notice: 95% voting capital/power consent).\n"
            "Sec 137: Adopted FS filed with ROC within 30 days of AGM (or within 30 days of due date if AGM not held).\n"
            "NEW RULE 12(1C) [G.S.R 357(E) w.e.f. 14-07-2025]: Every company filing e-Form AOC-4 / AOC-4 CFS / AOC-4 XBRL / AOC-4 NBFC (Ind AS) / AOC-4 CFS NBFC (Ind AS) MUST ALSO file e-Form Extract of Board Report, Extract of Auditor's Report (Standalone), and Extract of Auditor's Report (Consolidated); XBRL forms must attach signed FS duly authenticated u/s 134 in PDF.\n"
            "NEW RULE 3(1A) [G.S.R 371(E) w.e.f. 14-07-2025]: Companies filing under XBRL Rule 3(1) MUST attach copy of signed FS duly authenticated u/s 134 (incl. Board's report, auditors' report, other docs) in PDF format in eForm AOC-4 XBRL."
        ),
        key_provisions=(
            "1. Circulation to Members [Sec 136]: At least **21 CLEAR DAYS** before AGM (excluding service & meeting day). Shorter period valid if agreed by members holding >= **95% of paid-up share capital** having voting rights (or 95% total voting power).\n"
            "2. Subsidiary Audited Accounts [Sec 136(1) Provisos]: Listed company must place separate audited accounts of each subsidiary on its website; Nidhi co limit ₹20,000 face value / 1%.\n"
            "3. ROC Filing [Sec 137]: File adopted FS within **30 DAYS of AGM** (OPC: within **180 days** from close of FY). If AGM not held, file unadopted FS within 30 days of due date of AGM with statement of reasons.\n"
            "4. NEW AMENDED E-FILING RULES [G.S.R 357(E) & G.S.R 371(E), w.e.f. 14-07-2025]:\n"
            "   - **Rule 12(1C)**: Along with e-Form AOC-4 / AOC-4 CFS / AOC-4 XBRL / NBFC variants, company must ALSO file **e-Form Extract of Board Report, Extract of Auditor's Report (Standalone) & Extract of Auditor's Report (Consolidated)**;\n"
            "   - **Rule 3(1A) & Rule 12(1C) Proviso**: Companies filing **eForm AOC-4 XBRL** must additionally attach signed authenticated financial statements (Board's report + Auditors' report + docs u/s 134) in **PDF format**."
        ),
        thresholds_json=json.dumps({
            "Member Circulation (Sec 136)": "21 Clear Days before AGM (Shorter: 95% Voting Power)",
            "ROC Filing Window (Sec 137)": "30 Days from AGM (or Due Date) | OPC: 180 Days from FY End",
            "Mandatory New Attachments (G.S.R 357(E))": "e-Form Extracts of Board & Auditor Reports (Standalone/Consolidated)",
            "XBRL PDF Rule (G.S.R 371(E))": "Signed u/s 134 FS in PDF mandatory with eForm AOC-4 XBRL"
        }),
        common_mistakes=(
            "ICAI Traps: (1) Waiting to hold delayed AGM before filing AOC-4 — Sec 137 requires provisional filing within 30 days of AGM DUE DATE! "
            "(2) Forgetting 2025 Rule 12(1C) & Rule 3(1A): XBRL filers can NO LONGER skip attaching PDF copies of signed authenticated financials, and e-Form Extracts of Board & Auditor Reports are mandatory!"
        ),
        mnemonic="21 DAYS OUT, 30 DAYS IN (+ 180 OPC)! NEW W.E.F 14-07-2025: AOC-4 needs e-Form Extracts + XBRL needs Signed PDF!",
        exam_priority="HIGH",
        is_amended=1,
        amendment_note="G.S.R 357(E) [Rule 12(1C)] & G.S.R 371(E) [Rule 3(1A)] w.e.f. 14-07-2025 mandate e-Form Extracts of Board/Auditor reports & PDF signed FS in eForm AOC-4 XBRL.",
    )

    # 1F. Enrich Sec 135 (keep ZCZP G.S.R 415/416(E) + add full unspent rules) & Sec 143 (keep ADT-4 G.S.R 359(E) + core powers)
    c.execute(
        """
        UPDATE sections
        SET bare_act_text=?, common_mistakes=?, updated_at=CURRENT_TIMESTAMP
        WHERE id=14 AND section_code='Sec 135'
        """,
        (
            "Section 135 of the Companies Act, 2013 read with CSR Rules & Notification G.S.R 415(E) / 416(E) dated 27-05-2026:\n"
            "(1) Every company having Net Worth >= Rs. 500 Cr, OR Turnover >= Rs. 1,000 Cr, OR Net Profit >= Rs. 5 Cr during the immediately preceding FY shall constitute a CSR Committee (>=3 directors, incl. >=1 independent director; Committee waived if obligation <= Rs. 50 Lakhs u/s 135(9)).\n"
            "(5) Board shall ensure spending at least 2% of average net profits made during 3 immediately preceding FYs.\n"
            "(6) Unspent amount on ongoing project transferred within 30 days from FY end to Unspent CSR Account (spent in 3 FYs, else transferred to Schedule VII fund within 30 days of 3rd FY end); non-ongoing unspent transferred to Schedule VII fund within 6 months of FY end.\n"
            "AMENDED RULE 4A & SCHEDULE VII(xiii) [27-05-2026]: Company may implement CSR via Zero Coupon Zero Principal (ZCZP) instruments issued by NPOs on Social Stock Exchange up to max 10% of total CSR expenditure; exempted from impact assessment; NPO project duration <= 3 succeeding FYs.",
            "ICAI Traps: (1) Applying 3-year Net Profit average even when only 1 year threshold triggered — CSR is triggered if ANY ONE criterion (Net Worth 500 Cr / Turnover 1000 Cr / Net Profit 5 Cr) is met in the IMMEDIATELY PRECEDING FY! "
            "(2) Missing CSR Committee waiver (<= ₹50 Lakhs u/s 135(9)) or the May 2026 ZCZP 10% cap & zero impact-assessment exemption.",
        ),
    )
    c.execute(
        """
        UPDATE sections
        SET bare_act_text=?, common_mistakes=?, updated_at=CURRENT_TIMESTAMP
        WHERE id=110 AND section_code='Sec 143'
        """,
        (
            "Section 143 of the Companies Act, 2013 read with Rule 13 of Companies (Audit & Auditors) Amendment Rules, 2025 [Notification G.S.R 359(E) dated 30-05-2025, w.e.f. 14-07-2025]:\n"
            "(1)-(3) Right of access at all times to books/vouchers & inquiry into 6 propriety matters; mandatory reporting on financial statements, IFC (unless exempted), pending litigations, IEPF delays, CARO 2020.\n"
            "(12) Auditor having reason to believe fraud is being or has been committed against the company by its officers or employees:\n"
            "- Fraud >= Rs. 1 Crore: Report to Board/Audit Committee within 2 days seeking reply within 45 days; within 15 days of reply (or expiry of 45 days), forward report electronically in Form ADT-4 to CG.\n"
            "- Fraud < Rs. 1 Crore: Report to Board/Audit Committee within 2 days; disclose in Board's Report.\n"
            "AMENDMENT [G.S.R 359(E) w.e.f. 14-07-2025]: Rule 13(2)(d) mandates 100% electronic filing in Form ADT-4; clauses (e) & (f) requiring physical sealed cover post to Secretary MCA are OMITTED.",
            "ICAI Traps: (1) Reporting fraud committed BY the company against third parties or fraud by third-party vendors — Sec 143(12) covers ONLY fraud committed **against the company by its officers or employees**! "
            "(2) Writing old 'sealed cover registered post to MCA' — w.e.f. 14-07-2025 [G.S.R 359(E)], reporting is 100% electronic in Form ADT-4! (3) Failure penalty u/s 143(15): Listed co Rs. 5 Lakhs / Other co Rs. 1 Lakh.",
        ),
    )

    # -----------------------------------------------------------------
    # 2. FILL ALL 13 MISSING COMMON_MISTAKES, 3 MNEMONICS, 4 THRESHOLDS
    # -----------------------------------------------------------------
    patches = {
        3: {  # Sec 62(1)(a) -> clarify Sec 62 Rights/ESOP/Pref + add mnemonic
            "title": "Further Issue of Share Capital (Rights Issue, ESOP & Preferential Allotment)",
            "mnemonic": "62 = RIGHTS FIRST (15-30 Days Offer, >=3 Days Dispatch Before Opening), ESOP (SR; OR for Private Co), PREFERENTIAL (Valuation Report + SR)!",
            "key_provisions": (
                "1. Rights Issue [Sec 62(1)(a)]: Offered to existing equity holders in proportion to paid-up capital; notice dispatched at least 3 days before opening; offer open for 7 to 30 days (amended minimum 7 days under Companies Amendment Act 2020 / Rule 12A: 7-30 days; lesser period if 90% members consent in private co); includes right of renunciation unless AOA prohibits.\n"
                "2. ESOP [Sec 62(1)(b)]: Offer to employees via Special Resolution (Ordinary Resolution for Private Company).\n"
                "3. Preferential / Other Persons [Sec 62(1)(c)]: Special Resolution + Registered Valuer report."
            ),
            "thresholds_json": json.dumps({
                "Offer Window (Rule 12A)": "7 to 30 Days (Lesser if 90% Consent in Private Co)",
                "Notice Dispatch": "At least 3 Days before Opening",
                "Renunciation": "Allowed unless AOA provides otherwise",
                "Exceptions": "Convertible Debentures / Govt Loan Conversion u/s 62(3)-(4)"
            }),
        },
        15: {  # Sec 42
            "mnemonic": "42 = PRIVATE CLUB 200: PAS-4 Offer, Max 200 Persons/FY (Excl. QIB & ESOP), Banking Channel Only, Allot in 60d, Refund in 15d (else 12% p.a.), NO Public Ad & Freeze Funds Till PAS-3!",
        },
        16: {  # Sec 123
            "mnemonic": "123 = DIVIDEND 3 RULES FROM RESERVES: Rate <= 3-Yr Avg, Withdrawal <= 10% (Cap+FR), Residual Reserves >= 15% Capital! Deposit in Bank in 5 Days!",
        },
        50: {  # Sec 8
            "thresholds_json": json.dumps({
                "Dividend Distribution": "Strictly Prohibited (0%)",
                "Profit Application": "100% Applied to Promoting Objects",
                "Name Suffix": "Exempt from 'Limited' / 'Private Limited'",
                "Licence Authority": "Central Government (delegated to ROC via INC-12)",
                "Conversion / Amalgamation": "SR + RD Approval; Amalgamation ONLY with similar-object Sec 8 Co"
            }),
            "common_mistakes": "ICAI Traps: (1) Assuming a partnership firm CANNOT become a member — Sec 8(3) explicitly permits a FIRM to be a member of a Section 8 company! (2) Thinking Section 8 company needs minimum share capital or 21 days AGM notice — AGM notice is **14 clear days** (Notification exemption) and no minimum capital applies.",
        },
        51: {  # Sec 12
            "common_mistakes": "ICAI Traps: (1) Shifting Registered Office to another town/city in SAME state requires Special Resolution (not Board Resolution), and from one ROC jurisdiction to another in Maharashtra/TN needs Regional Director confirmation in INC-23; "
            "(2) Inter-state shifting additionally requires CG/RD approval; physical verification in **INC-22** is due within **30 days** of incorporation/change.",
        },
        52: {  # Sec 39
            "common_mistakes": "ICAI Traps: (1) Confusing statutory minimum application money (5% of nominal value u/s 39(2)) with SEBI minimum (25% of issue price) and minimum subscription window (**30 days** from issue of prospectus -> refund within **15 days** from closure, else directors jointly & severally liable with **15% p.a.** interest); "
            "(2) Return of allotment **PAS-3** must be filed within **30 days** of allotment.",
        },
        53: {  # Sec 52
            "thresholds_json": json.dumps({
                "Permitted Uses Count": "5 Sacred Statutory Uses Only (Sec 52(2))",
                "Sec 133 Compliant Cos": "3 Uses if Financial Statements comply with AS u/s 133 (Sec 52(3))",
                "Violation Treatment": "Attracts Sec 66 Capital Reduction Compliance"
            }),
            "common_mistakes": "ICAI Exam Favorite: Allowing Sec 133 Ind AS/AS compliant companies to use Securities Premium for **discount on issue of debentures** or **premium on redemption of preference shares** — UNDER SECTION 52(3), notified AS companies can ONLY use it for: (a) unissued fully paid bonus shares, (b) share/debenture issue expenses/commission, and (c) buy-back u/s 68! And Securities Premium can NEVER be used to declare cash dividend.",
        },
        54: {  # Sec 63
            "thresholds_json": json.dumps({
                "Eligible Sources": "Free Reserves, Securities Premium, Capital Redemption Reserve (CRR)",
                "Prohibited Source": "Revaluation Reserves Strictly Prohibited",
                "Authorization": "AOA Authority + Board Recommendation + OR in General Meeting",
                "Partly Paid Bonus": "Forbidden — Existing Partly Paid Shares Must Be Made Fully Paid First"
            }),
            "common_mistakes": "ICAI Traps: (1) Issuing bonus shares out of capital reserve created by revaluation of assets — strictly ILLEGAL; "
            "(2) Issuing bonus shares while existing partly paid shares remain unpaid or when defaults exist in fixed deposits/statutory employee dues; (3) Withdrawing/cancelling a bonus issue AFTER Board recommendation announcement (Rule 14 strictly forbids withdrawal!).",
        },
        55: {  # Sec 68
            "common_mistakes": "ICAI Traps: (1) Forgetting the **10% Board Route** vs **25% Special Resolution Route**: Board alone can buy back up to 10% of aggregate Paid-up Capital + Free Reserves; above 10% up to 25% needs SR! Furthermore, for **equity share buyback**, 25% test ALSO applies to total paid-up equity capital in that FY! "
            "(2) Mis-stating cooling period (**1 year** between two buybacks, **6 months** restriction against fresh issue of same kind of shares, except bonus/ESOP/sweat equity/conversion).",
        },
        56: {  # Sec 77
            "common_mistakes": "ICAI Traps: (1) Claiming an unregistered charge is void against the company itself — Section 77(3) makes an unregistered charge void ONLY against the **Liquidator and any creditor** (the company remains liable to repay the debt!); "
            "(2) Applying the 300-day old limit instead of the **2019 Amended 30 + 30 + 60 days window** (Normal: 30d in CHG-1/CHG-9 -> +30d by ROC with additional fees -> further +60d with ad valorem fees; total max **120 days**!).",
        },
        57: {  # Sec 96
            "common_mistakes": "ICAI Traps: (1) Holding AGM on a **National Holiday** (26 Jan, 15 Aug, 2 Oct) — strictly prohibited even if company AOA allows; public holidays declared AFTER notice still allow meeting; "
            "(2) Calculating First AGM deadline: First AGM must be held within **9 months from close of First Financial Year** (no ROC extension allowed for first AGM!), whereas subsequent AGMs have 6 months + max 3 months ROC extension (within 15-month gap).",
        },
        58: {  # Sec 101
            "common_mistakes": "ICAI Traps: (1) Counting the date of service/dispatch OR date of meeting inside '21 clear days' — BOTH are excluded, PLUS **48 hours** deemed postal transit time if sent by post! "
            "(2) Missing shorter notice threshold differences: **AGM** requires consent of >= **95% of members entitled to vote**; **EGM** requires majority in number holding >= **95% paid-up voting capital** (or 95% total voting power).",
        },
        59: {  # Sec 103
            "common_mistakes": "ICAI Traps: (1) Counting **Proxies** toward quorum — ONLY **members personally present** count (except representatives of President/Governor u/s 112 and Corporations u/s 113, who DO count as personally present!); "
            "(2) Requisitioned EGM u/s 100 lapses **automatically (stands cancelled)** if quorum isn't met within 30 minutes, instead of adjourning to next week!",
        },
        60: {  # Sec 128
            "common_mistakes": "ICAI Traps: (1) Maintaining books on **Cash Basis** — Section 128(1) strictly mandates **Accrual Basis & Double-Entry System**! "
            "(2) Keeping books at a place other than Registered Office without filing **Form AOC-5** with ROC within **7 days** of Board decision! (3) Inspection right: Director can inspect books of **Indian subsidiaries** too, but NOT foreign subsidiaries without Board resolution, and members generally have NO statutory right u/s 128 to inspect books of account.",
        },
        61: {  # Sec 139
            "common_mistakes": "ICAI Traps: (1) Applying rotation u/s 139(2) to One Person Company / Small Company, or letting First Auditor wait for AGM — Board MUST appoint within **30 days** of incorporation (else members at EGM within **90 days**, holding office till 1st AGM)! "
            "(2) Govt Company causal vacancy (CAG within **30 days**, else Board within next **30 days**) vs Non-Govt casual vacancy (Board within **30 days**, plus GM approval within **3 months** ONLY if vacancy arises from **resignation**!).",
        },
        62: {  # Sec 141
            "common_mistakes": "ICAI Traps: (1) Confusing Relative vs Self/Partner security holding: **Self or Partner** holding even **Re. 1** face value of security is DISQUALIFIED! Only a **Relative** has the **₹1,00,000 Face Value** grace limit (60 days corrective grace period)! "
            "(2) Counting **OPC, Dormant, Small, and Private Companies with paid-up capital < ₹100 Crore** inside the 20-company audit ceiling — notification **exempts** those from the 20-audit cap!",
        },
        103: {  # Sec 19
            "thresholds_json": json.dumps({
                "General Rule": "Subsidiary CANNOT hold shares in Holding Company",
                "3 Statutory Exceptions": "Legal Representative, Trustee, Pre-Subsidiary Holding",
                "Voting Right Rule": "NO Voting Rights if held prior to becoming subsidiary; Voting allowed for Legal Rep / Trustee"
            }),
        },
    }
    for sec_id, upd in patches.items():
        cols = []
        vals = []
        for k, v in upd.items():
            cols.append(f"{k}=?")
            vals.append(v)
        cols.append("updated_at=CURRENT_TIMESTAMP")
        vals.append(sec_id)
        c.execute(f"UPDATE sections SET {', '.join(cols)} WHERE id=?", tuple(vals))

    # -----------------------------------------------------------------
    # 3. UPGRADE ALL THIN BARE ACT TEXTS (< 120 chars / existing placeholders)
    # -----------------------------------------------------------------
    bare_upgrades_by_id = {
        267: clean_pdf_bare_act(sec2_map.get("27", "")),
        268: clean_pdf_bare_act(sec2_map.get("35", "")),
        270: clean_pdf_bare_act(sec2_map.get("51", "")),
        272: clean_pdf_bare_act(sec2_map.get("77", "")),
        274: clean_pdf_bare_act(ops_map.get("7", "")),
        275: clean_pdf_bare_act(ops_map.get("9", "")),
        276: clean_pdf_bare_act(ops_map.get("16", "")),
        277: clean_pdf_bare_act(ops_map.get("26", "")),
        278: clean_pdf_bare_act(ops_map.get("29", "")),
        279: clean_pdf_bare_act(ops_map.get("46", "")),
        280: clean_pdf_bare_act(ops_map.get("47", "")),
        281: clean_pdf_bare_act(ops_map.get("66", "")),
        282: clean_pdf_bare_act(ops_map.get("80", "")),
        283: (clean_pdf_bare_act(ops_map.get("89", "")) + "\n\n" + clean_pdf_bare_act(ops_map.get("90", ""))).strip(),
        284: clean_pdf_bare_act(ops_map.get("102", "")),
        285: clean_pdf_bare_act(ops_map.get("126", "")),
        286: (clean_pdf_bare_act(ops_map.get("130", "")) + "\n\n" + clean_pdf_bare_act(ops_map.get("131", ""))).strip(),
        287: (clean_pdf_bare_act(ops_map.get("142", "")) + "\n\n" + clean_pdf_bare_act(ops_map.get("145", ""))).strip(),
        # LLP Act Ch 14 bare text upgrades
        289: (
            "Section 5 & 6 of the Limited Liability Partnership Act, 2008:\n"
            "Sec 5 (Partners): Any individual or body corporate may be a partner in an LLP, provided an individual shall not be capable of becoming a partner if found of unsound mind, undischarged insolvent, or applied for adjudication as insolvent.\n"
            "Sec 6 (Minimum number of partners): (1) Every LLP shall have at least two partners. (2) If LLP carries on business for > 6 months with only one partner, that sole partner who is cognizant of the fact is personally liable for obligations incurred during that period."
        ),
        290: (
            "Section 7 of the Limited Liability Partnership Act, 2008:\n"
            "(1) Every LLP shall have at least two designated partners who are individuals and at least one of them shall be a resident in India (stayed in India >= 120 days during the financial year per Amendment Act 2021).\n"
            "Provided that if all partners are bodies corporate or one/more partners are individuals and bodies corporate, at least two individuals who are partners or nominees of such bodies corporate shall act as designated partners."
        ),
        291: (
            "Sections 26, 27 & 28 of the Limited Liability Partnership Act, 2008:\n"
            "Sec 26: Every partner of an LLP is, for the purpose of the business of the LLP, the agent of the LLP, but NOT of other partners.\n"
            "Sec 27: LLP is bound by acts done within authority; LLP is NOT bound if partner had no authority and person knew/did not know him to be a partner. LLP is liable for wrongful act/omission of a partner in the course of business.\n"
            "Sec 28: A partner is NOT personally liable, directly or indirectly, for an obligation of the LLP solely by reason of being a partner, nor for wrongful acts of any OTHER partner (though personally liable for his own wrongful act/omission)."
        ),
        292: (
            "Section 30 of the Limited Liability Partnership Act, 2008:\n"
            "(1) In the event of an act carried out by an LLP, or any of its partners, with intent to defraud creditors of the LLP or any other person, or for any fraudulent purpose, the liability of the LLP and partners who acted with intent to defraud shall be UNLIMITED for all or any of the debts or other liabilities of the LLP.\n"
            "(2) Every person knowingly a party to carrying on business in that manner faces imprisonment up to 5 years (substituted from 2 years by LLP Amendment Act 2021) and fine of Rs. 50,000 to Rs. 5,00,000."
        ),
        293: (
            "Sections 34 & 35 of the Limited Liability Partnership Act, 2008:\n"
            "Sec 34: LLP shall maintain proper books of account on cash or accrual basis and according to double-entry system at its registered office, and prepare a Statement of Account and Solvency (Form 8) within 6 months from the end of each FY, filed within 30 days (by 30th October). Audit mandatory if turnover > Rs. 40 Lakhs or contribution > Rs. 25 Lakhs.\n"
            "Sec 35: Every LLP shall file an Annual Return (Form 11) duly authenticated with the Registrar within 60 days of closure of its financial year (by 30th May)."
        ),
    }
    for sid, btxt in bare_upgrades_by_id.items():
        if btxt and len(btxt.strip()) >= 40:
            c.execute("UPDATE sections SET bare_act_text=?, updated_at=CURRENT_TIMESTAMP WHERE id=?", (btxt, sid))

    # -----------------------------------------------------------------
    # 4. ADD HIGH-YIELD MISSING SECTION 2 DEFINITIONS (EXAM-CRITICAL ONLY)
    # -----------------------------------------------------------------
    sec2_new = [
        (
            "Sec 2(11)",
            'Definition of "Body Corporate" or "Corporation"',
            "1. Inclusive Meaning: Includes a company incorporated OUTSIDE India.\n2. Statutory Exclusions (Does NOT include):\n   (i) Co-operative society registered under any co-operative societies law;\n   (ii) Any other body corporate (not being a company defined in this Act) which Central Govt notifies.",
            {"Includes": "Foreign Companies & Statutory Corporations (LIC, SBI, LLP)", "Excludes": "Co-operative Societies & Notified Bodies Corporate"},
            "ICAI Trap: Counting a Co-operative Society as a Body Corporate, or forgetting that an LLP and a Foreign Company ARE Bodies Corporate!",
            "SEC 2(11) = Body Corporate INCLUDES Foreign Co & LLP, EXCLUDES Co-operative Society!",
            "HIGH",
        ),
        (
            "Sec 2(13)",
            'Definition of "Books of Account"',
            "Includes records maintained in respect of ALL 4 categories:\n(i) All sums of money received and expended & matters thereto;\n(ii) All sales and purchases of goods and services;\n(iii) Assets and liabilities of the company;\n(iv) Items of cost prescribed u/s 148 (Cost Records).",
            {"Limbs": "4 Statutory Categories", "Retention u/s 128": "8 Preceding Financial Years", "Mode": "Accrual + Double Entry"},
            "ICAI Trap: Thinking Cost Records u/s 148 are excluded from 'Books of Account' — Sec 2(13)(iv) explicitly includes cost items where applicable!",
            "SEC 2(13) = 4 Limbs of Accounts: Receipts, Sales/Purchases, Assets/Liabilities, Section 148 Cost!",
            "HIGH",
        ),
        (
            "Sec 2(30)",
            'Definition of "Debenture"',
            "Includes debenture stock, bonds, or any other instrument of a company evidencing a DEBT, whether constituting a charge on company assets or NOT.\nExclusions (Proviso): (a) Chapter III-D RBI Act instruments (commercial paper, derivatives, etc.); (b) Other instruments notified by CG in consultation with RBI.",
            {"Charge Optional": "Secured or Unsecured both included", "Excludes": "RBI Ch III-D instruments & Notified instruments", "Voting Rights u/s 71": "No voting rights"},
            "ICAI Trap: Thinking unsecured bonds are NOT debentures or that commercial paper / RBI instruments fall inside Sec 2(30) — check the Charge Optional rule & RBI Proviso!",
            "SEC 2(30) = Debt Instrument (+/- Charge), Excludes RBI Ch III-D!",
            "HIGH",
        ),
        (
            "Sec 2(57)",
            'Definition of "Net Worth"',
            "Aggregate of: Paid-up share capital + All reserves created out of profits + Securities Premium Account + Debit/Credit balance of P&L Account;\nMINUS: Aggregate value of accumulated losses + Deferred expenditure + Miscellaneous expenditure not written off.\nDOES NOT INCLUDE: Reserves created out of revaluation of assets, write-back of depreciation, and amalgamation!",
            {"Included": "Paid-up Capital + Profit Reserves + Securities Premium + P&L", "Deducted": "Accumulated Losses + Deferred/Misc Exp", "Excluded": "Revaluation Reserve, Write-back Depreciation, Amalgamation Reserve"},
            "ICAI Numerical Favorite: Students wrongly ADD Revaluation Reserve or FORGET Securities Premium Account when computing Net Worth for CSR (Sec 135) or Public Deposits (Sec 76)!",
            "NET WORTH 2(57) = (Capital + Profit Reserves + Sec Prem + P&L) MINUS (Losses + Deferred) — NEVER Revaluation!",
            "HIGH",
        ),
        (
            "Sec 2(64)",
            'Definition of "Paid-up Share Capital"',
            "Means such aggregate amount of money credited as paid-up as is equivalent to the amount received as paid-up in respect of shares issued, and also includes any amount credited as paid-up in respect of shares, BUT DOES NOT INCLUDE any other amount received in respect of such shares (e.g., Securities Premium or Share Application Money pending allotment).",
            {"Includes": "Money received & credited as paid-up share capital", "Excludes": "Securities Premium & Pending Application Money"},
            "ICAI Trap: Including Securities Premium Reserve or Share Application Money inside 'Paid-up Share Capital' for Small Company (Sec 2(85)) or Section 203 KMP thresholds!",
            "SEC 2(64) = Paid-up Capital ONLY (Excludes Securities Premium & Application Money)!",
            "MEDIUM",
        ),
        (
            "Sec 2(84)",
            'Definition of "Share"',
            "'Share' means a share in the share capital of a company and INCLUDES stock. Movable property transferable per Articles (Sec 44).",
            {"Includes": "Stock", "Nature u/s 44": "Movable Property"},
            "ICAI Trap: Treating stock as completely outside the definition of 'share' or assuming stock can be issued directly — a company converts fully paid shares into stock u/s 61(1)(c), and Sec 2(84) treats stock inside 'share'.",
            "SEC 2(84) = Share includes Stock (Sec 44 Movable Property)!",
            "LOW",
        ),
    ]
    for code, title, prov, th, mist, mnem, prio in sec2_new:
        clause_num = re.search(r"2\((\d+)\)", code).group(1)
        btxt = clean_pdf_bare_act(sec2_map.get(clause_num, ""))
        upsert_section(
            c, ch_ids[1], code, title, "Companies Act, 2013",
            prov, json.dumps(th), mist, mnem, btxt, exam_priority=prio
        )

    # -----------------------------------------------------------------
    # 5. ADD ALL MISSING ACTIVE SECTIONS IN CH 2-10 & NEW CH 15 (379-393A)
    # -----------------------------------------------------------------
    def ch_for_sec(num: int) -> int:
        if 3 <= num <= 22:
            return ch_ids[2]
        if 23 <= num <= 42:
            return ch_ids[3]
        if 43 <= num <= 72:
            return ch_ids[4]
        if 73 <= num <= 76:
            return ch_ids[5]
        if 77 <= num <= 87:
            return ch_ids[6]
        if 88 <= num <= 122:
            return ch_ids[7]
        if 123 <= num <= 127:
            return ch_ids[8]
        if 128 <= num <= 138:
            return ch_ids[9]
        if 139 <= num <= 148:
            return ch_ids[10]
        return ch15_id

    # Structured exam metadata for all remaining active sections in Ch 2-10 and Ch XXII (379-393A).
    # Note: Sec 11 and Sec 93 are STATUTORILY OMITTED so they are intentionally excluded.
    missing_ops = [
        # --- CHAPTER II (Sec 3 to 22) ---
        ("6", "Act to Override Memorandum, Articles, etc.", "Companies Act supersedes any contrary provision in MOA, AOA, agreement, Board resolution or GM resolution; any contrary clause in MOA/AOA/agreement is VOID unless the Act expressly permits otherwise.", {"Effect": "Statutory supremacy over MOA/AOA/agreements", "Voidity": "Contrary clauses automatically void"}, "ICAI Trap: Assuming an Articles clause granting less notice or higher indemnity overrides the Companies Act — Sec 6 voids anything repugnant unless Act uses 'save as otherwise provided in AOA'.", "SEC 6 = Act is King (Overrides MOA, AOA, Agreements, Resolutions)!", "MEDIUM"),
        ("10", "Effect of Memorandum and Articles", "When registered, MOA and AOA bind the company AND its members as if signed by each member with covenant to observe them. Binds: (1) Members to Company; (2) Company to Members; (3) Members inter se; (4) Does NOT bind Company to Outsiders!", {"Binding": "Company <-> Members & Members inter se", "Outsiders": "NO Contractual Privity (Cannot enforce MOA/AOA)", "Debt Nature": "Monies payable by member = Debt due to company"}, "ICAI Exam Classic: Can an outsider (e.g., company solicitor named in AOA for life) sue the company u/s 10? NO — MOA/AOA create NO contract with outsiders!", "SEC 10 = Registered Covenant: Binds Inside Family (Co & Members), NEVER Outsiders!", "HIGH"),
        ("15", "Alteration of Memorandum or Articles to be Noted in Every Copy", "Every alteration made in MOA or AOA MUST be noted in EVERY copy issued after the alteration. Default penalty: Rs. 1,000 per copy issued without alteration on company and every officer in default.", {"Penalty": "Rs. 1,000 per un-amended copy issued"}, "Forgetting that penalty applies PER COPY issued without noting the alteration, on both company and every officer in default.", "SEC 15 = Rs. 1,000 Fine Per Outdated MOA/AOA Copy!", "LOW"),
        ("17", "Copies of Memorandum, Articles, etc., to be Given to Members", "On member's request and payment of prescribed fees, company must send copy of MOA, AOA, and every Sec 117(1) agreement/resolution within **7 DAYS** of request. Default: Rs. 1,000/day or Rs. 1,00,000 whichever is less.", {"Supply Window": "Within 7 Days of Member Request + Fee", "Penalty": "Rs. 1,000/day capped at Rs. 1,00,000"}, "Assuming non-members can demand copies u/s 17 or forgetting the 7-day compliance deadline.", "SEC 17 = Member Asks -> Give MOA/AOA in 7 Days (else Rs. 1,000/day max 1L)!", "LOW"),
        ("18", "Conversion of Companies Already Registered", "A company of any class registered under this Act may convert into another class (e.g., Pvt <-> Public, Sec 8 -> Normal, Unlimited -> Limited) by altering MOA & AOA in accordance with Chapter II + filing application with ROC, who cancels earlier registration and issues a fresh Certificate of Incorporation. Conversion does NOT affect pre-existing debts, liabilities, obligations, or contracts.", {"Legal Continuity": "Pre-conversion debts/contracts stay fully enforceable", "Effect": "Fresh COI issued without winding up"}, "ICAI Trap: Thinking conversion extinguishes existing bank guarantees, pending suits, or prior tax/debt obligations — Sec 18(3) preserves ALL pre-existing rights and liabilities!", "SEC 18 = New Class, Same Soul (Existing Debts & Contracts Unchanged)!", "MEDIUM"),
        ("20", "Service of Documents", "Sec 20(1) Service on Company/Officer: Registered post, speed post, courier, delivery at Regd Office, or electronic/prescribed mode. Sec 20(2) Service on ROC/Members: Post, registered post, speed post, courier, electronic mode, or member-requested mode on payment of actual fees (Nidhi Co: member holding <= Rs. 1,000 face value / <=1% paid-up capital may receive notice via local newspaper + Notice Board).", {"Deemed Delivery (By Post Notice)": "48 Hours after posting letter of GM notice (Rule 35)", "Member Custom Mode": "Must pay advance fees determined at AGM"}, "Missing the Nidhi company relaxation or the 48-hour deemed postal delivery rule when computing 21 clear days u/s 101.", "SEC 20 = Legal Courier (Post/Speed/Courier/Electronic; Nidhi Rs. 1K/1% Relief)!", "MEDIUM"),
        ("21", "Authentication of Documents, Proceedings and Contracts", "A document/proceeding requiring authentication by a company, or contracts made by/on behalf of a company, may be signed by any Key Managerial Personnel (KMP) or an officer/employee duly authorised by the Board.", {"Signatories": "Any KMP OR Board-Authorised Officer/Employee"}, "Thinking only the Managing Director can sign contracts/proceedings u/s 21 — ANY KMP (incl. CS/CFO) or Board-authorized employee can authenticate!", "SEC 21 = KMP or Board-Authorised Officer Can Sign & Authenticate!", "LOW"),
        ("22", "Execution of Bills of Exchange, etc.", "Bills of exchange, hundi or promissory note accepted/endorsed by person acting under company's express/implied authority binds company. Common Seal is OPTIONAL (Companies Amendment Act 2015): company may execute deeds by common seal OR via **2 Directors** OR **1 Director + Company Secretary**, wherever appointed.", {"Common Seal Status": "OPTIONAL (Since 2015 Amendment)", "Without Common Seal": "Signed by 2 Directors OR 1 Director + CS"}, "ICAI Favorite: Still claiming Common Seal is mandatory for binding deeds/Power of Attorney — post-2015, 2 Directors or 1 Director + CS replace Common Seal cleanly!", "SEC 22 = Negotiable Instruments + Common Seal OPTIONAL (2 Dir OR 1 Dir + CS)!", "MEDIUM"),

        # --- CHAPTER III (Sec 23 to 42) ---
        ("24", "Power of Securities and Exchange Board (SEBI) to Regulate Issue & Transfer", "Provisions of Chapter III & IV relating to issue and transfer of securities and non-payment of dividend are administered by **SEBI** for listed companies or companies intending to get securities listed on any recognised stock exchange; for all other companies (unlisted public/private), administered by Central Govt (MCA/ROC).", {"SEBI Jurisdiction": "Listed Companies & Intending-to-List Companies", "CG/ROC Jurisdiction": "All Unlisted Public & Private Companies + Deposits (Ch V)"}, "Forgetting that even a Private Company or Unlisted Public Company is governed by MCA/ROC, NOT SEBI, u/s 24.", "SEC 24 = SEBI for Listed/Listing; CG for Rest!", "LOW"),
        ("28", "Offer of Sale of Shares by Certain Members of Company", "Existing members (holding whole or part of shares), in consultation with the Board of Directors, may offer shares to the public (OFS); the document is deemed a prospectus issued by the company with full Sec 26/34/35 liability, and selling members reimburse company for issue expenses unless agreed otherwise.", {"Consultation": "In consultation with Board of Directors", "Expenses": "Reimbursed by selling members"}, "Thinking an Offer for Sale by existing promoters bypasses prospectus liability — Sec 28(2) deems it a company prospectus!", "SEC 28 = Shareholder Exit IPO (Offer for Sale = Deemed Prospectus + Selling Members Pay Cost)!", "MEDIUM"),
        ("30", "Advertisement of Prospectus", "Where an advertisement of any prospectus is published in any manner, it MUST specify contents of Memorandum regarding: (1) Objects, (2) Liability of members, (3) Amount of share capital, (4) Names of signatories & shares subscribed by them, and (5) Capital structure of the company.", {"5 Mandatory Disclosures": "Objects, Liability, Share Capital, Signatories+Shares, Capital Structure"}, "Omitting ANY of the 5 compulsory Memorandum facts in a tombstone prospectus advertisement.", "SEC 30 = O-L-C-S-C (Objects, Liability, Capital, Signatories, Capital Structure) in Every Prospectus Ad!", "LOW"),
        ("32", "Red Herring Prospectus (RHP)", "A prospectus NOT having complete particulars of the quantum or price of securities. Must be filed with ROC at least **3 DAYS** prior to opening of subscription list and offer. Carries the SAME obligations as a full prospectus; any variations highlighted; final Prospectus stating total capital raised & closing price filed with ROC & SEBI upon closing.", {"Filing with ROC": "At least 3 Days BEFORE Opening of Offer", "Missing Elements": "Quantum &/or Price of Securities", "Final Filing": "File final Prospectus with ROC + SEBI after close"}, "ICAI Trap: Writing 15 days or 7 days instead of **3 days before opening**, or thinking misstatements in RHP have lesser civil/criminal liability than a final prospectus!", "SEC 32 = Book-Building RHP: No Price/Quantum, File 3 Days Early, Same Liability!", "HIGH"),
        ("33", "Issue of Application Forms for Securities (Abridged Prospectus)", "No application form for purchase of any securities shall be issued unless accompanied by an **Abridged Prospectus** (Sec 2(1) memorandum of salient features in Form PAS-1/SEBI format). Exceptions: (a) Bona fide underwriting invitation; (b) Securities NOT offered to public. Penalty: Rs. 50,000 per default.", {"Mandatory Attachment": "Abridged Prospectus with every form", "Exceptions": "Underwriting Invitation & Private/Non-Public Offer", "Penalty": "Rs. 50,000 per default"}, "Assuming Rights/Private Placement application forms require an Abridged Prospectus — Exception (b) exempts non-public offers!", "SEC 33 = Application Form Needs Abridged Prospectus (Except Underwriting / Non-Public) — Else Rs. 50K!", "MEDIUM"),
        ("36", "Punishment for Fraudulently Inducing Persons to Invest Money", "Any person who knowingly/recklessly makes false, deceptive, or misleading statement/promise/forecast, or dishonestly conceals material facts, to induce another person to invest in securities, credit facilities, or financial market schemes is strictly liable for fraud under **Section 447**.", {"Offence": "Cognizable Fraud u/s 447 (6m to 10 yrs + 1x to 3x fine)"}, "Missing that Sec 36 is actionable even when the inducement target did NOT finally subscribe or involves credit/profit-sharing agreements.", "SEC 36 = False Investment Bait -> Direct Jail Trap u/s 447!", "MEDIUM"),
        ("37", "Action by Affected Persons (Class Action Suit)", "A suit may be filed or action taken u/s 34, 35, or 36 by ANY person, group of persons, or association of persons affected by any misleading statement or inclusion/omission in the prospectus.", {"Claimants": "Single Person, Group, or Association of Affected Persons"}, "Thinking an investor association cannot file a representative action for prospectus misstatements u/s 34-36.", "SEC 37 = One or All Affected Can Sue Together u/s 34-36!", "LOW"),
        ("38", "Punishment for Personation for Acquisition, etc., of Securities", "Making or abetting application in a fictitious name, multiple applications in different names/combinations for acquiring/subscribing securities, or inducing allotment/transfer in fictitious name attracts **Section 447 fraud liability** AND Court may order **disgorgement of gain** and seizure/disposal of securities (credited to IEPF!).", {"Liability": "Section 447 + Disgorgement of Gain to IEPF"}, "Forgetting that ill-gotten profits/disgorged gains under Sec 38(3) go straight to **IEPF (Investor Education and Protection Fund)**.", "SEC 38 = Ghost/Multiple IPO Names = Sec 447 + Gain Confiscated to IEPF!", "LOW"),

        # --- CHAPTER IV (Sec 43 to 72) ---
        ("44", "Nature of Shares or Debentures", "The shares or debentures or other interest of any member in a company shall be **movable property** transferable in the manner provided by the Articles of the company.", {"Legal Status": "Movable Property (Sale of Goods Act Goods)"}, "Treating shares in a real-estate holding company as immovable property for transfer/stamp formalities.", "SEC 44 = Shares & Debentures = Movable Property Transferable per AOA!", "LOW"),
        ("45", "Numbering of Shares", "Every share in a company having share capital shall be distinguished by its **distinctive number**. Proviso: DOES NOT APPLY to shares held by a person whose name is entered as holder of beneficial interest in records of a **Depository** (Demat shares are fungible!).", {"Exemption": "Depository / Demat Shares (No distinctive numbers)"}, "Applying distinctive number requirements to Dematerialised shares — Demat shares have zero distinctive numbers!", "SEC 45 = Physical Shares Have Serial Numbers; Demat Shares Don't!", "LOW"),
        ("49", "Calls on Shares of Same Class to be Made on Uniform Basis", "Calls for further share capital on shares of a **same class** must be made on a **uniform basis** on all shares falling under that class (shares of same nominal value with different amounts paid up are NOT of same class).", {"Rule": "Uniform Call Per Class Only", "Explanation": "Diff paid-up amounts on same nominal value = Distinct Sub-classes"}, "Thinking equal percentage calls cannot vary between fully-called vs partly-paid tranches of shares.", "SEC 49 = Same Class, Same Call (Uniformity Rule)!", "LOW"),
        ("50", "Company to Accept Unpaid Share Capital, Although Not Called Up (Calls-in-Advance)", "A company may, IF SO AUTHORISED BY ITS ARTICLES, accept from any member whole or part of amount remaining unpaid on shares even if not called up. IMPORTANT [Sec 50(2)]: Member paying calls in advance gets **NO VOTING RIGHTS** in respect of the amount paid in advance until that amount becomes presently payable!", {"AOA Prerequisite": "Must be authorised by Articles", "Voting Rights": "NO Voting Rights on Calls-in-Advance (Sec 50(2))", "Interest Table F": "Up to 12% p.a. even without profit"}, "ICAI Exam Classic: Giving proportional voting rights to a shareholder who voluntarily paid Rs. 50L as Calls-in-Advance! Sec 50(2) STRICTLY BARS voting rights on advance calls.", "SEC 50 = AOA Allows Advance Calls, Interest Yes (12% Table F), VOTING NO!", "HIGH"),
        ("51", "Payment of Dividend in Proportion to Amount Paid-up", "A company may, IF SO AUTHORISED BY ITS ARTICLES, pay dividends in **proportion to the amount paid-up** on each share (otherwise dividend is paid on nominal value!).", {"Default vs AOA": "Without AOA authority: Nominal Value; With AOA: Pro-rata Paid-up Value"}, "Paying pro-rata dividend automatically without checking whether the Articles of Association specifically authorise it!", "SEC 51 = Pro-Rata Dividend ONLY If Articles Authorise!", "MEDIUM"),
        ("57", "Punishment for Personation of Shareholder", "Deceitfully personating an owner of shares/interest/share warrant and thereby obtaining/attempting to obtain shares or receive money due to true owner: Imprisonment **1 year to 3 years** AND Fine **Rs. 1 Lakh to Rs. 5 Lakhs**.", {"Jail": "1 to 3 Years", "Fine": "Rs. 1 Lakh to Rs. 5 Lakhs"}, "Confusing Sec 57 penalty (1-3 yrs / 1L-5L) with Sec 38 IPO personation (Sec 447).", "SEC 57 = Fake Shareholder Impersonation: 1-3 Yrs Jail + 1L-5L Fine!", "LOW"),
        ("58", "Refusal of Registration and Appeal Against Refusal", "Sec 58(1) Private Co: Refusal of transfer/transmission -> send written notice with reasons within **30 days** of delivery of instrument. Transferee may appeal to Tribunal (NCLT) within **30 days** of notice receipt (or **60 days** from delivery if no notice sent).\nSec 58(3)-(4) Public Co: Securities are FREELY TRANSFERABLE; refusal ONLY on 'sufficient cause' -> appeal to NCLT within **60 days** of refusal notice (or **90 days** if no notice).", {"Private Co Windows": "Notice 30d | Appeal: 30d (notice) / 60d (silence)", "Public Co Windows": "Notice 30d | Appeal: 60d (notice) / 90d (silence)", "Default Penalty": "1-3 yrs jail + Rs. 1L-5L fine"}, "ICAI Number Swap Trap: Mixing **30/60** days (Private Company appeals) with **60/90** days (Public Company appeals) or claiming Public Company can refuse share transfers for personal dislike without 'sufficient cause'!", "SEC 58 = Appeal NCLT: Private 30/60 Days, Public 60/90 Days! Free Transfer in Public Co!", "HIGH"),
        ("59", "Rectification of Register of Members", "If name is entered or omitted without sufficient cause, or unnecessary delay occurs in registering transfer/transmission, aggrieved person/member/company may apply to **NCLT** (or foreign competent court for foreign register) for rectification. Transfer of voting rights on shares pending rectification is unrestricted unless NCLT suspends.", {"Forum": "NCLT (National Company Law Tribunal)", "Foreign Register": "Competent Foreign Court outside India"}, "Assuming Civil Courts can rectify register of members — Sec 59 confers exclusive jurisdiction on NCLT (Civil Court barred u/s 430).", "SEC 59 = Wrong Name In/Out of Register -> NCLT Rectifies!", "MEDIUM"),
        ("60", "Publication of Authorised, Subscribed and Paid-up Capital", "Whenever any notice, advertisement or official publication (letterhead, business letters, order forms) contains a statement of the **Authorised Capital**, it MUST also state in **equally conspicuous position and characters** the **Subscribed Capital and Paid-up Capital**! Default: Co Rs. 10,000 + Officer Rs. 5,000.", {"Equal Prominence Rule": "Authorised Capital mentioned => Must print Subscribed & Paid-up equally prominently", "Penalty": "Co Rs. 10,000 | Officer Rs. 5,000"}, "Printing huge Authorised Capital in bold headline to mislead creditors while hiding small Paid-up Capital in tiny footer — MUST be equally conspicuous!", "SEC 60 = Mention Authorised -> Print Subscribed & Paid-up EQUALLY Bold (10K / 5K)!", "MEDIUM"),
        ("61", "Power of Limited Company to Alter its Share Capital", "A limited company with share capital, IF AUTHORISED BY ITS ARTICLES, may alter MOA capital clause by **Ordinary Resolution** in GM to: (a) increase authorised capital; (b) consolidate/divide into larger shares (NCLT approval needed ONLY if voting % changes!); (c) convert fully paid shares <-> stock; (d) sub-divide shares into smaller denomination; (e) cancel un-taken shares (NOTE: cancellation u/s 61(1)(e) is NOT a Sec 66 capital reduction!). File **Form SH-7** u/s 64 within 30 days.", {"Resolution": "Ordinary Resolution (IF AOA authorises)", "NCLT Approval": "ONLY when consolidation/division alters voting %", "Cancellation u/s 61(1)(e)": "NOT a Sec 66 Reduction of Capital"}, "ICAI Traps: (1) Thinking Alteration of Capital u/s 61 needs Special Resolution (it needs ONLY **Ordinary Resolution** if AOA authorises!); (2) Confusing cancellation of unissued/un-taken shares u/s 61(1)(e) with Reduction of Capital u/s 66!", "SEC 61 = Alter Capital by OR (if AOA allows): Increase, Consolidate, Stock, Sub-divide, Cancel Un-taken (NOT Sec 66)!", "HIGH"),
        ("64", "Notice to be Given to Registrar for Alteration of Share Capital", "Company must file notice with ROC in **Form SH-7** (with altered MOA) within **30 DAYS** of: (a) alteration u/s 61(1); (b) increase in share capital by CG loan conversion order u/s 62(4); (c) redemption of preference shares! Penalty: Rs. 500/day up to Rs. 5L (Company) / Rs. 1L (Officer).", {"Form": "Form SH-7", "Deadline": "Within 30 Days of Alteration / Redemption / Order", "Penalty": "Rs. 500/day (Max Co Rs. 5L / Officer Rs. 1L)"}, "Forgetting that even **Redemption of Preference Shares** requires filing **SH-7 within 30 days** u/s 64!", "SEC 64 = File SH-7 in 30 Days on Alteration, Govt Conversion, OR Pref Redemption!", "MEDIUM"),
        ("65", "Unlimited Company to Provide for Reserve Share Capital on Conversion into Limited Co", "An unlimited company converting into limited company u/s 18 may: (a) increase nominal amount of each share provided uncalled increase is callable ONLY on winding up; or (b) provide that specified portion of uncalled share capital shall NOT be called up except in event/purposes of winding up (Reserve Capital).", {"Reserve Capital Usage": "Callable ONLY during Winding Up"}, "Confusing **Reserve Capital (Sec 65)** (uncalled capital locked till winding up; CANNOT be charged/pledged!) with **Capital Reserve** (accounting capital profit).", "SEC 65 = Emergency Locked Capital: Untouchable Until Winding Up!", "LOW"),
        ("67", "Restrictions on Purchase by Company or Giving of Loans by it for Purchase of Its Own Shares", "Sec 67(1): No company limited by shares/guarantee with share capital can buy its own shares (except Sec 66 reduction / Sec 68 buyback). Sec 67(2): No **Public Company** shall give loan, guarantee, or financial assistance directly/indirectly for purchasing/subscribing to shares of itself or its holding company.\nEXCEPTIONS [Sec 67(3)]: (a) Lending by Banking company in ordinary course; (b) Trust scheme approved by **Special Resolution** for employees (other than directors/KMP); (c) Loans to bona fide employees (other than directors/KMP) up to **6 months' salary/wages** for buying fully paid shares.", {"Applies to Sec 67(2)": "PUBLIC Companies ONLY (Private Co exempt subject to conditions!)", "Employee Loan Cap": "Max 6 Months Salary (Excludes Directors & KMP)"}, "ICAI Traps: (1) Applying Sec 67(2) financial assistance prohibition to an independent **Private Company** (private companies can grant financial assistance unless subject to special restrictions/holding public co rules!); (2) Allowing KMP/Directors to get the 6-month salary share loan u/s 67(3)(c) — they are EXPLICITLY EXCLUDED!", "SEC 67 = Public Co Cannot Finance Own Shares! Exceptions: Bank Course, SR Trust, Employee <=6 Months Salary (NO Dir/KMP)!", "HIGH"),
        ("69", "Transfer of Certain Sums to Capital Redemption Reserve Account (CRR)", "When a company purchases its own shares out of Free Reserves or Securities Premium Account u/s 68, a sum equal to the **nominal value of shares so purchased** MUST be transferred to **Capital Redemption Reserve (CRR)** Account (details disclosed in Balance Sheet). CRR can ONLY be applied to pay up unissued shares as **fully paid bonus shares**!", {"Amount Transferred": "Nominal (Face) Value of Shares Bought Back out of FR/SP", "Permitted Use of CRR": "ONLY Fully Paid Bonus Shares"}, "ICAI Numerical Trap: Transferring the **Buy-back Price (market price)** to CRR instead of ONLY the **Nominal / Face Value** of shares bought back!", "SEC 69 = Transfer NOMINAL Value (out of FR/SP) to CRR -> Bonus Shares ONLY!", "HIGH"),
        ("70", "Prohibition for Buy-back in Certain Circumstances", "No company shall directly/indirectly buy back its shares: (1) through ANY subsidiary company (incl. own subsidiaries); (2) through any investment company or group of investment companies; (3) IF ANY DEFAULT subsists in repayment of deposits/interest, redemption of debentures/preference shares, payment of dividend, or term loan/interest to bank/PFI — PROVIDED buy-back IS permitted after expiry of **3 YEARS** from the date default has ceased to subsist! Also barred if Sec 92, 123, 127, 129 non-compliant.", {"Prohibited Channels": "Subsidiary Co / Investment Co / Group of Inv Cos", "Default Cooling Period": "3 Years AFTER Default is Remedied"}, "Forgetting the exact **3-year cooling period** after default repayment, or letting a company default on Sec 92 (Annual Return) or Sec 129 (FS) perform a buy-back!", "SEC 70 = NO Buyback via Sub/InvCo or Defaulters (Wait 3 Years Post-Cure; Zero 92/123/127/129 Defaults)!", "HIGH"),
        ("72", "Power to Nominate", "Every holder of securities may nominate any person in **Form SH-13** to whom securities shall vest upon death. If joint holders exist, all joint holders must sign together; nominee gets rights ONLY upon death of **ALL joint holders**. Minor can be nominee (appoint another person during minority).", {"Form": "Form SH-13 (Nomination) / SH-14 (Cancel/Vary)", "Joint Holding Rule": "Vesting happens ONLY after death of ALL joint holders"}, "Letting nominee claim shares upon the death of JUST ONE joint holder — right survives to surviving joint holders FIRST; nominee vests ONLY after ALL joint holders pass away!", "SEC 72 = SH-13 Nominee Gets Shares ONLY When Last Joint Holder Passes!", "MEDIUM"),

        # --- CHAPTER V (Sec 73 to 76A) ---
        ("74", "Repayment of Deposits, etc., Accepted Before Commencement of This Act", "Deposits accepted before 01-04-2014 remaining unpaid: file statement in **DPT-4** within 3 months and repay within **3 years** from commencement or due date whichever is earlier (unless NCLT extends on hardship). Default attracts Sec 74(3) penalty: Co Rs. 1 Crore to Rs. 10 Crore + Officer up to 7 years jail &/or Rs. 25L to Rs. 2 Crore fine.", {"Statement Form": "Form DPT-4", "Repayment Window": "3 Years from 01-04-2014 or Maturity (earlier)", "Officer Jail": "Up to 7 Years"}, "Confusing pre-Act deposit transition rules u/s 74 with post-Act deposit defaults u/s 76A.", "SEC 74 = Old Pre-2014 Deposits: DPT-4 & Clear in 3 Yrs (else 1-10 Cr / 7 Yrs Jail)!", "LOW"),
        ("75", "Damages for Fraud (Deposits)", "Where a company fails to repay deposit/interest u/s 74 within time and it is proved deposits were accepted with **intent to defraud depositors** or for any fraudulent purpose, every officer responsible is **personally responsible WITHOUT ANY LIMITATION OF LIABILITY** for all/any losses or damages incurred by depositors, in addition to Sec 74(3) & Sec 447.", {"Personal Liability": "UNLIMITED Personal Liability of Guilty Officers + Sec 447"}, "Missing that depositors themselves or any affected person can sue for unlimited damages u/s 75 independently of ROC prosecution!", "SEC 75 = Fraudulent Deposit Default = Unlimited Personal Liability to Depositors!", "MEDIUM"),

        # --- CHAPTER VI (Sec 77 to 87) ---
        ("79", "Section 77 to Apply in Certain Matters (Modification & Pre-Charged Property)", "Provisions of Section 77 relating to registration of charges ALSO apply to: (a) a company acquiring any property subject to a charge; OR (b) ANY modification in the terms or conditions or the extent or operation of any charge already registered (Form **CHG-1** within 30 days).", {"Covers": "Acquiring Charged Property + Modifying Existing Charge Terms", "Form": "Form CHG-1 (Modification / Acquisition)"}, "Assuming only brand-new charges require ROC filing u/s 77 — EVEN increasing loan limit, changing interest/security terms, or buying already-mortgaged assets triggers 30-day CHG-1 u/s 79!", "SEC 79 = Buy Mortgaged Asset OR Modify Charge Terms -> Register Again Like Sec 77!", "MEDIUM"),
        ("81", "Register of Charges to be Kept by Registrar", "Registrar maintains in **electronic MCA portal** a register of charges for EVERY company containing prescribed particulars; open to inspection by ANY person on payment of prescribed fees.", {"Location": "MCA Electronic Portal", "Inspection": "Any Person on Fee"}, "Confusing ROC's online register u/s 81 (open to ANY person) with the company's own register u/s 85.", "SEC 81 = ROC's Public E-Register of Charges!", "LOW"),
        ("83", "Power of Registrar to Make Entries of Satisfaction and Release in Absence of Intimation", "Registrar may, on satisfactory evidence (showing debt paid in full or property released/ceased to form part of company's property), enter memorandum of satisfaction in register of charges EVEN IF no intimation in CHG-4 was received from the company, and MUST inform affected parties within **30 DAYS** of making entry.", {"Trigger": "Evidence shown without company CHG-4", "Notice to Parties": "Within 30 Days of Entry"}, "Thinking ROC cannot record satisfaction u/s 83 if the borrower company fails to cooperate — lender/evidence suffices!", "SEC 83 = ROC Unilaterally Marks Charge Satisfied on Proof & Notifies in 30 Days!", "MEDIUM"),
        ("84", "Intimation of Appointment of Receiver or Manager", "Any person obtaining court/Tribunal order or exercising instrument power to appoint a Receiver or Manager of company's property MUST give notice to Company & Registrar in **Form CHG-6** within **30 DAYS** from passing of order or making appointment (same 30-day notice when Receiver/Manager ceases to hold appointment).", {"Form": "Form CHG-6", "Window": "Within 30 Days of Appointment OR Cessation"}, "Missing that notice must be sent to BOTH the Company AND the Registrar within 30 days on both appointment and cessation.", "SEC 84 = Receiver Appointed or Leaves -> Notice in CHG-6 Within 30 Days!", "LOW"),
        ("85", "Company's Register of Charges", "Every company MUST keep at its **Registered Office** a Register of Charges in **Form CHG-7** (recording all fixed & floating charges) along with copies of instruments creating/modifying charges, preserved for **8 YEARS** from date of satisfaction! Inspection during business hours: **Free** for Members/Creditors; **Fee** (max Rs. 10/case) for any other person.", {"Form": "Form CHG-7 at Registered Office", "Preservation": "8 Years from Date of Satisfaction", "Inspection": "Members/Creditors FREE | Others: Fee"}, "ICAI Trap: Calculating the 8-year preservation period from date of **creation** — WRONG! Sec 85 requires **8 years from date of SATISFACTION of the charge**!", "SEC 85 = Keep CHG-7 at Office -> Preserve Instruments 8 Yrs From SATISFACTION (Free for Members/Creditors)!", "HIGH"),
        ("86", "Punishment for Contravention (Charges)", "Contravention of Chapter VI: **Company = Rs. 5,00,000** fine; **Every Officer in Default = Rs. 50,000** fine (Sec 86(1) fixed penalty post-2020 Amendment!). Willfully furnishing false/incorrect information or suppressing material info for ROC charge register attracts **Section 447** fraud liability!", {"Company Penalty": "INR 5,00,000", "Officer Penalty": "INR 50,000", "False Info": "Sec 447 Fraud Liability"}, "Writing pre-2020 imprisonment or percentage ranges instead of fixed **₹5 Lakh (Company) / ₹50,000 (Officer)**!", "SEC 86 = Charge Default Fixed Fine: Co ₹5L, Officer ₹50K (+ Sec 447 for Lies)!", "MEDIUM"),
        ("87", "Rectification by Central Government in Register of Charges", "Central Government (power delegated to **Regional Director** via Form **CHG-8**) may extend time for filing satisfaction/omission u/s 82 or order rectification of omission/misstatement in register of charges if omission was **accidental, due to inadvertence, or just & equitable**, and does not prejudice creditors/shareholders.", {"Authority": "Regional Director (delegated by CG) in Form CHG-8", "Scope": "Omission/Misstatement of Satisfaction OR Register Entry (NOT delayed charge creation beyond 120d!)"}, "CRITICAL TRAP: Since 2019 Amendment, **Sec 87 NO LONGER allows CG/RD condonation for delayed registration of NEW charges beyond 120 days u/s 77** — Sec 87 covers ONLY satisfaction delays (u/s 82) and omission/misstatement rectification!", "SEC 87 = RD Rectifies Misstatements / Satisfaction in CHG-8 (NO 120+ Day Excuse for Sec 77 Creation)!", "HIGH"),

        # --- CHAPTER VII (Sec 88 to 122) ---
        ("91", "Power to Close Register of Members or Debenture-Holders or Other Security Holders", "Company may close Register of Members / Debenture-holders / Security-holders after giving **at least 7 DAYS' PREVIOUS NOTICE** (or shorter period as SEBI specifies for listed cos) for an aggregate period NOT exceeding **45 DAYS in each year**, and NOT exceeding **30 DAYS at any one time**! Penalty: Rs. 5,000/day (capped at Rs. 1,00,000).", {"Prior Notice": "At least 7 Days (via Newspaper / Electronic)", "Max Per Stretch": "30 Days at any one time", "Max Aggregate/Year": "45 Days in a year", "Penalty": "Rs. 5,000/day max Rs. 1,00,000"}, "Allowing 45 continuous days at one stretch — maximum at ANY ONE TIME is **30 days**, aggregate in a year is **45 days**!", "SEC 91 = 7 Days Notice, Max 30 Days at Once, Max 45 Days/Year!", "HIGH"),
        ("94", "Place of Keeping and Inspection of Registers, Returns, etc.", "Registers u/s 88 and Annual Return u/s 92 kept at **Registered Office**. Proviso: May be kept at **any other place in India** where **> 1/10th (more than 10%)** of total members entered in Register reside, IF approved by **Special Resolution** passed in GM! Extracts/copies furnished within 7 days of request (fee max Rs. 10/page; inspection free for members/security holders, max Rs. 50/inspection for others). Annual return & MGT-7 preserved 8 yrs from filing date; Register of Members preserved PERMANENTLY!", {"Shifting Place Threshold": "> 10% (1/10th) of Members Reside There + Special Resolution", "Register of Members Life": "PERMANENT", "Annual Return Life": "8 Years from Filing Date"}, "ICAI Traps: (1) Thinking shifting register to another place in India needs only a Board Resolution — requires **Special Resolution** AND **> 10% member residence**! (Note: MGT-14 filing requirement was relaxed/Rule 15); (2) Confusing 8-year Annual Return retention with PERMANENT Register of Members!", "SEC 94 = >10% Members + SR to Shift Register! Register Lives Forever, Annual Return 8 Yrs!", "HIGH"),
        ("95", "Registers, etc., to be Evidence", "The registers, their indices and copies of annual returns maintained u/s 88 and 94 shall be **prima facie evidence** of any matter directed or authorised to be inserted therein by this Act.", {"Evidentiary Value": "Prima Facie Evidence (Rebuttable Presumption)"}, "Treating Register of Members as conclusive irrefutable evidence — it is **prima facie** (rebuttable u/s 59), NOT conclusive!", "SEC 95 = Registers = Prima Facie Evidence!", "LOW"),
        ("97", "Power of Tribunal to Call Annual General Meeting", "If default is made in holding AGM u/s 96, **Tribunal (NCLT)** may, on application of **ANY MEMBER** of the company, call or direct calling of AGM and give ancillary directions INCLUDING directing that **1 MEMBER present in person or by proxy** shall be deemed to constitute a meeting!", {"Applicant": "ANY Single Member", "Power": "Even 1 Member (Person or Proxy) = Valid AGM!"}, "Thinking Tribunal calls AGM suo motu or needs minimum 100 members to apply — ANY 1 member can apply u/s 97!", "SEC 97 = Co Misses AGM -> 1 Member Requests NCLT -> 1 Member Can Make Quorum!", "HIGH"),
        ("98", "Power of Tribunal to Call Meetings of Members, etc. (Other Than AGM)", "If for any reason it is **impracticable** to call or conduct a meeting of company **other than an AGM** (i.e. EGM), Tribunal may either **suo motu** OR on application of **any director or voting member** order a meeting; may direct **1 member present in person or proxy** to constitute a meeting.", {"Applicants": "Suo Motu by NCLT OR Any Director OR Any Voting Member", "Quorum Override": "Can fix 1 Member (Person or Proxy)"}, "ICAI Distinction: Under Sec 97 (AGM), NCLT acts ONLY on member's application (NOT suo motu or director). Under Sec 98 (EGM), NCLT CAN act **suo motu** OR on **Director/Member** application!", "SEC 98 = EGM Stuck -> NCLT Suo Motu / Director / Member -> 1 Person Quorum!", "HIGH"),
        ("99", "Punishment for Default in Complying with Sections 96 to 98", "Default in holding AGM u/s 96 or complying with NCLT directions u/s 97/98: Company AND every officer in default punishable with fine up to **Rs. 1,00,000** PLUS continuing default fine up to **Rs. 5,000 per day**.", {"Base Fine": "Up to INR 1,00,000 (Co & Officer)", "Continuing Default": "Up to INR 5,000 per day"}, "Confusing daily continuing fine (`5,000/day`) with one-time defaults elsewhere.", "SEC 99 = No AGM/NCLT Default = Up to 1 Lakh + 5,000/day!", "LOW"),
        ("104", "Chairman of Meetings", "Unless AOA provides otherwise, members **personally present** at the meeting shall elect one of themselves to be Chairman thereof on a **show of hands**. If a poll is demanded on election of Chairman, it is taken forthwith and Chairman elected on show of hands presides until poll decides (new Chairman if elected takes over for remainder of meeting).", {"Default Election": "Members Personally Present by Show of Hands", "If Poll Demanded": "Taken Forthwith"}, "Letting a Proxy elect the Chairman u/s 104(1) — only members **personally present** elect the Chairman by show of hands!", "SEC 104 = Present Members Pick Chairman by Hands (Check AOA First)!", "MEDIUM"),
        ("106", "Restriction on Voting Rights", "Company shall NOT prohibit any member from voting EXCEPT on grounds expressly allowed by Sec 106(1): (a) **Calls or other sums presently payable** by him have NOT been paid; OR (b) Company has exercised any **right of lien** on such shares! A company CANNOT restrict voting rights on any other ground (e.g., minimum holding period of 1 year in AOA is VOID u/s 106(2)!). On poll, member with multiple votes need not cast all votes the same way!", {"Valid Grounds Only": "Unpaid Calls/Sums OR Exercised Lien on Shares", "Banned Ground": "Minimum Holding Duration / Non-Payment of Uncalled Capital", "Split Voting": "Permitted on Poll (Sec 106(3))"}, "ICAI Exam Classic: AOA clause barring a new shareholder from voting unless shares were held for >= 1 year — **COMPLETELY VOID** under Sec 106(2)! Only unpaid calls or lien can pause voting!", "SEC 106 = Block Vote ONLY for Unpaid Calls or Lien! Split Vote Allowed on Poll!", "HIGH"),
        ("107", "Voting by Show of Hands", "At any general meeting, a resolution put to vote shall, **UNLESS A POLL IS DEMANDED u/s 109 OR VOTING IS CARRIED OUT ELECTRONICALLY**, be decided on a **show of hands** (1 person = 1 vote). Chairman's declaration of result & entry in minutes is conclusive evidence.", {"Principle": "1 Member Personally Present = 1 Vote (No Proxy Voting on Hands)"}, "Allowing Proxies to vote on a Show of Hands u/s 107 — Proxies can ONLY vote on a **Poll**!", "SEC 107 = Show of Hands = 1 Head, 1 Vote (NO Proxies, NO E-Voting Conflict)!", "LOW"),
        ("109", "Demand for Poll", "Before or on declaration of result on show of hands, Chairman may order poll suo motu AND **MUST** order poll if demanded by: (a) Co having share capital -> members present in person/proxy holding >= **1/10th (10%) total voting power** OR paid-up capital >= **Rs. 5,00,000**; (b) Other companies -> >= **1/10th total voting power**. Poll on adjournment/election of Chairman taken **forthwith**; on any other question within **48 HOURS** of demand! Proxies CAN demand & vote on poll; demand can be withdrawn anytime before poll!", {"Share Capital Threshold": ">= 10% Voting Power OR >= Rs. 5,00,000 Paid-Up Shares", "Deadline (Chairman / Adjournment)": "Forthwith (Immediately)", "Deadline (Other Matters)": "Within 48 Hours"}, "ICAI Traps: (1) Thinking a Proxy CANNOT join in demanding a poll — Sec 109(1) EXPLICITLY allows members present **in person OR by proxy** to demand poll; (2) Allowing 48 hours for Chairman-election poll (it MUST be held **forthwith**!).", "SEC 109 = 10% Vote OR 5 Lakh Paid-Up Demands Poll! Immediate for Chair/Adjourn, 48 Hrs Otherwise!", "HIGH"),
        ("111", "Circulation of Members' Resolution", "On written requisition by specified number of members (Sec 100 eligible requisitionists: **10% paid-up voting capital** or **10% voting power**), company MUST give notice of proposed resolution and circulate a **<= 1,000 word statement** to members. Deposit reasonable sum >= **6 weeks before** meeting (or 2 weeks before for simple statement circulation). NCLT/CG may exempt defamatory/publicity abuse statements.", {"Statement Cap": "1,000 Words Max", "Requisition Lead Time": "6 Weeks (Resolution) | 2 Weeks (Statement)", "Requisitionist Floor": "1/10th Voting Capital / Power"}, "Confusing the 6-week advance requisition lead time for new member resolutions with 2 weeks for statements on already-notified business!", "SEC 111 = 10% Members Circulate <=1,000-Word Note (6 Wks Resolution / 2 Wks Statement)!", "MEDIUM"),
        ("112", "Representation of President and Governors in Meetings", "President of India or Governor of a State, if a member of a company, may appoint any person to act as his representative at any GM; such representative is **deemed to be a member PERSONALLY PRESENT** (counts in quorum, can vote on show of hands, demand poll, and appoint proxy!).", {"Legal Status": "Deemed Member PERSONALLY Present (Full Rights incl. Proxy Appointment!)"}, "Treating Governor's/President's nominee u/s 112 as an ordinary proxy who cannot count in quorum or speak — Sec 112 representative is a **deemed member personally present**!", "SEC 112 = President/Governor Rep = Deemed Personally Present (Quorum + Hands + Appoint Proxy)!", "MEDIUM"),
        ("113", "Representation of Corporations at Meeting of Companies and of Creditors", "A **body corporate** (wherever incorporated), if a member or creditor of a company, may by **Board/governing resolution** authorise any person to act as its representative at any member or creditor meeting; authorised person holds the **same powers as individual member** including voting by proxy and counting in **Quorum** as personally present!", {"Instrument": "Board / Governing Body Resolution", "Status": "Counts in Quorum, Votes by Hands/Poll, Can Appoint Proxy"}, "ICAI Favorite: Checking quorum with 3 individual members + 2 corporate Board-resolution reps in a public co (need 5!) -> YES, corporate reps u/s 113 COUNT toward quorum!", "SEC 113 = Body Corp Sends Rep via Board Resolution -> Counts in Quorum!", "HIGH"),
        ("115", "Resolutions Requiring Special Notice", "Where special notice is required by Act (Sec 140(4) auditor removal/other than retiring, Sec 169 director removal) or AOA: Notice of intention must be given to company by members holding >= **1% of total voting power** OR paid-up shares >= **Rs. 5,00,000** **not earlier than 3 months** and at least **14 CLEAR DAYS before** the meeting! Company must forward notice to members at least **7 clear days** before meeting (or publish in newspapers 7 days prior if impracticable).", {"Mover Eligibility": ">= 1% Total Voting Power OR >= Rs. 5,00,000 Paid-Up Shares", "Notice to Company Window": "Max 3 Months Before & Min 14 Clear Days Before GM", "Notice by Company to Members": "At least 7 Clear Days Before GM"}, "ICAI Double Trap: Confusing Special **Resolution** (75% majority) with Special **Notice** (14-day advance requisition by 1% / Rs. 5L movers -> decision usually by **Ordinary Resolution**!), or swapping 14 days (member -> co) vs 7 days (co -> members)!", "SEC 115 = Special NOTICE != Special Resolution! 1% or 5L Moves It (14 Days -> Co -> 7 Days -> All)!", "HIGH"),
        ("116", "Resolutions Passed at Adjourned Meeting", "Where a resolution is passed at an adjourned meeting of (a) a company, (b) holders of any class of shares, or (c) Board of Directors, the resolution shall be treated as having been passed on the **DATE ON WHICH IT WAS ACTUALLY PASSED**, and NOT on any earlier original meeting date!", {"Effective Date": "ACTUAL Date of Passing at Adjourned Meeting (NOT Original Meeting Date)"}, "Exam Question Trap: Computing MGT-14's 30-day filing deadline from the original adjourned meeting date instead of the **actual adjourned date on which resolution passed**!", "SEC 116 = Resolution Born on ACTUAL Pass Date (Not Original Postponed Date)!", "HIGH"),
        ("117", "Resolutions and Agreements to be Filed (Form MGT-14)", "Copy of every specified resolution/agreement (ALL **Special Resolutions**, resolutions agreed by all members, Board resolutions for MD appointment/re-appointment, Sec 179(3) Board resolutions — *exempt for Banking/NBFC/Housing Finance in ordinary course*, Sec 180, voluntary winding up) MUST be filed with ROC in **Form MGT-14 within 30 DAYS** of passing! Private Companies are **exempt** from filing Sec 179(3) Board resolutions! Default penalty: Co Rs. 10,000 + Rs. 100/day (max Rs. 2L); Officer Rs. 10,000 + Rs. 100/day (max Rs. 50K).", {"Form": "Form MGT-14", "Filing Window": "Within 30 Days of Passing", "Private Co Exemption": "Exempt from filing Sec 179(3) Board Resolutions!"}, "ICAI Traps: (1) Claiming Private Companies must file Sec 179(3) Board resolutions in MGT-14 (EXEMPT since 2015 Notification!); (2) Claiming ALL Ordinary Resolutions require MGT-14 — only specific resolutions listed in Sec 117(3) do!", "SEC 117 = MGT-14 in 30 Days for Every SR & Sec 179(3) (Private Co Exempt from 179(3))!", "HIGH"),
        ("119", "Inspection of Minute-Books of General Meeting", "GM minute-books kept at **Registered Office**, open to inspection of **ANY MEMBER without charge** during business hours (**>= 2 hours daily** per AOA/GM). Member entitled to copy within **7 WORKING DAYS** of request (fee max **Rs. 10/page**, soft copy of past 3 FYs FREE!). Default penalty: Co Rs. 25,000 + Officer Rs. 5,000 per refusal; NCLT can compel immediate inspection!", {"Daily Inspection Minimum": "At least 2 Hours During Business Hours", "Member Inspection": "FREE of Charge", "Copy Supply": "Within 7 Working Days (<= Rs. 10/page)"}, "Allowing **NON-members** to inspect GM minute-books u/s 119 or letting Board Minutes be inspected by shareholders (shareholders can ONLY inspect **General Meeting** minutes, NEVER Board Minutes!).", "SEC 119 = GM Minutes Open 2+ Hrs Free to Members (Copy in 7 Working Days; NO Board Minutes)!", "HIGH"),
        ("120", "Maintenance and Inspection of Documents in Electronic Form", "Any document, record, register, minutes, etc., required/authorised to be kept or allowed to be inspected or copies given under this Act may be kept/inspected/given in **electronic form** (Rule 27: Mandatory for **listed companies** and companies having >= **1,000** shareholders/debenture holders/security holders!).", {"Mandatory E-Records Threshold": "Listed Cos OR >= 1,000 Security Holders (Rule 27)"}, "Assuming small unlisted companies with 50 members are barred from electronic registers or legally forced into e-registers.", "SEC 120 = E-Registers Allowed for All, Mandatory if Listed or >=1,000 Security Holders!", "LOW"),
        ("121", "Report on Annual General Meeting (Listed Public Company — MGT-15)", "Every **listed public company** MUST prepare a report on each AGM (confirming convening, holding & conducting per Act/Rules) and file it with ROC in **Form MGT-15** within **30 DAYS of the conclusion of the AGM**! Default penalty: Co Rs. 1,00,000 + Rs. 500/day (max Rs. 5L); Officer Rs. 25,000 + Rs. 500/day (max Rs. 1L).", {"Applicability": "Listed Public Companies ONLY", "Form": "Form MGT-15", "Deadline": "Within 30 Days of Conclusion of AGM"}, "Applying Form MGT-15 filing to unlisted public or private companies — ONLY **listed public companies** file MGT-15!", "SEC 121 = Listed Public Co Only: File AGM Report MGT-15 in 30 Days!", "MEDIUM"),
        ("122", "Applicability of This Chapter to One Person Company (OPC)", "Sections **98 and 100 to 111** (NCLT meeting, EGM, notice, quorum, chairman, proxy, voting restrictions, poll, e-voting, postal ballot) DO NOT APPLY to an OPC. An OPC passes GM resolutions simply by the sole member **communicating to the company, entering into the Minute-Book (u/s 118), and signing & dating it** — that date is deemed the date of meeting! (Same for 1-director OPC Board business!)", {"Exempted Sections": "Sec 98 & 100 to 111 (Plus OPC needs NO AGM u/s 96(1)!)", "Deemed Passing": "Sole Member Communicates -> Signed & Dated in Minute-Book"}, "Checking whether a single-member OPC needs a 21-day notice or quorum of 2 — Sec 122 deems sole member's signed & dated minute-book entry a valid GM!", "SEC 122 = OPC Exempt from 96 & 98,100-111: Sign & Date Minutes = Resolution Passed!", "HIGH"),

        # --- CHAPTER IX (Sec 128 to 138) ---
        ("132", "Constitution of National Financial Reporting Authority (NFRA)", "Central Govt constitutes **NFRA** to oversee auditing/accounting quality. Rules (Rule 3): Jurisdiction covers Listed cos, Insurance/Banking/Electricity cos, and Unlisted Public cos with Paid-up Capital >= **Rs. 500 Cr**, OR Turnover >= **Rs. 1,000 Cr**, OR Loans/Debentures/Deposits >= **Rs. 500 Cr**! Powers: Investigate professional/other misconduct of CAs/firms (NO other body can investigate once NFRA initiates!). Penalties: Individual CA: **Rs. 1 Lakh to 5x fees received** + debarment **6 months to 10 years**; Firm: **Rs. 5 Lakhs to 10x fees received** + debarment **6 months to 10 years**! Appeal lies to **NCLAT**.", {"Unlisted Public Thresholds": "Cap >= 500 Cr OR Turnover >= 1000 Cr OR Loans/Dep >= 500 Cr", "Individual CA Penalty": "1L to 5x Fees + Debar 6m-10 yrs", "Firm Penalty": "5L to 10x Fees + Debar 6m-10 yrs", "Appeal": "NCLAT"}, "ICAI Traps: (1) Thinking ICAI Disciplinary Committee can concurrently investigate a Big-4 audit case after NFRA takes cognizance — Sec 132(4) EXPRESSLY BARS any other institute from initiating/continuing proceedings! (2) Confusing individual 5x multiplier vs firm 10x multiplier!", "SEC 132 = NFRA Watchdog (500/1000/500): Individual 1L-5x, Firm 5L-10x, 6m-10yr Ban, NCLAT Appeal!", "HIGH"),
        ("133", "Central Government to Prescribe Accounting Standards", "Central Government may prescribe the standards of accounting or any addendum thereto, as recommended by **ICAI**, in consultation with and after examination of the recommendations made by **NFRA**.", {"Flow": "ICAI Recommends -> NFRA Examines -> Central Govt Notifies Rules (AS / Ind AS)"}, "Forgetting the mandatory two-stage statutory channel: ICAI recommends -> NFRA examines -> CG notifies.", "SEC 133 = Accounting Standards Formula: ICAI -> NFRA -> Central Govt Notification!", "LOW"),

        # --- CHAPTER X (Sec 139 to 148) ---
        ("146", "Auditors to Attend General Meeting", "All notices of, and other communications relating to, any general meeting MUST be forwarded to the auditor of the company, AND the auditor SHALL, **unless otherwise exempted by the company**, attend either by himself or through his **authorised representative (who MUST also be qualified to be an auditor!)** any general meeting and shall have right to be heard on any part of business concerning him as auditor.", {"Representative Qualification": "MUST be qualified as Auditor (Practicing CA)", "Notice Mandatory": "YES — Every GM notice must go to Auditor", "Attendance Duty": "Mandatory unless exempted by company"}, "ICAI Exam Classic: Can a CA audit firm send an **articled clerk / semi-qualified audit manager** (not a practicing CA) to attend the AGM u/s 146? NO — the authorised representative MUST himself be **qualified to be an auditor**!", "SEC 146 = Auditor Must Get Notice & Attend GM (Rep MUST Be Qualified CA Unless Exempt)!", "HIGH"),
        ("147", "Punishment for Contravention (Audit & Auditors Sec 139 to 146)", "Non-compliance with Sec 139-146:\n- Company: **Rs. 25,000 to Rs. 5,00,000**; Officer in Default: **Rs. 10,000 to Rs. 1,00,000** (imprisonment omitted post-2020).\n- Auditor contravening Sec 139, 144 or 145: **Rs. 25,000 to Rs. 5,00,000 OR 4x remuneration** whichever is less. If knowing/willful with intent to deceive Co/shareholders/creditors/tax: Imprisonment up to **1 year** + Fine **Rs. 50,000 to Rs. 25,00,000 OR 8x remuneration** whichever is less + **Refund remuneration** + pay **damages** for loss!\n- Audit Firm joint liability [Sec 147(5)]: Partner(s) who acted fraudulently are **jointly and severally** liable criminally & civilly along with the Firm (for civil damages; criminal jail applies ONLY to concerned fraudulent partner(s)!).", {"Normal Auditor Fine": "25K to 5L or 4x Fee (whichever less)", "Intentional Fraud": "Up to 1 Yr Jail + 50K to 25L or 8x Fee + Refund + Damages", "Company / Officer": "Co: 25K-5L | Officer: 10K-1L"}, "ICAI Traps: (1) Including **Sec 143(12) fraud failure** penalty under Sec 147 (Sec 143(15) has its own 5L/1L penalty; Sec 147(2) covers **Sec 139, 144, 145** + Rule checks); (2) Making non-guilty partners face **criminal imprisonment** in an audit firm — ONLY civil liability is joint & several for firm!", "SEC 147 = 4x Unintentional (25K-5L), 8x Intentional + 1Yr Jail + Refund! Civil Shared, Jail Only on Guilty Partner!", "HIGH"),

        # --- NEW CHAPTER XV: CHAPTER XXII FOREIGN COMPANIES (Sec 379 to 393A) ---
        ("379", "Application of Act to Foreign Companies", "Sections **380 to 386 and 392 & 393** apply to ALL foreign companies (Sec 2(42)). **PROVISO [Sec 379(2)] — The 50% Rule**: Where **>= 50% of paid-up share capital** (equity + preference, or either!) of a foreign company is held by **one or more Indian citizens** OR **one or more Indian companies/bodies corporate** (singly or in aggregate), such foreign company MUST comply with the provisions of Chapter XXII AND **such other provisions of this Act as may be prescribed** as if it were a **company incorporated in India**!", {"Shareholding Trigger": ">= 50% Paid-up Capital (Equity OR Pref OR Both) held by Indian Citizens/Cos", "Effect": "Treated like Indian Co for prescribed provisions of Companies Act 2013"}, "ICAI Numerical Trap: Checking ONLY equity shares for the 50% Indian holding trigger — Sec 379(2) says **paid-up share capital, whether equity or preference or partly equity and partly preference**!", "SEC 379 = Foreign Co >=50% Owned by Indians (Eq+Pref) -> Treated as Indian Co!", "HIGH"),
        ("380", "Documents, etc., to be Delivered to Registrar by Foreign Companies", "Every foreign company establishing a place of business in India MUST within **30 DAYS** deliver to **ROC (New Delhi)** in **Form FC-1** (authenticated English translation if foreign language): charter/statutes/MOA/AOA, full address of principal office, list of directors & secretary, name/address of resident Indian person(s) authorised to accept legal notice, Indian principal place of business, particulars of prior business places, and declaration that no director/rep is debarred.\nAny **ALTERATION** in delivered documents must be filed in **Form FC-2** within **30 DAYS** of alteration!", {"Initial Filing": "Form FC-1 within 30 Days of Establishment -> ROC New Delhi", "Alteration Filing": "Form FC-2 within 30 Days of Change"}, "ICAI Traps: (1) Filing FC-1 with state ROC instead of **Registrar at New Delhi** (Rule 3/8); (2) Missing that electronic mode (virtual server/e-commerce even without physical brick-and-mortar branch u/s 2(42)) ALSO triggers FC-1 within 30 days!", "SEC 380 = Land in India -> FC-1 to Delhi ROC in 30 Days; Change -> FC-2 in 30 Days!", "HIGH"),
        ("381", "Accounts of Foreign Company", "Every foreign company MUST every calendar/financial year prepare a Balance Sheet and P&L Account containing prescribed particulars (Schedule III format for Indian operations + global audited accounts with **certified English translation**) and deliver copies to ROC in **Form FC-3** within **6 MONTHS** of close of financial year (ROC may extend up to **3 months** for special reasons!). Audit of Indian business accounts must be done by a **Practicing Chartered Accountant in India** (or firm/LLP of CAs).", {"Form": "Form FC-3 (with Indian CA Audit Report + List of Places of Business)", "Deadline": "Within 6 Months of FY End (Max +3 Months ROC Extension)"}, "ICAI Traps: (1) Thinking Indian operations accounts of a foreign company can be audited solely by a **US CPA / UK Chartered Accountant** — Rule 5 STRICTLY requires audit by a **Practicing Chartered Accountant in India**; (2) Filing within 30 days of AGM instead of **6 months from FY close**!", "SEC 381 = FC-3 Within 6 Months (+3 Max) Audited by INDIAN CA!", "HIGH"),
        ("382", "Display of Name, etc., of Foreign Company", "Foreign company must: (a) conspicuously exhibit its name and country of incorporation outside every Indian office/place of business in **English AND local vernacular letters**; (b) state same + whether **liability of members is limited** on all bill-heads, letter paper, notices, advertisements & official publications (in English).", {"Language Rules": "Nameplate: English + Local Vernacular | Stationery/Prospectus: English", "Mandatory Disclosures": "Name + Country of Incorporation + Limited Liability Fact"}, "Forgetting **vernacular (local language)** requirement applies ONLY to the office nameplate, whereas **limited liability** status must appear on stationery/prospectus in English.", "SEC 382 = Foreign Board: English + Local Language! Stationery: English + Limited Liability Notice!", "MEDIUM"),
        ("383", "Service on Foreign Company", "Any process, notice, or document is deemed sufficiently served on a foreign company if addressed to the **authorised person whose name & address was delivered to ROC u/s 380** and left at/sent by post or electronic mode to that address. Even if the foreign company defaults in appointing/updating or the person refuses/dies, leaving it at/posting to **any place of business established by it in India** is valid service!", {"Valid Service": "Authorised Person u/s 380 OR Any Indian Place of Business if Default"}, "Thinking a foreign company can dodge Indian court summons by withdrawing its resident representative without notifying ROC u/s 380.", "SEC 383 = Serve Notice to FC-1 Rep OR Any Indian Office!", "LOW"),
        ("384", "Debentures, Annual Return, Registration of Charges, Books of Account & Inspection", "Mutatis mutandis applies to foreign companies: (1) **Section 71** (Debentures); (2) **Section 92** Annual Return -> file in **Form FC-4** within **60 DAYS** from last day of financial year; (3) **Section 135** (CSR — applies if foreign company Indian operations breach CSR thresholds!); (4) **Chapter VI** (Registration of Charges on Indian properties); (5) **Chapter IX (Sec 128)** Books of Account relating to **monies received/expended, sales/purchases & assets/liabilities in India**; (6) Section **159-162 / 206-229** Inspection/Inquiry!", {"Annual Return Form & Window": "Form FC-4 within 60 Days of FY Close", "Books u/s 128": "Kept at Indian Principal Place of Business (Indian Operations)", "CSR u/s 135": "Applies to Foreign Company's Indian Business!"}, "ICAI Exam Classic: (1) Thinking CSR (Sec 135) applies ONLY to Indian domestic companies — **Sec 384/CSR Rules apply Sec 135 to Foreign Companies having branch/project offices in India**! (2) Mixing **FC-3** (6 months Accounts) with **FC-4** (60 days Annual Return)!", "SEC 384 = Foreign Co Must Do: 71 Deb, FC-4 in 60 Days, 135 CSR, Ch VI Charges, Sec 128 Indian Books!", "HIGH"),
        ("385", "Fee for Registration of Documents", "A foreign company shall pay to the Registrar such fee for registering any document required to be registered under Chapter XXII as may be prescribed (per Companies (Registration of Foreign Companies) Rules, 2014 fee table).", {"Rule": "Rule 8 & Registration Offices/Fees Rules"}, "Assuming foreign companies enjoy Indian small company reduced fee slabs — foreign companies follow separate Rule fee schedule.", "SEC 385 = Foreign Co Statutory Filing Fees to ROC New Delhi!", "LOW"),
        ("386", "Interpretation (Chapter XXII Definitions)", "For Sections 379-385: (a) **'Certified'** means certified in prescribed manner to be a true copy or correct translation; (b) **'Director'** includes any person per whose directions/instructions Board is accustomed to act (Shadow Director included!); (c) **'Place of business'** includes a **share transfer or registration office**.", {"Includes in Place of Business": "Share Transfer / Share Registration Office + Electronic Mode u/s 2(42)"}, "ICAI Trap: Treating a mere share-registration desk or Indian electronic hosting as NOT constituting a 'place of business' u/s 386!", "SEC 386 = Foreign Co Definitions: Shadow Directors & Share Transfer Desk = Place of Business!", "MEDIUM"),
        ("387", "Dating of Prospectus & Particulars to be Contained Therein (Foreign Co)", "No person shall issue/circulate in India any prospectus offering securities of a company incorporated outside India unless prospectus is **dated and signed**, states company's **instrument of constitution, enactment, Indian address for inspection, date/country of incorporation, Indian business office**, and complies with Sec 26 disclosures!", {"Mandatory Rules": "Dated + Signed + Constitutional Info + Inspection Address in India + Sec 26 Disclosures", "Exemption": "Offer to existing members/debenture-holders or uniform securities already listed/dealt"}, "Thinking a foreign company issuing securities in India can omit Indian inspection address for its foreign charter.", "SEC 387 = Foreign IPO Prospectus Needs Date, Sign, Charter Inspection Address in India & Sec 26!", "MEDIUM"),
        ("388", "Provisions as to Expert's Consent and Allotment (Foreign Co Prospectus)", "No person shall issue in India a foreign company prospectus purporting to contain a statement by an expert UNLESS: (a) expert gave **written consent** and did not withdraw it before registration; AND (b) statement appears on prospectus saying expert gave and did not withdraw consent! 'Expert' carries same Sec 2(38) meaning (engineer, valuer, CA, CS, CWA, etc.).", {"Prerequisites": "Unwithdrawn Written Consent BEFORE ROC Delivery + Disclosure on Prospectus"}, "Issuing an Indian offer document quoting a foreign valuer/CA without prior unwithdrawn written consent u/s 388.", "SEC 388 = Foreign Prospectus Expert Consent Mirrors Domestic Sec 26(5)!", "LOW"),
        ("389", "Registration of Prospectus (Foreign Co)", "No person shall issue/circulate in India a prospectus of a company incorporated outside India unless a **copy certified by Chairperson and two other directors** (approved by managing body resolution) is first delivered for registration to **ROC (New Delhi)** along with **expert's written consent**, copies of **material contracts / underwriting agreements**, and power of attorney!", {"Certification": "Chairperson + 2 Directors (Approved by Governing Body Resolution)", "Filing": "ROC New Delhi BEFORE Issue/Circulation"}, "Forgetting the special **Chairperson + 2 Directors** certification signature rule (unlike regular Sec 26 signed by proposed/existing directors).", "SEC 389 = Deliver Foreign Prospectus to Delhi ROC Signed by Chair + 2 Directors!", "MEDIUM"),
        ("390", "Offer of Indian Depository Receipts (IDR)", "Central Government may make rules (read with Companies (Registration of Foreign Companies) Rules Rule 13 & SEBI ICDR) for offer of **Indian Depository Receipts (IDRs)**, disclosures in IDR prospectus/red herring prospectus, manner of sale/transfer/redemption, and applicability of Chapter XXII & Penalties!", {"Governed By": "CG Rules + SEBI ICDR Regulations", "Instrument": "IDR Denominated in Indian Rupees Issued by Domestic Depository"}, "Thinking IDRs are issued directly by foreign companies without a Domestic Depository and SEBI/CG rules.", "SEC 390 = Foreign Co Raises INR in India via Domestic Depository = IDR!", "LOW"),
        ("391", "Application of Sections 34 to 36 and Chapter XX", "Sec 34-36 (Criminal/Civil prospectus misstatement & fraudulent inducement u/s 447) apply to issue of prospectus/IDRs by foreign companies, AND **Chapter XX (Winding Up)** applies mutatis mutandis to foreign companies registered u/s 380 upon ceasing business/winding up in India!", {"Applied Provisions": "Sec 34-36 Prospectus Liability + Chapter XX Winding Up"}, "Claiming a foreign company closing down Indian branch cannot be wound up under Companies Act 2013 in India — Sec 391(2) applies Chapter XX!", "SEC 391 = Foreign Co Defaults in IPO -> Sec 34-36 Fraud! Shutting Indian Office -> Ch XX Winding Up!", "MEDIUM"),
        ("392", "Punishment for Contravention (Foreign Companies)", "Foreign company contravening ANY provision of Chapter XXII: **Company fine Rs. 1,00,000 to Rs. 3,00,000** + continuing default **up to Rs. 50,000 per day**! **Every Officer in Default**: Fine **Rs. 25,000 to Rs. 5,00,000** (imprisonment omitted by Companies Amendment Act 2020!).", {"Company Fine": "Rs. 1 Lakh to Rs. 3 Lakhs (+ Rs. 50,000/day continuing)", "Officer Fine": "Rs. 25,000 to Rs. 5,00,000 (No Jail post-2020 Amendment)"}, "ICAI Trap: Writing old pre-2020 **6-month imprisonment** for officers u/s 392 — Companies Amendment Act 2020 removed imprisonment; ONLY fine **₹25,000–₹5,00,000** applies!", "SEC 392 = Foreign Co Default: Co 1L-3L (+50K/day), Officer 25K-5L (Jail Deleted in 2020)!", "HIGH"),
        ("393", "Company's Failure to Comply Not to Affect Validity of Contracts, etc.", "Failure by a foreign company to comply with any provision of Chapter XXII does NOT affect the **validity of any contract, dealing or transaction** entered into by the company or its liability to be sued thereon; **HOWEVER**, the company shall **NOT be entitled to bring any suit, claim any set-off, make any counter-claim or institute any legal proceeding** in respect of such contract until it HAS complied with Chapter XXII!", {"Asymmetry Rule": "Others CAN Sue Foreign Co; Foreign Co CANNOT Sue Others Until Compliant"}, "ICAI Exam Favorite: Can an Indian vendor sue an unregistered foreign company (no FC-1 filed) for unpaid goods? **YES!** Can that unregistered foreign company sue the Indian customer to recover money? **NO — strictly barred until Chapter XXII compliance!**", "SEC 393 = One-Way Lock: Defaulter Foreign Co Can Be Sued, CANNOT Sue Till It Complies!", "HIGH"),
        ("393A", "Company's Power of Central Government to Exempt Foreign Companies", "Central Government may, by notification, **exempt any class of foreign companies** or companies incorporated/to be incorporated outside India from any of the provisions of Chapter XXII; copy of notification must be laid before each House of Parliament for **30 days**.", {"Exempting Authority": "Central Government by Notification (Laid Before Parliament 30 Days)"}, "Assuming foreign companies enjoy blanket self-exemption without CG notification u/s 393A.", "SEC 393A = CG Relief Valve for Classes of Foreign Companies!", "LOW"),
    ]

    # Build normalized set of section numbers already present in Ch 2-10 & Ch 15
    existing_nums = set()
    existing_rows = c.execute(
        """
        SELECT s.id, s.section_code, ch.chapter_number
        FROM sections s JOIN chapters ch ON s.chapter_id=ch.id
        WHERE ch.subject_id=? AND ch.chapter_number IN (2,3,4,5,6,7,8,9,10,15)
        """,
        (p2_sub_id,),
    ).fetchall()
    for _, scode, _ in existing_rows:
        # Check for single numbers and ranges/ampersands like 'Sec 89 & 90' or 'Sec 62(1)(a)'
        for num in re.findall(r"\b(\d{1,3}[A-Z]?)\b", scode):
            existing_nums.add(num)

    added_count = 0
    for sec_num, title, prov, th, mist, mnem, prio in missing_ops:
        if sec_num in existing_nums:
            # Skip if already represented cleanly (prevents duplicate cards for 34/35, 89/90, 130/131 etc.)
            continue
        target_ch_id = ch_for_sec(int(re.match(r"(\d+)", sec_num).group(1)))
        raw_bare = clean_pdf_bare_act(ops_map.get(sec_num, ""))
        if not raw_bare:
            raw_bare = f"Section {sec_num} of the Companies Act, 2013 — {title}:\n{prov}"
        upsert_section(
            c,
            chapter_id=target_ch_id,
            section_code=f"Sec {sec_num}",
            title=title,
            applicable_act="Companies Act, 2013",
            key_provisions=prov,
            thresholds_json=json.dumps(th),
            common_mistakes=mist,
            mnemonic=mnem,
            bare_act_text=raw_bare,
            exam_priority=prio,
        )
        added_count += 1

    # -----------------------------------------------------------------
    # 6. RECOMPUTE STRICT STATUTORY SORT_ORDER FOR ALL PAPER 2 CHAPTERS
    # -----------------------------------------------------------------
    def ch1_sort_key(sec_code: str, row_id: int):
        sc = sec_code.strip()
        if sc == "Sec 1":
            return (0, 0, row_id)
        m = re.search(r"Sec\s*2\((\d+)\)", sc)
        if m:
            return (1, int(m.group(1)), row_id)
        return (2, 0, row_id)

    def sec_sort_key(sec_code: str, row_id: int):
        m = re.search(r"(\d+)([A-Za-z]?)", sec_code)
        if not m:
            return (9999, "", row_id)
        return (int(m.group(1)), m.group(2).upper(), row_id)

    # Sort Ch 1 strictly: Sec 1, then Sec 2(n) in ascending clause number order
    ch1_rows = c.execute("SELECT id, section_code FROM sections WHERE chapter_id=?", (ch_ids[1],)).fetchall()
    ch1_rows.sort(key=lambda r: ch1_sort_key(r[1], r[0]))
    for idx, (sid, _) in enumerate(ch1_rows, start=1):
        c.execute("UPDATE sections SET sort_order=? WHERE id=?", (idx, sid))

    # Sort Ch 2..10 and Ch 15 strictly by statutory section number
    for ch_num in (2, 3, 4, 5, 6, 7, 8, 9, 10, 15):
        cid = ch_ids[ch_num]
        rows = c.execute("SELECT id, section_code FROM sections WHERE chapter_id=?", (cid,)).fetchall()
        rows.sort(key=lambda r: sec_sort_key(r[1], r[0]))
        for idx, (sid, _) in enumerate(rows, start=1):
            c.execute("UPDATE sections SET sort_order=? WHERE id=?", (idx, sid))

    # Re-sequence Ch 11-14 cleanly 1..N keeping existing order
    for ch_num in (11, 12, 13, 14):
        cid = ch_ids[ch_num]
        rows = c.execute("SELECT id FROM sections WHERE chapter_id=? ORDER BY sort_order ASC, id ASC", (cid,)).fetchall()
        for idx, (sid,) in enumerate(rows, start=1):
            c.execute("UPDATE sections SET sort_order=? WHERE id=?", (idx, sid))

    # Rebuild FTS5 external-content index so all updated & inserted sections are cleanly searchable
    c.execute("INSERT INTO vault_fts(vault_fts) VALUES('rebuild')")

    conn.commit()

    total_p2 = c.execute(
        "SELECT count(*) FROM sections s JOIN chapters ch ON s.chapter_id=ch.id WHERE ch.subject_id=?",
        (p2_sub_id,),
    ).fetchone()[0]
    total_cards_p2 = c.execute(
        "SELECT count(*) FROM active_recall_cards ac JOIN sections s ON ac.section_id=s.id JOIN chapters ch ON s.chapter_id=ch.id WHERE ch.subject_id=?",
        (p2_sub_id,),
    ).fetchone()[0]
    conn.close()
    print(f"Paper 2 Complete Audit Applied! Added={added_count} operational sections (+6 Sec 2 defs + CFO fix), Total Paper 2 Sections={total_p2}, Recall Cards={total_cards_p2}.")


if __name__ == "__main__":
    apply_all_paper2_updates()
