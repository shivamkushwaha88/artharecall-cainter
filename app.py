"""
app.py - ArthaRecall / SutraVault
CA Intermediate Complete Syllabus Memory Vault & Active Recall Engine
Hierarchical Chapter-wise & Section-wise Sequential Edition (May 2027 Syllabus)
"""

import streamlit as st
import sqlite3
import json
import os
import re
import hashlib
import base64
import html as _html
import textwrap
from datetime import date, timedelta
from init_db import get_db, init_database
import gemini_router
import grading
import audio_generator

def render_html(html_str):
    """Renders pure HTML without Markdown converting indented lines to code blocks."""
    if not html_str:
        return
    clean_lines = "\n".join(line.strip() for line in str(html_str).strip().splitlines() if line.strip())
    st.html(clean_lines)

# Page Configuration
st.set_page_config(
    page_title="ArthaRecall • CA Inter Memory Vault & Recall",
    page_icon="⚖️",
    layout="wide",
    initial_sidebar_state="expanded"
)

@st.cache_resource
def _ensure_db_initialized():
    if not os.path.exists("artharecall.db"):
        init_database()
    return True

_ensure_db_initialized()

@st.cache_data(ttl=120, show_spinner=False)
def get_cached_sidebar_stats():
    conn = get_db()
    cursor = conn.cursor()
    cursor.execute("""
    SELECT count(*) FROM sections s
    JOIN chapters ch ON s.chapter_id = ch.id
    JOIN subjects sub ON ch.subject_id = sub.id
    WHERE sub.paper_code = 'PAPER_2'
    """)
    law_sections_count = cursor.fetchone()[0]

    cursor.execute("""
    SELECT count(*) FROM active_recall_cards c
    JOIN sections s ON c.section_id = s.id
    JOIN chapters ch ON s.chapter_id = ch.id
    JOIN subjects sub ON ch.subject_id = sub.id
    WHERE sub.paper_code = 'PAPER_2' AND c.next_review_date <= date('now')
    """)
    due_cards_count = cursor.fetchone()[0]

    cursor.execute("""
    SELECT c.current_bucket, count(*) FROM active_recall_cards c
    JOIN sections s ON c.section_id = s.id
    JOIN chapters ch ON s.chapter_id = ch.id
    JOIN subjects sub ON ch.subject_id = sub.id
    WHERE sub.paper_code = 'PAPER_2'
    GROUP BY c.current_bucket
    """)
    bucket_counts = {row[0]: row[1] for row in cursor.fetchall()}
    conn.close()
    return law_sections_count, due_cards_count, bucket_counts

@st.cache_data(ttl=120, show_spinner=False)
def get_cached_token_ledger():
    return gemini_router.get_token_ledger_summary()

@st.cache_data(ttl=300, show_spinner=False)
def get_cached_chapters(paper_code: str):
    conn = get_db()
    rows = conn.execute("""
    SELECT ch.id, ch.chapter_number, ch.title, count(s.id) as sec_count
    FROM chapters ch
    JOIN subjects sub ON ch.subject_id = sub.id
    LEFT JOIN sections s ON ch.id = s.chapter_id
    WHERE sub.paper_code = ?
    GROUP BY ch.id
    HAVING sec_count > 0
    ORDER BY ch.chapter_number ASC
    """, (paper_code,)).fetchall()
    conn.close()
    return [dict(r) for r in rows]

@st.cache_data(ttl=300, show_spinner=False)
def get_cached_sections_for_chapter(ch_id: int, keyword_filter: str, amendments_only: bool):
    conn = get_db()
    sec_query = """
    SELECT s.*
    FROM sections s
    WHERE s.chapter_id = ?
    """
    sec_params = [ch_id]
    if keyword_filter:
        sec_query += " AND (s.section_code LIKE ? OR s.title LIKE ? OR s.key_provisions LIKE ? OR s.mnemonic LIKE ?)"
        term = f"%{keyword_filter}%"
        sec_params.extend([term, term, term, term])
    if amendments_only:
        sec_query += " AND s.is_amended = 1"
    sec_query += " ORDER BY s.sort_order ASC, s.id ASC"
    rows = [dict(r) for r in conn.execute(sec_query, sec_params).fetchall()]
    conn.close()
    return rows

@st.cache_data(ttl=300, show_spinner=False)
def get_cached_acts():
    conn = get_db()
    rows = conn.execute("""
        SELECT DISTINCT s.applicable_act
        FROM sections s
        JOIN chapters ch ON s.chapter_id = ch.id
        JOIN subjects sub ON ch.subject_id = sub.id
        WHERE s.applicable_act IS NOT NULL
        ORDER BY (sub.paper_code = 'PAPER_2') DESC, s.applicable_act ASC
    """).fetchall()
    conn.close()
    return [r[0] for r in rows]

@st.cache_data(ttl=60, show_spinner=False)
def get_cached_due_cards(law_only: bool):
    conn = get_db()
    if law_only:
        rows = conn.execute("""
        SELECT c.*, s.section_code, s.title, s.thresholds_json, s.key_provisions, s.applicable_act, s.legacy_1961_ref
        FROM active_recall_cards c
        JOIN sections s ON c.section_id = s.id
        JOIN chapters ch ON s.chapter_id = ch.id
        JOIN subjects sub ON ch.subject_id = sub.id
        WHERE sub.paper_code = 'PAPER_2' AND c.next_review_date <= date('now')
        ORDER BY c.current_bucket ASC, c.id ASC
        """).fetchall()
    else:
        rows = conn.execute("""
        SELECT c.*, s.section_code, s.title, s.thresholds_json, s.key_provisions, s.applicable_act, s.legacy_1961_ref
        FROM active_recall_cards c
        JOIN sections s ON c.section_id = s.id
        WHERE c.next_review_date <= date('now')
        ORDER BY c.current_bucket ASC, c.id ASC
        """).fetchall()
    conn.close()
    return [dict(r) for r in rows]

@st.cache_data(ttl=300, show_spinner=False)
def get_cached_all_subjects():
    conn = get_db()
    rows = conn.execute("SELECT id, paper_code, name FROM subjects ORDER BY (paper_code = 'PAPER_2') DESC, id ASC").fetchall()
    conn.close()
    return [dict(r) for r in rows]

@st.cache_data(ttl=300, show_spinner=False)
def get_cached_drill_chapters(subject_id: int):
    conn = get_db()
    rows = conn.execute("""
    SELECT ch.id, ch.chapter_number, ch.title, count(c.id) as card_count
    FROM chapters ch
    JOIN sections s ON ch.id = s.chapter_id
    JOIN active_recall_cards c ON s.id = c.section_id
    WHERE ch.subject_id = ?
    GROUP BY ch.id
    HAVING card_count > 0
    ORDER BY ch.chapter_number ASC
    """, (subject_id,)).fetchall()
    conn.close()
    return [dict(r) for r in rows]

@st.cache_data(ttl=300, show_spinner=False)
def get_cached_drill_cards(chapter_id: int):
    conn = get_db()
    rows = conn.execute("""
    SELECT c.*, s.section_code, s.title, s.thresholds_json, s.key_provisions, s.applicable_act, s.legacy_1961_ref
    FROM active_recall_cards c
    JOIN sections s ON c.section_id = s.id
    WHERE s.chapter_id = ?
    ORDER BY s.sort_order ASC, c.id ASC
    """, (chapter_id,)).fetchall()
    conn.close()
    return [dict(r) for r in rows]

@st.cache_data(ttl=300, show_spinner=False)
def get_cached_revision_sheets(selected_act_sheet: str, law_sheet_default: str, all_sheet_label: str):
    conn = get_db()
    query_parts = [
        "SELECT s.applicable_act, s.section_code, s.title, s.thresholds_json, s.mnemonic, s.common_mistakes, s.key_provisions, ch.title as chapter_title",
        "FROM sections s",
        "JOIN chapters ch ON s.chapter_id = ch.id",
        "JOIN subjects sub ON ch.subject_id = sub.id",
        "WHERE s.exam_priority = 'HIGH'"
    ]
    params = []
    if selected_act_sheet == law_sheet_default:
        query_parts.append("AND sub.paper_code = 'PAPER_2'")
    elif selected_act_sheet != all_sheet_label:
        query_parts.append("AND s.applicable_act = ?")
        params.append(selected_act_sheet)
    query_parts.append("ORDER BY (sub.paper_code = 'PAPER_2') DESC, ch.chapter_number ASC, s.sort_order ASC")
    rows = [tuple(r) for r in conn.execute(" ".join(query_parts), params).fetchall()]
    conn.close()
    return rows

def clear_vault_caches():
    st.cache_data.clear()

# Persistent Configuration & Gemini Key Manager (Persists across F5 browser refresh)
from config_manager import load_persistent_api_key, save_persistent_api_key, delete_persistent_api_key
# A key set in THIS browser session wins over any deployment-level key, so
# each student on a shared install spends their own credits.
if "gemini_api_key" not in st.session_state:
    st.session_state["gemini_api_key"] = load_persistent_api_key()
api_key = st.session_state.get("gemini_api_key") or ""

# Custom CSS for Modern Obsidian & Emerald Design System
st.markdown("""
<style>
    /* -------------------------------------------------------------
       ARTHARECALL OBSIDIAN DESIGN SYSTEM & THEME
       ------------------------------------------------------------- */
    @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=JetBrains+Mono:wght@400;500;600;700&family=Newsreader:ital,opsz,wght@0,6..72,400;0,6..72,500;1,6..72,400&display=swap');

    :root {
        --bg-obsidian: #0b0f19;
        --bg-surface: #111827;
        --bg-surface-elevated: #162035;
        --bg-card: #0e1526;
        --border-subtle: rgba(255, 255, 255, 0.08);
        --border-strong: rgba(255, 255, 255, 0.16);
        --text-primary: #f8fafc;
        --text-secondary: #94a3b8;
        --text-muted: #64748b;
        --accent-emerald: #10b981;
        --accent-cyan: #38bdf8;
        --accent-indigo: #6366f1;
        --accent-amber: #f59e0b;
        --accent-rose: #f43f5e;
    }

    /* Streamlit App Canvas */
    .stApp {
        background-color: var(--bg-obsidian);
        color: var(--text-primary);
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
    }

    /* Headings */
    h1, h2, h3, h4, h5, h6 {
        font-family: 'Inter', sans-serif !important;
        font-weight: 700 !important;
        color: var(--text-primary) !important;
        letter-spacing: -0.02em !important;
    }

    /* Top Tabs Navigation Styling - Responsive Single-Screen Compact Fit */
    .stTabs [data-baseweb="tab-list"] {
        display: flex !important;
        width: 100% !important;
        gap: 6px !important;
        background-color: #0b111e !important;
        padding: 4px !important;
        border-radius: 10px !important;
        border: 1px solid var(--border-subtle) !important;
        margin-bottom: 16px !important;
    }

    .stTabs [data-baseweb="tab"] {
        flex: 1 1 0px !important;
        height: 38px !important;
        white-space: nowrap !important;
        background-color: transparent !important;
        border-radius: 7px !important;
        color: var(--text-secondary) !important;
        font-size: 0.82rem !important;
        font-weight: 600 !important;
        padding: 4px 6px !important;
        border: none !important;
        display: flex !important;
        justify-content: center !important;
        align-items: center !important;
        text-align: center !important;
        transition: all 0.15s ease !important;
    }

    .stTabs [data-baseweb="tab"]:hover {
        color: var(--text-primary) !important;
        background-color: rgba(255, 255, 255, 0.05) !important;
    }

    .stTabs [aria-selected="true"] {
        background-color: #1e293b !important;
        color: #38bdf8 !important;
        font-weight: 700 !important;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.4) !important;
        border: 1px solid rgba(56, 189, 248, 0.35) !important;
    }

    /* Lazy Top Navigation Bar (renders ONLY the active tab!) */
    .st-key-obsidian_nav [data-testid="stRadio"] > label {
        display: none !important;
    }
    .st-key-obsidian_nav div[role="radiogroup"] {
        display: flex !important;
        flex-wrap: nowrap !important;
        width: 100% !important;
        gap: 6px !important;
        background-color: #0b111e !important;
        padding: 4px !important;
        border-radius: 10px !important;
        border: 1px solid var(--border-subtle) !important;
        margin-bottom: 14px !important;
    }
    .st-key-obsidian_nav div[role="radiogroup"] > label {
        flex: 1 1 0px !important;
        height: 38px !important;
        white-space: nowrap !important;
        background-color: transparent !important;
        border-radius: 7px !important;
        color: var(--text-secondary) !important;
        font-size: 0.82rem !important;
        font-weight: 600 !important;
        padding: 4px 6px !important;
        margin: 0 !important;
        border: 1px solid transparent !important;
        display: flex !important;
        justify-content: center !important;
        align-items: center !important;
        text-align: center !important;
        cursor: pointer !important;
        transition: all 0.15s ease !important;
    }
    .st-key-obsidian_nav div[role="radiogroup"] > label > div:first-child {
        display: none !important;
    }
    .st-key-obsidian_nav div[role="radiogroup"] > label:hover {
        color: var(--text-primary) !important;
        background-color: rgba(255, 255, 255, 0.05) !important;
    }
    .st-key-obsidian_nav div[role="radiogroup"] > label:has(input:checked) {
        background-color: #1e293b !important;
        color: #38bdf8 !important;
        font-weight: 700 !important;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.4) !important;
        border: 1px solid rgba(56, 189, 248, 0.35) !important;
    }

    /* Custom Obsidian Component Cards */
    .obsidian-card {
        background: linear-gradient(180deg, #131c2e 0%, #0d1424 100%);
        border: 1px solid var(--border-subtle);
        border-radius: 12px;
        padding: 12px 16px;
        margin-bottom: 10px;
        box-shadow: 0 4px 16px rgba(0, 0, 0, 0.35);
        transition: transform 0.15s ease, border-color 0.15s ease;
    }
    .obsidian-card:hover {
        border-color: rgba(255, 255, 255, 0.15);
    }

    .bare-act-box {
        background-color: #080c14;
        border-left: 3px solid #64748b;
        font-family: 'Newsreader', Georgia, serif;
        font-size: 0.98rem;
        line-height: 1.58;
        color: #cbd5e1;
        padding: 10px 14px;
        border-radius: 0 10px 10px 0;
        margin: 6px 0 10px 0;
    }

    .trap-alert {
        background: rgba(239, 68, 68, 0.08);
        border: 1px solid rgba(239, 68, 68, 0.28);
        border-left: 4px solid #ef4444;
        padding: 10px 14px;
        border-radius: 8px;
        color: #fca5a5;
        font-size: 0.88rem;
        line-height: 1.45;
        margin-top: 8px;
    }

    .mnemonic-box {
        background: linear-gradient(135deg, rgba(99, 102, 241, 0.12) 0%, rgba(139, 92, 246, 0.12) 100%);
        border: 1px solid rgba(99, 102, 241, 0.35);
        border-left: 4px solid #6366f1;
        padding: 10px 14px;
        border-radius: 8px;
        color: #e0e7ff;
        font-weight: 500;
        font-size: 0.88rem;
        margin: 8px 0;
    }

    .threshold-chip {
        display: inline-block;
        background: rgba(245, 158, 11, 0.12);
        border: 1px solid rgba(245, 158, 11, 0.35);
        color: #fbbf24;
        font-family: 'JetBrains Mono', monospace;
        font-size: 0.78rem;
        font-weight: 600;
        padding: 3px 8px;
        border-radius: 6px;
        margin: 2px 4px 2px 0;
    }

    .badge-act {
        display: inline-block;
        background: rgba(56, 189, 248, 0.12);
        border: 1px solid rgba(56, 189, 248, 0.3);
        color: #38bdf8;
        padding: 2px 8px;
        border-radius: 6px;
        font-weight: 600;
        font-size: 0.75rem;
        letter-spacing: 0.3px;
    }

    .badge-itemtype {
        display: inline-block;
        background: rgba(16, 185, 129, 0.12);
        border: 1px solid rgba(16, 185, 129, 0.3);
        color: #34d399;
        padding: 2px 8px;
        border-radius: 6px;
        font-weight: 600;
        font-size: 0.75rem;
    }

    .badge-legacy {
        display: inline-block;
        background: rgba(244, 63, 94, 0.12);
        border: 1px solid rgba(244, 63, 94, 0.3);
        color: #fb7185;
        padding: 2px 8px;
        border-radius: 6px;
        font-weight: 600;
        font-size: 0.75rem;
    }

    .chapter-header {
        background: linear-gradient(90deg, #101827 0%, #0d1322 100%);
        border: 1px solid rgba(255, 255, 255, 0.08);
        border-radius: 10px;
        padding: 12px 18px;
        margin-top: 18px;
        margin-bottom: 12px;
    }

    /* Buttons */
    .stButton > button {
        border-radius: 8px !important;
        font-weight: 600 !important;
        transition: all 0.15s ease !important;
        border: 1px solid var(--border-subtle) !important;
    }
    .stButton > button:hover {
        border-color: rgba(255, 255, 255, 0.25) !important;
        transform: translateY(-1px);
    }
    .stButton > button[kind="primary"] {
        background: linear-gradient(135deg, #4f46e5 0%, #6366f1 100%) !important;
        color: #ffffff !important;
        border: 1px solid rgba(99, 102, 241, 0.5) !important;
        box-shadow: 0 2px 10px rgba(99, 102, 241, 0.35) !important;
    }

    /* Streamlit Expander clean styling */
    .streamlit-expanderHeader {
        background-color: #0e1422 !important;
        border-radius: 8px !important;
        font-weight: 600 !important;
        color: #f1f5f9 !important;
        border: 1px solid var(--border-subtle) !important;
    }
    .streamlit-expanderContent {
        background-color: #0b0f19 !important;
        border: 1px solid var(--border-subtle) !important;
        border-top: none !important;
        border-radius: 0 0 8px 8px !important;
    }

    /* Input Fields */
    input, textarea, select {
        border-radius: 8px !important;
    }

    /* Print media optimization for Revision Sheets */
    @media print {
        header, .stSidebar, [data-testid="stSidebar"], .stTabs [data-baseweb="tab-list"], .stButton {
            display: none !important;
        }
        .stApp {
            background-color: #ffffff !important;
            color: #000000 !important;
        }
        .obsidian-card, .chapter-header {
            background-color: #ffffff !important;
            border: 1px solid #cccccc !important;
            color: #000000 !important;
            box-shadow: none !important;
            page-break-inside: avoid;
        }
    }
</style>
""", unsafe_allow_html=True)

