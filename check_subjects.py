import sqlite3

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()

c.execute("PRAGMA table_info(subjects)")
print("Subjects columns:", [row[1] for row in c.fetchall()])

c.execute("SELECT * FROM subjects")
for r in c.fetchall():
    print(r)

conn.close()
