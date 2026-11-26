import sqlite3

conn = sqlite3.connect('artharecall.db')
c = conn.cursor()
queries = ['PUC', 'Virtual Certainty', 'Amalgamation Adjustment', 'Decommissioning', 'Foreseeable Loss', 'Leaseback']
for q in queries:
    c.execute('SELECT COUNT(*) FROM vault_fts WHERE vault_fts MATCH ?', (q,))
    count = c.fetchone()[0]
    print(f'FTS query "{q}": {count} matches')
conn.close()
