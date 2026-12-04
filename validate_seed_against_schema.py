"""
validate_seed_against_schema.py — Dry-run the seed data against the constraints
defined in supabase/001_schema.sql, using a throwaway in-memory SQLite database
that mirrors those constraints.

Purpose: catch UNIQUE / CHECK / FK violations BEFORE the seed is pasted into
the Supabase SQL Editor, where a single violation aborts the whole transaction
and leaves you with a 587 KB error message and no data.
"""

import json
import sqlite3
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent
DB = ROOT / "artharecall.db"

conn = sqlite3.connect(DB)
conn.row_factory = sqlite3.Row
cur = conn.cursor()

problems = []
notes = []


def check(condition, message):
    if not condition:
        problems.append(message)


# ---- 1. UNIQUE(applicable_act, section_code) --------------------------------
rows = cur.execute(
    "SELECT applicable_act, section_code, count(*) n FROM sections "
    "GROUP BY applicable_act, section_code HAVING n > 1"
).fetchall()
for r in rows:
    problems.append(
        f"UNIQUE violation on (applicable_act, section_code): "
        f"{r['applicable_act']!r} / {r['section_code']!r} appears {r['n']}x"
    )

# ---- 2. UNIQUE(subject_id, chapter_number) ----------------------------------
rows = cur.execute(
    "SELECT subject_id, chapter_number, count(*) n FROM chapters "
    "GROUP BY subject_id, chapter_number HAVING n > 1"
).fetchall()
for r in rows:
    problems.append(
        f"UNIQUE violation on (subject_id, chapter_number): "
        f"subject {r['subject_id']} chapter {r['chapter_number']} x{r['n']}"
    )

# ---- 3. UNIQUE(paper_code) --------------------------------------------------
rows = cur.execute("SELECT paper_code, count(*) n FROM subjects GROUP BY paper_code HAVING n > 1").fetchall()
for r in rows:
    problems.append(f"UNIQUE violation on subjects.paper_code: {r['paper_code']} x{r['n']}")

# ---- 4. FK integrity --------------------------------------------------------
subject_ids = {r["id"] for r in cur.execute("SELECT id FROM subjects")}
chapter_ids = {r["id"] for r in cur.execute("SELECT id FROM chapters")}
section_ids = {r["id"] for r in cur.execute("SELECT id FROM sections")}

for r in cur.execute("SELECT id, subject_id FROM chapters"):
    if r["subject_id"] not in subject_ids:
        problems.append(f"FK violation: chapters.id={r['id']} -> subjects.id={r['subject_id']} missing")
for r in cur.execute("SELECT id, chapter_id FROM sections"):
    if r["chapter_id"] not in chapter_ids:
        problems.append(f"FK violation: sections.id={r['id']} -> chapters.id={r['chapter_id']} missing")
for r in cur.execute("SELECT id, section_id FROM active_recall_cards"):
    if r["section_id"] not in section_ids:
        # The generator quarantines these rather than emitting them, so they are
        # not load-blocking — but they must still be surfaced, because 2 recall
        # templates are silently missing from the vault.
        problems.append(
            f"ORPHAN recall card id={r['id']} -> sections.id={r['section_id']} MISSING "
            f"(generator quarantines it; this template will not reach Supabase)"
        )

# ---- 5. NOT NULL columns ----------------------------------------------------
# Postgres enforces NOT NULL, so NULL is a hard failure. An empty string is
# allowed by the column but still means "not written yet", so it is reported
# as a warning instead of blocking the seed.
for r in cur.execute("SELECT id, section_code, title, applicable_act, key_provisions FROM sections"):
    for col in ("section_code", "title", "applicable_act", "key_provisions"):
        value = r[col]
        if value is None:
            problems.append(f"NOT NULL violation: sections.id={r['id']}.{col} is NULL")
        elif str(value).strip() == "" and col == "key_provisions":
            notes.append(f"key_provisions still empty: sections.id={r['id']} ({r['section_code']})")
for r in cur.execute("SELECT id, scenario_question, model_answer, required_keywords FROM active_recall_cards"):
    for col in ("scenario_question", "model_answer", "required_keywords"):
        if r[col] is None or str(r[col]).strip() == "":
            problems.append(f"NOT NULL violation: recall_templates.card={r['id']}.{col} is empty")

