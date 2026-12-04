"""
init_db.py - Initializes SQLite schema for CA Inter Voice-First Active Recall & Section Vault
Incorporates the 6 Core Upgrades:
1. Income-tax Act, 2025 support (Tax Year 2026-27) + legacy_1961_ref cross-mapping
2. UNIQUE(applicable_act, section_code) with UPSERT / merge semantics
3. Section Cross-linking table (section_links)
4. FTS5 Virtual Table for full-text keyword and section search
5. Exam priority (HIGH, MEDIUM, LOW) & Source verification flags
6. Leitner Spaced Repetition (1-3-7-21) with Hybrid Grading tables
"""

import sqlite3
import os
import json
from datetime import date, timedelta

DB_FILE = os.path.join(os.path.dirname(__file__), "artharecall.db")

#: Schema version. Bump when a migration is added to MIGRATIONS below.
SCHEMA_VERSION = 2

#: Columns the application needs on `sections`.
#:
#: These six used to live only in one-off ALTER scripts (migrate_g2.py,
#: reorganize_sequence.py, add_bare_act_column.py, apply_icai_amendments.py).
#: A fresh `init_database()` therefore produced a 14-column table that the app
#: could not use — `app.py` queries all six and crashed with
#: "no such column: s.mnemonic". They are now part of the canonical CREATE
#: TABLE *and* covered by a migration, so a fresh install and an upgraded
#: install converge on the same schema.
SECTION_COLUMNS = [
    ("item_type", "TEXT DEFAULT 'SECTION'"),
    ("mnemonic", "TEXT"),
    ("sort_order", "INTEGER DEFAULT 0"),
    ("bare_act_text", "TEXT"),
    ("is_amended", "INTEGER DEFAULT 0"),
    ("amendment_note", "TEXT"),
    ("decoder_text", "TEXT"),
    ("examples_text", "TEXT"),
    ("exam_angle", "TEXT"),
]

#: (version, name, callable) — run in order, tracked by PRAGMA user_version.
MIGRATIONS = []


class SmartRow(dict):
    """Row mapping supporting dict access (.get, ['col'], dict(row)), tuple indexing ([0]), and value unpacking (a, b = row)."""
    def __init__(self, fields, row):
        super().__init__(zip(fields, row))
        self._raw = row

    def __getitem__(self, key):
        if isinstance(key, (int, slice)):
            return self._raw[key]
        return super().__getitem__(key)

    def __iter__(self):
        return iter(self._raw)


def smart_row_factory(cursor, row):
    fields = [col[0] for col in cursor.description]
    return SmartRow(fields, row)


def get_db():
    conn = sqlite3.connect(DB_FILE, timeout=10)
    conn.row_factory = smart_row_factory
    conn.execute("PRAGMA journal_mode = WAL;")
    conn.execute("PRAGMA busy_timeout = 10000;")
    conn.execute("PRAGMA foreign_keys = ON;")
    return conn