# Helper function for Advanced Legal Speech Synthesis Cleansing & Phonetics
def advanced_legal_speech_cleaner(text, is_definition_section=False):
    if not text:
        return ""

    # Normalize newlines and spaces
    text = text.replace('\r\n', '\n').replace('\r', '\n')

    # Detect if text is from Section 2 or General Clauses Act Section 3 or a definitions section
    if re.search(r'\b(?:Sec\.?|Section)\s*2\b|\bSec 2\(', text, flags=re.I) or "Definitions" in text:
        is_definition_section = True

    # 0. Mathematical and relational operators
    text = re.sub(r'<=|≤', ' less than or equal to ', text)
    text = re.sub(r'>=|≥', ' at least ', text)
    text = re.sub(r'<', ' less than ', text)
    text = re.sub(r'>', ' more than ', text)
    text = re.sub(r'=', ' equals ', text)
    text = re.sub(r'%', ' percent ', text)

    # 1. Spoken statutory cross-references (e.g., "sub-section (1)", "clause (a)")
    text = re.sub(r'\bsub-?sections?\s*\(([0-9]{1,3})\)', r'Subsection \1', text, flags=re.I)
    text = re.sub(r'\bsub-?sections?\s*([0-9]{1,3})\b', r'Subsection \1', text, flags=re.I)
    text = re.sub(r'\bthis\s+sub-?section\b', 'this Subsection', text, flags=re.I)
    text = re.sub(r'\bclauses?\s*\(([a-zA-Z0-9]+)\)', r'Clause \1', text, flags=re.I)
    text = re.sub(r'\bthis\s+clause\b', 'this Clause', text, flags=re.I)
    text = re.sub(r'\bsub-?clauses?\s*\(([a-zA-Z0-9ivxIVX]+)\)', r'Sub-clause \1', text, flags=re.I)

    # 2. Legal Citations: Section 2 Clauses (Definitions in Companies Act)
    # Sec 2(85) -> Section 2, Clause 85
    text = re.sub(r'\b(?:Sec\.?|Section)\s*2\((\d+[A-Za-z]?)\)', r'Section 2, Clause \1. ', text, flags=re.I)

    # 3. Quad/Triple nested sections: Sec 141(3)(d)(i) -> Section 141, Subsection 3, Clause d, Sub-clause 1
    roman_map = {'i':'1', 'ii':'2', 'iii':'3', 'iv':'4', 'v':'5', 'vi':'6', 'vii':'7', 'viii':'8', 'ix':'9', 'x':'10'}
    def format_quad_sec(m):
        sec, sub, cl, sub_cl = m.group(1), m.group(2), m.group(3), m.group(4)
        sub_cl_clean = roman_map.get(sub_cl.lower(), sub_cl)
        return f"Section {sec}, Subsection {sub}, Clause {cl}, Sub-clause {sub_cl_clean}. "

    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+)\)\(([ivxIVX]+|\d+)\)',
                  format_quad_sec, text, flags=re.I)

    # 4. Double nested sections: Sec 62(1)(a) -> Section 62, Subsection 1, Clause a
    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+|[ivxIVX]+)\)',
                  r'Section \1, Subsection \2, Clause \3. ', text, flags=re.I)

    # 5. Single nested sections: Sec 135(5) -> Section 135, Subsection 5
    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Za-z]*)\)',
                  r'Section \1, Subsection \2. ', text, flags=re.I)

    # 6. Standalone sections: Sec 1 -> Section 1
    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Za-z]*)\b', r'Section \1, ', text, flags=re.I)

    # 7. Rules: Rule 3(7)(i) -> Rule 3, Subrule 7, Clause 1
    def format_rule(m):
        rule, subrule, cl = m.group(1), m.group(2), m.group(3)
        cl_clean = roman_map.get(cl.lower(), cl)
        return f"Rule {rule}, Subrule {subrule}, Clause {cl_clean}. "

    text = re.sub(r'\bRule\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+|[ivxIVX]+)\)',
                  format_rule, text, flags=re.I)
    text = re.sub(r'\bRule\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)',
                  r'Rule \1, Subrule \2. ', text, flags=re.I)

    # 8. Statutory divisions: Provisos & Explanations with breathing pauses
    text = re.sub(r'\bProvided\s+further\s+that\b', '. Provided further that, ', text, flags=re.I)
    text = re.sub(r'\bProvided\s+also\s+that\b', '. Provided also that, ', text, flags=re.I)
    text = re.sub(r'\bProvided\s+that\b', '. Provided that, ', text, flags=re.I)
    def clean_expl(m):
        num = m.group(1).strip()
        return f". Explanation {num}: " if num else ". Explanation: "
    text = re.sub(r'\bExplanation\s*([0-9]*)\s*[:.—–-]+\s*', clean_expl, text, flags=re.I)

    # 9. Divisions inside text: Subsections, Clauses, Sub-clauses
    if is_definition_section:
        # In definition sections: numbered items (1), (85) are CLAUSES
        text = re.sub(r'(?:^|\n|;\s*|\.\s*)\(([0-9]{1,3})\)\s*', r'. Clause \1. ', text)
        text = re.sub(r'(?:^|\n|;\s*|\.\s*)([0-9]{1,3})\.\s+', r'. Clause \1. ', text)
    else:
        # In operational sections: numbered items (1), (2) are SUBSECTIONS
        text = re.sub(r'(?:^|\n|;\s*|\.\s*)\(([0-9]{1,2})\)\s*', r'. Subsection \1. ', text)
        text = re.sub(r'(?:^|\n|;\s*|\.\s*)([0-9]{1,2})\.\s+', r'. Subsection \1. ', text)

    # Roman numeral items (i), (ii), (iii) are SUB-CLAUSES (Must run before single letter clauses)
    def format_roman(m):
        rom = m.group(1).lower()
        num = roman_map.get(rom, rom)
        return f". Sub-clause {num}. "
    text = re.sub(r'(?:^|\n|;\s*|\.\s*)\(([ivxIVX]+)\)\s*', format_roman, text)

    # Alphabetical items (a), (b), (c) are CLAUSES
    text = re.sub(r'(?:^|\n|;\s*|\.\s*)\(([a-zA-Z])\)\s*', r'. Clause (\1). ', text)

    # 10. Currency with clean Indian pronunciation (Rupees 50 Lakh, Rupees 10 Crore, etc.):
    def number_to_indian_spoken(num_str):
        raw = float(num_str.replace(',', ''))
        if raw >= 10000000:
            cr = raw / 10000000
            clean_cr = int(cr) if cr.is_integer() else round(cr, 2)
            return f"{clean_cr} Crore"
        if raw >= 100000:
            lakh = raw / 100000
            clean_lakh = int(lakh) if lakh.is_integer() else round(lakh, 2)
            return f"{clean_lakh} Lakh"
        if raw >= 1000:
            th = raw / 1000
            clean_th = int(th) if th.is_integer() else round(th, 2)
            return f"{clean_th} Thousand"
        return num_str

    # Explicit units: ₹50 Lakh, Rs. 10 Cr -> Rupees 50 Lakh, Rupees 10 Crore
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:cr(?:ore)?s?)\b', r'Rupees \1 Crore, ', text, flags=re.I)
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:lakh?s?|lacs?)\b', r'Rupees \1 Lakh, ', text, flags=re.I)
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:k|thousands?)\b', r'Rupees \1 Thousand, ', text, flags=re.I)

    # Shorthand 50L, 10Cr
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*l\b', r'Rupees \1 Lakh, ', text, flags=re.I)
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*cr\b', r'Rupees \1 Crore, ', text, flags=re.I)

    # Bare numbers: ₹50,00,000 -> Rupees 50 Lakh
    def clean_currency_num(m):
        num_str = m.group(1)
        try:
            return f"Rupees {number_to_indian_spoken(num_str)}, "
        except Exception:
            return f"Rupees {num_str}, "

    text = re.sub(r'(?:Rs\.?|₹|INR)\s*([0-9]{1,3}(?:,[0-9]{2,3})*(?:\.[0-9]+)?|[0-9]{4,})(?:\s*(?:rupees?))?', clean_currency_num, text, flags=re.I)
    text = re.sub(r'₹\s*', 'Rupees ', text)
    text = re.sub(r'\bRs\.?\s*', 'Rupees ', text, flags=re.I)

    def format_bare_unit(m):
        prefix = m.group(1) or ""
        num = m.group(2)
        unit = "Crore" if "cr" in m.group(3).lower() else "Lakh"
        return f"{prefix}{num} {unit}"

    text = re.sub(r'(\bRupees\s+)?\b(\d+(?:\.\d+)?)\s*(cr(?:ore)?s?|lakh?s?|lacs?)\b', format_bare_unit, text, flags=re.I)

    # Remove duplicate Rupees
    text = re.sub(r'\b(Rupees\s+)+', 'Rupees ', text, flags=re.I)
    text = re.sub(r'\b(Rupees\s+)([\w\s.,]+?)\s+rupees\b', r'\1\2', text, flags=re.I)

    # 11. Statutory abbreviations with phonetic spacing:
    abbr_map = {
        r'\b(?:under\s+)?u/s\.?\s*': 'under Section ',
        r'\br/w\.?\s*': 'read with ',
        r'\bw\.e\.f\.?\s*': 'with effect from ',
        r'\bCh\.\s*': 'Chapter ',
        r'\bCh\s+': 'Chapter ',
        r'\bLtd\.\s*': 'Limited, ',
        r'\bPvt\.\s*': 'Private, ',
        r'\bCo\.\s*': 'Company, ',
        r'\bFY\b': 'Financial Year',
        r'\bP&L\b': 'Profit and Loss account',
        r'\bBS\b': 'Balance Sheet',
        r'\bAGM\b': 'A G M',
        r'\bEGM\b': 'E G M',
        r'\bROC\b': 'R O C',
        r'\bMOA\b': 'M O A',
        r'\bAOA\b': 'A O A',
        r'\bCSR\b': 'C S R',
        r'\bPGBP\b': 'P-G-B-P',
        r'\bTDS\b': 'T D S',
        r'\bTCS\b': 'T C S',
        r'\bITC\b': 'I-T-C',
        r'\bGTA\b': 'G-T-A',
        r'\bGST\b': 'G S T',
        r'\bCGST\b': 'C G S T',
        r'\bSGST\b': 'S G S T',
        r'\bIGST\b': 'I G S T',
        r'\bECO\b': 'E C O',
        r'\bUPS\b': 'U P S',
        r'\bNPS\b': 'N P S',
        r'\bSEBI\b': 'S E B I',
        r'\bWACC\b': 'W A C C',
        r'\bNPV\b': 'N P V',
        r'\bIRR\b': 'I R R',
        r'\bBCG\b': 'B C G',
        r'\bADL\b': 'A D L',
        r'\bCARO\b': 'C A R O',
        r'\bNCDs?\b': 'N C D s',
        r'\bOPC\b': 'O P C',
        r'\bCAG\b': 'C A G',
        r'\bNCLT\b': 'N C L T',
        r'\bMCA\b': 'M C A',
        r'\bRD\b': 'Regional Director',
        r'\bJV\b': 'Joint Venture',
        r'\bLLP\b': 'L L P',
        r'\bFEMA\b': 'F E M A',
        r'\bRule\s*(\d+)([A-Za-z]+)\b': r'Rule \1 \2',
        r'\bSA\s*(\d+)\b': r'Standard on Auditing \1, ',
        r'\bAS\s*(\d+)\b': r'Accounting Standard \1, '
    }
    for pat, rep in abbr_map.items():
        text = re.sub(pat, rep, text, flags=re.I)

    # 12. Natural punctuation breath pacing:
    text = re.sub(r':', ', ', text)
    text = re.sub(r';', '. ', text)
    text = re.sub(r'\s+[—–-]+\s+', ', ', text)

    # Remove markdown formatting & quotes
    text = re.sub(r'[*_#~`"\'\[\]{}]', ' ', text)
    text = re.sub(r'\((?![a-zA-Z]\))', ' ', text)
    text = re.sub(r'(?<!\([a-zA-Z])\)', ' ', text)

    # 13. Normalize commas and dots
    text = re.sub(r',\s*,+', ', ', text)
    text = re.sub(r',\s*\.', '. ', text)
    text = re.sub(r'\.\s*,', '. ', text)
    text = re.sub(r'\.\s*\.+', '. ', text)
    text = re.sub(r'\s+', ' ', text).strip()
    return text

def clean_for_speech(text):
    return advanced_legal_speech_cleaner(text)

def split_into_speech_chunks(cleaned_text, max_len=140):
    """Splits cleaned text into bite-sized sentences/clauses for Chrome resilience."""
    if not cleaned_text:
        return []
    raw_sentences = re.split(r'(?<=[.!?])\s+', cleaned_text)
    chunks = []
    for s in raw_sentences:
        s = s.strip()
        if not s:
            continue
        if len(s) <= max_len:
            chunks.append(s)
        else:
            sub_parts = re.split(r'(?<=,)\s+', s)
            curr = ""
            for sp in sub_parts:
                sp = sp.strip()
                if not sp:
                    continue
                if len(curr) + len(sp) + 1 <= max_len:
                    curr = f"{curr} {sp}".strip()
                else:
                    if curr:
                        chunks.append(curr)
                    curr = sp
            if curr:
                chunks.append(curr)
    return chunks

def build_chapter_masterclass_script(ch_num, ch_title, sections_in_ch):
    """Builds an exhaustive legal audio masterclass script covering provisions, detailed legal explanations, limits, and traps."""
    script_parts = [f"Masterclass Chapter {ch_num}: {ch_title}. Complete statutory provisions, legal analysis, and exam traps."]
    for row in sections_in_ch:
        s = dict(row)
        sec_code = s.get('section_code', '')
        title = s.get('title', '')
        bare_act = s.get('bare_act_text', '')
        provisions = s.get('key_provisions', '')
        th_json = s.get('thresholds_json', '')
        trap = s.get('common_mistakes', '')
        hook = s.get('mnemonic', '')

        part = f"{sec_code}: {title}. "
        if bare_act:
            part += f"Statutory Provision: {bare_act}. "
        if provisions:
            part += f"Legal Analysis and Explanation: {provisions}. "
        if th_json:
            try:
                th_dict = json.loads(th_json)
                if isinstance(th_dict, dict) and th_dict:
                    th_str = ". ".join(f"{k.replace('_', ' ').title()}: {v}" for k, v in th_dict.items())
                    part += f"Key Statutory Limits: {th_str}. "
            except Exception:
                part += f"Key Statutory Limits: {th_json}. "
        if trap:
            part += f"ICAI Exam Trap: {trap}. "
        if hook:
            part += f"Memory Hook: {hook}. "
        part += "Next section. "
        script_parts.append(part)
    return " ".join(script_parts)

# Dedicated Studio Neural Audio Controller Component (Neerja & Prabhat)
def render_audio_controller(title, raw_text, allow_slow_clone=False, filename_override=None, show_preview=True, key_suffix="main"):
    cleaned = advanced_legal_speech_cleaner(raw_text)
    if not cleaned.strip():
        return

    current_voice = st.session_state.get("selected_voice_model", audio_generator.VOICE_PRIMARY)
    if "Prabhat" in current_voice:
        current_voice = audio_generator.VOICE_MALE
        voice_badge = "👨‍💼 Prabhat (Studio Male)"
    else:
        current_voice = audio_generator.VOICE_PRIMARY
        voice_badge = "👩‍💼 Neerja (Studio Female)"
    current_rate = st.session_state.get("selected_voice_rate", "-2%")

    content_hash = hashlib.md5(f"{cleaned}_{current_voice}_{current_rate}".encode("utf-8")).hexdigest()[:12]
    safe_title = re.sub(r'[^a-zA-Z0-9_\-]', '_', title)[:30]
    filename_base = filename_override if filename_override else f"play_{safe_title}_{content_hash}"

    esc_title = _html.escape(title)
    esc_preview = _html.escape(cleaned[:240]) + ("..." if len(cleaned) > 240 else "")

    with st.container():
        preview_block = (
            f"<div style='font-size:0.78rem; color:#94a3b8; font-style:italic; max-height:46px; overflow-y:auto; line-height:1.35; margin-top:6px; padding:4px 8px; background:rgba(0,0,0,0.28); border-radius:4px; border-left:2px solid #38bdf8;'>{esc_preview}</div>"
            if show_preview else ""
        )
        render_html(f"""
        <div style="background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%); border: 1px solid #38bdf8; border-radius: 10px; padding: 9px 13px; margin-bottom: 6px; box-shadow: 0 4px 14px rgba(14, 165, 233, 0.18);">
            <div style="display: flex; justify-content: space-between; align-items: center; gap: 8px; flex-wrap: wrap;">
                <span style="font-weight: 700; color: #38bdf8; font-size: 0.88rem;">🎧 {esc_title}</span>
                <span style="font-size: 0.74rem; color: #10b981; background: rgba(16, 185, 129, 0.15); padding: 2px 8px; border-radius: 12px; border: 1px solid rgba(16, 185, 129, 0.3);">
                    🎙️ {voice_badge}
                </span>
            </div>
            {preview_block}
        </div>
        """)

        with st.spinner("🎙️ Preparing studio neural audio..."):
            mp3_file = audio_generator.generate_audio_file(cleaned, filename_base, voice=current_voice, rate=current_rate)
        if mp3_file and os.path.exists(mp3_file) and os.path.getsize(mp3_file) > 100:
            with open(mp3_file, "rb") as f_aud:
                mp3_bytes = f_aud.read()
            is_wav = mp3_file.lower().endswith(".wav")
            actual_fmt = "audio/wav" if is_wav else "audio/mpeg"
            actual_ext = "wav" if is_wav else "mp3"
            col_a1, col_a2 = st.columns([7.5, 2.5])
            with col_a1:
                st.audio(mp3_bytes, format=actual_fmt, autoplay=True)
            with col_a2:
                st.download_button(
                    label=f"💾 Download {actual_ext.upper()}",
                    data=mp3_bytes,
                    file_name=f"{safe_title}.{actual_ext}",
                    mime=actual_fmt,
                    key=f"dl_live_audio_{key_suffix}_{content_hash}_{filename_base}",
                    use_container_width=True
                )
        else:
            st.warning("Could not synthesize neural audio.")

