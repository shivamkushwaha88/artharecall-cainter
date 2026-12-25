"""Read-only vault data quality & Income-tax Act, 2025 regression gate.

Run:  python audit_vault_quality.py
Exits with code 0 on PASS, 1 on any failure.
"""

import json
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
DB_PATH = ROOT / "artharecall.db"
FROZEN_PATH = ROOT / "data" / "frozen_slugs.json"

# Intentional/valid references in PAPER_3A active_recall_cards (e.g. omitted-section warnings
# or explicitly labeled parenthetical "(legacy Sec ...)" bridge cues)
LEGACY_ALLOW_CARDS = {
    1: "parenthetical bridge: '(Legacy Sec 54EC)'",
    68: "omitted-section warning: 'Legacy TCS on sale of goods (Sec 206C(1H) of the 1961 Act) was omitted'",
    107: "parenthetical bridge: '(legacy Sec 115BAC)'",
    114: "parenthetical historical threshold note: '(superseding legacy Rs. 50,000 threshold)'",
    246: "omitted-section warning: 'Legacy Sec 206AB/206CCA were OMITTED'",
    388: "parenthetical bridge: '(legacy 112A)/(legacy 111A)'",
    389: "parenthetical bridge: '(merging legacy 80TTA and 80TTB)'",
}

OP_1961_PAT = re.compile(
    r"\b(?:Sec(?:tion)?\.?\s*(?:"
    r"24\([ab]\)|24\b|115BAC|115BBH|115BBJ|87A|80C\b|80CC[DE]\b|80CCD\(\d[AB]?\)|80G\b|80JJAA|80D\b|80TTA|80TTB|"
    r"192\b|194[A-Z]{1,2}\b|194C\b|194I\b|194J\b|194Q\b|194S\b|194H\b|194N\b|"
    r"206AA|206CC|206AB|206CCA|206C\(1H\)|40A\(3\)|40\(a\)\(ia\)|43B\(h\)|43CA|44AD[AE]?|"
    r"50C\b|54\b|54F\b|54EC\b|56\(2\)\(x\)|64\(1A\)|70\(3\)|71\(2A\)|94\([78]\)|"
    r"10\(10\)|10\(12A[AB]\)|10\(13A\)|17\(2\)\(iii\)|17\(2\)\s*Proviso|111A|112A|139\(\d"
    r"))",
    re.I,
)

SHORT_TITLE_ALLOW = {
    "Definitions",
    "First return",
    "Final return",
    "Tax audit.",
    "Address",
    "Business",
    "Entity",
    "Partner",
    "Registrar",
    "Tribunal",
}

PLACEHOLDER_PAT = re.compile(r"\b(?:2025 Equivalent|TODO|TBD|PLACEHOLDER)\b", re.I)
STALE_FY_PAT = re.compile(r"\b(?:AY\s*202[0-5]-\d{2}|FY\s*2023-24)\b", re.I)


