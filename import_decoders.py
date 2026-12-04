"""
import_decoders.py — validate authored decoder files and load them into the vault.

Reads every JSON in _decoder_out/, checks it against the style rules, writes
`decoder_text`, `examples_text` and `exam_angle` onto the matching sections, and
materialises the authored cross-links into `section_links`.

Nothing is written for a provision that fails validation: the failure is
reported with its reason so the provision can be re-authored.

Run:  python import_decoders.py            # validate + import
      python import_decoders.py --dry-run  # validate only
      python import_decoders.py --brief PAPER_2_001   # one brief
"""

from __future__ import annotations

import argparse
import json
import pathlib
import re
import sqlite3
from difflib import SequenceMatcher

ROOT = pathlib.Path(__file__).resolve().parent
DB = ROOT / "artharecall.db"
BRIEF_DIR = ROOT / "_decoder_briefs"
OUT_DIR = ROOT / "_decoder_out"

RELATIONS = {"CROSS_REFERENCE", "SUB_PROVISION", "OVERRULES", "READ_WITH", "AMENDS"}

# Marketing-claim words that do not belong in study material. Terms that are
# genuine statutory vocabulary ("guarantee" under Sec 3, "zero rated" supplies,
# "interest free" loans) are deliberately NOT banned.
BANNED = [
    r"\b100\s*%", r"\bguaranteed\b", r"\bCA[- ]reviewed\b", r"\bBig Four\b",
    r"\bthe best\b", r"\beasiest\b", r"\bamazing\b", r"\bworld[- ]class\b",
    r"\bverified by\b", r"\baudited by\b", r"\bguarantees that\b",
]

MD_BOLD = re.compile(r"\*\*")


def fail(msg: str) -> str:
    return msg


def validate_entry(entry: dict, brief_codes: list, index: int, brief_map: dict = None) -> tuple:
    """Return (errors, warnings, cleaned_entry)."""
    errors, warnings = [], []
    code = (entry.get("section_code") or "").strip()
    if not code:
        errors.append("missing section_code")
        return errors, warnings, None
    if code not in brief_codes:
        # A brief may have been regenerated after the author started working on
        # it. The provision still resolves to exactly one row (paper + Act +
        # code is unique), so this is a warning, not a rejection.
        warnings.append(f"section_code {code!r} is not in the current brief (brief may be stale)")
    if code in [c for c in brief_codes if brief_codes.count(c) > 1] and code not in brief_codes:
        pass

    decoder = (entry.get("decoder_text") or "").strip()
    examples = (entry.get("examples_text") or "").strip()
    angle = (entry.get("exam_angle") or "").strip()

    if len(decoder) < 250:
        errors.append(f"decoder too short ({len(decoder)} chars, need >= 250)")
    if len(decoder) > 3200:
        errors.append(f"decoder too long ({len(decoder)} chars, max 3200)")
    if not re.search(r"[a-z]", decoder):
        errors.append("decoder has no prose")

    if not examples:
        errors.append("no examples_text")
    else:
        lines = [l.strip() for l in examples.split("\n") if l.strip()]
        if not any(l.lower().startswith("example") for l in lines):
            errors.append("examples do not start with 'Example'")
        for l in lines:
            if len(l) < 40:
                warnings.append(f"example line too short: {l[:40]!r}")

    if len(angle) < 20:
        errors.append("exam_angle too short")
    if len(angle) > 500:
        warnings.append("exam_angle long")

    blob = f"{decoder}\n{examples}\n{angle}"
    for pat in BANNED:
        if re.search(pat, blob, re.IGNORECASE):
            errors.append(f"banned phrase matched {pat!r}")
    if MD_BOLD.search(blob):
        errors.append("markdown bold markers (**) present")

    links = entry.get("links") or []
    if not isinstance(links, list):
        errors.append("links must be a list")
        links = []
    clean_links = []
    for lk in links:
        if not isinstance(lk, dict):
            errors.append("link entry is not an object")
            continue
        lk_code = (lk.get("section_code") or "").strip()
        rel = (lk.get("relation") or "").strip().upper()
        note = (lk.get("note") or "").strip()
        if not lk_code:
            errors.append("link without section_code")
            continue
        if rel not in RELATIONS:
            errors.append(f"link relation {rel!r} not allowed")
            continue
        if len(note) < 10:
            warnings.append(f"link to {lk_code} has a thin note")
        clean_links.append({"section_code": lk_code, "relation": rel, "note": note})

    kp = (entry.get("key_provisions") or "").strip()
    needs_kp = bool((brief_map or {}).get(code, {}).get("needs_key_provisions"))
    if needs_kp:
        if len(kp) < 120:
            errors.append("key_provisions required for this provision (need >= 120 chars)")
        if kp and not re.match(r"^\s*1[\.\)]", kp):
            warnings.append("key_provisions should start with a numbered point")

    cleaned = {
        "section_code": code,
        "decoder_text": decoder,
        "examples_text": examples,
        "exam_angle": angle,
        "key_provisions": kp,
        "links": clean_links,
    }
    return errors, warnings, cleaned


