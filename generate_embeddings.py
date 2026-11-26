"""
generate_embeddings.py — build the pgvector semantic-search index for the vault.

Embeds every section with `gemini-embedding-2` (MRL, 768 dimensions, already
L2-normalised) and writes a paste-able SQL file that populates
`sections.embedding`.

WHY
---
FTS5 matches words. It cannot answer "the rule about investing within six
months" if the student does not know it is Sec 78. A vector index can, and
the whole vault costs about 3 cents to embed:

    256 sections x ~800 tokens = ~205K tokens
    gemini-embedding-2 @ $0.15 per 1M tokens  =  $0.031

Run:
    python generate_embeddings.py                 # writes supabase/003_embeddings.sql
    python generate_embeddings.py --limit 20      # quick sample
    python generate_embeddings.py --dry-run       # estimate cost, no API calls

The script needs a Gemini API key in GEMINI_API_KEY (or .env). It reads the
key with the same rules as the app, so on a shared deployment it will not
pick up somebody else's key from disk.
"""

from __future__ import annotations

import argparse
import json
import math
import os
import pathlib
import sys
import tempfile
import time
from typing import List

ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))

from config_manager import load_persistent_api_key  # noqa: E402

DB = ROOT / "artharecall.db"
OUT = ROOT / "supabase" / "003_embeddings.sql"

MODEL = "gemini-embedding-2"
DIMS = 768
PRICE_PER_1M = 0.15


