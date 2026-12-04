"""
generate_supabase_seed.py — Export the ArthaRecall SQLite vault into a Supabase SQL seed.

Reads  artharecall.db  (authoring source of truth) and emits  supabase/002_seed.sql:
  subjects, chapters, sections, canonical recall_templates, and auto-generated
  section_links (the cross-referencing feature the blueprint promised and the
  app never implemented — section_links was an empty table).

Run:  python generate_supabase_seed.py
"""

import re
import sqlite3
import pathlib
import datetime

ROOT = pathlib.Path(__file__).resolve().parent
DB = ROOT / "artharecall.db"
OUT = ROOT / "supabase" / "002_seed.sql"

GROUP_MAP = {
    "PAPER_1": "GROUP_1", "PAPER_2": "GROUP_1", "PAPER_3A": "GROUP_1", "PAPER_3B": "GROUP_1",
    "PAPER_4": "GROUP_2", "PAPER_5": "GROUP_2", "PAPER_6A": "GROUP_2", "PAPER_6B": "GROUP_2",
}

# ---------------------------------------------------------------- helpers


def lit(v):
    """Render a Python value as a Postgres literal (standard_conforming_strings on)."""
    if v is None:
        return "null"
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, (int, float)):
        return str(v)
    s = str(v)
    s = s.replace("\x00", "")
    s = "".join(ch for ch in s if ch == "\n" or ch == "\t" or ord(ch) >= 32)
    return "'" + s.replace("'", "''") + "'"


def jsonb(v):
    if not v or str(v).strip() in ("", "{}"):
        return "null"
    try:
        json.loads(v)
    except Exception:
        return "null"
    return lit(v) + "::jsonb"


def norm_code(s):
    return re.sub(r"[^a-z0-9]", "", (s or "").lower())


PREFIX_ALIASES = {
    "section": "sec", "sections": "sec", "sec": "sec", "sec.": "sec",
    "sa": "sa", "sas": "sa",
    "as": "as", "ass": "as",
    "rule": "rule", "rules": "rule",
    "art": "art", "article": "art", "articles": "art",
}

REF_RE = re.compile(
    r"\b(section|sec|sa|as|rule|art|article)\s*\.?\s*"
    r"([0-9]+[A-Za-z]*(?:\s*\([0-9A-Za-z]+\))*)",
    re.IGNORECASE,
)


def extract_refs(text):
    """Pull statutory references ('Sec 54EC', 'SA 210', 'Rule 86B') out of free text."""
    out = set()
    if not text:
        return out
    for m in REF_RE.finditer(text):
        prefix = PREFIX_ALIASES.get(m.group(1).lower().rstrip("."), m.group(1).lower().rstrip("."))
        num = re.sub(r"\s+", "", m.group(2))
        out.add(f"{prefix}{num}")
    return out


# ---------------------------------------------------------------- read

conn = sqlite3.connect(DB)
conn.row_factory = sqlite3.Row
cur = conn.cursor()

subjects = cur.execute("SELECT id, paper_code, name FROM subjects ORDER BY id").fetchall()
chapters = cur.execute(
    "SELECT id, subject_id, chapter_number, title FROM chapters ORDER BY id"
).fetchall()
sections = cur.execute("SELECT * FROM sections ORDER BY id").fetchall()
cards = cur.execute("SELECT * FROM active_recall_cards ORDER BY id").fetchall()

# Orphan quarantine: 2 cards in the source point at sections that do not exist
# (the known foreign_key_check violations, cards 34 and 40). Postgres would
# reject the whole INSERT on them, so they are held back and reported instead.
section_ids = {r["id"] for r in sections}
valid_cards = [c for c in cards if c["section_id"] in section_ids]
orphaned_cards = [c for c in cards if c["section_id"] not in section_ids]

print(f"read: {len(subjects)} subjects, {len(chapters)} chapters, "
      f"{len(sections)} sections, {len(cards)} recall cards")
