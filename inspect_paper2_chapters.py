import sqlite3

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()
c.execute("""
SELECT ch.id, ch.chapter_number, ch.title, count(s.id) as sec_count
FROM chapters ch 
JOIN subjects sub ON ch.subject_id = sub.id 
LEFT JOIN sections s ON ch.id = s.chapter_id
WHERE sub.paper_code = 'PAPER_2' 
GROUP BY ch.id
ORDER BY ch.chapter_number
""")
rows = c.fetchall()
for r in rows:
    print(r)
conn.close()