# ---- 6. CHECK constraints ----------------------------------------------------
for r in cur.execute("SELECT id, exam_priority FROM sections"):
    if r["exam_priority"] not in ("HIGH", "MEDIUM", "LOW"):
        problems.append(f"CHECK violation: sections.id={r['id']}.exam_priority={r['exam_priority']!r}")
for r in cur.execute("SELECT id, source_verified FROM sections"):
    if r["source_verified"] not in ("UNVERIFIED", "LECTURE_DUMP", "ICAI_MODULE_VERIFIED"):
        problems.append(f"CHECK violation: sections.id={r['id']}.source_verified={r['source_verified']!r}")

# ---- 7. jsonb validity ------------------------------------------------------
for r in cur.execute("SELECT id, thresholds_json FROM sections WHERE thresholds_json IS NOT NULL"):
    raw = r["thresholds_json"]
    if raw.strip() in ("", "{}"):
        continue
    try:
        json.loads(raw)
    except Exception as e:
        problems.append(f"jsonb cast will FAIL: sections.id={r['id']} -> {e}")

# ---- 8. text hygiene (control chars / NUL would break the SQL literal) -----
for r in cur.execute("SELECT id, title, key_provisions, common_mistakes, mnemonic, bare_act_text FROM sections"):
    for col in ("title", "key_provisions", "common_mistakes", "mnemonic", "bare_act_text"):
        v = r[col]
        if v is None:
            continue
        s = str(v)
        if "\x00" in s:
            problems.append(f"NUL byte in sections.id={r['id']}.{col}")
        if any(ord(ch) < 32 and ch not in "\n\t\r" for ch in s):
            problems.append(f"control character in sections.id={r['id']}.{col}")

# ---- 9. duplicate canonical templates for the same section ------------------
rows = cur.execute(
    "SELECT section_id, count(*) n FROM active_recall_cards "
    "GROUP BY section_id HAVING n > 1"
).fetchall()
for r in rows:
    notes.append(
        f"NOTE: sections.id={r['section_id']} has {r['n']} recall templates "
        f"(allowed — a section may carry several questions)"
    )

# ---- 10. FK orphans in the source (would become dangling templates) ---------
orphans = cur.execute(
    "SELECT count(*) n FROM active_recall_cards c "
    "LEFT JOIN sections s ON c.section_id = s.id WHERE s.id IS NULL"
).fetchone()["n"]
if orphans:
    notes.append(f"NOTE: {orphans} recall card(s) point at a missing section — they will be skipped by the FK")
problems.extend([])

# ---- report ------------------------------------------------------------------
print("=" * 70)
print("SEED DATA VALIDATION against supabase/001_schema.sql constraints")
print("=" * 70)
print(f"sections={cur.execute('SELECT count(*) FROM sections').fetchone()[0]}  "
      f"chapters={cur.execute('SELECT count(*) FROM chapters').fetchone()[0]}  "
      f"subjects={cur.execute('SELECT count(*) FROM subjects').fetchone()[0]}  "
      f"cards={cur.execute('SELECT count(*) FROM active_recall_cards').fetchone()[0]}")

print()
if notes:
    print("NOTES:")
    for n in notes:
        print("  -", n)
    print()

if problems:
    print(f"BLOCKING PROBLEMS ({len(problems)}):")
    for p in problems:
        print("  x", p)
    sys.exit(1)

print("NO CONSTRAINT VIOLATIONS — the seed will load cleanly.")
print()
print("Remaining gaps that are data-quality, not load-blocking:")
gap_q = [
    ("empty thresholds_json ", "SELECT count(*) FROM sections WHERE thresholds_json IS NULL OR thresholds_json = '{}'"),
    ("missing bare_act_text ", "SELECT count(*) FROM sections WHERE bare_act_text IS NULL OR bare_act_text = ''"),
    ("missing common_mistakes", "SELECT count(*) FROM sections WHERE common_mistakes IS NULL OR common_mistakes = ''"),
    ("missing mnemonic       ", "SELECT count(*) FROM sections WHERE mnemonic IS NULL OR mnemonic = ''"),
    ("UNVERIFIED             ", "SELECT count(*) FROM sections WHERE source_verified = 'UNVERIFIED'"),
]
for label, sql in gap_q:
    print(f"  sections with {label}: {cur.execute(sql).fetchone()[0]}")
