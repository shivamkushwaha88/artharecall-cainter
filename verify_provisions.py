"""
verify_provisions.py — check the statutory text of newly added provisions
against the ICAI May 2027 module chapters.

For every provision added in this session, the vault's bare_act_text is
compared with the same provision as printed in the corresponding ICAI module
chapter. A low overlap score flags text that may have drifted (for example a
provision amended after the local bare Act was printed).

Run:  python verify_provisions.py
"""

from __future__ import annotations

import os
import re
import sqlite3
from collections import Counter

import pymupdf

ROOT = os.path.dirname(os.path.abspath(__file__))
MODULES = os.path.join(ROOT, '_icai_may2027')

# module chapter files that carry the provisions we added
PAPER2_MODULES = [
    'p2_ch03_prospectus.pdf', 'p2_ch04_share_capital_debentures.pdf',
    'p2_ch07_management.pdf', 'p2_ch12_llp.pdf',
]

STOP = set('''the a an and or of to in for with by shall be is are that this any such
not from as at it its on if then than so all each other which when where no nor but'''.split())


def module_text(files):
    out = []
    for f in files:
        path = os.path.join(MODULES, f)
        if not os.path.exists(path):
            continue
        doc = pymupdf.open(path)
        raw = '\n'.join(p.get_text() for p in doc)
        doc.close()
        out.append(re.sub(r'\s+', ' ', raw))
    return ' '.join(out)


def tokens(text):
    words = re.findall(r"[a-z]{3,}", (text or '').lower())
    return Counter(w for w in words if w not in STOP)


def containment(a, b):
    """share of a's distinct words that also appear in b"""
    if not a:
        return 0.0
    bset = set(b)
    hit = sum(1 for w in set(a) if w in bset)
    return hit / len(set(a))


def main():
    corpus = module_text(PAPER2_MODULES)
    corpus_tokens = tokens(corpus)
    print(f'module corpus: {len(corpus):,} chars, {len(corpus_tokens):,} distinct tokens')

    conn = sqlite3.connect(os.path.join(ROOT, 'artharecall.db'))
    conn.row_factory = sqlite3.Row
    rows = conn.execute("""SELECT s.id, s.section_code, s.title, s.applicable_act, s.bare_act_text
                           FROM sections s
                           WHERE s.id >= 437 AND s.applicable_act IN
                             ('Companies Act, 2013', 'Limited Liability Partnership Act, 2008')
                           ORDER BY s.id""").fetchall()
    conn.close()

    flagged = []
    for r in rows:
        bat = r['bare_act_text'] or ''
        if len(bat) < 200:
            print(f'  id {r["id"]:>4} {r["section_code"]:<14} short anchor ({len(bat)} chars) - skipped')
            continue
        score = containment(tokens(bat), corpus_tokens)
        flag = ''
        if score < 0.45:
            flag = '  <-- LOW OVERLAP, check for amendment drift'
            flagged.append((r['id'], r['section_code'], round(score, 2)))
        print(f'  id {r["id"]:>4} {r["section_code"]:<14} {r["applicable_act"][:22]:<22} '
              f'overlap={score:.2f}{flag}')

    print(f'\n{len(flagged)} provision(s) flagged for review: {flagged}')


if __name__ == '__main__':
    main()
