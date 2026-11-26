import sqlite3

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()

c.execute("""
SELECT s.id, s.section_code, s.title, (s.bare_act_text IS NOT NULL AND length(s.bare_act_text) > 10) as has_bare_act
FROM sections s
JOIN chapters ch ON s.chapter_id = ch.id
JOIN subjects sub ON ch.subject_id = sub.id
WHERE sub.paper_code = 'PAPER_2'
ORDER BY s.sort_order, s.id
""")

rows = c.fetchall()
print(f"Total Sections in Paper 2: {len(rows)}")
for r in rows:
    print(f"ID {r[0]} | {r[1]} | Has Bare Act: {bool(r[3])} | {r[2]}")

conn.close()