# Helper function for Browser TTS (Voice-Out)
def render_tts(text_to_speak, title="Legal Provision"):
    render_audio_controller(title, text_to_speak)

# Helper function to render thresholds as clean readable badge chips
def render_threshold_chips(th_json):
    if not th_json or th_json == "{}":
        return ""
    try:
        th = json.loads(th_json)
        chips_html = "<div style='display:flex; flex-wrap:wrap; gap:6px; margin:6px 0;'>"
        for k, v in th.items():
            label = k.replace("_", " ").title()
            chips_html += f"<span class='threshold-chip'><strong>{label}:</strong> {v}</span>"
        chips_html += "</div>"
        return chips_html
    except:
        return f"<code>{th_json}</code>"

def build_fts_query(text: str) -> str:
    """Build an FTS5 MATCH expression that preserves token boundaries.

    Thin wrapper over app_helpers.build_fts_query so the Streamlit app and
    the FastAPI API build identical queries.
    """
    from app_helpers import build_fts_query as _b
    return _b(text)


# Helper to call Gemini using the modern Interactions API with gemini-3.8-flash
def call_gemini_interactions(client, text_prompt, audio_bytes=None, audio_mime_type="audio/wav",
                              task="reason", **kwargs):
    """Backwards-compatible wrapper over gemini_router.

    The original implementation hard-coded gemini-3.8-flash with NO generation
    config: no thinking level, no max_output_tokens, no caching, no retry, and
    a fresh Client per call. Gemini 3.8 Flash doubles in price on 1 Jan 2027,
    right inside the May 2027 attempt window, so each call now routes to the
    cheapest model that can do the job.

    `task` selects the routing: "transcribe" | "extract" | "extract_precise"
    | "grade" | "reason".
    """
    import gemini_router
    try:
        return gemini_router.call(
            task,
            text_prompt,
            api_key=kwargs.pop("api_key", "") or "",
            client=client,
            audio_bytes=audio_bytes,
            audio_mime_type=audio_mime_type,
            **kwargs,
        )
    except gemini_router.GeminiError:
        raise
    except Exception:
        # Never let a router problem take the feature down.
        raise

def local_heuristic_extract(text):
    text_clean = text.strip()
    sec_match = re.search(r'\b(Section|Sec\.?|SA|AS|Rule|Article|Art\.?)\s*([0-9]+[A-Za-z0-9\(\)\/]*)', text_clean, re.IGNORECASE)
    if sec_match:
        prefix = sec_match.group(1).upper()
        if prefix.startswith('SEC'):
            sec_code = f"Sec {sec_match.group(2)}"
        elif prefix == 'SA':
            sec_code = f"SA {sec_match.group(2)}"
        elif prefix == 'AS':
            sec_code = f"AS {sec_match.group(2)}"
        elif prefix.startswith('RULE'):
            sec_code = f"Rule {sec_match.group(2)}"
        elif prefix.startswith('ART'):
            sec_code = f"Art {sec_match.group(2)}"
        else:
            sec_code = f"{sec_match.group(1)} {sec_match.group(2)}"
    else:
        sec_code = "Key Provision"

    lower = text_clean.lower()
    if any(k in lower for k in ['sa ', 'sqc', 'auditor', 'audit', 'caro', 'internal audit']):
        subject_code = 'PAPER_5'
        act = 'Standards on Auditing (SAs)'
    elif any(k in lower for k in ['gst', 'cgst', 'igst', 'itc', 'rcm', 'e-way', 'gstr']):
        subject_code = 'PAPER_3B'
        act = 'CGST Act, 2017'
    elif any(k in lower for k in ['tds', 'tcs', 'salary', 'house property', 'pgbp', 'capital gain', '87a', '115bac', 'advance tax']):
        subject_code = 'PAPER_3A'
        act = 'Income-tax Act, 2025'
    elif any(k in lower for k in ['cost', 'variance', 'overhead', 'process costing', 'eoq', 'cost sheet', 'c-v-p', 'bep']):
        subject_code = 'PAPER_4'
        act = 'Cost Accounting Standards'
    elif any(k in lower for k in ['leverage', 'wacc', 'npv', 'capital budgeting', 'dividend model', 'working capital', 'tandon']):
        subject_code = 'PAPER_6A'
        act = 'Financial Management Formulas'
    elif any(k in lower for k in ['porter', 'bcg', 'ansoff', 'strategy', 'swot', 'errc', 'blue ocean', '7s']):
        subject_code = 'PAPER_6B'
        act = 'Strategic Management Frameworks'
    elif any(k in lower for k in ['as ', 'balance sheet', 'consolidation', 'internal reconstruction', 'buy-back', 'branch accounting']):
        subject_code = 'PAPER_1'
        act = 'Accounting Standards'
    else:
        subject_code = 'PAPER_2'
        act = 'Companies Act, 2013'

    nums = re.findall(r'(\b\d+(?:\.\d+)?\s*(?:crore|lakh|crores|lakhs|%|days|months|years|rs\.?|inr)\b)', text_clean, re.IGNORECASE)
    thresholds = {}
    if nums:
        for idx, n in enumerate(nums[:4]):
            thresholds[f"Extracted Limit {idx+1}"] = n.strip()
    else:
        thresholds["General Condition"] = "Refer to statutory conditions"

    title = f"{sec_code} Key Lecture Takeaways"
    key_provisions = text_clean
    common_mistakes = "Ensure exact statutory thresholds and conditions are satisfied."
    mnemonic = f"{sec_code[:6].replace(' ', '')}-CORE: Review threshold limits and conditions."
    scenario_question = f"Explain the statutory requirements, procedural conditions, and practical implications of {sec_code} based on recent provisions."
    model_answer = f"Under {act}, {sec_code} requires strict compliance with the following core provisions:\n{text_clean}"
    keywords = f"{sec_code}, {act}, statutory compliance, limits"

    return {
        "section_code": sec_code,
        "title": title,
        "subject_code": subject_code,
        "applicable_act": act,
        "key_provisions": key_provisions,
        "thresholds_json": json.dumps(thresholds),
        "common_mistakes": common_mistakes,
        "mnemonic": mnemonic,
        "scenario_question": scenario_question,
        "model_answer": model_answer,
        "required_keywords": keywords
    }

# -------------------------------------------------------------
# SIDEBAR: BRAND, PERSISTENT AI STATUS & STATUTORY ANALYTICS
# -------------------------------------------------------------
st.sidebar.markdown("""
<div style="padding: 6px 0 12px 0;">
    <h2 style="margin: 0; font-size: 1.45rem; font-weight: 800; color: #f8fafc; letter-spacing: -0.5px;">⚖️ ArthaRecall Law</h2>
    <div style="display: inline-block; margin-top: 6px; padding: 2px 10px; background: rgba(16, 185, 129, 0.15); border: 1px solid rgba(16, 185, 129, 0.4); border-radius: 9999px; font-size: 0.74rem; font-weight: 600; color: #34d399;">
        🎯 Paper 2: Jan / May 2027
    </div>
    <p style="margin-top: 8px; font-size: 0.78rem; color: #94a3b8; line-height: 1.4;">
        Companies Act 2013 • Foreign Cos • GCA • Interpretation • FEMA • LLP Act
    </p>
</div>
""", unsafe_allow_html=True)

# Persistent Gemini Key Management
# The key lives in st.session_state so it belongs to THIS browser session.
# On a shared deployment it is never written to disk (see config_manager).
from config_manager import is_shared_deploy

_shared = is_shared_deploy()
_key_source = "session"

if api_key:
    masked_key = f"••••••••{api_key[-4:]}" if len(api_key) > 4 else "••••••••"
    _scope_text = (
        "Held for this session only — never written to disk."
        if _shared else "Persistent locally across refreshes."
    )
    st.sidebar.markdown(f"""
    <div style="background: rgba(16, 185, 129, 0.08); border: 1px solid rgba(16, 185, 129, 0.3); border-radius: 8px; padding: 10px 12px; margin-bottom: 8px;">
        <div style="display: flex; align-items: center; justify-content: space-between;">
            <span style="font-size: 0.82rem; font-weight: 600; color: #10b981;">🟢 Gemini Active</span>
            <span style="font-family: monospace; font-size: 0.72rem; color: #94a3b8;">{masked_key}</span>
        </div>
        <div style="font-size: 0.72rem; color: #64748b; margin-top: 4px;">{_scope_text}</div>
    </div>
    """, unsafe_allow_html=True)

    with st.sidebar.expander("⚙️ Manage AI Key", expanded=False):
        new_key = st.text_input("Update Gemini API Key", value=api_key, type="password", key="update_gemini_key_input")
        col_k1, col_k2 = st.columns(2)
        with col_k1:
            if st.button("💾 Use This Key", use_container_width=True):
                if new_key.strip():
                    st.session_state["gemini_api_key"] = new_key.strip()
                    if _shared:
                        save_persistent_api_key(new_key.strip(), allow_persist=False)
                        st.toast("✅ Key active for this session (not saved to disk).", icon="🔒")
                    else:
                        save_persistent_api_key(new_key.strip())
                        st.toast("✅ Gemini API Key saved permanently!", icon="🔒")
                    st.rerun()
        with col_k2:
            if st.button("🗑️ Remove", use_container_width=True):
                st.session_state.pop("gemini_api_key", None)
                delete_persistent_api_key()
                st.toast("API Key removed from storage.", icon="ℹ️")
                st.rerun()
else:
    st.sidebar.markdown("""
    <div style="background: rgba(245, 158, 11, 0.1); border: 1px solid rgba(245, 158, 11, 0.3); border-radius: 8px; padding: 10px 12px; margin-bottom: 8px;">
        <div style="font-size: 0.82rem; font-weight: 600; color: #f59e0b;">🟡 Gemini API Key Required</div>
        <div style="font-size: 0.72rem; color: #94a3b8; margin-top: 4px;">Enables voice transcription & AI recall evaluation.</div>
    </div>
    """, unsafe_allow_html=True)
    with st.sidebar.expander("🔑 Enter Free Gemini Key", expanded=True):
        new_key_input = st.text_input("Paste API Key", placeholder="AIzaSy...", type="password", key="new_gemini_key_input", help="Get a free key at aistudio.google.com with zero credit card.")
        if st.button("💾 Use This Key", type="primary", use_container_width=True):
            if new_key_input.strip():
                st.session_state["gemini_api_key"] = new_key_input.strip()
                if _shared:
                    save_persistent_api_key(new_key_input.strip(), allow_persist=False)
                    st.toast("🎉 Key active for this session. It is never written to disk, so no one else can spend your credits.", icon="🚀")
                else:
                    save_persistent_api_key(new_key_input.strip())
                    st.toast("🎉 Key saved permanently! You will never have to re-enter it.", icon="🚀")
                st.rerun()
            else:
                st.warning("Please paste a valid key.")

# Quick Stats from SQLite (Cached for instant navigation)
law_sections_count, due_cards_count, bucket_counts = get_cached_sidebar_stats()

st.sidebar.markdown("---")
# Clean visual stats cards
st.sidebar.markdown(f"""
<div style="background: #111827; border: 1px solid rgba(255, 255, 255, 0.08); border-radius: 10px; padding: 12px; margin-bottom: 12px;">
    <div style="display: flex; justify-content: space-between; align-items: baseline; margin-bottom: 8px;">
        <span style="font-size: 0.76rem; text-transform: uppercase; letter-spacing: 0.5px; color: #94a3b8;">Law Memory Vault</span>
        <span style="font-size: 1.2rem; font-weight: 700; color: #38bdf8;">{law_sections_count} <span style="font-size: 0.72rem; font-weight: 400; color: #64748b;">sections</span></span>
    </div>
    <div style="display: flex; justify-content: space-between; align-items: baseline;">
        <span style="font-size: 0.76rem; text-transform: uppercase; letter-spacing: 0.5px; color: #94a3b8;">Law Due Today</span>
        <span style="font-size: 1.2rem; font-weight: 700; color: {'#f43f5e' if due_cards_count > 0 else '#10b981'};">{due_cards_count} <span style="font-size: 0.72rem; font-weight: 400; color: #64748b;">cards</span></span>
    </div>
</div>
""", unsafe_allow_html=True)

st.sidebar.markdown("""
<div style="font-size: 0.78rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; color: #94a3b8; margin-bottom: 6px;">
    📈 Spaced Repetition Mastery
</div>
""", unsafe_allow_html=True)

col_b1, col_b2 = st.sidebar.columns(2)
col_b1.metric("Bucket 1 (Day 1)", bucket_counts.get(1, 0))
col_b2.metric("Bucket 2 (Day 3)", bucket_counts.get(2, 0))
col_b3, col_b4 = st.sidebar.columns(2)
col_b3.metric("Bucket 3 (Day 7)", bucket_counts.get(3, 0))
col_b4.metric("Bucket 4 (Mastered)", bucket_counts.get(4, 0))

# Credit meter — persistent SQLite ledger and live session analytics
with st.sidebar.expander("💎 AI Token & Cost Intelligence", expanded=False):
    usage_session = gemini_router.USAGE.snapshot()
    usage_lifetime = get_cached_token_ledger()

    view_mode = st.radio("Analytics Scope", ["Live Session", "All-Time Ledger"], horizontal=True, key="ai_scope_radio")

    if view_mode == "Live Session":
        calls_display = usage_session['calls']
        in_display = usage_session['input_tokens']
        out_display = usage_session['output_tokens']
        tot_display = in_display + out_display
        cost_usd = usage_session['est_cost_usd']
        cost_inr = round(cost_usd * 86.5, 2)
        cache_display = usage_session['cache_hits']
        models_display = usage_session['by_model']
    else:
        calls_display = usage_lifetime['lifetime_calls']
        in_display = usage_lifetime['lifetime_in']
        out_display = usage_lifetime['lifetime_out']
        tot_display = usage_lifetime['lifetime_tokens']
        cost_usd = usage_lifetime['lifetime_cost_usd']
        cost_inr = usage_lifetime['lifetime_cost_inr']
        cache_display = usage_session['cache_hits']
        models_display = {k: v['calls'] for k, v in usage_lifetime.get('model_breakdown', {}).items()}

    render_html(f"""
    <div style='background:rgba(15, 23, 42, 0.85); border:1px solid rgba(56, 189, 248, 0.3); border-radius:10px; padding:12px; margin-bottom:10px;'>
        <div style='display:flex; justify-content:space-between; align-items:center; margin-bottom:8px;'>
            <span style='font-size:0.75rem; font-weight:700; color:#38bdf8; text-transform:uppercase; letter-spacing:0.5px;'>Est. Spend</span>
            <span style='font-size:0.85rem; font-weight:800; color:#10b981; background:rgba(16, 185, 129, 0.15); padding:2px 8px; border-radius:6px; border:1px solid rgba(16, 185, 129, 0.3);'>
                ₹{cost_inr} <span style='font-size:0.7rem; color:#94a3b8; font-weight:500;'>(${cost_usd:.4f})</span>
            </span>
        </div>
        <div style='display:grid; grid-template-columns: 1fr 1fr; gap:6px; margin-bottom:8px;'>
            <div style='background:rgba(30, 41, 59, 0.7); padding:6px 8px; border-radius:6px; border:1px solid rgba(255,255,255,0.06);'>
                <div style='font-size:0.68rem; color:#94a3b8;'>Total Tokens</div>
                <div style='font-size:0.95rem; font-weight:700; color:#f8fafc;'>{tot_display:,}</div>
                <div style='font-size:0.65rem; color:#64748b;'>{in_display:,} in / {out_display:,} out</div>
            </div>
            <div style='background:rgba(30, 41, 59, 0.7); padding:6px 8px; border-radius:6px; border:1px solid rgba(255,255,255,0.06);'>
                <div style='font-size:0.68rem; color:#94a3b8;'>API Requests</div>
                <div style='font-size:0.95rem; font-weight:700; color:#f8fafc;'>{calls_display}</div>
                <div style='font-size:0.65rem; color:#38bdf8;'>{cache_display} Cache Saved</div>
            </div>
        </div>
        <div style='font-size:0.72rem; color:#94a3b8; border-top:1px solid rgba(255,255,255,0.08); padding-top:6px;'>
            <strong style='color:#cbd5e1;'>Active Engines:</strong> {", ".join(f"{m.replace('gemini-', '')} (x{c})" for m, c in models_display.items()) if models_display else "Standby"}
        </div>
    </div>
    """)

    if usage_lifetime.get('task_breakdown') and view_mode == "All-Time Ledger":
        st.caption("Spend by Task Category:")
        for tsk, dat in usage_lifetime['task_breakdown'].items():
            st.markdown(f"- **{tsk}**: {dat['calls']} calls · {dat['tokens']:,} tok · ₹{dat['cost_inr']}")

    col_rst1, col_rst2 = st.columns(2)
    with col_rst1:
        if st.button("🔄 Reset Session", key="btn_reset_usage", use_container_width=True):
            gemini_router.USAGE.reset()
            gemini_router.clear_cache()
            st.rerun()
    with col_rst2:
        if st.button("🧹 Clear Ledger", key="btn_clear_ledger", use_container_width=True):
            try:
                c_conn = get_db()
                c_conn.execute("DELETE FROM ai_token_ledger")
                c_conn.commit()
                c_conn.close()
                clear_vault_caches()
                st.rerun()
            except Exception:
                pass

