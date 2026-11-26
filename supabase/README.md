# ArthaRecall → Supabase

The complete database for ArthaRecall, built for your Supabase project
`oppehigniwyvwdszejdi` ("Hey Artha", Free tier, ap-south-1 Mumbai).

## What this creates

| Object | Purpose | Access |
|---|---|---|
| `subjects`, `chapters`, `sections` | The statutory vault — 8 papers, 85 chapters, 256 sections | **public read** (crawlers included — this is your indexable corpus) |
| `section_links` | 41 auto-derived cross-references (Sec 43CA ↔ 50C ↔ 56(2)(x) style) | public read |
| `recall_templates` | 264 canonical ICAI-style questions + model answers + keywords | public read (own rows private) |
| `user_recall_state` | Per-student Leitner bucket + next review date | **private** (RLS) |
| `review_history` | Every graded attempt | **private** (RLS) |
| `study_notes` | Raw voice transcripts from the Brain Dump intake | **private** (RLS) |
| `profiles` | Display name, target attempt, daily card limit | **private** (RLS) |

Plus: pgvector `vector(768)` column + HNSW index on `sections.embedding`, a
Gin full-text index, `search_sections()`, `match_sections()` and `due_queue()`
functions, and the `vault_catalog` view that static pages can be generated from.

## How to apply

**Option A — SQL Editor (no password needed).**
1. Supabase dashboard → your project → **SQL Editor** → **New query**
2. Paste the whole of `ALL.sql` → **Run**

**Option B — two files.**
Run `001_schema.sql`, then `002_seed.sql`, in that order.

Both are wrapped in a transaction and end with a verification block, so if
anything is wrong the load rolls back instead of half-applying. On success you
will see:

```
NOTICE:  ArthaRecall load: 8 subjects, 85 chapters, 256 sections, 264 templates, 41 links
```

If that number is different, the transaction rolled back — paste the error to me.

## Before you run it

1. **Enable pgvector**: dashboard → **Database** → **Extensions** → `vector` → Enable.
   (The schema does `create extension if not exists vector`, but the dashboard
   route is more reliable on the free tier.)
2. **`auth.users` must exist** — it does, it's built in. `profiles` and the
   user-scoped tables reference it.

## Regenerating

The seed is generated from `artharecall.db`, so when the vault grows:

```powershell
python generate_supabase_seed.py          # rewrites 002_seed.sql + ALL.sql
python validate_seed_against_schema.py    # dry-run the constraints first
```

`validate_seed_against_schema.py` exists because **one bad row aborts the whole
587 KB transaction**. It currently reports 2 recall cards (ids 34 and 40) that
point at sections which do not exist — the generator quarantines them, so they
will not reach Supabase. Those are the same 2 `foreign_key_check` violations the
SQLite database has carried since the seed scripts ran.

## Re-applying (idempotency)

`002_seed.sql` uses explicit `id` values, so re-running it **fails** on the
primary key. To reload, truncate first:

```sql
truncate table section_links, recall_templates, sections, chapters, subjects cascade;
```

then re-run `002_seed.sql`. The schema file itself is safe to re-run
(`create table if not exists` + `drop policy if exists`).

## Do NOT put the publishable key in this folder

`sb_publishable_...` is safe for browsers (it respects RLS). The **secret key**
(`sb_secret_...` / `SUPABASE_SERVICE_ROLE_KEY`) bypasses RLS and must live only
in Vercel environment variables — never in a file that could be committed.