def migrate_database(conn=None):
    """Bring an existing database up to the canonical schema.

    Safe to run repeatedly. Uses PRAGMA user_version so the applied state is
    recorded rather than guessed.
    """
    own = conn is None
    conn = conn or get_db()
    cursor = conn.cursor()
    applied = []

    # --- sections: add any column the app needs but the table lacks -------
    existing = {r[1] for r in cursor.execute("PRAGMA table_info(sections)").fetchall()}
    if existing:
        for name, ddl in SECTION_COLUMNS:
            if name not in existing:
                cursor.execute(f"ALTER TABLE sections ADD COLUMN {name} {ddl}")
                applied.append(f"sections.{name}")

    # --- ai_token_ledger: persistent AI token spend & analytics ----------
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS ai_token_ledger (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        task TEXT NOT NULL,
        model TEXT NOT NULL,
        input_tokens INTEGER DEFAULT 0,
        output_tokens INTEGER DEFAULT 0,
        total_tokens INTEGER DEFAULT 0,
        est_cost_usd REAL DEFAULT 0.0,
        est_cost_inr REAL DEFAULT 0.0,
        is_cache_hit INTEGER DEFAULT 0,
        notes TEXT
    );
    """)

    # --- voice_brain_dumps: persistent storage of raw recordings & drafts ---
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS voice_brain_dumps (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        input_mode TEXT,
        audio_path TEXT,
        transcript TEXT,
        extracted_cards_json TEXT,
        status TEXT DEFAULT 'pending'
    );
    """)

    # --- FTS triggers: use the simple DELETE form ------------------------
    cursor.executescript("""
    DROP TRIGGER IF EXISTS sections_ai;
    DROP TRIGGER IF EXISTS sections_ad;
    DROP TRIGGER IF EXISTS sections_au;
    CREATE TRIGGER sections_ai AFTER INSERT ON sections BEGIN
        INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes, decoder_text, examples_text, exam_angle)
        VALUES (new.id, new.section_code, new.title, new.applicable_act, new.key_provisions, coalesce(new.legacy_1961_ref, ''), coalesce(new.common_mistakes, ''), coalesce(new.decoder_text, ''), coalesce(new.examples_text, ''), coalesce(new.exam_angle, ''));
    END;
    CREATE TRIGGER sections_ad AFTER DELETE ON sections BEGIN
        DELETE FROM vault_fts WHERE rowid = old.id;
    END;
    CREATE TRIGGER sections_au AFTER UPDATE ON sections BEGIN
        DELETE FROM vault_fts WHERE rowid = old.id;
        INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes, decoder_text, examples_text, exam_angle)
        VALUES (new.id, new.section_code, new.title, new.applicable_act, new.key_provisions, coalesce(new.legacy_1961_ref, ''), coalesce(new.common_mistakes, ''), coalesce(new.decoder_text, ''), coalesce(new.examples_text, ''), coalesce(new.exam_angle, ''));
    END;
    """)
    applied.append("vault_fts triggers")

    # --- FTS: sync the index with the sections table ---------------------
    # NOTE: vault_fts is a standalone FTS5 table (not an external-content
    # table), so the 'rebuild' command does not apply here. The index is kept
    # in sync by triggers; this pass removes rows whose section is gone and
    # re-inserts any section the triggers missed.
    cursor.execute("DELETE FROM vault_fts WHERE rowid NOT IN (SELECT id FROM sections)")
    orphans_removed = cursor.rowcount
    cursor.execute("""
    INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes, decoder_text, examples_text, exam_angle)
    SELECT s.id, s.section_code, s.title, s.applicable_act, s.key_provisions,
           coalesce(s.legacy_1961_ref, ''), coalesce(s.common_mistakes, ''),
           coalesce(s.decoder_text, ''), coalesce(s.examples_text, ''), coalesce(s.exam_angle, '')
    FROM sections s
    WHERE s.id NOT IN (SELECT rowid FROM vault_fts)
    """)
    if orphans_removed and orphans_removed > 0:
        applied.append(f"removed {orphans_removed} orphan FTS row(s)")

    # --- purge recall cards whose section no longer exists ---------------
    cursor.execute("""
    DELETE FROM active_recall_cards
    WHERE section_id NOT IN (SELECT id FROM sections)
    """)
    purged = cursor.rowcount
    if purged and purged > 0:
        applied.append(f"purged {purged} orphan recall card(s)")

    cursor.execute(f"PRAGMA user_version = {SCHEMA_VERSION}")
    conn.commit()

    if own:
        conn.close()
    return applied