# -------------------------------------------------------------
# SIDEBAR: NARRATOR VOICE (NEERJA & PRABHAT STUDIO VOICES)
# -------------------------------------------------------------
st.sidebar.markdown("""
<div style="font-size: 0.78rem; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; color: #94a3b8; margin: 12px 0 6px 0;">
    🎙️ Narrator & Speech Engine
</div>
""", unsafe_allow_html=True)

voice_options = {
    "👩‍💼 Neerja (Studio Female — Fluent Indian English)": "en-IN-NeerjaNeural",
    "👨‍💼 Prabhat (Studio Male — Fluent Indian English)": "en-IN-PrabhatNeural",
}

default_voice_label = st.session_state.get("selected_voice_label", "👩‍💼 Neerja (Studio Female — Fluent Indian English)")
if default_voice_label not in voice_options:
    default_voice_label = "👩‍💼 Neerja (Studio Female — Fluent Indian English)"

selected_voice_label = st.sidebar.radio(
    "Active Narrator Voice:",
    list(voice_options.keys()),
    index=list(voice_options.keys()).index(default_voice_label),
    key="narrator_voice_radio",
    help="Powers all in-browser audio players and offline chapter MP3 downloads across the app."
)
st.session_state["selected_voice_label"] = selected_voice_label
st.session_state["selected_voice_model"] = voice_options[selected_voice_label]

col_spd1, col_spd2 = st.sidebar.columns([1.5, 1.5])
with col_spd1:
    speed_choice = st.selectbox("Reading Pace", ["Normal (1.0x)", "Deliberate (0.9x)", "Fast (1.15x)", "Rapid (1.25x)"], index=0, key="voice_pace_select")
    rate_map = {"Normal (1.0x)": "-2%", "Deliberate (0.9x)": "-10%", "Fast (1.15x)": "+15%", "Rapid (1.25x)": "+25%"}
    st.session_state["selected_voice_rate"] = rate_map.get(speed_choice, "-2%")
with col_spd2:
    st.write("")
    st.write("")
    if st.button("▶️ Test Voice", key="btn_test_sidebar_voice", use_container_width=True):
        st.session_state["active_audio"] = {
            "target_tab": "global",
            "title": "Voice Calibration Sample",
            "text": "Hello Shiva. Project 88 Corporate and Other Laws narrator is calibrated and ready for your May 2027 preparation."
        }
        st.rerun()

# GLOBAL TEST AUDIO SLOT (Sidebar 'Test Voice' renders once here — zero duplicate tab IDs)
if st.session_state.get("active_audio") and st.session_state["active_audio"].get("target_tab") == "global":
    col_g_aud, col_g_x = st.columns([8.5, 1.5])
    with col_g_aud:
        render_audio_controller(
            title=st.session_state["active_audio"]["title"],
            raw_text=st.session_state["active_audio"]["text"],
            show_preview=False,
            key_suffix="global"
        )
    with col_g_x:
        st.write("")
        if st.button("✖ Close Audio", key="btn_close_audio_global", use_container_width=True):
            st.session_state["active_audio"] = None
            st.rerun()

# TOP-LEVEL LAZY NAVIGATION (executes ONLY the active section on each click)
# -------------------------------------------------------------
NAV_OPTIONS = [
    "🏛️ Memory Vault",
    "🎯 Grill Master",
    "🔍 Statutory Search",
    "🎙️ Voice Intake",
    "⚡ Revision Sheets",
]
with st.container(key="obsidian_nav"):
    active_tab = st.radio(
        "Workspace Navigation",
        NAV_OPTIONS,
        horizontal=True,
        key="active_nav_tab",
        label_visibility="collapsed",
    )

