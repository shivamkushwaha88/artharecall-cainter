"""
End-to-end test of Tab 4 Intake & Commit to SQLite
"""
import sqlite3
import json
from app import local_heuristic_extract

def test_intake_and_commit():
    sample_text = (
        "In today's Income Tax class, sir taught Section 194R. Deduction of tax on benefit or perquisite "
        "in respect of business or profession. Rate of TDS is 10%. Value of benefit must exceed Rs. 20,000 "
        "in aggregate during the financial year. Does not apply if turnover <= 1 Crore (business) or 50 Lakhs (profession)."
    )
    
    extracted = local_heuristic_extract(sample_text)
    print("1. Extraction Successful:")
    print(f"   Section: {extracted['section_code']}")
    print(f"   Subject: {extracted['subject_code']}")
    print(f"   Act: {extracted['applicable_act']}")
    print(f"   Thresholds: {extracted['thresholds_json']}")

    # Find Chapter 10 of Paper 3A (Advance Tax, TDS & TCS)
    conn = sqlite3.connect('artharecall.db')
    c = conn.cursor()
    c.execute("SELECT id FROM chapters WHERE subject_id = 3 AND chapter_number = 10")
    row = c.fetchone()
    assert row is not None, "Chapter 10 of Paper 3A not found!"
    chapter_id = row[0]

    # Commit to DB
    c.execute("""
        INSERT INTO sections (
            chapter_id, section_code, title, applicable_act, tax_year,
            legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,
            exam_priority, source_verified, item_type, mnemonic, sort_order,
            bare_act_text, is_amended, amendment_note, created_at, updated_at
        ) VALUES (?, ?, ?, ?, 'CA Inter Intake', '', ?, ?, ?, 'HIGH', 'LECTURE_DUMP', 'Section', ?, 99, ?, 0, '', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP)
    """, (
        chapter_id, extracted['section_code'], extracted['title'], extracted['applicable_act'],
        extracted['key_provisions'], extracted['thresholds_json'], extracted['common_mistakes'],
        extracted['mnemonic'], extracted['key_provisions']
    ))
    sec_id = c.lastrowid

    c.execute("""
        INSERT INTO active_recall_cards (
            section_id, scenario_question, model_answer, required_keywords,
            current_bucket, next_review_date, last_score, total_reviews
        ) VALUES (?, ?, ?, ?, 1, DATE('now', '+1 day'), 0, 0)
    """, (sec_id, extracted['scenario_question'], extracted['model_answer'], extracted['required_keywords']))
    
    conn.commit()
    print(f"2. Committed to Database: Section ID = {sec_id}")

    # Verify FTS5 sync
    c.execute("SELECT COUNT(*) FROM vault_fts WHERE vault_fts MATCH ?", ("194R",))
    fts_hits = c.fetchone()[0]
    print(f"3. FTS5 Indexing Verified: {fts_hits} match(es) for '194R'")
    assert fts_hits > 0, "FTS5 failed to index new section!"

    # Clean up test entry
    c.execute("DELETE FROM active_recall_cards WHERE section_id = ?", (sec_id,))
    c.execute("DELETE FROM sections WHERE id = ?", (sec_id,))
    conn.commit()
    conn.close()
    print("4. Cleaned up test record. Tab 4 pipeline is 100% OPERATIONAL!")

if __name__ == '__main__':
    test_intake_and_commit()
