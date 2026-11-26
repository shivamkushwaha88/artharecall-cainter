import sqlite3
import json

conn = sqlite3.connect("artharecall.db")
conn.row_factory = sqlite3.Row
cursor = conn.cursor()

cursor.execute("SELECT id, paper_code, name FROM subjects")
subjects = cursor.fetchall()

print(f"Testing all {len(subjects)} subjects...")
for sub in subjects:
    pcode = sub['paper_code']
    cursor.execute("""
    SELECT ch.id, ch.chapter_number, ch.title, count(s.id) as sec_count
    FROM chapters ch
    JOIN subjects sub ON ch.subject_id = sub.id
    LEFT JOIN sections s ON ch.id = s.chapter_id
    WHERE sub.paper_code = ?
    GROUP BY ch.id
    HAVING sec_count > 0
    ORDER BY ch.chapter_number ASC
    """, (pcode,))
    chapters = cursor.fetchall()
    
    for ch in chapters:
        cursor.execute("SELECT s.* FROM sections s WHERE s.chapter_id = ? ORDER BY s.sort_order ASC, s.id ASC", (ch['id'],))
        sections_in_ch = cursor.fetchall()
        for row in sections_in_ch:
            s = dict(row)
            # Test all accessed fields
            is_am = s.get('is_amended')
            bare = s.get('bare_act_text')
            title = s['title']
            code = s['section_code']
            act = s['applicable_act']
            itype = s['item_type']
            prov = s['key_provisions']
            mnem = s['mnemonic']
            th = s['thresholds_json']
            mist = s['common_mistakes']

print("All sections across all subjects and chapters verified without any AttributeError or KeyError!")
conn.close()
