"""
test_ch1_and_speech_end_to_end.py
End-to-end verification of Chapter 1 definitions, legal speech phonetics,
and active recall cards.
"""

import sqlite3
import json
from app import advanced_legal_speech_cleaner, split_into_speech_chunks

def test_chapter1_definitions():
    conn = sqlite3.connect("artharecall.db")
    c = conn.cursor()
    c.execute("""
    SELECT s.id, s.section_code, s.title, s.item_type, s.sort_order, s.bare_act_text, s.thresholds_json, c.scenario_question
    FROM sections s
    JOIN chapters ch ON s.chapter_id = ch.id
    JOIN subjects sub ON ch.subject_id = sub.id
    LEFT JOIN active_recall_cards c ON s.id = c.section_id
    WHERE sub.paper_code = 'PAPER_2' AND ch.chapter_number = 1
    ORDER BY s.sort_order ASC, s.id ASC
    """)
    rows = c.fetchall()
    print(f"Total Chapter 1 provisions verified: {len(rows)} (Expected 15)")
    assert len(rows) == 15, f"Expected 15 provisions, got {len(rows)}"

    expected_codes = [
        "Sec 1", "Sec 2(6)", "Sec 2(20)", "Sec 2(41)", "Sec 2(42)",
        "Sec 2(45)", "Sec 2(46)", "Sec 2(52)", "Sec 2(62)", "Sec 2(68)",
        "Sec 2(71)", "Sec 2(76)", "Sec 2(85)", "Sec 2(87)", "Sec 2(91)"
    ]

    for i, r in enumerate(rows):
        sec_id, sec_code, title, itype, sort_order, bare_act, th_json, card_q = r
        print(f"[{sort_order}] {sec_code}: {title} | Card Question: {card_q[:50]}...")
        assert sec_code == expected_codes[i], f"Mismatch at index {i}: expected {expected_codes[i]}, got {sec_code}"
        assert bare_act is not None and len(bare_act) > 20, f"Missing verbatim act for {sec_code}"
        assert th_json is not None and len(th_json) > 5, f"Missing thresholds JSON for {sec_code}"
        assert card_q is not None and len(card_q) > 10, f"Missing active recall card for {sec_code}"

    conn.close()
    print("PASS: All 15 Chapter 1 definitions and active recall cards verified!")

def test_legal_speech_engine():
    samples = [
        ("Sec 2(85) Small Company has capital <= Rs. 10 crore and turnover <= Rs. 100 crore.",
         ["Section 2, Clause 85", "10 crore rupees", "100 crore rupees"]),
        ("Sec 2(62) OPC requires 1 member: Indian citizen resident min 120 days in preceding FY.",
         ["Section 2, Clause 62", "O P C", "Financial Year"]),
        ("Sec 141(3)(d)(i) disqualifies relative holding securities exceeding Rs. 1,00,000 face value.",
         ["Section 141, Subsection 3, Clause d, Subclause 1", "1,00,000 rupees"]),
        ("Rule 3(7)(i) interest on concessional loan per SBI rate; Rule 2(1)(t) small co limits.",
         ["Rule 3, Subrule 7, Clause 1", "Rule 2, Subrule 1, Clause t"]),
        ("Sec 2(71) proviso: private subsidiary of a public company is deemed a public company.",
         ["Section 2, Clause 71"])
    ]

    for raw, expected_substrings in samples:
        cleaned = advanced_legal_speech_cleaner(raw)
        print("\nRAW:    ", raw)
        print("CLEANED:", cleaned)
        for sub in expected_substrings:
            assert sub.lower() in cleaned.lower(), f"Expected substring '{sub}' not found in '{cleaned}'"

        chunks = split_into_speech_chunks(cleaned)
        print(f"CHUNKS ({len(chunks)}):", chunks)
        for chk in chunks:
            assert len(chk) <= 160, f"Chunk too long: {len(chk)} chars: {chk}"

    print("\nPASS: Advanced Legal Speech Cleaner & Chunker verified successfully!")

if __name__ == "__main__":
    test_chapter1_definitions()
    test_legal_speech_engine()