def init_database():
    conn = get_db()
    cursor = conn.cursor()

    # 1. Subjects & Chapters
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS subjects (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        paper_code TEXT UNIQUE NOT NULL,      -- 'PAPER_1', 'PAPER_2', 'PAPER_3A', 'PAPER_3B'
        name TEXT NOT NULL                    -- 'Advanced Accounting', 'Corporate & Other Laws', etc.
    );
    """)

    cursor.execute("""
    CREATE TABLE IF NOT EXISTS chapters (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        subject_id INTEGER NOT NULL,
        chapter_number INTEGER NOT NULL,
        title TEXT NOT NULL,
        FOREIGN KEY(subject_id) REFERENCES subjects(id) ON DELETE CASCADE,
        UNIQUE(subject_id, chapter_number)
    );
    """)

    # 2. Master Section Vault with 2025 Act & 1961 Legacy Mapping
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS sections (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        chapter_id INTEGER NOT NULL,
        section_code TEXT NOT NULL,              -- e.g., 'Sec 75' (2025 Act) or 'Sec 17(5)'
        title TEXT NOT NULL,                     -- 'Capital Gains on Specified Bonds'
        applicable_act TEXT NOT NULL,            -- 'Income-tax Act, 2025', 'CGST Act, 2017', 'Companies Act, 2013'
        tax_year TEXT DEFAULT '2026-27',         -- '2026-27'
        legacy_1961_ref TEXT,                    -- e.g. '54EC' (for auto-mapping spoken 1961 numbers)
        key_provisions TEXT NOT NULL,            -- Clear statutory text and operative clause
        thresholds_json TEXT,                    -- '{"max_limit_inr": 5000000, "time_limit_months": 6, "lockin_years": 5}'
        common_mistakes TEXT,                    -- Where ICAI traps students
        exam_priority TEXT DEFAULT 'MEDIUM' CHECK(exam_priority IN ('HIGH', 'MEDIUM', 'LOW')),
        source_verified TEXT DEFAULT 'UNVERIFIED' CHECK(source_verified IN ('UNVERIFIED', 'LECTURE_DUMP', 'ICAI_MODULE_VERIFIED')),
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        item_type TEXT DEFAULT 'SECTION',
        mnemonic TEXT,
        sort_order INTEGER DEFAULT 0,
        bare_act_text TEXT,
        is_amended INTEGER DEFAULT 0,
        amendment_note TEXT,
        decoder_text TEXT,                         -- plain-English reading of the provision
        examples_text TEXT,                        -- worked examples, one per line
        exam_angle TEXT,                           -- how ICAI usually questions it
        FOREIGN KEY(chapter_id) REFERENCES chapters(id) ON DELETE CASCADE,
        UNIQUE(applicable_act, section_code)
    );
    """)

    # 3. Section Cross-Linking (e.g. 43CA ↔ 50C ↔ 56(2)(x))
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS section_links (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        source_section_id INTEGER NOT NULL,
        target_section_id INTEGER NOT NULL,
        relation_type TEXT NOT NULL,             -- 'CROSS_REFERENCE', 'SUB_PROVISION', 'OVERRULES', 'READ_WITH'
        note TEXT,                               -- Explanation of relationship
        FOREIGN KEY(source_section_id) REFERENCES sections(id) ON DELETE CASCADE,
        FOREIGN KEY(target_section_id) REFERENCES sections(id) ON DELETE CASCADE,
        UNIQUE(source_section_id, target_section_id, relation_type)
    );
    """)

    # 4. Study Notes (Lecture Voice Dumps & Batch Ingested Memos)
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS study_notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        section_id INTEGER,
        audio_source TEXT DEFAULT 'STREAMLIT_MIC', -- 'STREAMLIT_MIC', 'PHONE_VOICE_MEMO', 'MANUAL_TEXT'
        raw_transcript TEXT NOT NULL,
        structured_summary TEXT NOT NULL,
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY(section_id) REFERENCES sections(id) ON DELETE SET NULL
    );
    """)

    # 5. Active Recall Cards (Leitner Spaced Repetition 1-3-7-21)
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS active_recall_cards (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        section_id INTEGER NOT NULL,
        scenario_question TEXT NOT NULL,
        model_answer TEXT NOT NULL,
        required_keywords TEXT NOT NULL,         -- Comma-separated statutory terms
        current_bucket INTEGER DEFAULT 1,        -- 1 (Day 1), 2 (Day 3), 3 (Day 7), 4 (Day 21 / Mastered)
        next_review_date DATE NOT NULL,
        last_score INTEGER DEFAULT 0,            -- 0-5
        total_reviews INTEGER DEFAULT 0,
        FOREIGN KEY(section_id) REFERENCES sections(id) ON DELETE CASCADE
    );
    """)

    # 6. Hybrid Review History (2 Marks Deterministic + 3 Marks LLM)
    cursor.execute("""
    CREATE TABLE IF NOT EXISTS review_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        card_id INTEGER NOT NULL,
        student_response TEXT NOT NULL,
        deterministic_score INTEGER NOT NULL,    -- 0 to 2 (Numerical / Section match)
        llm_score INTEGER NOT NULL,              -- 0 to 3 (Legal Logic & Keyword match)
        total_score INTEGER NOT NULL,            -- 0 to 5
        missing_keywords TEXT,
        examiner_feedback TEXT,
        reviewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY(card_id) REFERENCES active_recall_cards(id) ON DELETE CASCADE
    );
    """)

    # 7. FTS5 Full-Text Search Virtual Table
    cursor.execute("""
    CREATE VIRTUAL TABLE IF NOT EXISTS vault_fts USING fts5(
        section_code,
        title,
        applicable_act,
        key_provisions,
        legacy_1961_ref,
        common_mistakes,
        decoder_text,
        examples_text,
        exam_angle,
        content=sections,
        content_rowid=id
    );
    """)

    # Triggers for keeping FTS5 in sync with sections
    cursor.execute("""
    CREATE TRIGGER IF NOT EXISTS sections_ai AFTER INSERT ON sections BEGIN
        INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes)
        VALUES (new.id, new.section_code, new.title, new.applicable_act, new.key_provisions, new.legacy_1961_ref, new.common_mistakes);
    END;
    """)

    cursor.execute("""
    CREATE TRIGGER IF NOT EXISTS sections_ad AFTER DELETE ON sections BEGIN
        INSERT INTO vault_fts(vault_fts, rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes)
        VALUES('delete', old.id, old.section_code, old.title, old.applicable_act, old.key_provisions, old.legacy_1961_ref, old.common_mistakes);
    END;
    """)

    cursor.execute("""
    CREATE TRIGGER IF NOT EXISTS sections_au AFTER UPDATE ON sections BEGIN
        INSERT INTO vault_fts(vault_fts, rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes)
        VALUES('delete', old.id, old.section_code, old.title, old.applicable_act, old.key_provisions, old.legacy_1961_ref, old.common_mistakes);
        INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes)
        VALUES (new.id, new.section_code, new.title, new.applicable_act, new.key_provisions, new.legacy_1961_ref, new.common_mistakes);
    END;
    """)

    conn.commit()
    seed_ca_inter_data(conn)
    # Bring the schema to the canonical shape (columns, triggers, FTS index,
    # orphan purge) and stamp the version. Safe on a brand new database.
    applied = migrate_database(conn)
    conn.close()
    print("Database schema successfully initialized with FTS5 and all 6 upgrades!")
    if applied:
        print("Migrations applied:", ", ".join(applied))

def seed_ca_inter_data(conn):
    cursor = conn.cursor()

    # Seed Subjects
    subjects = [
        ('PAPER_1', 'Paper 1: Advanced Accounting'),
        ('PAPER_2', 'Paper 2: Corporate and Other Laws'),
        ('PAPER_3A', 'Paper 3A: Income-tax Law (Income-tax Act, 2025)'),
        ('PAPER_3B', 'Paper 3B: Goods and Services Tax (CGST/IGST Act)')
    ]
    for code, name in subjects:
        cursor.execute("INSERT OR IGNORE INTO subjects (paper_code, name) VALUES (?, ?)", (code, name))

    conn.commit()

    # Get Subject IDs
    cursor.execute("SELECT id, paper_code FROM subjects")
    sub_map = {row['paper_code']: row['id'] for row in cursor.fetchall()}

    # Seed Chapters
    chapters = [
        (sub_map['PAPER_2'], 1, "Incorporation of Company and Matters Incidental Thereto"),
        (sub_map['PAPER_2'], 2, "Prospectus and Allotment of Securities (Sec 23-42)"),
        (sub_map['PAPER_2'], 3, "Share Capital and Debentures (Sec 43-72)"),
        (sub_map['PAPER_3A'], 1, "Basis of Charge & Scope of Total Income"),
        (sub_map['PAPER_3A'], 4, "Capital Gains (2025 Act: Sec 67-91)"),
        (sub_map['PAPER_3A'], 5, "Income from Other Sources"),
        (sub_map['PAPER_3B'], 1, "Supply under GST (Sec 7 & 8)"),
        (sub_map['PAPER_3B'], 2, "Input Tax Credit & Blocked Credit (Sec 16 & 17(5))")
    ]
    for s_id, c_num, title in chapters:
        cursor.execute("INSERT OR IGNORE INTO chapters (subject_id, chapter_number, title) VALUES (?, ?, ?)", (s_id, c_num, title))

    conn.commit()

    # Seed Initial Flagship Sections for testing
    cursor.execute("SELECT id FROM chapters WHERE title LIKE '%Capital Gains%' LIMIT 1")
    cap_gains_ch = cursor.fetchone()
    cursor.execute("SELECT id FROM chapters WHERE title LIKE '%Input Tax Credit%' LIMIT 1")
    itc_ch = cursor.fetchone()
    cursor.execute("SELECT id FROM chapters WHERE title LIKE '%Share Capital%' LIMIT 1")
    share_cap_ch = cursor.fetchone()

    today = date.today().isoformat()

    if cap_gains_ch:
        # Example: Exemption on Specified Bonds (2025 Act section mapping with legacy 54EC)
        cursor.execute("""
        INSERT OR IGNORE INTO sections 
        (chapter_id, section_code, title, applicable_act, tax_year, legacy_1961_ref, key_provisions, thresholds_json, common_mistakes, exam_priority, source_verified)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """, (
            cap_gains_ch['id'],
            'Sec 78', # Representing the 2025 Act equivalent for long-term specified bonds
            'Exemption for Investment in Long-Term Specified Bonds (NHAI/REC/PFC/IRFC)',
            'Income-tax Act, 2025',
            '2026-27',
            '54EC',
            'Exemption available on capital gains arising from transfer of long-term capital asset (land or building or both) if invested in long-term specified bonds within 6 months from the date of transfer. Lock-in period is 5 years.',
            json.dumps({"max_limit_inr": 5000000, "investment_window_months": 6, "lockin_period_years": 5, "eligible_asset": "Land or Building"}),
            'Students often forget the proviso capping investment at Rs. 50 Lakhs aggregate across the tax year of transfer and subsequent tax year if the 6-month window spans across two tax years.',
            'HIGH',
            'ICAI_MODULE_VERIFIED'
        ))

    if itc_ch:
        # GST Blocked Credits Sec 17(5)
        cursor.execute("""
        INSERT OR IGNORE INTO sections 
        (chapter_id, section_code, title, applicable_act, tax_year, legacy_1961_ref, key_provisions, thresholds_json, common_mistakes, exam_priority, source_verified)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """, (
            itc_ch['id'],
            'Sec 17(5)',
            'Apportionment of Credit and Blocked Credits under GST',
            'CGST Act, 2017',
            '2026-27',
            None,
            'ITC is blocked on motor vehicles for transportation of persons having approved seating capacity <= 13 persons (including driver), food & beverages, outdoor catering, beauty treatment, life/health insurance, goods lost/stolen/destroyed/written off, or goods disposed of by way of gift or free samples.',
            json.dumps({"seating_capacity_threshold": 13, "blocked_categories": ["motor vehicles <= 13 seats", "food & beverages", "gifts & free samples", "goods destroyed/written off"]}),
            'Claiming ITC on employee health insurance when not statutorily mandated by employer under any law in force.',
            'HIGH',
            'ICAI_MODULE_VERIFIED'
        ))

    if share_cap_ch:
        # Companies Act Sec 62(1)(a) Rights Issue
        cursor.execute("""
        INSERT OR IGNORE INTO sections 
        (chapter_id, section_code, title, applicable_act, tax_year, legacy_1961_ref, key_provisions, thresholds_json, common_mistakes, exam_priority, source_verified)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        """, (
            share_cap_ch['id'],
            'Sec 62(1)(a)',
            'Further Issue of Share Capital (Rights Issue)',
            'Companies Act, 2013',
            '2026-27',
            None,
            'Notice to existing shareholders offering rights issue must be open for not less than 15 days and not exceeding 30 days (or lesser period if 90% members consent in private co). Offer includes right of renunciation unless articles provide otherwise.',
            json.dumps({"min_offer_days": 15, "max_offer_days": 30, "renunciation_allowed": True}),
            'Confusing the 15-30 days offer period with the notice dispatch timing (at least 3 days before opening).',
            'HIGH',
            'ICAI_MODULE_VERIFIED'
        ))

    conn.commit()

    # Seed Sample Active Recall Card for the seeded section
    cursor.execute("SELECT id FROM sections WHERE section_code = 'Sec 78' LIMIT 1")
    s78 = cursor.fetchone()
    if s78:
        cursor.execute("""
        INSERT OR IGNORE INTO active_recall_cards
        (section_id, scenario_question, model_answer, required_keywords, current_bucket, next_review_date, last_score)
        VALUES (?, ?, ?, ?, ?, ?, ?)
        """, (
            s78['id'],
            "Mr. Ramesh transferred a commercial building on 10th January 2026 and realized long-term capital gains of Rs. 85 Lakhs. He invested Rs. 35 Lakhs in NHAI bonds in March 2026 and another Rs. 30 Lakhs in REC bonds in May 2026. Calculate his eligible exemption and state the lock-in period.",
            "Under the provisions corresponding to long-term specified bonds (Legacy Sec 54EC / 2025 Act), the maximum aggregate exemption across the tax year of transfer and subsequent tax year cannot exceed Rs. 50,00,000. Although total investment is Rs. 65 Lakhs within 6 months, exemption is capped at Rs. 50 Lakhs. The remaining Rs. 35 Lakhs is taxable. The lock-in period for the bonds is 5 years.",
            "5000000, 50 Lakhs, 6 months, NHAI, REC, 5 years, land or building, capped",
            1,
            today,
            0
        ))

    conn.commit()

if __name__ == "__main__":
    init_database()
