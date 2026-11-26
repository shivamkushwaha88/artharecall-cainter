import sqlite3

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()

c.execute("SELECT id, paper_code, name FROM subjects ORDER BY id")
subjects = c.fetchall()
print("=== SUBJECTS IN DB ===")
for s in subjects:
    c.execute("""
        SELECT COUNT(sec.id), 
               SUM(CASE WHEN sec.bare_act_text IS NOT NULL AND length(sec.bare_act_text) > 20 THEN 1 ELSE 0 END),
               SUM(CASE WHEN sec.is_amended = 1 THEN 1 ELSE 0 END)
        FROM sections sec 
        JOIN chapters ch ON sec.chapter_id = ch.id 
        WHERE ch.subject_id = ?
    """, (s[0],))
    counts = c.fetchone()
    print(f"[{s[1]}] {s[2]} -> {counts[0]} total sections ({counts[1]} with bare act, {counts[2]} amended)")

c.execute("SELECT COUNT(*) FROM active_recall_cards")
print(f"\nTotal Active Recall Cards: {c.fetchone()[0]}")

c.execute("SELECT COUNT(*) FROM sections")
print(f"Total Sections / Items: {c.fetchone()[0]}")

conn.close()
