import sqlite3

conn = sqlite3.connect("artharecall.db")
c = conn.cursor()
c.execute("SELECT name, sql FROM sqlite_master WHERE type = 'trigger'")
triggers = c.fetchall()
print(f"Triggers count: {len(triggers)}")
for name, sql in triggers:
    print(f"\nTrigger: {name}\nSQL:\n{sql}")
conn.close()