if orphaned_cards:
    print(f"quarantined {len(orphaned_cards)} orphan card(s) pointing at missing sections: "
          f"{[c['id'] for c in orphaned_cards]} -> section_id "
          f"{[c['section_id'] for c in orphaned_cards]}")
cards = valid_cards

# ---------------------------------------------------------------- cross-links

by_code = {}          # (act_key, norm_code) -> section id
legacy_map = {}       # (act_key, legacy_ref) -> section id
act_of = {}
for s in sections:
    act_key = (s["applicable_act"] or "").lower()
    act_of[s["id"]] = act_key
    by_code.setdefault((act_key, norm_code(s["section_code"])), s["id"])
    if s["legacy_1961_ref"]:
        legacy_map.setdefault((act_key, str(s["legacy_1961_ref"]).strip().lower()), s["id"])

links = []
for s in sections:
    blob = " ".join(str(x or "") for x in (
        s["title"], s["key_provisions"], s["common_mistakes"], s["bare_act_text"], s["mnemonic"],
        s["decoder_text"], s["examples_text"], s["exam_angle"]
    ))
    refs = extract_refs(blob)
    targets = set()
    for r in refs:
        tid = by_code.get((act_of[s["id"]], r))
        if tid and tid != s["id"]:
            targets.add((tid, "CROSS_REFERENCE"))

    # legacy 1961 references mentioned in the prose (e.g. "54EC" inside a 2025-Act note)
    low = blob.lower()
    for (act_key, legacy), tid in legacy_map.items():
        if tid == s["id"] or legacy in ("", "none"):
            continue
        if re.search(r"(?<![a-z0-9])" + re.escape(legacy) + r"(?![a-z0-9])", low):
            targets.add((tid, "READ_WITH"))

    for tid, rel in sorted(targets)[:6]:
        links.append((s["id"], tid, rel, None))

# Hand-authored cross-links (the decoder layer states which provisions must be
# read together). They are preserved as-is, note included.
manual = cur.execute(
    "SELECT source_section_id, target_section_id, relation_type, note FROM section_links"
).fetchall()
for m in manual:
    if m["source_section_id"] in section_ids and m["target_section_id"] in section_ids:
        links.append((m["source_section_id"], m["target_section_id"], m["relation_type"], m["note"]))
print(f"merged {len(manual)} hand-authored cross-link(s) from section_links")

# de-duplicate
seen = set()
unique_links = []
for a, b, rel, note in links:
    if (a, b, rel) in seen:
        continue
    seen.add((a, b, rel))
    unique_links.append((a, b, rel, note))

print(f"generated {len(unique_links)} cross-links")

# ---------------------------------------------------------------- emit

L = []
A = L.append

A("-- =============================================================================")
A("-- ArthaRecall / SutraVault — seed data  v1")
A(f"-- Generated {datetime.datetime.now().strftime('%Y-%m-%d %H:%M')} from artharecall.db")
A(f"-- {len(subjects)} subjects | {len(chapters)} chapters | {len(sections)} sections | "
  f"{len(cards)} canonical recall templates | {len(unique_links)} cross-links")
A("-- Apply AFTER 001_schema.sql")
A("-- =============================================================================")
A("")
A("begin;")
A("")
# Truncate first so the seed can be re-run safely. `restart identity` resets the
# serial sequences, otherwise a later INSERT that omits an explicit id would
# collide with the ids we are about to insert.
A("truncate table section_links, review_history, user_recall_state, study_notes,")
A("                 recall_templates, sections, chapters, subjects")
A("  restart identity cascade;")
A("")

# The seed is also emitted as small numbered chunks. A 586 KB paste into the
# Supabase SQL Editor is unreliable; five ~100 KB chunks are not.
CHUNKS = []


def chunk(name, title, lines):
    CHUNKS.append((name, title, lines))


def sub_lines(header, body):
    out = list(header)
    out.append(",\n".join(body) + ";")
    return out


