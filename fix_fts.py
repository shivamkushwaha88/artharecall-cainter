import sqlite3

conn = sqlite3.connect("artharecall.db", timeout=10)
c = conn.cursor()
c.execute("PRAGMA journal_mode = WAL;")
c.execute("PRAGMA busy_timeout = 10000;")
c.execute("PRAGMA integrity_check;")
print("Integrity:", c.fetchone()[0])

# Rebuild FTS
c.execute("DROP TABLE IF EXISTS vault_fts;")
c.execute("CREATE VIRTUAL TABLE vault_fts USING fts5(section_code, title, key_provisions, applicable_act);")
c.execute("""
INSERT INTO vault_fts (rowid, section_code, title, key_provisions, applicable_act)
SELECT id, section_code, title, key_provisions, applicable_act FROM sections;
""")
conn.commit()
print("FTS5 table rebuilt successfully!")
conn.close()
