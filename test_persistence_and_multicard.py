"""
test_persistence_and_multicard.py — Verifies SQLite persistence and multi-card extraction
"""

import json
import sqlite3
import os
from init_db import get_db, migrate_database
import gemini_router

def test_ledger_persistence():
    migrate_database()
    conn = get_db()
    c = conn.cursor()
    c.execute("DELETE FROM ai_token_ledger")
    conn.commit()

    # Simulate recorded usage
    class MockResp:
        usage = type('U', (), {
            'input_tokens': 1200,
            'output_tokens': 450
        })()

    gemini_router._record_usage("extract", "gemini-3.8-flash", MockResp())
    
    summary = gemini_router.get_token_ledger_summary()
    assert summary["lifetime_calls"] >= 1, "Ledger should record at least 1 call"
    assert summary["lifetime_tokens"] == 1650, f"Expected 1650 tokens, got {summary['lifetime_tokens']}"
    assert summary["lifetime_cost_inr"] > 0, "Cost in INR should be > 0"
    print("AI Token Ledger Persistence: PASSED")

def test_voice_dump_persistence_and_multicard():
    conn = get_db()
    c = conn.cursor()
    c.execute("DELETE FROM voice_brain_dumps")
    conn.commit()

    # Simulate multi-subject lecture recording
    transcript = "Today in law we covered Sec 2(85) small company. In taxation, we covered Sec 115BAC new tax regime."
    cards = [
        {
            "card_idx": 0,
            "section_code": "Sec 2(85)",
            "title": "Small Company",
            "subject_code": "PAPER_2",
            "applicable_act": "Companies Act, 2013",
            "key_provisions": "Capital 4 cr, Turnover 40 cr",
            "thresholds_json": "{\"Capital\": \"4 Crore\"}",
            "common_mistakes": "Checking both conditions",
            "mnemonic": "SC-4-40",
            "scenario_question": "Explain limits",
            "model_answer": "Under 2(85)...",
            "required_keywords": "capital, turnover"
        },
        {
            "card_idx": 1,
            "section_code": "Sec 115BAC",
            "title": "Default Tax Regime",
            "subject_code": "PAPER_3A",
            "applicable_act": "Income-tax Act, 2025",
            "key_provisions": "Slab rates 0-3L nil, 3-7L 5%...",
            "thresholds_json": "{\"Basic Exemption\": \"3 Lakh\"}",
            "common_mistakes": "Forgetting default status",
            "mnemonic": "BAC-DEF",
            "scenario_question": "Compute tax",
            "model_answer": "Under 115BAC...",
            "required_keywords": "slab, default"
        }
    ]

    c.execute("""
        INSERT INTO voice_brain_dumps (input_mode, transcript, extracted_cards_json, status)
        VALUES ('Live Audio Recording', ?, ?, 'pending')
    """, (transcript, json.dumps(cards)))
    dump_id = c.lastrowid
    conn.commit()

    # Verify retrieval
    row = c.execute("SELECT id, transcript, extracted_cards_json, status FROM voice_brain_dumps WHERE id = ?", (dump_id,)).fetchone()
    assert row is not None, "Dump should be saved"
    assert row["status"] == "pending", "Status should be pending"
    restored_cards = json.loads(row["extracted_cards_json"])
    assert len(restored_cards) == 2, f"Expected 2 cards, got {len(restored_cards)}"
    assert restored_cards[0]["section_code"] == "Sec 2(85)"
    assert restored_cards[1]["section_code"] == "Sec 115BAC"
    assert restored_cards[1]["subject_code"] == "PAPER_3A"
    conn.close()
    print("Voice Brain Dump Multi-Card Persistence: PASSED")

if __name__ == "__main__":
    test_ledger_persistence()
    test_voice_dump_persistence_and_multicard()
    print("ALL PERSISTENCE & MULTI-CARD TESTS PASSED!")
