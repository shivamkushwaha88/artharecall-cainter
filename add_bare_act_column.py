"""
add_bare_act_column.py - Adds bare_act_text column to sections in artharecall.db
"""
import sqlite3

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()
cols = [col[1] for col in c.execute("PRAGMA table_info(sections)")]
if "bare_act_text" not in cols:
    c.execute("ALTER TABLE sections ADD COLUMN bare_act_text TEXT")
    print("Added bare_act_text column to sections.")
else:
    print("bare_act_text column already exists.")

conn.commit()
conn.close()