# -------------------------------------------------------------
# TAB 1: SYLLABUS SEQUENCE & MEMORY VAULT (1-SCREEN LAW SPOTLIGHT)
# -------------------------------------------------------------
if active_tab == "🏛️ Memory Vault":
    st.markdown("#### 🏛️ Corporate & Other Laws — Strict Chapter & Section Sequence")

    subject_options = [
        ("PAPER_2", "📜 Paper 2: Corporate and Other Laws (Companies Act 2013 & Other Laws)"),
        ("PAPER_3A", "💰 Paper 3A: Income-tax Law (Income-tax Act, 2025)"),
        ("PAPER_3B", "📦 Paper 3B: Goods and Services Tax (CGST / IGST Act)"),
        ("PAPER_5", "🛡️ Paper 5: Auditing and Ethics (All SAs & Company Audit)"),
        ("PAPER_1", "📊 Paper 1: Advanced Accounting (AS 1 to AS 29 Standards)"),
        ("PAPER_4", "🧮 Paper 4: Cost and Management Accounting (Formulas & Cost Sheet)"),
        ("PAPER_6A", "📈 Paper 6A & 6B: FM & Strategic Management (Formulas & Models)")
    ]

    col_top_sub, col_top_ch = st.columns([1.8, 2.2])
    with col_top_sub:
        selected_subject_tuple = st.selectbox(
            "Select Paper to Revise:",
            options=subject_options,
            format_func=lambda x: x[1]
        )
        selected_pcode = selected_subject_tuple[0]

    # Cached chapter lookup (zero DB roundtrip per section click)
    chapters_list = get_cached_chapters(selected_pcode)

    if not chapters_list:
        st.info("No sections loaded in this paper yet. Use the intake tab to add notes or seed data.")
    else:
        total_sec_in_paper = sum(c['sec_count'] for c in chapters_list)
        with col_top_ch:
            ch_dict = {f"Ch {c['chapter_number']}: {c['title']} ({c['sec_count']})": c for c in chapters_list}
            ch_options = list(ch_dict.keys())
            ch_sess_key = f"active_ch_{selected_pcode}"
            default_ch_idx = 0
            if ch_sess_key in st.session_state and st.session_state[ch_sess_key] in ch_options:
                default_ch_idx = ch_options.index(st.session_state[ch_sess_key])

            selected_ch_label = st.selectbox(
                "📂 Active Chapter (Instant Spotlight):",
                options=ch_options,
                index=default_ch_idx,
                key=f"sb_chapter_{selected_pcode}"
            )
            st.session_state[ch_sess_key] = selected_ch_label
            active_chapter_selected = ch_dict[selected_ch_label]

        col_q1, col_q2, col_q3, col_q4 = st.columns([2.4, 1.0, 0.85, 1.0])
        with col_q1:
            keyword_filter = st.text_input("Filter Law", placeholder="🔍 Quick filter (e.g. '2(85)', 'CSR', 'e-Form', 'ADT-4', '380', 'FEMA')", label_visibility="collapsed")
        with col_q2:
            amendments_only = st.toggle("⚡ Amendments", value=False, help="Show only ICAI Jan/May 2027 amended sections (Small Co 10/100 Cr, e-Form AOC-1/2/4, ZCZP CSR, Electronic ADT-4)!")
        with col_q3:
            quiz_mode = st.toggle("❓ Quiz", value=False, help="Hides section titles & bare text to test active recall!")
        with col_q4:
            show_all_chapters = st.toggle("📜 All Chapters", value=False, help="Display all chapters sequentially.")

        # -------------------------------------------------------------
        # 🎧 CONTINUOUS AUDIO LECTURE MARATHON DOCK
        # -------------------------------------------------------------
        with st.expander(f"🎧 Audio Marathon Mode ({total_sec_in_paper} Sections)", expanded=bool(st.session_state.get("active_audio") and st.session_state["active_audio"].get("target_tab") == "memory" and st.session_state["active_audio"].get("is_marathon"))):
            st.caption("Auto-sequential audio marathon for commuting, morning walks, or pre-exam night revision with pace controls.")
            col_m1, col_m2, col_m3 = st.columns([2.5, 2.5, 2.0])
            with col_m1:
                marathon_scope = st.radio(
                    "Playback Scope:",
                    [
                        f"Active Chapter Only (Ch {active_chapter_selected['chapter_number']}: {active_chapter_selected['sec_count']} items)",
                        f"Full Paper Marathon (All {total_sec_in_paper} Sections)"
                    ],
                    key=f"rad_marathon_scope_{selected_pcode}"
                )
            with col_m2:
                marathon_track = st.radio(
                    "Track Depth / Style:",
                    [
                        "🎓 Full Masterclass (Provisions + Limits + Traps)",
                        "⚡ Mnemonics & Traps Only (Rapid 10-Min Sprint)",
                        "📜 Verbatim Statutory Provisions"
                    ],
                    key=f"rad_marathon_track_{selected_pcode}"
                )
            with col_m3:
                st.markdown("<div style='height:24px;'></div>", unsafe_allow_html=True)
                if st.button("▶️ Launch Audio Marathon", type="primary", use_container_width=True, key=f"btn_marathon_{selected_pcode}"):
                    if marathon_scope.startswith("Active Chapter Only"):
                        target_chs = [active_chapter_selected]
                    else:
                        target_chs = chapters_list

                    assembled_script = []
                    for target_c in target_chs:
                        sec_records = get_cached_sections_for_chapter(target_c['id'], "", False)
                        if not sec_records:
                            continue

                        assembled_script.append(f"Chapter {target_c['chapter_number']}: {target_c['title']}.")

                        for s_dict in sec_records:
                            s_code = s_dict['section_code']
                            s_title = s_dict['title']
                            s_prov = s_dict['key_provisions']
                            s_mnem = s_dict.get('mnemonic', '')
                            s_trap = s_dict.get('common_mistakes', '')
                            s_bare = s_dict.get('bare_act_text', '')
                            s_th = s_dict.get('thresholds_json', '')

                            if marathon_track.startswith("🎓 Full Masterclass"):
                                item_text = f"{s_code}: {s_title}. {s_prov}. "
                                if s_th and s_th != "{}":
                                    try:
                                        th_obj = json.loads(s_th)
                                        th_items = [f"{k.replace('_', ' ').title()}: {v}" for k, v in th_obj.items() if v]
                                        if th_items:
                                            item_text += "Statutory Limits: " + ", ".join(th_items) + ". "
                                    except Exception:
                                        pass
                                if s_mnem:
                                    item_text += f"Memory hook: {s_mnem}. "
                                if s_trap:
                                    item_text += f"ICAI Exam Trap: {s_trap}. "
                                item_text += "Next statutory item. "
                                assembled_script.append(item_text)

                            elif marathon_track.startswith("⚡ Mnemonics & Traps"):
                                item_text = f"{s_code}: {s_title}. "
                                if s_mnem:
                                    item_text += f"Memory hook: {s_mnem}. "
                                if s_trap:
                                    item_text += f"Exam trap: {s_trap}. "
                                assembled_script.append(item_text)

                            elif marathon_track.startswith("📜 Verbatim Statutory Provision"):
                                text_to_use = s_bare if s_bare else s_prov
                                item_text = f"{s_code}: {s_title}. Statutory text: {text_to_use}. Next statutory item. "
                                assembled_script.append(item_text)

                    if assembled_script:
                        full_lecture_text = " ".join(assembled_script)
                        scope_label = f"Chapter {active_chapter_selected['chapter_number']}" if marathon_scope.startswith("Active Chapter Only") else selected_subject_tuple[1].split(':')[0]
                        track_label = marathon_track.split('(')[0].strip()
                        st.session_state["active_audio"] = {
                            "target_tab": "memory",
                            "is_marathon": True,
                            "title": f"{scope_label} — {track_label}",
                            "text": full_lecture_text
                        }
                        st.rerun()

        # Audio Player Bar ONLY when Memory Vault marathon/chapter audio is active
        if st.session_state.get("active_audio") and st.session_state["active_audio"].get("target_tab") == "memory":
            col_aud_ctrl, col_aud_close = st.columns([8.5, 1.5])
            with col_aud_ctrl:
                render_audio_controller(
                    title=st.session_state["active_audio"]["title"],
                    raw_text=st.session_state["active_audio"]["text"],
                    key_suffix="memory"
                )
            with col_aud_close:
                st.write("")
                if st.button("✖ Close Audio", key="btn_close_audio_tab1"):
                    st.session_state["active_audio"] = None
                    st.rerun()

        chapters_to_render = chapters_list if show_all_chapters else [active_chapter_selected]

        for ch in chapters_to_render:
            ch_id = ch['id']
            ch_num = ch['chapter_number']
            ch_title = ch['title']

            sections_in_ch = get_cached_sections_for_chapter(ch_id, keyword_filter.strip(), amendments_only)
            if not sections_in_ch:
                continue

            with st.expander(f"📖 Chapter {ch_num}: {ch_title} ({len(sections_in_ch)} items)", expanded=True):
                # Ultra-compact 1-row Chapter Audio + Spotlight Toggle Bar
                col_ch1, col_ch2, col_ch3 = st.columns([1.4, 1.5, 2.3])
                with col_ch1:
                    if st.button(f"▶️ Revise Ch {ch_num} Aloud", key=f"ch_audio_{ch_id}", use_container_width=True):
                        chapter_audio = build_chapter_masterclass_script(ch_num, ch_title, sections_in_ch)
                        st.session_state["active_audio"] = {
                            "target_tab": "memory",
                            "is_marathon": False,
                            "title": f"Chapter {ch_num}: {ch_title}",
                            "text": chapter_audio
                        }
                        st.rerun()
                with col_ch2:
                    if st.button("📥 Chapter MP3", key=f"btn_dl_audio_{ch_id}", use_container_width=True):
                        st.session_state[f"show_dl_{ch_id}"] = not st.session_state.get(f"show_dl_{ch_id}", False)
                with col_ch3:
                    spotlight_mode = st.toggle(
                        "🎯 1-Section Spotlight (1 Screen • Fast Learning)",
                        value=True,
                        key=f"tg_spotlight_{ch_id}",
                        help="Displays one section per screen with full provisions and explanation. Click any pill below to switch instantly!"
                    )

                if st.session_state.get(f"show_dl_{ch_id}"):
                    with st.spinner(f"Preparing studio-grade offline audio for Chapter {ch_num}..."):
                        chapter_summary_script = build_chapter_masterclass_script(ch_num, ch_title, sections_in_ch)
                        cleaned_script = advanced_legal_speech_cleaner(chapter_summary_script)
                        clean_ch_name = re.sub(r'[^a-zA-Z0-9]', '_', ch_title)[:25]
                        active_v = st.session_state.get('selected_voice_model', audio_generator.VOICE_PRIMARY)
                        active_r = st.session_state.get('selected_voice_rate', '-2%')
                        mp3_file = audio_generator.generate_audio_file(cleaned_script, f"chapter_{ch_id}_{clean_ch_name}", voice=active_v, rate=active_r)
                        if mp3_file and os.path.exists(mp3_file):
                            with open(mp3_file, "rb") as f_aud:
                                mp3_bytes = f_aud.read()
                            col_p1, col_p2 = st.columns([3, 1.5])
                            with col_p1:
                                st.audio(mp3_bytes, format="audio/mpeg")
                            with col_p2:
                                st.download_button(
                                    label=f"💾 Save Ch {ch_num} MP3",
                                    data=mp3_bytes,
                                    file_name=f"CA_Inter_Ch{ch_num}_{clean_ch_name}.mp3",
                                    mime="audio/mpeg",
                                    key=f"dl_btn_file_{ch_id}",
                                    use_container_width=True
                                )
                        else:
                            st.warning("Could not synthesize audio file offline.")

                if spotlight_mode and not show_all_chapters:
                    # ---------------------------------------------------------
                    # 🎯 SINGLE-SECTION SPOTLIGHT CANVAS (1 SCREEN • INSTANT FOCUS)
                    # ---------------------------------------------------------
                    n_sec = len(sections_in_ch)
                    sess_idx_key = f"active_sec_idx_{ch_id}"
                    pill_key = f"spotlight_pills_{ch_id}"
                    curr_idx = st.session_state.get(sess_idx_key, 0)
                    if curr_idx >= n_sec or curr_idx < 0:
                        curr_idx = 0
                        st.session_state[sess_idx_key] = 0

                    sec_codes = [sec['section_code'] for sec in sections_in_ch]
                    if st.session_state.get(pill_key) not in sec_codes:
                        st.session_state[pill_key] = sec_codes[curr_idx]

                    def _set_sec_idx(new_idx: int, idx_k=sess_idx_key, p_k=pill_key, codes=sec_codes):
                        st.session_state[idx_k] = new_idx
                        st.session_state[p_k] = codes[new_idx]

                    def _on_pill_select(idx_k=sess_idx_key, p_k=pill_key, codes=sec_codes):
                        chosen = st.session_state.get(p_k)
                        if chosen in codes:
                            st.session_state[idx_k] = codes.index(chosen)
                        else:
                            st.session_state[p_k] = codes[st.session_state.get(idx_k, 0)]

                    # 1. Interactive Section Navigation Ribbon (zero remount, instant 1-pass switch)
                    st.pills(
                        "⚡ Jump to Any Section (1-Click Instant Canvas):",
                        sec_codes,
                        key=pill_key,
                        on_change=_on_pill_select,
                    )
                    curr_idx = st.session_state.get(sess_idx_key, 0)
                    if curr_idx >= n_sec or curr_idx < 0:
                        curr_idx = 0

                    # 2. Top Navigation Controls Bar
                    col_prev, col_counter, col_next = st.columns([1.5, 3.0, 1.5])
                    with col_prev:
                        if curr_idx > 0:
                            prev_label = sections_in_ch[curr_idx - 1]['section_code']
                            st.button(
                                f"⬅️ Prev ({prev_label})",
                                key=f"btn_prev_top_{ch_id}",
                                use_container_width=True,
                                on_click=_set_sec_idx,
                                args=(curr_idx - 1,),
                            )
                        else:
                            st.button("⬅️ Chapter Start", disabled=True, key=f"btn_prev_top_dis_{ch_id}", use_container_width=True)

                    with col_counter:
                        active_sec_code = sections_in_ch[curr_idx]['section_code']
                        st.markdown(f"""
                        <div style='text-align:center; padding:7px 14px; background:linear-gradient(135deg, rgba(56, 189, 248, 0.12) 0%, rgba(14, 165, 233, 0.2) 100%); border:1px solid rgba(56, 189, 248, 0.4); border-radius:24px; font-weight:700; color:#38bdf8; font-size:0.86rem; box-shadow:0 2px 10px rgba(14, 165, 233, 0.15);'>
                            🎯 Section {curr_idx + 1} of {n_sec} &nbsp;•&nbsp; <span style='color:#f8fafc;'>{active_sec_code}</span>
                        </div>
                        """, unsafe_allow_html=True)

                    with col_next:
                        if curr_idx < n_sec - 1:
                            next_label = sections_in_ch[curr_idx + 1]['section_code']
                            st.button(
                                f"Next ({next_label}) ➡️",
                                key=f"btn_next_top_{ch_id}",
                                use_container_width=True,
                                type="primary",
                                on_click=_set_sec_idx,
                                args=(curr_idx + 1,),
                            )
                        else:
                            st.button("Chapter Completed 🎉", disabled=True, key=f"btn_next_top_dis_{ch_id}", use_container_width=True)

                    # 3. Active Section Full-Bleed Bento Card (Consolidated HTML for instant render)
                    s = dict(sections_in_ch[curr_idx])

                    priority_badge = ""
                    if s.get('exam_priority') == 'HIGH':
                        priority_badge = "<span style='background:rgba(239, 68, 68, 0.15); border:1px solid rgba(239, 68, 68, 0.4); color:#f87171; padding:3px 10px; border-radius:6px; font-size:0.75rem; font-weight:700;'>🔥 HIGH PRIORITY</span>"

                    amendment_badge = ""
                    if s.get('is_amended'):
                        amendment_badge = "<span style='background:rgba(245, 158, 11, 0.15); border:1px solid rgba(245, 158, 11, 0.4); color:#fbbf24; padding:3px 10px; border-radius:6px; font-size:0.75rem; font-weight:700;'>⚡ LATEST AMENDMENT</span>"

                    legacy_badge = f"<span class='badge-legacy'>Legacy 1961: Sec {s['legacy_1961_ref']}</span>" if s.get('legacy_1961_ref') else ""

                    amend_banner = ""
                    if s.get('is_amended') and s.get('amendment_note'):
                        amend_banner = f"""
                        <div style='background:rgba(245, 158, 11, 0.08); border-left:4px solid #f59e0b; border:1px solid rgba(245, 158, 11, 0.3); padding:10px 14px; border-radius:6px; color:#fef3c7; font-size:0.88rem; margin:8px 0 12px 0;'>
                            <strong style='color:#fbbf24;'>⚡ ICAI May 2027 Amendment Details:</strong><br>{s['amendment_note']}
                        </div>
                        """

                    render_html(f"""
                    <div style='display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:10px; margin:10px 0 12px 0; padding:14px 18px; background:linear-gradient(145deg, #0b1120 0%, #0f172a 100%); border:1px solid rgba(56, 189, 248, 0.35); border-radius:10px; box-shadow:0 4px 18px rgba(0,0,0,0.3);'>
                        <div style='display:flex; align-items:center; gap:12px;'>
                            <span class='threshold-chip' style='font-size:1.05rem; font-weight:800; padding:6px 14px; background:rgba(56, 189, 248, 0.2); border-color:rgba(56, 189, 248, 0.6); color:#38bdf8;'>
                                {s['section_code']}
                            </span>
                            <span style='font-size:1.25rem; font-weight:700; color:#f8fafc; font-family:Inter, sans-serif;'>
                                {s['title'] if not quiz_mode else '[Title Hidden in Quiz Mode]'}
                            </span>
                        </div>
                        <div style='display:flex; gap:8px; flex-wrap:wrap; align-items:center;'>
                            {priority_badge}
                            {amendment_badge}
                            <span class='badge-act'>{s['applicable_act']}</span>
                            <span class='badge-itemtype'>{s['item_type']}</span>
                            {legacy_badge}
                        </div>
                    </div>
                    {amend_banner}
                    """)

                    # 4. Two-Column Split Bento Layout (1 Screen • Zero Inner Scrollbox)
                    col_bento_left, col_bento_right = st.columns([1.15, 0.85])
                    with col_bento_left:
                        if s.get('bare_act_text'):
                            if quiz_mode:
                                with st.expander("📜 Reveal Verbatim Bare Act Provision"):
                                    render_html(f"<div class='bare-act-box'>{s['bare_act_text']}</div>")
                            else:
                                render_html(f"""
                                <div class='bare-act-box'>
                                    <div style='font-weight:700; color:#38bdf8; font-size:0.78rem; letter-spacing:0.5px; text-transform:uppercase; margin-bottom:4px; font-family:Inter, sans-serif;'>📜 Verbatim Statutory Provision:</div>
                                    <div style='white-space:pre-wrap; line-height: 1.48;'>{s['bare_act_text']}</div>
                                </div>
                                """)

                        st.markdown(f"**📖 Legal Analysis & Conditions:**\n\n{s['key_provisions']}")

                    with col_bento_right:
                        right_blocks = []
                        chips = render_threshold_chips(s['thresholds_json'])
                        if chips:
                            right_blocks.append(f"<div style='font-weight:700; color:#f8fafc; font-size:0.9rem; margin-bottom:4px;'>🔢 Statutory Limits &amp; Key Numbers:</div>{chips}")
                        if s.get('mnemonic'):
                            right_blocks.append(f"<div class='mnemonic-box'>💡 <b>Memory Hook / Mnemonic:</b><br>{s['mnemonic']}</div>")
                        if s.get('common_mistakes'):
                            right_blocks.append(f"<div class='trap-alert'>⚠️ <b>ICAI Exam Trap:</b><br>{s['common_mistakes']}</div>")
                        if right_blocks:
                            render_html("".join(right_blocks))

                    # 5. Dedicated Section Audio Toolbar (100% On-Demand — ZERO lag when clicking sections!)
                    st.markdown("<div style='margin-top:8px;'></div>", unsafe_allow_html=True)
                    clean_code = re.sub(r'[^a-zA-Z0-9]', '_', s['section_code'])
                    active_v = st.session_state.get('selected_voice_model', audio_generator.VOICE_PRIMARY)
                    active_r = st.session_state.get('selected_voice_rate', '-2%')
                    col_act1, col_act2, col_act3 = st.columns([1.4, 1.4, 1.2])
                    with col_act1:
                        if st.button("🎧 Read Provision & Analysis Aloud", key=f"s_tts_full_{s['id']}", use_container_width=True, type="primary"):
                            audio_script = f"{s['section_code']}. {s['title']}. "
                            if s.get('bare_act_text'):
                                audio_script += f"Statutory Provision: {s['bare_act_text']}. "
                            audio_script += f"Legal Analysis: {s['key_provisions']}."
                            if s.get('common_mistakes'):
                                audio_script += f" ICAI Exam Trap: {s['common_mistakes']}."

                            st.session_state["spotlight_audio"] = {
                                "sec_id": s['id'],
                                "title": f"{s['section_code']}: {s['title']}",
                                "text": audio_script,
                                "filename_override": f"sec_{s['id']}_{clean_code}" if not s.get('common_mistakes') else None
                            }
                            st.rerun()

                    with col_act2:
                        if s.get('bare_act_text'):
                            if st.button("📜 Read Bare Act Text Only", key=f"s_tts_bare_{s['id']}", use_container_width=True):
                                st.session_state["spotlight_audio"] = {
                                    "sec_id": s['id'],
                                    "title": f"{s['section_code']} — Bare Act Text",
                                    "text": f"{s['section_code']}. {s['title']}. Statutory text: {s['bare_act_text']}",
                                    "filename_override": None
                                }
                                st.rerun()

                    with col_act3:
                        if st.session_state.get("ready_sec_dl_id") == s['id']:
                            sec_spoken = f"{s['section_code']}. {s['title']}. "
                            if s.get('bare_act_text'):
                                sec_spoken += f"Statutory Provision: {s['bare_act_text']}. "
                            sec_spoken += f"Legal Analysis: {s['key_provisions']}."
                            sec_clean_txt = advanced_legal_speech_cleaner(sec_spoken)
                            dl_base = f"sec_{s['id']}_{clean_code}"
                            with st.spinner("Preparing MP3..."):
                                sec_mp3 = audio_generator.generate_audio_file(sec_clean_txt, dl_base, voice=active_v, rate=active_r)
                            if sec_mp3 and os.path.exists(sec_mp3) and os.path.getsize(sec_mp3) > 100:
                                ext_dl = "wav" if sec_mp3.lower().endswith(".wav") else "mp3"
                                mime_dl = "audio/wav" if ext_dl == "wav" else "audio/mpeg"
                                with open(sec_mp3, "rb") as f_aud:
                                    st.download_button(
                                        label=f"💾 Save Section {ext_dl.upper()}",
                                        data=f_aud.read(),
                                        file_name=f"{clean_code}_Audio.{ext_dl}",
                                        mime=mime_dl,
                                        key=f"dl_btn_single_sec_{s['id']}",
                                        use_container_width=True
                                    )
                        else:
                            if st.button("📥 Download Section MP3", key=f"btn_prep_dl_{s['id']}", use_container_width=True):
                                st.session_state["ready_sec_dl_id"] = s['id']
                                st.rerun()

                    # Inline Audio Player directly inside Spotlight Card (keeps Provision & Explanation 100% visible above!)
                    spot_aud = st.session_state.get("spotlight_audio")
                    if spot_aud and spot_aud.get("sec_id") == s['id']:
                        col_sp_a, col_sp_x = st.columns([8.5, 1.5])
                        with col_sp_a:
                            render_audio_controller(
                                title=spot_aud["title"],
                                raw_text=spot_aud["text"],
                                filename_override=spot_aud.get("filename_override"),
                                show_preview=False,
                                key_suffix=f"spot_{s['id']}"
                            )
                        with col_sp_x:
                            st.write("")
                            if st.button("✖ Close", key=f"btn_close_spot_aud_{s['id']}", use_container_width=True):
                                st.session_state["spotlight_audio"] = None
                                st.rerun()

                    # 6. Bottom Navigation Controls (Slim 1-Row Flip Footer)
                    st.markdown("<div style='margin-top:8px;'></div>", unsafe_allow_html=True)
                    col_b_prev, col_b_counter, col_b_next = st.columns([1.5, 3.0, 1.5])
                    with col_b_prev:
                        if curr_idx > 0:
                            st.button(
                                "⬅️ Previous Section",
                                key=f"btn_prev_bot_{ch_id}",
                                use_container_width=True,
                                on_click=_set_sec_idx,
                                args=(curr_idx - 1,),
                            )
                    with col_b_counter:
                        st.caption(f"⚡ Section {curr_idx + 1} of {n_sec} • Click any pill or Next to move without scrolling.")
                    with col_b_next:
                        if curr_idx < n_sec - 1:
                            st.button(
                                "Next Section ➡️",
                                key=f"btn_next_bot_{ch_id}",
                                use_container_width=True,
                                type="primary",
                                on_click=_set_sec_idx,
                                args=(curr_idx + 1,),
                            )

                else:
                    # ---------------------------------------------------------
                    # 📜 CLASSIC ALL-SECTIONS SCROLLING LIST
                    # ---------------------------------------------------------
                    for row in sections_in_ch:
                        s = dict(row)
                        
                        priority_badge = ""
                        if s.get('exam_priority') == 'HIGH':
                            priority_badge = "<span style='background:rgba(239, 68, 68, 0.15); border:1px solid rgba(239, 68, 68, 0.4); color:#f87171; padding:2px 8px; border-radius:6px; font-size:0.75rem; font-weight:700;'>🔥 HIGH PRIORITY</span>"
                        
                        amendment_badge = ""
                        if s.get('is_amended'):
                            amendment_badge = "<span style='background:rgba(245, 158, 11, 0.15); border:1px solid rgba(245, 158, 11, 0.4); color:#fbbf24; padding:2px 8px; border-radius:6px; font-size:0.75rem; font-weight:700;'>⚡ LATEST AMENDMENT</span>"

                        legacy_badge = f"<span class='badge-legacy'>Legacy 1961: Sec {s['legacy_1961_ref']}</span>" if s.get('legacy_1961_ref') else ""

                        render_html(f"""
                        <div style='display:flex; justify-content:space-between; align-items:flex-start; flex-wrap:wrap; gap:8px; margin-bottom:12px; padding:12px 14px; background:rgba(15, 23, 42, 0.7); border:1px solid rgba(56, 189, 248, 0.25); border-radius:8px;'>
                            <div style='display:flex; align-items:center; gap:8px;'>
                                <span class='threshold-chip' style='font-size:0.9rem; padding:4px 10px; background:rgba(56, 189, 248, 0.15); border-color:rgba(56, 189, 248, 0.4); color:#38bdf8;'>
                                    {s['section_code']}
                                </span>
                                <span style='font-size:1.15rem; font-weight:700; color:#f8fafc;'>
                                    {s['title'] if not quiz_mode else '[Title Hidden in Quiz Mode]'}
                                </span>
                            </div>
                            <div style='display:flex; gap:6px; flex-wrap:wrap; align-items:center;'>
                                {priority_badge}
                                {amendment_badge}
                                <span class='badge-act'>{s['applicable_act']}</span>
                                <span class='badge-itemtype'>{s['item_type']}</span>
                                {legacy_badge}
                            </div>
                        </div>
                        """)

                        if s.get('is_amended') and s.get('amendment_note'):
                            render_html(f"""
                            <div style='background:rgba(245, 158, 11, 0.08); border-left:4px solid #f59e0b; border:1px solid rgba(245, 158, 11, 0.3); padding:10px 14px; border-radius:6px; color:#fef3c7; font-size:0.88rem; margin:8px 0 12px 0;'>
                                <strong style='color:#fbbf24;'>⚡ ICAI May 2027 Amendment Details:</strong><br>{s['amendment_note']}
                            </div>
                            """)

                        if s.get('bare_act_text'):
                            if quiz_mode:
                                with st.expander("📜 Reveal Verbatim Bare Act Provision"):
                                    render_html(f"<div class='bare-act-box'>{s['bare_act_text']}</div>")
                            else:
                                render_html(f"""
                                <div class='bare-act-box'>
                                    <div style='font-weight:700; color:#38bdf8; font-size:0.8rem; letter-spacing:0.5px; text-transform:uppercase; margin-bottom:6px; font-family:Inter, sans-serif;'>📜 Verbatim Statutory Provision:</div>
                                    <div style='white-space:pre-wrap;'>{s['bare_act_text']}</div>
                                </div>
                                """)

                        col_card_left, col_card_right = st.columns([1.1, 0.9])
                        with col_card_left:
                            st.markdown(f"**📖 Statutory Analysis & Conditions:**\n\n{s['key_provisions']}")
                            chips = render_threshold_chips(s['thresholds_json'])
                            if chips:
                                st.markdown("**🔢 Statutory Limits & Key Numbers:**")
                                render_html(chips)
                        with col_card_right:
                            if s.get('mnemonic'):
                                render_html(f"<div class='mnemonic-box'>💡 <b>Memory Hook / Mnemonic:</b><br>{s['mnemonic']}</div>")
                            if s.get('common_mistakes'):
                                render_html(f"<div class='trap-alert'>⚠️ <b>ICAI Exam Trap:</b><br>{s['common_mistakes']}</div>")

                        col_act1, col_act2, col_act3 = st.columns([1.2, 1.2, 1.6])
                        with col_act1:
                            if st.button("🔊 Read Analysis", key=f"s_tts_{s['id']}", use_container_width=True):
                                spoken = f"{s['section_code']}. {s['title']}. {s['key_provisions']}"
                                st.session_state["spotlight_audio"] = {
                                    "sec_id": s['id'],
                                    "title": f"{s['section_code']} — Analysis",
                                    "text": spoken,
                                    "filename_override": None
                                }
                                st.rerun()
                        with col_act2:
                            if s.get('bare_act_text'):
                                if st.button("📜 Read Provision", key=f"s_tts_act_{s['id']}", use_container_width=True):
                                    spoken_act = f"{s['section_code']}. {s['bare_act_text']}"
                                    st.session_state["spotlight_audio"] = {
                                        "sec_id": s['id'],
                                        "title": f"{s['section_code']} — Statutory Provision",
                                        "text": spoken_act,
                                        "filename_override": None
                                    }
                                    st.rerun()
                        with col_act3:
                            st.empty()

                        spot_aud_classic = st.session_state.get("spotlight_audio")
                        if spot_aud_classic and spot_aud_classic.get("sec_id") == s['id']:
                            col_cl_a, col_cl_x = st.columns([8.5, 1.5])
                            with col_cl_a:
                                render_audio_controller(
                                    title=spot_aud_classic["title"],
                                    raw_text=spot_aud_classic["text"],
                                    show_preview=False,
                                    key_suffix=f"classic_{s['id']}"
                                )
                            with col_cl_x:
                                st.write("")
                                if st.button("✖ Close", key=f"btn_close_cl_aud_{s['id']}", use_container_width=True):
                                    st.session_state["spotlight_audio"] = None
                                    st.rerun()

                        st.markdown("---")