# ---- chunk 1: subjects + chapters -----------------------------------------
c1 = []
c1.append("-- Subjects")
c1.append("insert into subjects (id, paper_code, name, paper_group, sort_order) values")
rows = []
for i, s in enumerate(subjects):
    rows.append("  (%s, %s, %s, %s, %s)" % (
        lit(s["id"]), lit(s["paper_code"]), lit(s["name"]),
        lit(GROUP_MAP.get(s["paper_code"], "GROUP_1")), lit(i),
    ))
c1 += sub_lines([], rows)
c1.append("select setval(pg_get_serial_sequence('subjects','id'), (select max(id) from subjects));")
c1.append("")
c1.append("-- Chapters")
c1.append("insert into chapters (id, subject_id, chapter_number, title) values")
rows = [
    "  (%s, %s, %s, %s)" % (lit(c["id"]), lit(c["subject_id"]), lit(c["chapter_number"]), lit(c["title"]))
    for c in chapters
]
c1 += sub_lines([], rows)
c1.append("select setval(pg_get_serial_sequence('chapters','id'), (select max(id) from chapters));")
chunk("001", "Subjects + Chapters", c1)

# ---- chunks 2-3: sections, split in half ----------------------------------
SEC_HDR = [
    "insert into sections (id, chapter_id, section_code, title, applicable_act, tax_year,",
    "                       legacy_1961_ref, key_provisions, thresholds_json, common_mistakes,",
    "                       exam_priority, source_verified, item_type, mnemonic, sort_order,",
    "                       bare_act_text, is_amended, amendment_note, decoder_text,",
    "                       examples_text, exam_angle, created_at, updated_at) values",
]


def section_rows(items):
    out = []
    cols = [
        "id", "chapter_id", "section_code", "title", "applicable_act", "tax_year",
        "legacy_1961_ref", "key_provisions", "thresholds_json", "common_mistakes",
        "exam_priority", "source_verified", "item_type", "mnemonic", "sort_order",
        "bare_act_text", "is_amended", "amendment_note", "decoder_text",
        "examples_text", "exam_angle", "created_at", "updated_at",
    ]
    template = "  (" + ", ".join(["%s"] * len(cols)) + ")"
    for s in items:
        vals = []
        for c in cols:
            v = s[c]
            if c == "thresholds_json":
                v = jsonb(v)
            elif c == "is_amended":
                v = lit(bool(v))
            elif c == "key_provisions" and not (v or "").strip():
                # a provision whose analyst summary has not been written yet
                # still has to carry meaningful text in the seed
                v = ((s["bare_act_text"] or s["title"] or "").strip()[:800])
            else:
                v = lit(v)
            vals.append(v)
        out.append(template % tuple(vals))
    return out


SPLITS = 4
size = (len(sections) + SPLITS - 1) // SPLITS
for idx in range(SPLITS):
    part = sections[idx * size : (idx + 1) * size]
    if not part:
        continue
    cp = [f"-- Sections {part[0]['id']}..{part[-1]['id']}"]
    cp += sub_lines(SEC_HDR, section_rows(part))
    cp.append("select setval(pg_get_serial_sequence('sections','id'), (select max(id) from sections));")
    chunk(f"00{idx + 2}", f"Sections {part[0]['id']}-{part[-1]['id']}", cp)

# ---- chunk: recall templates ----------------------------------------------
c4 = [
    "-- Canonical (public) recall templates. user_id NULL => shipped with the vault.",
    "insert into recall_templates (section_id, user_id, scenario_question, model_answer,",
    "                              required_keywords, is_canonical) values",
]
rows = [
    "  (%s, null, %s, %s, %s, true)" % (
        lit(c["section_id"]), lit(c["scenario_question"]),
        lit(c["model_answer"]), lit(c["required_keywords"]),
    )
    for c in cards
]
c4 += sub_lines([], rows)
c4.append("select setval(pg_get_serial_sequence('recall_templates','id'), (select max(id) from recall_templates));")
chunk(f"00{2 + SPLITS}", f"Recall templates ({len(cards)})", c4)