def build_text(row) -> str:
    """The text that represents a section for retrieval.

    Deliberately includes the section code, the title, the act, the
    provisions, the limits, the trap and the mnemonic — a student may be
    searching for any of them.
    """
    parts = [
        row["section_code"],
        row["title"],
        row["applicable_act"],
        row["key_provisions"],
        row["bare_act_text"],
        row["thresholds_json"] if row["thresholds_json"] not in (None, "", "{}") else "",
        row["common_mistakes"],
        row["mnemonic"],
        row["legacy_1961_ref"],
    ]
    return " | ".join(str(p) for p in parts if p and str(p).strip())


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--limit", type=int, default=0, help="only embed N sections")
    ap.add_argument("--dry-run", action="store_true", help="estimate cost only")
    ap.add_argument("--batch", type=int, default=16, help="sections per API call")
    ap.add_argument("--item-interval", type=float, default=0.67,
                    help="seconds per embedded item (free tier: 100 items/min)")
    args = ap.parse_args()

    import sqlite3

    conn = sqlite3.connect(DB)
    conn.row_factory = sqlite3.Row
    sql = "SELECT id, section_code, title, applicable_act, key_provisions, bare_act_text, thresholds_json, common_mistakes, mnemonic, legacy_1961_ref FROM sections ORDER BY id"
    if args.limit:
        sql += f" LIMIT {int(args.limit)}"
    rows = conn.execute(sql).fetchall()
    conn.close()

    if not rows:
        print("no sections found")
        return 1

    # Rough token estimate: ~4 characters per token.
    total_chars = sum(len(build_text(r)) for r in rows)
    est_tokens = total_chars / 4
    est_cost = est_tokens / 1_000_000 * PRICE_PER_1M

    print(f"sections          : {len(rows)}")
    print(f"embed model       : {MODEL} ({DIMS} dims)")
    print(f"estimated tokens  : ~{est_tokens:,.0f}")
    print(f"estimated cost    : ${est_cost:.4f}  (free tier: $0)")
    print(f"output            : {OUT}")

    if args.dry_run:
        return 0

    api_key = load_persistent_api_key()
    if not api_key:
        print("\nNo GEMINI_API_KEY found. Get one free at aistudio.google.com.")
        print("Set it with:  setx GEMINI_API_KEY \"AIza...\"")
        return 2

    import gemini_router

    texts = [build_text(r) for r in rows]

    # --- checkpoint: resume instead of re-embedding on a rate limit ------
    # NOTE: the checkpoint lives in the TEMP directory, not the project
    # folder. The project folder is OneDrive-synced, and rapid successive
    # writes to a file there get reverted by the sync client — which is
    # exactly what happened the first time (only the first batch survived).
    ckpt_path = pathlib.Path(tempfile.gettempdir()) / "artharecall_embeddings_checkpoint.json"
    checkpoint: dict = {}
    if ckpt_path.exists():
        try:
            checkpoint = json.loads(ckpt_path.read_text(encoding="utf-8"))
            print(f"resuming from checkpoint: {len(checkpoint)} vector(s) already done")
        except Exception:
            checkpoint = {}

    def save_checkpoint():
        """Atomic write: temp file + replace, so a crash cannot corrupt it."""
        tmp = ckpt_path.with_suffix(".tmp")
        tmp.write_text(json.dumps(checkpoint), encoding="utf-8")
        os.replace(str(tmp), str(ckpt_path))

    todo = [(r, t) for r, t in zip(rows, texts) if str(r["id"]) not in checkpoint]
    if not todo:
        print("nothing to do — every section already has a vector")
    else:
        print(f"embedding {len(todo)} section(s) "
              f"({len(rows) - len(todo)} already cached)")

    vectors: List[List[float]] = []
    step = max(1, args.batch)
    # The free tier allows 100 embed_content ITEMS per minute, and every
    # string in `contents` counts as one item. 0.67s per item ~= 90/min.
    item_interval = args.item_interval
    done = 0

    for i in range(0, len(todo), step):
        chunk_rows = todo[i : i + step]
        chunk_texts = [t for _, t in chunk_rows]

        # Embed in sub-pieces and verify the count: a short response must
        # never silently drop the tail of a batch.
        got: List[List[float]] = []
        for j in range(0, len(chunk_texts), 8):
            piece = chunk_texts[j : j + 8]
            piece_rows = chunk_rows[j : j + 8]
            res = gemini_router.embed(
                piece, api_key=api_key, output_dimensionality=DIMS,
                min_item_interval=item_interval,
            )
            if len(res) != len(piece_rows):
                raise RuntimeError(
                    f"embedding count mismatch: asked for {len(piece_rows)}, "
                    f"got {len(res)}"
                )
            for (row, _), vec in zip(piece_rows, res):
                checkpoint[str(row["id"])] = vec
            got.extend(res)
            time.sleep(item_interval * len(piece))

        vectors.extend(got)
        done += len(chunk_rows)
        save_checkpoint()
        print(f"  embedded {done}/{len(todo)}  (checkpoint: {len(checkpoint)})")

    # rebuild the full, ordered vector list
    ordered: List[List[float]] = []
    for row in rows:
        vec = checkpoint.get(str(row["id"]))
        if vec is None:
            print(f"ERROR: section {row['id']} has no vector")
            return 1
        ordered.append(vec)

    # --- write the SQL -------------------------------------------------
    L = [
        "-- =============================================================================",
        f"-- ArthaRecall — pgvector embeddings for {len(rows)} sections",
        f"-- Model: {MODEL} ({DIMS} dims). Apply AFTER 001_schema.sql and 002_seed.sql.",
        "-- =============================================================================",
        "",
        "begin;",
        "",
    ]

    # pgvector literal format: '[x,y,z,...]'
    for row, vec in zip(rows, vectors):
        literal = "[" + ",".join(f"{v:.7f}" for v in vec) + "]"
        L.append(
            f"update sections set embedding = '{literal}'::vector where id = {row['id']};"
        )

    L += [
        "",
        "do $$",
        "declare v_embedded integer;",
        "begin",
        "  select count(*) into v_embedded from sections where embedding is not null;",
        "  raise notice 'ArthaRecall: % sections embedded', v_embedded;",
        "end $$;",
        "",
        "commit;",
        "",
    ]

    OUT.parent.mkdir(parents=True, exist_ok=True)
    OUT.write_text("\n".join(L), encoding="utf-8")
    print(f"\nwrote {OUT}  ({OUT.stat().st_size/1024:.1f} KB)")
    print("Now run this in the Supabase SQL Editor to enable semantic search.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
