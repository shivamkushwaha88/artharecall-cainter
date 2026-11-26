import sqlite3

conn = sqlite3.connect("artharecall.db", timeout=10)
c = conn.cursor()

# Drop the old problematic triggers
c.execute("DROP TRIGGER IF EXISTS sections_ai;")
c.execute("DROP TRIGGER IF EXISTS sections_ad;")
c.execute("DROP TRIGGER IF EXISTS sections_au;")

# Create clean triggers for standard FTS5 table
c.execute("""
CREATE TRIGGER sections_ai AFTER INSERT ON sections BEGIN
    INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes)
    VALUES (new.id, new.section_code, new.title, new.applicable_act, new.key_provisions, coalesce(new.legacy_1961_ref, ''), coalesce(new.common_mistakes, ''));
END;
""")

c.execute("""
CREATE TRIGGER sections_ad AFTER DELETE ON sections BEGIN
    DELETE FROM vault_fts WHERE rowid = old.id;
END;
""")

c.execute("""
CREATE TRIGGER sections_au AFTER UPDATE ON sections BEGIN
    DELETE FROM vault_fts WHERE rowid = old.id;
    INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions, legacy_1961_ref, common_mistakes)
    VALUES (new.id, new.section_code, new.title, new.applicable_act, new.key_provisions, coalesce(new.legacy_1961_ref, ''), coalesce(new.common_mistakes, ''));
END;
""")

conn.commit()
print("Clean FTS triggers created!")

# Test an update
c.execute("UPDATE sections SET sort_order = sort_order WHERE id = 1;")
conn.commit()
print("Test update succeeded!")

conn.close()