# ---- chunk 5: cross-links + verification -----------------------------------
c5 = []
if unique_links:
    c5.append("-- Auto-generated cross-references between provisions.")
    c5.append("insert into section_links (source_section_id, target_section_id, relation_type, note) values")
    rows = [
        "  (%s, %s, %s, %s)" % (lit(a), lit(b), lit(rel), lit(note))
        for a, b, rel, note in unique_links
    ]
    c5 += sub_lines([], rows)
    c5.append("")

c5.append("-- Verification: fails loudly if the load did not land as expected.")
c5.append("do $$")
c5.append("declare")
c5.append("  v_subject integer; v_chapter integer; v_section integer; v_template integer; v_link integer;")
c5.append("begin")
c5.append("  select count(*) into v_subject  from subjects;")
c5.append("  select count(*) into v_chapter from chapters;")
c5.append("  select count(*) into v_section from sections;")
c5.append("  select count(*) into v_template from recall_templates;")
c5.append("  select count(*) into v_link    from section_links;")
c5.append("  raise notice 'ArthaRecall load: % subjects, % chapters, % sections, % templates, % links',")
c5.append("    v_subject, v_chapter, v_section, v_template, v_link;")
c5.append("  if v_section <> %d then" % len(sections))
c5.append("    raise exception 'EXPECTED %d sections, got %%', v_section;" % len(sections))
c5.append("  end if;")
c5.append("  if v_template <> %d then" % len(cards))
c5.append("    raise exception 'EXPECTED %d templates, got %%', v_template;" % len(cards))
c5.append("  end if;")
c5.append("end $$;")
chunk(f"00{3 + SPLITS}", "Cross-links + verification", c5)

# ---- write the full single-file seed ---------------------------------------
for _, _, lines in CHUNKS:
    A("\n".join(lines))
    A("")
A("commit;")
A("")

OUT.parent.mkdir(parents=True, exist_ok=True)
OUT.write_text("\n".join(L), encoding="utf-8")
print(f"wrote {OUT}  ({OUT.stat().st_size/1024:.1f} KB)")

# ---- write the numbered chunks ---------------------------------------------
CHUNK_DIR = OUT.parent / "chunks"
CHUNK_DIR.mkdir(parents=True, exist_ok=True)
for old in CHUNK_DIR.glob("*.sql"):
    old.unlink()

for name, title, lines in CHUNKS:
    body = [
        "-- =============================================================================",
        f"-- ArthaRecall seed — {name}  |  {title}",
        "-- Paste into the Supabase SQL Editor and Run.",
        "-- =============================================================================",
        "",
        "begin;",
        "",
    ]
    if name == "001":
        body += [
            "-- Clear first so the seed can be re-run safely.",
            "truncate table section_links, review_history, user_recall_state, study_notes,",
            "                 recall_templates, sections, chapters, subjects",
            "  restart identity cascade;",
            "",
        ]
    body += lines
    body += ["", "commit;", ""]
    path = CHUNK_DIR / f"seed_{name}.sql"
    path.write_text("\n".join(body), encoding="utf-8")
    print(f"  chunk {name}  {title:28s} {path.stat().st_size/1024:7.1f} KB  -> {path.name}")

# Combined one-paste file for the Supabase SQL Editor.
schema = (OUT.parent / "001_schema.sql").read_text(encoding="utf-8")
all_sql = OUT.parent / "ALL.sql"
all_sql.write_text(
    "-- ArthaRecall: schema + seed. Paste this whole file into the Supabase SQL Editor.\n"
    "-- (or run 001_schema.sql then the chunks in supabase/chunks/ in order)\n\n"
    + schema + "\n\n" + "\n".join(L),
    encoding="utf-8",
)
print(f"wrote {all_sql}  ({all_sql.stat().st_size/1024:.1f} KB)")
