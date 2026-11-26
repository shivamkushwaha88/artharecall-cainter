import sqlite3

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()

c.execute("""
SELECT s.id, s.section_code, s.title, ch.chapter_number, ch.title
FROM sections s
JOIN chapters ch ON s.chapter_id = ch.id
JOIN subjects sub ON ch.subject_id = sub.id
WHERE sub.paper_code = 'PAPER_2' AND ch.chapter_number = 1
ORDER BY s.sort_order, s.id
""")

rows = c.fetchall()
print(f"Total sections in Paper 2, Chapter 1: {len(rows)}")
for r in rows:
    print(r)

conn.close()
