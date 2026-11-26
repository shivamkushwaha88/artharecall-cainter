import sqlite3

conn = sqlite3.connect("artharecall.db", timeout=10)
c = conn.cursor()
c.execute("PRAGMA journal_mode = WAL;")
c.execute("PRAGMA busy_timeout = 10000;")

# 1. Properly create vault_fts with all columns expected by triggers
c.execute("DROP TABLE IF EXISTS vault_fts;")
c.execute("""
CREATE VIRTUAL TABLE vault_fts USING fts5(
    section_code, 
    title, 
    applicable_act, 
    key_provisions, 
    legacy_1961_ref, 
    common_mistakes
);
""")

# Populate FTS
c.execute("""
INSERT INTO vault_fts (rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes)
SELECT id, section_code, title, applicable_act, key_provisions, coalesce(legacy_1961_ref, ''), coalesce(common_mistakes, '') FROM sections;
""")
conn.commit()
print("FTS5 table aligned with triggers successfully!")

conn.close()