# -------------------------------------------------------------
# TAB 2: ICAI GRILL MASTER (LAW ACTIVE RECALL)
# -------------------------------------------------------------
elif active_tab == "🎯 Grill Master":
    st.subheader("🎯 ICAI Grill Master — Paper 2 Law Active Recall")
    st.caption("Focused active recall drilling across Paper 2: Corporate & Other Laws (2 Marks Deterministic Statutory/Threshold Check + 3 Marks Legal Logic).")

    # Audio Player Bar ONLY when triggered inside Grill Master
    if st.session_state.get("active_audio") and st.session_state["active_audio"].get("target_tab") == "grill":
        col_aud_ctrl, col_aud_close = st.columns([8.5, 1.5])
        with col_aud_ctrl:
            render_audio_controller(
                title=st.session_state["active_audio"]["title"],
                raw_text=st.session_state["active_audio"]["text"],
                key_suffix="grill"
            )
        with col_aud_close:
            st.write("")
            if st.button("✖ Close Audio", key="btn_close_audio_tab2"):
                st.session_state["active_audio"] = None
                st.rerun()

    if st.session_state.pop("_switch_to_drill", False):
        st.session_state["grill_mode_toggle"] = "⚡ On-Demand Chapter Drill (Free Practice)"

    col_gm1, col_gm2 = st.columns([2.4, 1.6])
    with col_gm1:
        grill_mode = st.radio(
            "Testing Mode:",
            ["📅 Daily Spaced Repetition Queue (Scheduled)", "⚡ On-Demand Chapter Drill (Free Practice)"],
            horizontal=True,
            key="grill_mode_toggle"
        )
    with col_gm2:
        grill_scope = st.radio(
            "Subject Scope:",
            ["⚖️ Paper 2: Law Only", "📚 All Papers"],
            horizontal=True,
            index=0,
            key="grill_law_scope"
        )

    current_card = None

    if grill_mode.startswith("📅 Daily"):
        due_cards = get_cached_due_cards(grill_scope.startswith("⚖️"))

        if not due_cards:
            render_html("""
            <div class='obsidian-card' style='text-align:center; padding:28px 20px; margin-top:10px;'>
                <div style='font-size:2.2rem; margin-bottom:8px;'>🎉</div>
                <h3 style='margin:0 0 6px 0; color:#10b981;'>All Caught Up with Scheduled Reviews!</h3>
                <p style='color:#94a3b8; max-width:540px; margin:0 auto 14px auto; font-size:0.9rem;'>
                    You have 0 cards due today in your Spaced Repetition intervals. Want to practice ahead or drill a specific Law chapter before your test?
                </p>
            </div>
            """)
            if st.button("⚡ Switch to On-Demand Chapter Drill", type="primary", key="btn_switch_to_drill"):
                st.session_state["_switch_to_drill"] = True
                st.rerun()
        else:
            if "daily_card_idx" not in st.session_state:
                st.session_state["daily_card_idx"] = 0
            
            idx = min(st.session_state["daily_card_idx"], len(due_cards) - 1)
            current_card = due_cards[idx]
            
            col_nav1, col_nav2, col_nav3 = st.columns([1, 2, 1])
            with col_nav1:
                if st.button("◀ Previous", disabled=(idx == 0), key="btn_prev_card"):
                    st.session_state["daily_card_idx"] = max(0, idx - 1)
                    st.rerun()
            with col_nav2:
                st.markdown(f"<div style='text-align:center; font-weight:600; padding-top:6px; color:#94a3b8;'>Card {idx + 1} of {len(due_cards)} due today</div>", unsafe_allow_html=True)
            with col_nav3:
                if st.button("Next ▶", disabled=(idx >= len(due_cards) - 1), key="btn_next_card"):
                    st.session_state["daily_card_idx"] = min(len(due_cards) - 1, idx + 1)
                    st.rerun()
    else:
        # On-Demand Chapter Drill Mode (Paper 2 Law prioritized at index 0)
        all_subjects = get_cached_all_subjects()
        
        col_d1, col_d2 = st.columns([1.5, 2.5])
        with col_d1:
            subj_options = {f"{s['paper_code']}: {s['name']}": s['id'] for s in all_subjects}
            selected_sub_name = st.selectbox("Select Paper to Drill:", list(subj_options.keys()), index=0, key="drill_subj_select")
            selected_sub_id = subj_options[selected_sub_name]
        
        ch_with_cards = get_cached_drill_chapters(selected_sub_id)

        with col_d2:
            if not ch_with_cards:
                st.warning("No active recall cards found in this subject yet.")
                selected_ch_id = None
            else:
                ch_map = {f"Ch {c['chapter_number']}: {c['title']} ({c['card_count']} cards)": c['id'] for c in ch_with_cards}
                selected_ch_label = st.selectbox("Select Chapter to Drill:", list(ch_map.keys()), key="drill_ch_select")
                selected_ch_id = ch_map[selected_ch_label]

        if selected_ch_id:
            drill_cards = get_cached_drill_cards(selected_ch_id)

            if drill_cards:
                card_labels = [f"{c['section_code']}: {c['title']}" for c in drill_cards]
                chosen_card_idx = st.selectbox("Select Question to Practice:", range(len(card_labels)), format_func=lambda i: f"Card {i+1} of {len(drill_cards)}: {card_labels[i]}", key="drill_card_idx")
                current_card = drill_cards[chosen_card_idx]

    if current_card:
        render_html(f"""
        <div class='obsidian-card' style='margin-top:12px;'>
            <div style='display:flex; justify-content:space-between; align-items:center; margin-bottom:8px;'>
                <div>
                    <span class='threshold-chip' style='font-size:0.85rem; padding:3px 8px; background:rgba(56, 189, 248, 0.15); border-color:rgba(56, 189, 248, 0.4); color:#38bdf8;'>
                        {current_card['section_code']}
                    </span>
                    <strong style='font-size:1.1rem; color:#f8fafc; margin-left:6px;'>{current_card['title']}</strong>
                </div>
                <div style='display:flex; gap:6px; align-items:center;'>
                    <span class='badge-act'>{current_card['applicable_act']}</span>
                    <span style='background:rgba(99, 102, 241, 0.15); border:1px solid rgba(99, 102, 241, 0.4); color:#a5b4fc; padding:2px 8px; border-radius:6px; font-size:0.75rem; font-weight:700;'>
                        Bucket {current_card['current_bucket']}
                    </span>
                </div>
            </div>
            <div style='background:rgba(15, 23, 42, 0.6); border-left:3px solid #38bdf8; border:1px solid rgba(255, 255, 255, 0.06); padding:12px 16px; border-radius:6px; color:#f1f5f9; font-size:0.95rem; line-height:1.55;'>
                <strong style='color:#38bdf8;'>📋 ICAI Case Scenario / Practical Question:</strong><br>
                {current_card['scenario_question']}
            </div>
        </div>
        """)

        col_q_audio, col_q_spacer = st.columns([1.5, 3.5])
        with col_q_audio:
            if st.button("🔊 Read Question Aloud", key=f"btn_read_q_{current_card['id']}", use_container_width=True):
                st.session_state["active_audio"] = {
                    "target_tab": "grill",
                    "title": f"Question: {current_card['section_code']} — {current_card['title']}",
                    "text": current_card['scenario_question']
                }
                st.rerun()

        st.markdown("##### 🎙️ Answering Desk: Speak Aloud (Oral Viva) OR Type Analysis")
        
        # Audio Oral Input
        spoken_audio = st.audio_input("🎙️ Record Your Spoken Answer (Oral Viva Mode)", key=f"oral_input_{current_card['id']}")
        
        sess_key = f"transcribed_{current_card['id']}"
        if sess_key not in st.session_state:
            st.session_state[sess_key] = ""
            
        if spoken_audio is not None and not st.session_state[sess_key] and api_key:
            with st.spinner("🎙️ Transcribing spoken answer with Gemini..."):
                try:
                    import gemini_router
                    audio_bytes = spoken_audio.read()
                    trans_prompt = "You are a professional audio transcriber. Transcribe the student's spoken answer accurately. Return ONLY the plain transcribed text."
                    # Route to the dedicated STT model (cheaper per minute than a
                    # reasoning Flash model) and give it a legal vocabulary so
                    # 'Sec 62(1)(a)' and '54EC' survive the microphone.
                    resp_tr = call_gemini_interactions(
                        None,
                        text_prompt=trans_prompt,
                        audio_bytes=audio_bytes,
                        audio_mime_type="audio/wav",
                        task="transcribe",
                        api_key=api_key,
                        transcription_config=gemini_router.transcription_config(
                            language_hints=["en-IN", "hi-IN"]
                        ),
                    )
                    st.session_state[sess_key] = resp_tr.strip()
                    st.session_state[f"{sess_key}_audio_hash"] = hash(audio_bytes)
                    st.success("Spoken answer transcribed successfully!")
                except Exception as e:
                    st.info(f"Audio received. (Auto-transcription note: {e})")

        student_answer = st.text_area(
            "Your Statutory, Conceptual & Numerical Analysis:",
            value=st.session_state[sess_key],
            height=140,
            placeholder="Cite the relevant section/standard, statutory conditions, monetary thresholds, and final conclusion..."
        )

        if st.button("⚖️ Submit Answer to Examiner", type="primary", use_container_width=True):
            if not student_answer.strip():
                st.warning("Please enter your answer first.")
            else:
                with st.spinner("ICAI Examiner evaluating response..."):
                    import grading

                    # 1. Deterministic Evaluation (2 Marks) — shared with api.py
                    det = grading.deterministic_score(
                        current_card['thresholds_json'],
                        current_card['section_code'],
                        student_answer,
                        legacy_ref=current_card['legacy_1961_ref'],
                    )
                    det_score = det.score

                    # 2. LLM Evaluation (3 Marks)
                    llm_score = 1
                    examiner_feedback = grading.DEFAULT_VERDICT
                    missing_kw = []

                    if api_key:
                        try:
                            eval_prompt = grading.build_grader_prompt(
                                question=current_card['scenario_question'],
                                model_answer=current_card['model_answer'],
                                required_keywords=current_card['required_keywords'],
                                student_answer=student_answer,
                            )
                            resp_text = call_gemini_interactions(
                                None,
                                text_prompt=eval_prompt,
                                task="grade",
                                api_key=api_key,
                            )
                            judge = grading.parse_grader_response(resp_text)
                            llm_score = judge["llm_score"]
                            examiner_feedback = judge["examiner_verdict"]
                            missing_kw = judge["missing_keywords"]
                        except Exception as e:
                            examiner_feedback = f"Automated grading completed. (LLM details omitted: {str(e)})"

                    total_score = det_score + llm_score

                    # 3. Spaced Repetition Bucket Update (Leitner 1-3-7-21)
                    # Shared with api.py so the two surfaces cannot disagree.
                    old_bucket = current_card['current_bucket']
                    new_bucket, next_date_obj, demoted = grading.bucket_update(
                        old_bucket, total_score
                    )
                    next_date = next_date_obj.isoformat()
                    intervals = {1: 3, 2: 7, 3: 21, 4: 30}

                    # Update Database
                    db_conn = get_db()
                    db_cur = db_conn.cursor()
                    db_cur.execute("""
                    UPDATE active_recall_cards 
                    SET current_bucket = ?, next_review_date = ?, last_score = ?, total_reviews = total_reviews + 1
                    WHERE id = ?
                    """, (new_bucket, next_date, total_score, current_card['id']))

                    db_cur.execute("""
                    INSERT INTO review_history (card_id, student_response, deterministic_score, llm_score, total_score, missing_keywords, examiner_feedback)
                    VALUES (?, ?, ?, ?, ?, ?, ?)
                    """, (current_card['id'], student_answer, det_score, llm_score, total_score, ", ".join(missing_kw), examiner_feedback))

                    db_conn.commit()
                    db_conn.close()
                    clear_vault_caches()

                    # Result Marksheet Bento Box
                    score_color = "#10b981" if total_score >= 4 else ("#f59e0b" if total_score == 3 else "#ef4444")
                    render_html(f"""
                    <div class='obsidian-card' style='margin-top:16px; border-left:4px solid {score_color};'>
                        <div style='display:flex; justify-content:space-between; align-items:center; margin-bottom:10px;'>
                            <h3 style='margin:0; color:{score_color};'>📊 Total Score: {total_score} / 5 Marks</h3>
                            <span style='background:rgba(255, 255, 255, 0.08); padding:3px 10px; border-radius:12px; font-size:0.8rem; font-weight:600;'>
                                {'Bucket Promoted ➔ ' + str(new_bucket) if not demoted else 'Reset ➔ Bucket 1'}
                            </span>
                        </div>
                        <div style='display:flex; gap:16px; margin-bottom:12px;'>
                            <div style='flex:1; background:#0b1120; border:1px solid rgba(255,255,255,0.06); padding:10px; border-radius:8px;'>
                                <span style='font-size:0.75rem; color:#94a3b8; text-transform:uppercase;'>Deterministic Score (Limits & Section)</span><br>
                                <strong style='font-size:1.1rem; color:#38bdf8;'>{det_score} / 2</strong>
                            </div>
                            <div style='flex:1; background:#0b1120; border:1px solid rgba(255,255,255,0.06); padding:10px; border-radius:8px;'>
                                <span style='font-size:0.75rem; color:#94a3b8; text-transform:uppercase;'>Legal Logic & Keywords</span><br>
                                <strong style='font-size:1.1rem; color:#a78bfa;'>{llm_score} / 3</strong>
                            </div>
                        </div>
                        <div style='font-size:0.92rem; color:#f1f5f9; line-height:1.5; margin-bottom:8px;'>
                            <strong>⚖️ Examiner Verdict:</strong> {examiner_feedback}
                        </div>
                        <div style='font-size:0.82rem; color:#94a3b8;'>
                            Next Scheduled Review: <strong style='color:#f8fafc;'>{next_date}</strong> (Interval: {1 if demoted else intervals[new_bucket]} days)
                        </div>
                    </div>
                    """)

                    if st.button("Continue to Next Card ▶", key=f"btn_next_after_grade_{current_card['id']}", type="primary"):
                        if "daily_card_idx" in st.session_state:
                            st.session_state["daily_card_idx"] = min(len(due_cards) - 1, idx + 1)
                        st.rerun()

