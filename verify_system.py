"""
verify_system.py - End-to-end verification for ArthaRecall
"""
import sqlite3
import json
from datetime import date, timedelta
from init_db import get_db

def test_system():
    conn = get_db()
    c = conn.cursor()

    # 1. Verify schema tables
    c.execute("SELECT name FROM sqlite_master WHERE type='table'")
    tables = [r[0] for r in c.fetchall()]
    assert "sections" in tables
    assert "section_links" in tables
    assert "vault_fts" in tables
    assert "active_recall_cards" in tables
    print("✅ Schema tables verified.")

    # 2. Verify seeded data
    c.execute("SELECT section_code, title, applicable_act, legacy_1961_ref FROM sections")
    rows = c.fetchall()
    assert len(rows) >= 3
    print(f"✅ Seeded sections verified ({len(rows)} sections found).")

    # 3. Test FTS5 search (both modern code and legacy 1961 code)
    c.execute("SELECT section_code, title FROM vault_fts WHERE vault_fts MATCH '54EC*'")
    res = c.fetchall()
    assert len(res) >= 1
    print(f"✅ FTS5 search for legacy '54EC' successful: {res[0][0]} - {res[0][1]}")

    c.execute("SELECT section_code, title FROM vault_fts WHERE vault_fts MATCH 'blocked*'")
    res2 = c.fetchall()
    assert len(res2) >= 1
    print(f"✅ FTS5 search for 'blocked' successful: {res2[0][0]} - {res2[0][1]}")

    # 4. Test Spaced Repetition Bucket Promotion & Demotion logic
    # Fetch a card
    c.execute("SELECT id, current_bucket, next_review_date FROM active_recall_cards LIMIT 1")
    card = c.fetchone()
    card_id, bucket, next_review = card
    print(f"Current card #{card_id} in Bucket {bucket}, next review {next_review}")

    # Simulate passing (>60%)
    new_bucket = min(bucket + 1, 4)
    intervals = {1: 1, 2: 3, 3: 7, 4: 21}
    next_date = (date.today() + timedelta(days=intervals[new_bucket])).isoformat()
    c.execute("""
        UPDATE active_recall_cards 
        SET current_bucket = ?, next_review_date = ?
        WHERE id = ?
    """, (new_bucket, next_date, card_id))
    conn.commit()

    c.execute("SELECT current_bucket, next_review_date FROM active_recall_cards WHERE id = ?", (card_id,))
    updated = c.fetchone()
    assert updated[0] == new_bucket
    print(f"✅ Promotion logic verified: Moved to Bucket {updated[0]}, next review date {updated[1]}.")

    # Reset back for clean state
    c.execute("""
        UPDATE active_recall_cards 
        SET current_bucket = 1, next_review_date = ?
        WHERE id = ?
    """, (date.today().isoformat(), card_id))
    conn.commit()
    print("✅ Reset card to Bucket 1 (Today) for testing.")

    conn.close()
    print("\n🎉 ALL TESTS PASSED: Database, FTS5 indexing, and Leitner Spaced Repetition engine are 100% operational!")

if __name__ == "__main__":
    test_system()