def main() -> int:
    conn = sqlite3.connect(DB_PATH)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()
    failures = []

    # 1. PAPER_3A active_recall_cards must not cite repealed 1961 sections as operative law
    p3a_cards = cur.execute(
        """
        SELECT c.id, c.section_id, s.section_code, c.scenario_question, c.model_answer, c.required_keywords
        FROM active_recall_cards c
        JOIN sections s ON c.section_id = s.id
        JOIN chapters ch ON s.chapter_id = ch.id
        JOIN subjects sub ON ch.subject_id = sub.id
        WHERE sub.paper_code = 'PAPER_3A'
        """
    ).fetchall()
    for c in p3a_cards:
        for field in ("scenario_question", "model_answer", "required_keywords"):
            txt = c[field] or ""
            hits = OP_1961_PAT.findall(txt)
            if not hits:
                continue
            # Allow explicit parenthetical bridge / omission warnings on allowlisted cards
            if c["id"] in LEGACY_ALLOW_CARDS:
                # Still disallow in scenario_question / required_keywords on allowlisted cards
                if field in ("scenario_question", "required_keywords") and c["id"] != 246:
                    failures.append(f"PAPER_3A Card {c['id']} ({c['section_code']}) {field} cites 1961 ref: {hits}")
                continue
            failures.append(f"PAPER_3A Card {c['id']} ({c['section_code']}) {field} cites 1961 ref: {hits}")

    # 2. Zero placeholder strings across ALL cards and sections
    for tbl, cols in (
        ("active_recall_cards", ("scenario_question", "model_answer", "required_keywords")),
        ("sections", ("title", "key_provisions", "common_mistakes", "mnemonic")),
    ):
        for r in cur.execute(f"SELECT id, {', '.join(cols)} FROM {tbl}").fetchall():
            for col in cols:
                m = PLACEHOLDER_PAT.findall(r[col] or "")
                if m:
                    failures.append(f"{tbl} id={r['id']} {col} has placeholder: {m}")

    # 3. Zero stale AY 2025-26 / FY 2023-24 across ALL active_recall_cards
    for r in cur.execute("SELECT id, scenario_question, model_answer FROM active_recall_cards").fetchall():
        for col in ("scenario_question", "model_answer"):
            m = STALE_FY_PAT.findall(r[col] or "")
            if m:
                failures.append(f"active_recall_cards id={r['id']} {col} has stale FY/AY: {m}")

    # 4. Zero truncated/fragment titles (lowercase start, fragment length <= 12 not allowlisted)
    for r in cur.execute("SELECT id, section_code, title FROM sections").fetchall():
        t = (r["title"] or "").strip()
        if t in SHORT_TITLE_ALLOW:
            continue
        if len(t) <= 12 or (t and t[0].islower()):
            failures.append(f"sections id={r['id']} ({r['section_code']}) suspicious title: {t!r}")

    # 5. Valid JSON in thresholds_json, zero missing slugs, frozen_slugs match
    for r in cur.execute("SELECT id, slug, thresholds_json FROM sections").fetchall():
        if not (r["slug"] or "").strip():
            failures.append(f"sections id={r['id']} missing slug")
        tj = (r["thresholds_json"] or "").strip()
        if tj:
            try:
                json.loads(tj)
            except Exception as e:
                failures.append(f"sections id={r['id']} invalid thresholds_json: {e}")

    frozen = json.loads(FROZEN_PATH.read_text(encoding="utf-8"))
    db_slugs = {str(r[0]): r[1] for r in cur.execute("SELECT id, slug FROM sections").fetchall()}
    for sid, expected_slug in frozen.items():
        actual = db_slugs.get(str(sid))
        if actual != expected_slug:
            failures.append(f"frozen slug drift id={sid}: expected {expected_slug!r}, got {actual!r}")

    # 6. vault_fts sync check
    sec_n = cur.execute("SELECT COUNT(*) FROM sections").fetchone()[0]
    fts_n = cur.execute("SELECT COUNT(*) FROM vault_fts").fetchone()[0]
    mism = cur.execute(
        """
        SELECT COUNT(*) FROM sections s
        LEFT JOIN vault_fts f ON f.rowid = s.id
        WHERE f.rowid IS NULL OR f.title != s.title OR f.section_code != s.section_code
        """
    ).fetchone()[0]
    if sec_n != fts_n or mism != 0:
        failures.append(f"vault_fts desync: sections={sec_n}, fts={fts_n}, mismatches={mism}")

    # 7. Zero "Legacy 1961: Sec " double-prefix template regression in app.py
    app_src = (ROOT / "app.py").read_text(encoding="utf-8")
    if "Legacy 1961: Sec {" in app_src:
        failures.append("app.py still contains 'Legacy 1961: Sec {' double-prefix pattern")

    # 8. PAPER_3A Sec 22 must NOT contain Sec 24(a)/(b) in operative fields
    s113 = cur.execute(
        "SELECT key_provisions, mnemonic, common_mistakes, examples_text FROM sections WHERE id = 113"
    ).fetchone()
    for col in ("key_provisions", "mnemonic", "examples_text"):
        if re.search(r"Sec(?:tion)?\.?\s*24\([ab]\)", s113[col] or "", re.I):
            failures.append(f"PAPER_3A Sec 22 (id=113) {col} still cites Sec 24(a)/(b)")

    conn.close()

    if failures:
        print(f"FAIL: {len(failures)} quality gate violation(s):")
        for f in failures:
            print("  -", f)
        return 1

    print(
        f"PASS: All vault quality gates clean "
        f"(sections={sec_n}, p3a_cards={len(p3a_cards)}, frozen_slugs={len(frozen)}, vault_fts={fts_n})."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