# -------------------------------------------------------------
# TAB 3: FULL STATUTORY SEARCH (PAPER 2 LAW DEFAULT + INLINE AUDIO)
# -------------------------------------------------------------
elif active_tab == "🔍 Statutory Search":
    st.subheader("🔍 Corporate & Other Laws Search Engine")
    st.caption("Instant <5ms FTS5 search across Companies Act 2013, Foreign Companies, GCA 1897, Interpretation of Statutes, FEMA 1999 & LLP Act.")

    db_acts = get_cached_acts()

    law_scope_label = "⚖️ All Paper 2 Law Acts (Complete Law)"
    all_scope_label = "📚 All Subjects (Group 1 & 2)"

    col_s1, col_s2 = st.columns([2.8, 1.5])
    with col_s1:
        search_query = st.text_input("Search Law Sections, Forms, Limits & Case Rules (e.g. '2(85)', 'e-Form AOC-1', 'ZCZP', 'ADT-4', '380', 'FEMA', 'Heydon')", "", key="global_search")
    with col_s2:
        act_filter = st.selectbox("Filter Subject / Act", [law_scope_label] + db_acts + [all_scope_label], index=0, key="search_act_scope")

    conn = get_db()
    cursor = conn.cursor()
    if search_query.strip():
        clean_q = build_fts_query(search_query)
        if act_filter == law_scope_label:
            cursor.execute("""
            SELECT s.* FROM sections s
            JOIN vault_fts f ON s.id = f.rowid
            JOIN chapters ch ON s.chapter_id = ch.id
            JOIN subjects sub ON ch.subject_id = sub.id
            WHERE vault_fts MATCH ? AND sub.paper_code = 'PAPER_2'
            ORDER BY (s.exam_priority = 'HIGH') DESC, ch.chapter_number ASC, s.sort_order ASC
            LIMIT 60
            """, (clean_q,))
        elif act_filter != all_scope_label:
            cursor.execute("""
            SELECT s.* FROM sections s
            JOIN vault_fts f ON s.id = f.rowid
            WHERE vault_fts MATCH ? AND s.applicable_act = ?
            ORDER BY (s.exam_priority = 'HIGH') DESC, s.sort_order ASC
            LIMIT 60
            """, (clean_q, act_filter))
        else:
            cursor.execute("""
            SELECT s.* FROM sections s
            JOIN vault_fts f ON s.id = f.rowid
            WHERE vault_fts MATCH ?
            ORDER BY (s.exam_priority = 'HIGH') DESC, s.sort_order ASC
            LIMIT 60
            """, (clean_q,))
    else:
        if act_filter == law_scope_label:
            cursor.execute("""
            SELECT s.* FROM sections s
            JOIN chapters ch ON s.chapter_id = ch.id
            JOIN subjects sub ON ch.subject_id = sub.id
            WHERE sub.paper_code = 'PAPER_2'
            ORDER BY ch.chapter_number ASC, s.sort_order ASC, s.id ASC
            LIMIT 25
            """)
        elif act_filter != all_scope_label:
            cursor.execute("""
            SELECT s.* FROM sections s
            JOIN chapters ch ON s.chapter_id = ch.id
            WHERE s.applicable_act = ?
            ORDER BY ch.chapter_number ASC, s.sort_order ASC, s.id ASC
            LIMIT 25
            """, (act_filter,))
        else:
            cursor.execute("SELECT * FROM sections ORDER BY sort_order ASC, id ASC LIMIT 25")

    sections_list = [dict(r) for r in cursor.fetchall()]
    conn.close()

    # Instant Filter Pills
    filter_pills = ["All Results", "🔥 High Priority", "⚡ Amendments", "💡 With Mnemonics"]
    chosen_filter = st.pills("Filter Results:", filter_pills, default="All Results", key="search_pills_filter")

    if chosen_filter == "🔥 High Priority":
        sections_list = [s for s in sections_list if s['exam_priority'] == 'HIGH']
    elif chosen_filter == "⚡ Amendments":
        sections_list = [s for s in sections_list if s.get('is_amended')]
    elif chosen_filter == "💡 With Mnemonics":
        sections_list = [s for s in sections_list if s.get('mnemonic')]

    if not search_query.strip():
        st.caption("Showing top 25 Paper 2 Law sections in statutory order — type any keyword, section number, or form (e.g. 'ADT-4', '379', 'small company') to search all Law sections.")

    st.markdown(f"**Found {len(sections_list)} statutory sections and memory cards:**")
    for sec in sections_list:
        priority_chip = "<span style='background:rgba(239, 68, 68, 0.15); border:1px solid rgba(239, 68, 68, 0.4); color:#f87171; padding:2px 8px; border-radius:6px; font-size:0.72rem; font-weight:700;'>🔥 HIGH</span>" if sec.get('exam_priority') == 'HIGH' else ""
        amend_chip = "<span style='background:rgba(245, 158, 11, 0.15); border:1px solid rgba(245, 158, 11, 0.4); color:#fbbf24; padding:2px 8px; border-radius:6px; font-size:0.72rem; font-weight:700;'>⚡ AMENDED</span>" if sec.get('is_amended') else ""

        bare_block = ""
        if sec.get('bare_act_text'):
            bare_excerpt = sec['bare_act_text'][:320] + ('...' if len(sec['bare_act_text']) > 320 else '')
            bare_block = f"<div class='bare-act-box' style='padding:7px 12px; margin:6px 0 4px 0; font-size:0.88rem;'><strong style='color:#38bdf8; font-family:Inter, sans-serif; font-size:0.73rem; text-transform:uppercase;'>📜 Verbatim Provision:</strong><br>{bare_excerpt}</div>"

        chips = render_threshold_chips(sec['thresholds_json'])
        chips_block = f"<div style='margin:4px 0;'>{chips}</div>" if chips else ""
        mnem_block = f"<div class='mnemonic-box' style='padding:6px 10px; margin:4px 0; font-size:0.85rem;'>💡 <b>Memory Hook:</b> {sec['mnemonic']}</div>" if sec.get('mnemonic') else ""
        trap_block = f"<div class='trap-alert' style='padding:6px 10px; margin:4px 0; font-size:0.85rem;'>⚠️ <b>ICAI Trap:</b> {sec['common_mistakes']}</div>" if sec.get('common_mistakes') else ""

        render_html(f"""
        <div class='obsidian-card' style='padding:12px 16px; margin-bottom:8px;'>
            <div style='display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:6px; margin-bottom:6px;'>
                <div>
                    <span class='threshold-chip' style='padding:2px 8px; font-size:0.85rem; color:#38bdf8; background:rgba(56, 189, 248, 0.12); border-color:rgba(56, 189, 248, 0.35);'>
                        {sec['section_code']}
                    </span>
                    <strong style='font-size:1.02rem; color:#f8fafc; margin-left:6px;'>{sec['title']}</strong>
                </div>
                <div style='display:flex; gap:6px; align-items:center;'>
                    {priority_chip}
                    {amend_chip}
                    <span class='badge-act'>{sec['applicable_act']}</span>
                </div>
            </div>
            <div style='font-size:0.88rem; color:#cbd5e1; line-height:1.45;'>
                {sec['key_provisions']}
            </div>
            {bare_block}
            {chips_block}
            {mnem_block}
            {trap_block}
        </div>
        """)

        col_stts1, col_stts2 = st.columns([1.6, 3.4])
        with col_stts1:
            if st.button("🔊 Read Section Aloud", key=f"s_search_tts_{sec['id']}", use_container_width=True):
                st.session_state["search_audio_sec"] = {
                    "sec_id": sec['id'],
                    "title": f"{sec['section_code']}: {sec['title']}",
                    "text": f"{sec['section_code']}. {sec['title']}. {sec['key_provisions']}"
                }
                st.rerun()

        # Render inline right inside this search card (never jumps back to top!)
        sa = st.session_state.get("search_audio_sec")
        if sa and sa.get("sec_id") == sec['id']:
            col_sr_a, col_sr_x = st.columns([8.5, 1.5])
            with col_sr_a:
                render_audio_controller(
                    title=sa["title"],
                    raw_text=sa["text"],
                    show_preview=False,
                    key_suffix=f"search_{sec['id']}"
                )
            with col_sr_x:
                st.write("")
                if st.button("✖ Close", key=f"btn_close_search_aud_{sec['id']}", use_container_width=True):
                    st.session_state["search_audio_sec"] = None
                    st.rerun()

        st.markdown("---")

# -------------------------------------------------------------
# TAB 4: VOICE & BRAIN DUMP INTAKE (PERSISTENT MULTI-SUBJECT ENGINE)
# -------------------------------------------------------------
elif active_tab == "🎙️ Voice Intake":
    st.subheader("🎙️ Law Voice & Brain Dump Engine")
    st.caption("Speak or paste your 60-90 second Corporate & Other Laws lecture takeaways (Companies Act 2013, Foreign Cos, GCA, Interpretation, FEMA, LLP). Automatically extracts statutory cards & syncs to Paper 2 Vault.")

    # 1. Restore persistent pending brain dump from SQLite on page load/refresh
    if "pending_intake_cards" not in st.session_state:
        try:
            p_conn = get_db()
            p_cur = p_conn.cursor()
            saved_dump = p_cur.execute("""
                SELECT id, transcript, extracted_cards_json 
                FROM voice_brain_dumps 
                WHERE status = 'pending' 
                ORDER BY id DESC LIMIT 1
            """).fetchone()
            if saved_dump and saved_dump["extracted_cards_json"]:
                st.session_state["active_dump_id"] = saved_dump["id"]
                st.session_state["raw_transcript"] = saved_dump["transcript"]
                st.session_state["pending_intake_cards"] = json.loads(saved_dump["extracted_cards_json"])
            p_conn.close()
        except Exception:
            pass

    # Audio Player Bar ONLY when triggered inside Voice Intake
    if st.session_state.get("active_audio") and st.session_state["active_audio"].get("target_tab") == "voice":
        col_aud_ctrl, col_aud_close = st.columns([8.5, 1.5])
        with col_aud_ctrl:
            render_audio_controller(
                title=st.session_state["active_audio"]["title"],
                raw_text=st.session_state["active_audio"]["text"],
                key_suffix="voice"
            )
        with col_aud_close:
            st.write("")
            if st.button("✖ Close Audio", key="btn_close_audio_tab4"):
                st.session_state["active_audio"] = None
                st.rerun()

    input_mode = st.radio("Select Input Mode", ["Live Audio Recording (Native Streamlit 16kHz)", "Batch Import Phone Voice Memos (Drop Folder)", "Manual Text / Transcript"], horizontal=True)

    st.session_state["precise_extract"] = st.checkbox(
        "🎯 Precise mode — stronger model, ~3x token cost (use for new or amended law)",
        key="precise_extract_box",
    )

    audio_bytes_to_process = None
    audio_mime_type = "audio/wav"
    text_to_process = None

    if input_mode == "Live Audio Recording (Native Streamlit 16kHz)":
        audio_record = st.audio_input("Record Spoken Takeaway (Hinglish Supported)")
        if audio_record is not None:
            audio_bytes_to_process = audio_record.read()
            audio_mime_type = "audio/wav"
            st.audio(audio_bytes_to_process, format="audio/wav")

    elif input_mode == "Batch Import Phone Voice Memos (Drop Folder)":
        st.info("💡 **Outside Coaching Bridge:** Drop recordings from your phone here for instant extraction.")
        uploaded_files = st.file_uploader("Upload Voice Memo (.wav, .mp3, .m4a)", type=["wav", "mp3", "m4a"])
        if uploaded_files:
            audio_bytes_to_process = uploaded_files.read()
            if uploaded_files.name.endswith(".mp3"):
                audio_mime_type = "audio/mp3"
            elif uploaded_files.name.endswith(".m4a"):
                audio_mime_type = "audio/m4a"
            else:
                audio_mime_type = "audio/wav"
            st.success(f"Loaded: {uploaded_files.name}")
    else:
        text_to_process = st.text_area(
            "Paste or Type Law Lecture Takeaways (Hinglish/English)",
            height=150,
            placeholder="Today in Company Law we studied amended Section 2(85) Small Company (paid-up capital Rs. 10 Crore, turnover Rs. 100 Crore under G.S.R 880(E)), Section 134 Board Report POSH 90-day disclosure & Maternity Benefit Act, and Section 380 FC-1 within 30 days..."
        )

    if st.button("🚀 Extract into Structured Cards", type="primary"):
        effective_api_key = api_key.strip() if api_key else os.environ.get("GEMINI_API_KEY", "").strip()

        multi_card_prompt_core = """
You are an expert CA Intermediate tutor. Analyze this lecture takeaway.
The student may discuss ONE or MULTIPLE topics across DIFFERENT subjects (e.g. Corporate Law, Taxation, Auditing, Advanced Accounting, Costing, FM-SM).

Extract an array of structured statutory flashcards. For EACH distinct section, standard, rule, or subject topic covered, create an individual card.

Return STRICT JSON with structure:
{
  "transcript": "verbatim transcription of what the student said in Hinglish/English",
  "cards": [
    {
      "section_code": "e.g. 'Sec 2(85)', 'Sec 115BAC', 'SA 210', 'Sec 141(3)(d)'",
      "title": "Descriptive section or topic title",
      "subject_code": "One of: PAPER_1, PAPER_2, PAPER_3A, PAPER_3B, PAPER_4, PAPER_5, PAPER_6A, PAPER_6B",
      "applicable_act": "e.g. 'Companies Act, 2013', 'Income-tax Act, 2025', 'CGST Act, 2017', 'Standards on Auditing (SAs)'",
      "key_provisions": "Structured summary of statutory provisions and conditions",
      "thresholds": {"Threshold Name": "Limit/Value"},
      "common_mistakes": "ICAI exam trap or common student error",
      "mnemonic": "Memorable acronym or formula hook",
      "scenario_question": "Practical exam case scenario question",
      "model_answer": "Model answer points with statutory citations",
      "required_keywords": "Comma separated keywords for scoring"
    }
  ]
}
If only one section was discussed, return 'cards' with 1 card.
Return ONLY raw JSON without markdown code fences.
"""

        parsed_cards = []
        parsed_transcript = ""

        if audio_bytes_to_process:
            if not effective_api_key:
                st.warning("⚠️ Audio transcription requires a Gemini API key. Please enter your API key in the sidebar under 'AI Settings', or switch to **'Manual Text / Transcript'** to test extraction instantly offline.")
            else:
                with st.spinner("Transcribing audio & extracting multi-subject cards via Gemini..."):
                    try:
                        audio_prompt = f"Analyze this audio lecture takeaway.\nFirst transcribe the spoken words accurately in Hinglish/English verbatim.\n{multi_card_prompt_core}"
                        resp_text = call_gemini_interactions(
                            None,
                            text_prompt=audio_prompt,
                            audio_bytes=audio_bytes_to_process,
                            audio_mime_type=audio_mime_type,
                            task="extract_precise" if st.session_state.get("precise_extract") else "extract",
                            api_key=effective_api_key,
                        )
                        parsed = gemini_router.parse_json_response(resp_text) or {}
                        parsed_transcript = parsed.get("transcript", "")
                        raw_cards = parsed.get("cards", [])
                        if not raw_cards and parsed.get("section_code"):
                            raw_cards = [parsed]
                        parsed_cards = raw_cards
                    except Exception as e:
                        st.error(f"Gemini transcription failed: {e}")

        elif text_to_process and text_to_process.strip():
            parsed_transcript = text_to_process.strip()
            if effective_api_key:
                with st.spinner("Extracting multi-subject cards via Gemini..."):
                    try:
                        t_prompt = f"Takeaway text:\n\"{text_to_process}\"\n{multi_card_prompt_core}"
                        resp_text = call_gemini_interactions(
                            None,
                            text_prompt=t_prompt,
                            task="extract_precise" if st.session_state.get("precise_extract") else "extract",
                            api_key=effective_api_key,
                        )
                        parsed = gemini_router.parse_json_response(resp_text) or {}
                        raw_cards = parsed.get("cards", [])
                        if not raw_cards and parsed.get("section_code"):
                            raw_cards = [parsed]
                        parsed_cards = raw_cards
                    except Exception as e:
                        st.warning(f"Gemini API call failed ({e}). Using local heuristic...")
                        parsed_cards = [local_heuristic_extract(text_to_process)]
            else:
                parsed_cards = [local_heuristic_extract(text_to_process)]

        if parsed_cards:
            # Normalize cards list
            standardized_cards = []
            for idx, c_item in enumerate(parsed_cards):
                standardized_cards.append({
                    "card_idx": idx,
                    "section_code": c_item.get("section_code", f"Section {idx+1}"),
                    "title": c_item.get("title", "Lecture Takeaway"),
                    "subject_code": c_item.get("subject_code", "PAPER_2"),
                    "applicable_act": c_item.get("applicable_act", "Companies Act, 2013"),
                    "key_provisions": c_item.get("key_provisions", ""),
                    "thresholds_json": json.dumps(c_item.get("thresholds", {})),
                    "common_mistakes": c_item.get("common_mistakes", ""),
                    "mnemonic": c_item.get("mnemonic", ""),
                    "scenario_question": c_item.get("scenario_question", ""),
                    "model_answer": c_item.get("model_answer", ""),
                    "required_keywords": c_item.get("required_keywords", "")
                })

            # Save immediately to SQLite voice_brain_dumps so refresh cannot disappear it
            try:
                save_conn = get_db()
                save_cur = save_conn.cursor()
                save_cur.execute("""
                    INSERT INTO voice_brain_dumps (input_mode, transcript, extracted_cards_json, status)
                    VALUES (?, ?, ?, 'pending')
                """, (input_mode, parsed_transcript, json.dumps(standardized_cards)))
                st.session_state["active_dump_id"] = save_cur.lastrowid
                save_conn.commit()
                save_conn.close()
            except Exception:
                pass

            st.session_state["raw_transcript"] = parsed_transcript
            st.session_state["pending_intake_cards"] = standardized_cards
            st.success(f"🎉 Successfully extracted {len(standardized_cards)} card(s) across your lecture topics! Saved to persistent draft.")
            st.rerun()

    # -------------------------------------------------------------
    # VERIFY-BEFORE-COMMIT GATE (MULTI-CARD SUPPORT)
    # -------------------------------------------------------------
    if st.session_state.get("raw_transcript"):
        with st.expander("📝 Spoken Audio Transcript / Input Takeaway", expanded=True):
            render_html(f"""
            <div style='background:rgba(15,23,42,0.7); border-left:3px solid #38bdf8; border:1px solid rgba(255,255,255,0.06); padding:10px 14px; border-radius:6px; color:#f1f5f9; font-size:0.92rem; line-height:1.5;'>
                {st.session_state['raw_transcript']}
            </div>
            """)

    pending_cards = st.session_state.get("pending_intake_cards", [])
    if pending_cards:
        st.divider()
        st.markdown(f"### 📋 Verify-Before-Commit Gate ({len(pending_cards)} Extracted Cards)")
        st.caption("Review each statutory topic extracted from your brain dump before committing to your SQLite Memory Vault.")

        conn_meta = get_db()
        c_meta = conn_meta.cursor()
        c_meta.execute("SELECT id, paper_code, name FROM subjects ORDER BY id")
        all_subjects_meta = [(s[0], s[1], s[2]) for s in c_meta.fetchall()]
        subj_codes_meta = [s[1] for s in all_subjects_meta]
        conn_meta.close()

        # Batch actions top bar
        col_batch_commit, col_batch_discard = st.columns([2, 1])
        with col_batch_commit:
            if st.button(f"✅ Commit All ({len(pending_cards)}) Cards to Memory Vault", type="primary", use_container_width=True):
                committed_count = 0
                for c_item in pending_cards:
                    try:
                        c_conn = get_db()
                        c_cur = c_conn.cursor()
                        # Resolve subject id
                        s_id = 1
                        if c_item.get("subject_code") in subj_codes_meta:
                            s_id = all_subjects_meta[subj_codes_meta.index(c_item.get("subject_code"))][0]
                        # Resolve or match chapter
                        c_cur.execute("SELECT id FROM chapters WHERE subject_id = ? ORDER BY chapter_number LIMIT 1", (s_id,))
                        ch_row = c_cur.fetchone()
                        ch_id = ch_row[0] if ch_row else 1

                        c_cur.execute("""
                            INSERT INTO sections (
                                chapter_id, section_code, title, applicable_act, tax_year,
                                legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                                exam_priority, source_verified, item_type, mnemonic, sort_order,
                                bare_act_text, is_amended, amendment_note, created_at, updated_at
                            ) VALUES (?, ?, ?, ?, 'CA Inter Intake', '', ?, ?, ?, 'HIGH', 'LECTURE_DUMP', 'SECTION', ?, 99, ?, 0, '', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
                            ON CONFLICT(applicable_act, section_code) DO UPDATE SET
                                chapter_id=excluded.chapter_id,
                                title=excluded.title,
                                key_provisions=excluded.key_provisions,
                                thresholds_json=excluded.thresholds_json,
                                common_mistakes=excluded.common_mistakes,
                                mnemonic=excluded.mnemonic,
                                updated_at=CURRENT_TIMESTAMP
                        """, (
                            ch_id, c_item['section_code'], c_item['title'], c_item['applicable_act'],
                            c_item['key_provisions'], c_item['thresholds_json'], c_item['common_mistakes'],
                            c_item['mnemonic'], c_item['key_provisions']
                        ))
                        # Retrieve section id
                        c_cur.execute("SELECT id FROM sections WHERE applicable_act = ? AND section_code = ?", (c_item['applicable_act'], c_item['section_code']))
                        s_res = c_cur.fetchone()
                        if s_res:
                            sec_db_id = s_res[0]
                            c_cur.execute("""
                                INSERT OR REPLACE INTO active_recall_cards (
                                    section_id, scenario_question, model_answer, required_keywords,
                                    current_bucket, next_review_date, last_score, total_reviews
                                ) VALUES (?, ?, ?, ?, 1, DATE('now', '+1 day'), 0, 0)
                            """, (sec_db_id, c_item.get('scenario_question', ''), c_item.get('model_answer', ''), c_item.get('required_keywords', '')))
                        c_conn.commit()
                        c_conn.close()
                        committed_count += 1
                    except Exception:
                        pass

                # Mark dump as committed
                if st.session_state.get("active_dump_id"):
                    try:
                        u_conn = get_db()
                        u_conn.execute("UPDATE voice_brain_dumps SET status = 'committed' WHERE id = ?", (st.session_state["active_dump_id"],))
                        u_conn.commit()
                        u_conn.close()
                    except Exception:
                        pass

                st.session_state.pop("pending_intake_cards", None)
                st.session_state.pop("raw_transcript", None)
                clear_vault_caches()
                st.success(f"🎉 Successfully committed all {committed_count} cards to Memory Vault!")
                st.rerun()

        with col_batch_discard:
            if st.button("❌ Discard All Cards", use_container_width=True):
                if st.session_state.get("active_dump_id"):
                    try:
                        u_conn = get_db()
                        u_conn.execute("UPDATE voice_brain_dumps SET status = 'discarded' WHERE id = ?", (st.session_state["active_dump_id"],))
                        u_conn.commit()
                        u_conn.close()
                    except Exception:
                        pass
                st.session_state.pop("pending_intake_cards", None)
                st.session_state.pop("raw_transcript", None)
                st.info("Cleared pending cards.")
                st.rerun()

        # Render individual cards for detailed inspection and single-card commit
        for idx, pending in enumerate(pending_cards):
            card_key = f"card_{idx}_{pending.get('section_code', 'sec')}"
            with st.expander(f"📌 Card {idx+1}: {pending.get('section_code', 'Section')} — {pending.get('title', 'Topic')} ({pending.get('subject_code', 'PAPER_2')})", expanded=True):
                default_sub_idx = 0
                if pending.get("subject_code") in subj_codes_meta:
                    default_sub_idx = subj_codes_meta.index(pending.get("subject_code"))

                col_sub, col_ch = st.columns(2)
                with col_sub:
                    c_subj_row = st.selectbox(
                        "Subject",
                        all_subjects_meta,
                        index=default_sub_idx,
                        format_func=lambda x: f"{x[1]} - {x[2]}",
                        key=f"sub_sel_{card_key}"
                    )

                c_ch_conn = get_db()
                c_ch_cur = c_ch_conn.cursor()
                c_ch_cur.execute("SELECT id, chapter_number, title FROM chapters WHERE subject_id = ? ORDER BY chapter_number", (c_subj_row[0],))
                avail_ch = [(ch[0], ch[1], ch[2]) for ch in c_ch_cur.fetchall()]
                c_ch_conn.close()

                ch_default = 0
                with col_ch:
                    if avail_ch:
                        c_ch_row = st.selectbox(
                            "Chapter",
                            avail_ch,
                            index=ch_default,
                            format_func=lambda x: f"Ch {x[1]}: {x[2]}",
                            key=f"ch_sel_{card_key}"
                        )
                    else:
                        c_ch_row = None
                        st.caption("No chapters found")

                # Card preview
                p_chips = render_threshold_chips(pending.get("thresholds_json", "{}"))
                p_sec = pending.get('section_code', 'SEC')
                p_title = pending.get('title', '')
                p_act = pending.get('applicable_act', '')
                p_prov = pending.get('key_provisions', '')
                chips_block = f"<div style='margin:4px 0;'>{p_chips}</div>" if p_chips else ""

                render_html(f"""
                <div class='obsidian-card' style='margin-bottom:6px;'>
                    <div style='display:flex; justify-content:space-between; align-items:center; margin-bottom:8px;'>
                        <div>
                            <span class='threshold-chip' style='color:#38bdf8; background:rgba(56, 189, 248, 0.12); border-color:rgba(56, 189, 248, 0.35); font-size:0.85rem;'>
                                {p_sec}
                            </span>
                            <strong style='font-size:1.05rem; color:#f8fafc; margin-left:6px;'>{p_title}</strong>
                        </div>
                        <span class='badge-act'>{p_act}</span>
                    </div>
                    <div style='font-size:0.9rem; color:#cbd5e1; line-height:1.5; margin-bottom:8px;'>
                        {p_prov}
                    </div>
                    {chips_block}
                </div>
                """)

                # Edit and commit form
                with st.form(f"form_commit_{card_key}"):
                    c1, c2 = st.columns([1, 2])
                    with c1:
                        f_sec = st.text_input("Section / SA Code", value=p_sec, key=f"f_sec_{card_key}")
                        f_prio = st.selectbox("Priority", ["HIGH", "MEDIUM", "LOW"], index=0, key=f"f_prio_{card_key}")
                    with c2:
                        f_title = st.text_input("Title", value=p_title, key=f"f_title_{card_key}")
                        f_act = st.text_input("Applicable Act", value=p_act, key=f"f_act_{card_key}")

                    f_prov = st.text_area("Provisions", value=p_prov, height=90, key=f"f_prov_{card_key}")
                    f_trap = st.text_input("ICAI Trap", value=pending.get("common_mistakes", ""), key=f"f_trap_{card_key}")
                    f_hook = st.text_input("Memory Hook", value=pending.get("mnemonic", ""), key=f"f_hook_{card_key}")

                    btn_c_single, btn_d_single = st.columns(2)
                    with btn_c_single:
                        single_commit = st.form_submit_button(f"💾 Commit '{f_sec}' to Vault", type="primary")
                    with btn_d_single:
                        single_discard = st.form_submit_button(f"❌ Remove This Card")

                    if single_commit and c_ch_row:
                        try:
                            s_conn = get_db()
                            s_cur = s_conn.cursor()
                            s_cur.execute("""
                                INSERT INTO sections (
                                    chapter_id, section_code, title, applicable_act, tax_year,
                                    legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
                                    exam_priority, source_verified, item_type, mnemonic, sort_order,
                                    bare_act_text, is_amended, amendment_note, created_at, updated_at
                                ) VALUES (?, ?, ?, ?, 'CA Inter Intake', '', ?, ?, ?, ?, 'LECTURE_DUMP', 'SECTION', ?, 99, ?, 0, '', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
                                ON CONFLICT(applicable_act, section_code) DO UPDATE SET
                                    chapter_id=excluded.chapter_id,
                                    title=excluded.title,
                                    key_provisions=excluded.key_provisions,
                                    thresholds_json=excluded.thresholds_json,
                                    common_mistakes=excluded.common_mistakes,
                                    exam_priority=excluded.exam_priority,
                                    mnemonic=excluded.mnemonic,
                                    updated_at=CURRENT_TIMESTAMP
                            """, (
                                c_ch_row[0], f_sec, f_title, f_act, f_prov,
                                pending.get("thresholds_json", "{}"), f_trap, f_prio, f_hook, f_prov
                            ))
                            s_conn.commit()
                            s_conn.close()
                            clear_vault_caches()
                            # Remove this card from pending list
                            remaining = [c for c in pending_cards if c.get("card_idx") != pending.get("card_idx")]
                            st.session_state["pending_intake_cards"] = remaining
                            st.success(f"Committed '{f_sec}' to Chapter {c_ch_row[1]}!")
                            st.rerun()
                        except Exception as ex:
                            st.error(f"Error saving card: {ex}")

                    elif single_discard:
                        remaining = [c for c in pending_cards if c.get("card_idx") != pending.get("card_idx")]
                        st.session_state["pending_intake_cards"] = remaining
                        st.info("Removed card.")
                        st.rerun()

    # -------------------------------------------------------------
    # SAVED BRAIN DUMPS HISTORY (PERMANENT VAULT)
    # -------------------------------------------------------------
    try:
        h_conn = get_db()
        h_cur = h_conn.cursor()
        past_dumps = h_cur.execute("""
            SELECT id, created_at, input_mode, transcript, status 
            FROM voice_brain_dumps 
            ORDER BY id DESC LIMIT 6
        """).fetchall()
        h_conn.close()

        if past_dumps:
            st.write("")
            with st.expander("📚 Saved Brain Dumps History (Persistent Vault)", expanded=False):
                st.caption("All your past spoken memos & lecture takeaways are permanently preserved here.")
                for d in past_dumps:
                    d_id = d["id"]
                    d_date = str(d["created_at"])[:16]
                    d_status = d["status"].upper()
                    d_snippet = (d["transcript"][:120] + "...") if d["transcript"] else "[No transcript]"
                    col_dh1, col_dh2 = st.columns([4, 1.2])
                    with col_dh1:
                        badge_color = "#10b981" if d_status == "COMMITTED" else "#f59e0b"
                        render_html(f"""
                        <div style='padding:6px 0;'>
                            <span style='font-size:0.75rem; font-weight:700; color:{badge_color}; background:rgba(255,255,255,0.05); padding:2px 6px; border-radius:4px;'>{d_status}</span>
                            <span style='font-size:0.8rem; color:#94a3b8; margin-left:8px;'>{d_date} ({d['input_mode']})</span>
                            <div style='font-size:0.85rem; color:#cbd5e1; margin-top:2px;'>{d_snippet}</div>
                        </div>
                        """)
                    with col_dh2:
                        if st.button("🔄 Restore", key=f"btn_restore_dump_{d_id}", use_container_width=True):
                            r_conn = get_db()
                            r_cur = r_conn.cursor()
                            target_dump = r_cur.execute("SELECT transcript, extracted_cards_json FROM voice_brain_dumps WHERE id = ?", (d_id,)).fetchone()
                            r_conn.close()
                            if target_dump:
                                st.session_state["raw_transcript"] = target_dump["transcript"]
                                if target_dump["extracted_cards_json"]:
                                    st.session_state["pending_intake_cards"] = json.loads(target_dump["extracted_cards_json"])
                                st.session_state["active_dump_id"] = d_id
                                st.rerun()
                    st.markdown("<hr style='margin:4px 0; border-color:rgba(255,255,255,0.06);'>", unsafe_allow_html=True)
    except Exception:
        pass