#: (paper_code, applicable_act, section_code) -> section row, filled by main()
sec_by_full = {}


def resolve(brief_paper, brief_map, code, acts_only=False):
    """Find the vault row for a section code, using the brief's paper and Act.

    Fallback order: (paper, act, code) -> (paper, code) -> (code) when the
    code is unambiguous across the whole vault.
    """
    key = (code or "").strip().lower()
    if not key:
        return None
    info = (brief_map or {}).get(code) or {}
    act = (info.get("applicable_act") or "").strip().lower()
    if brief_paper and act:
        hit = sec_by_full.get((brief_paper, act, key))
        if hit:
            return hit
    if brief_paper:
        hits = [r for (p, a, c), r in sec_by_full.items() if p == brief_paper and c == key]
        if len(hits) == 1:
            return hits[0]
        if acts_only and hits:
            return None
    hits_any = [r for (p, a, c), r in sec_by_full.items() if c == key]
    if len(hits_any) == 1:
        return hits_any[0]
    if not acts_only and len(hits_any) > 1:
        # prefer the row whose Act matches the brief, if any
        for r in hits_any:
            if (r["applicable_act"] or "").strip().lower() == act:
                return r
    return None


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--brief", default=None, help="import only this brief id")
    ap.add_argument("--overwrite", action="store_true",
                    help="replace decoders that already exist")
    args = ap.parse_args()

    conn = sqlite3.connect(DB, timeout=30)
    conn.execute("PRAGMA busy_timeout = 15000;")
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    # index of sections for link resolution
    # Codes collide across papers AND inside a paper (the Companies Act "Sec 30"
    # and the LLP Act "Sec 30" are different provisions), so the index is keyed
    # by (paper_code, applicable_act, section_code) and the brief decides.
    sec_by_full = {}
    sec_by_paper = {}
    sec_by_code_any = {}
    for r in cur.execute("""SELECT s.id, s.section_code, s.title, s.applicable_act,
                                    s.chapter_id, sub.paper_code
                             FROM sections s
                             JOIN chapters ch ON s.chapter_id = ch.id
                             JOIN subjects sub ON ch.subject_id = sub.id"""):
        code = r["section_code"].strip().lower()
        act = (r["applicable_act"] or "").strip().lower()
        sec_by_full.setdefault((r["paper_code"], act, code), r)
        sec_by_paper.setdefault((r["paper_code"], code), r)
        sec_by_code_any.setdefault(code, r)
    globals()['sec_by_full'] = sec_by_full

    files = sorted(OUT_DIR.glob("*.json"))
    if args.brief:
        files = [f for f in files if f.stem == args.brief]
    if not files:
        print("no decoder files found in", OUT_DIR)
        return

    total_ok = 0
    total_bad = 0
    link_added = 0
    problems = []

    for f in files:
        brief_path = BRIEF_DIR / (f.stem + ".json")
        brief_codes = []
        brief_map = {}
        brief_paper = None
        if brief_path.exists():
            brief_json = json.loads(brief_path.read_text(encoding="utf-8"))
            brief_codes = [s["section_code"] for s in brief_json["sections"]]
            brief_map = {s["section_code"]: s for s in brief_json["sections"]}
            brief_paper = brief_json.get("paper_code")
        try:
            payload = json.loads(f.read_text(encoding="utf-8"))
        except Exception as e:
            print(f"{f.name}: UNREADABLE JSON ({e})")
            total_bad += 1
            continue

        entries = payload.get("sections") or []
        ok = 0
        for i, entry in enumerate(entries):
            errors, warnings, cleaned = validate_entry(entry, brief_codes, i, brief_map)
            if not cleaned:
                total_bad += 1
                problems.append((f.name, entry.get("section_code"), errors))
                continue
            if errors:
                total_bad += 1
                problems.append((f.name, cleaned["section_code"], errors))
                continue

            row = resolve(brief_paper, brief_map, cleaned["section_code"])
            if not row:
                total_bad += 1
                problems.append((f.name, cleaned["section_code"], ["section not found in vault"]))
                continue

            existing = cur.execute(
                "SELECT decoder_text FROM sections WHERE id = ?", (row["id"],)
            ).fetchone()
            if existing and existing["decoder_text"] and not args.overwrite:
                warnings.append("decoder already present (skipped)")
                ok += 1
                total_ok += 1
                continue

            # near-duplicate of the bare Act text = the author copied instead of decoded
            bat = (cur.execute("SELECT bare_act_text FROM sections WHERE id=?", (row["id"],)).fetchone()["bare_act_text"] or "")
            if bat and len(bat) > 120:
                ratio = SequenceMatcher(None, bat[:1500], cleaned["decoder_text"][:1500]).ratio()
                if ratio > 0.85:
                    problems.append((f.name, cleaned["section_code"], [f"decoder is a near copy of the bare Act ({ratio:.2f})"]))
                    total_bad += 1
                    continue

            if not args.dry_run:
                cur.execute(
                    """UPDATE sections
                       SET decoder_text = ?, examples_text = ?, exam_angle = ?,
                           key_provisions = CASE WHEN ? <> '' THEN ? ELSE key_provisions END,
                           updated_at = datetime('now')
                       WHERE id = ?""",
                    (cleaned["decoder_text"], cleaned["examples_text"], cleaned["exam_angle"],
                     cleaned["key_provisions"], cleaned["key_provisions"], row["id"]),
                )
                for lk in cleaned["links"]:
                    tgt = resolve(brief_paper, brief_map, lk["section_code"], acts_only=True)
                    if not tgt:
                        warnings.append(f"link target {lk['section_code']!r} not in vault (skipped)")
                        continue
                    if tgt["id"] == row["id"]:
                        continue
                    cur.execute(
                        """INSERT OR IGNORE INTO section_links
                           (source_section_id, target_section_id, relation_type, note)
                           VALUES (?, ?, ?, ?)""",
                        (row["id"], tgt["id"], lk["relation"], lk["note"]),
                    )
                    if cur.rowcount:
                        link_added += 1
            ok += 1
            total_ok += 1

        if not args.dry_run:
            conn.commit()
        print(f"{f.name:<28} entries={len(entries):>3} accepted={ok:>3}")

    # rebuild the search index so the new text is searchable
    if not args.dry_run:
        cur.execute("DELETE FROM vault_fts;")
        cur.execute(
            """INSERT INTO vault_fts(rowid, section_code, title, applicable_act, key_provisions,
                                     legacy_1961_ref, common_mistakes, decoder_text, examples_text, exam_angle)
               SELECT id, section_code, title, applicable_act, key_provisions,
                      coalesce(legacy_1961_ref,''), coalesce(common_mistakes,''),
                      coalesce(decoder_text,''), coalesce(examples_text,''), coalesce(exam_angle,'')
               FROM sections"""
        )
        conn.commit()
        n_dec = cur.execute(
            "SELECT COUNT(*) FROM sections WHERE decoder_text IS NOT NULL AND decoder_text<>''").fetchone()[0]
        n_tot = cur.execute("SELECT COUNT(*) FROM sections").fetchone()[0]
        print(f"\nsections with a decoder: {n_dec}/{n_tot}")
        print(f"cross-links added: {link_added}")

    print(f"\naccepted={total_ok} rejected={total_bad}")
    if problems:
        print("\n--- problems ---")
        for fname, code, errs in problems[:60]:
            print(f"  {fname:<26} {str(code):<22} {'; '.join(errs)}")
    conn.close()


if __name__ == "__main__":
    main()
