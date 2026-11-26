import sqlite3

conn = sqlite3.connect('artharecall.db')
c = conn.cursor()

# 1. Add columns to sections if missing
cols = [col[1] for col in c.execute('PRAGMA table_info(sections)')]
if 'item_type' not in cols:
    c.execute("ALTER TABLE sections ADD COLUMN item_type TEXT DEFAULT 'SECTION'")
    print('Added item_type column')
if 'mnemonic' not in cols:
    c.execute("ALTER TABLE sections ADD COLUMN mnemonic TEXT")
    print('Added mnemonic column')

# 2. Add Group 2 Subjects
g2_subjects = [
    ('PAPER_4', 'Paper 4: Cost and Management Accounting'),
    ('PAPER_5', 'Paper 5: Auditing and Ethics'),
    ('PAPER_6A', 'Paper 6A: Financial Management'),
    ('PAPER_6B', 'Paper 6B: Strategic Management')
]
for code, name in g2_subjects:
    c.execute('INSERT OR IGNORE INTO subjects (paper_code, name) VALUES (?, ?)', (code, name))
    print(f'Subject ensured: {code} - {name}')

conn.commit()
conn.close()
print('Migration complete!')