# -------------------------------------------------------------
# TAB 5: 1-CLICK EXAM EVE REVISION SHEETS (PAPER 2 LAW DEFAULT)
# -------------------------------------------------------------
elif active_tab == "⚡ Revision Sheets":
    st.subheader("⚡ Exam Eve High-Yield Law Revision Sheets")
    st.caption("High-yield numerical limits, e-Forms, penalties, and memory hooks across Corporate & Other Laws for rapid pre-exam revision.")

    all_acts = get_cached_acts()

    law_sheet_default = "⚖️ All Paper 2 Law Acts (Complete Law)"
    all_sheet_label = "📚 All Subjects (Group 1 & 2)"

    col_rev1, col_rev2 = st.columns([2.5, 2])
    with col_rev1:
        selected_act_sheet = st.selectbox(
            "Filter Subject / Act:",
            [law_sheet_default] + all_acts + [all_sheet_label],
            index=0,
            key="sheet_act_filter"
        )
    with col_rev2:
        sheet_filter_type = st.pills("Focus Area:", ["All High-Yield", "🔢 Numerical Limits", "💡 Mnemonics Only"], default="All High-Yield", key="sheet_focus_pills")

    raw_sheet_rows = get_cached_revision_sheets(selected_act_sheet, law_sheet_default, all_sheet_label)

    # Apply Focus Filter
    filtered_rows = []
    for r in raw_sheet_rows:
        th_val = r[3]
        mn_val = r[4]
        if sheet_filter_type == "🔢 Numerical Limits":
            if not th_val or th_val == "{}" or "General Condition" in th_val:
                continue
        elif sheet_filter_type == "💡 Mnemonics Only":
            if not mn_val or not mn_val.strip():
                continue
        filtered_rows.append(r)

    st.markdown(f"### High-Yield Statutory Summary ({len(filtered_rows)} Key Provisions)")

    # Clean formatted tabular representation
    sheet_data = []
    for r in filtered_rows:
        th_clean = ""
        try:
            th_obj = json.loads(r[3])
            th_clean = " • ".join([f"{k.replace('_', ' ').title()}: {v}" for k, v in th_obj.items()])
        except Exception:
            th_clean = r[3] or ""

        sheet_data.append({
            "Act / Subject": r[0],
            "Chapter": r[7],
            "Code": r[1],
            "Section Title": r[2],
            "Statutory Limits & Penalties": th_clean or "Refer to provisions",
            "ICAI Trap": r[5] or "",
            "Memory Hook": r[4] or ""
        })

    # Render as interactive clean table
    st.dataframe(sheet_data, width='stretch')

    # Printable Card Matrix View (rendered only on demand, as a single HTML block)
    with st.expander("📄 Expand Print-Ready Cheat Sheet Cards", expanded=False):
        st.caption("Tip: Press Ctrl + P in your browser to print this clean cheat sheet directly to PDF or paper.")
        if st.toggle("🖨️ Render Print-Ready Cards", value=False, key="tg_render_print_cards"):
            cards_html = []
            for r in filtered_rows:
                th_chips = render_threshold_chips(r[3])
                cards_html.append(f"""
                <div class='obsidian-card' style='padding:12px 16px; margin-bottom:10px;'>
                    <div style='display:flex; justify-content:space-between; align-items:center; margin-bottom:6px;'>
                        <div>
                            <span class='threshold-chip' style='padding:2px 6px; font-size:0.8rem; color:#38bdf8; background:rgba(56, 189, 248, 0.12);'>
                                {r[1]}
                            </span>
                            <strong style='color:#f8fafc; margin-left:6px; font-size:0.98rem;'>{r[2]}</strong>
                        </div>
                        <span class='badge-act'>{r[0]} • {r[7]}</span>
                    </div>
                    {f'<div style="margin:4px 0;">{th_chips}</div>' if th_chips else ''}
                    {f'<div class="mnemonic-box" style="padding:6px 10px; margin:4px 0; font-size:0.82rem;">💡 <b>Hook:</b> {r[4]}</div>' if r[4] else ''}
                    {f'<div class="trap-alert" style="padding:6px 10px; margin:4px 0; font-size:0.82rem;">⚠️ <b>Trap:</b> {r[5]}</div>' if r[5] else ''}
                </div>
                """)
            if cards_html:
                render_html("".join(cards_html))

    # Downloads
    markdown_export = f"# CA Intermediate High-Yield Revision Sheet ({selected_act_sheet})\n\n"
    csv_export = "Act,Chapter,Code,Title,Limits,Mnemonic,Trap\n"

    for r in sheet_data:
        markdown_export += f"### [{r['Act / Subject']}] {r['Code']} — {r['Section Title']}\n"
        markdown_export += f"- **Chapter:** {r['Chapter']}\n"
        markdown_export += f"- **Limits:** {r['Statutory Limits & Penalties']}\n"
        if r['Memory Hook']:
            markdown_export += f"- **Mnemonic:** {r['Memory Hook']}\n"
        if r['ICAI Trap']:
            markdown_export += f"- **ICAI Trap:** {r['ICAI Trap']}\n"
        markdown_export += "\n---\n"

        act_esc = r['Act / Subject'].replace('"', '""')
        ch_esc = r['Chapter'].replace('"', '""')
        code_esc = r['Code'].replace('"', '""')
        title_esc = r['Section Title'].replace('"', '""')
        limits_esc = r['Statutory Limits & Penalties'].replace('"', '""')
        mn_esc = r['Memory Hook'].replace('"', '""')
        trap_esc = r['ICAI Trap'].replace('"', '""')
        csv_export += f'"{act_esc}","{ch_esc}","{code_esc}","{title_esc}","{limits_esc}","{mn_esc}","{trap_esc}"\n'

    col_dl1, col_dl2 = st.columns(2)
    with col_dl1:
        st.download_button(
            label="📥 Download Markdown Booklet (.md)",
            data=markdown_export,
            file_name=f"CA_Inter_{selected_act_sheet.replace(' ', '_')}_Revision.md",
            mime="text/markdown",
            use_container_width=True
        )
    with col_dl2:
        st.download_button(
            label="📊 Download CSV Spreadsheet (.csv)",
            data=csv_export,
            file_name=f"CA_Inter_{selected_act_sheet.replace(' ', '_')}_Revision.csv",
            mime="text/csv",
            use_container_width=True
        )
