import sqlite3
import os

print("Files in dir related to db:")
for f in os.listdir("."):
    if "artharecall" in f:
        print(f, os.path.getsize(f))

try:
    conn = sqlite3.connect("artharecall.db")
    c = conn.cursor()
    c.execute("PRAGMA integrity_check;")
    print("Integrity check:", c.fetchall())
    conn.close()
except Exception as e:
    print("Error connecting:", e)
