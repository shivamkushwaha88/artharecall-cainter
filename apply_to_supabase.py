"""
apply_to_supabase.py — push the ArthaRecall database to Supabase programmatically.

WHY THIS EXISTS
---------------
Pasting a 588 KB seed into the browser SQL Editor is unreliable. This script
uses the Supabase Management API instead, so the whole load happens in seconds
and every step is verified.

WHAT YOU NEED
-------------
A Supabase **personal access token** (not the publishable key, not the
database password):

    Supabase dashboard -> Account (bottom-left avatar) -> Access Tokens
    -> Generate new token -> name it "artharecall" -> copy it

Then either:
    setx SUPABASE_ACCESS_TOKEN "sbp_xxxxxxxxxxxx"
or pass it here.

USAGE
-----
    python apply_to_supabase.py --dry-run          # show what would run
    python apply_to_supabase.py                    # schema + seed + verify
    python apply_to_supabase.py --embeddings       # also push pgvector embeddings
    python apply_to_supabase.py --chunks-only      # seed only (schema already in)

The token is never written to disk.
"""

from __future__ import annotations

import argparse
import json
import os
import pathlib
import sys
import urllib.error
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent
SUPABASE_DIR = ROOT / "supabase"
CHUNK_DIR = SUPABASE_DIR / "chunks"

PROJECT_REF = os.environ.get("SUPABASE_PROJECT_REF", "oppehigniwyvwdszejdi")
MANAGEMENT_URL = f"https://api.supabase.com/v1/projects/{PROJECT_REF}/database/query"


class SupabaseManagementError(RuntimeError):
    pass


def run_sql(token: str, sql: str, label: str = "") -> list:
    """Execute SQL through the Supabase Management API."""
    body = json.dumps({"query": sql}).encode("utf-8")
    req = urllib.request.Request(
        MANAGEMENT_URL,
        data=body,
        headers={
            "Authorization": f"Bearer {token}",
            "Content-Type": "application/json",
        },
        method="POST",
    )
    try:
        with urllib.request.urlopen(req, timeout=180) as r:
            payload = r.read().decode("utf-8", "replace")
    except urllib.error.HTTPError as e:
        detail = e.read().decode("utf-8", "replace")
        raise SupabaseManagementError(
            f"{label or 'query'} failed (HTTP {e.code}):\n{detail[:1500]}"
        ) from e
    except Exception as e:
        raise SupabaseManagementError(f"{label or 'query'} failed: {e}") from e

    try:
        return json.loads(payload)
    except Exception:
        return [{"raw": payload}]


def scalar(token: str, sql: str):
    res = run_sql(token, sql)
    if isinstance(res, list) and res:
        first = res[0]
        if isinstance(first, dict):
            return next(iter(first.values()))
    return res


def chunks_in_order():
    return sorted(CHUNK_DIR.glob("seed_*.sql"))


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--token", default=os.environ.get("SUPABASE_ACCESS_TOKEN", ""))
    ap.add_argument("--dry-run", action="store_true")
    ap.add_argument("--embeddings", action="store_true",
                    help="also push the pgvector embeddings")
    ap.add_argument("--chunks-only", action="store_true",
                    help="skip the schema (it is already applied)")
    ap.add_argument("--embed-batch", type=int, default=24,
                    help="sections per embedding request")
    args = ap.parse_args()

    if not args.token and not args.dry_run:
        print("No access token.\n")
        print("Create one at:")
        print("  Supabase dashboard -> Account (avatar, bottom-left) -> Access Tokens")
        print("  -> Generate new token -> name it 'artharecall' -> copy\n")
        print("Then:  setx SUPABASE_ACCESS_TOKEN \"sbp_xxxx\"   (reopen the terminal)")
        return 2

    print(f"project : {PROJECT_REF}")
    print(f"token   : {'(dry run)' if args.dry_run else args.token[:8] + '...'}")
    print()

    # ---------------------------------------------------------- schema
    if not args.chunks_only:
        schema = (SUPABASE_DIR / "001_schema.sql").read_text(encoding="utf-8")
        print(f"[1/3] schema  ({len(schema)/1024:.1f} KB) ... ", end="", flush=True)
        if args.dry_run:
            print("skipped (dry run)")
        else:
            run_sql(args.token, schema, "schema")
            print("OK")

    # ---------------------------------------------------------- seed
    files = chunks_in_order()
    if not files:
        print("No seed chunks found. Run: python generate_supabase_seed.py")
        return 1

    print(f"[2/3] seed    ({len(files)} chunks) ...")
    for f in files:
        print(f"        {f.name}  {f.stat().st_size/1024:7.1f} KB ... ", end="", flush=True)
        if args.dry_run:
            print("skipped (dry run)")
            continue
        run_sql(args.token, f.read_text(encoding="utf-8"), f.name)
        print("OK")

    # ---------------------------------------------------------- verify
    print("[3/3] verify ...", end=" ", flush=True)
    if args.dry_run:
        print("skipped (dry run)")
    else:
        counts = run_sql(args.token, """
            select
              (select count(*) from subjects)          as subjects,
              (select count(*) from chapters)          as chapters,
              (select count(*) from sections)          as sections,
              (select count(*) from recall_templates)  as templates,
              (select count(*) from section_links)     as links,
              (select count(*) from sections where embedding is not null) as embedded,
              (select count(*) from sections where search_vector is not null) as searchable;
        """)
        row = counts[0] if counts else {}
        print()
        for k, v in row.items():
            print(f"        {k:12s} {v}")
        expect = {"subjects": 8, "chapters": 85, "sections": 256, "templates": 264, "links": 41}
        bad = [f"{k}={v} (expected {e})" for k, e in expect.items() if row.get(k) != e]
        if bad:
            print("\n        MISMATCH: " + "; ".join(bad))
            return 1
        print("        all counts match")

    # ---------------------------------------------------------- embeddings
    if args.embeddings:
        emb_file = SUPABASE_DIR / "003_embeddings.sql"
        if not emb_file.exists():
            print("\nNo 003_embeddings.sql yet. Run: python generate_embeddings.py")
            return 1
        raw = emb_file.read_text(encoding="utf-8")
        stmts = [s.strip() for s in raw.split(";\n") if s.strip().lower().startswith("update sections")]
        print(f"\n[embeddings] {len(stmts)} update statements ...", flush=True)
        for i in range(0, len(stmts), args.embed_batch):
            batch = ";\n".join(stmts[i : i + args.embed_batch]) + ";"
            print(f"        {min(i+args.embed_batch, len(stmts))}/{len(stmts)} ... ", end="", flush=True)
            if args.dry_run:
                print("skipped (dry run)")
                continue
            run_sql(args.token, batch, "embeddings")
            print("OK")

    print("\nDone.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
