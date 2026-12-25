# SEO Boundaries & Freeze Governance — ArthaRecall (`cainter.heyartha.com`)

This document defines the permanent SEO ownership boundaries, immutable URL contracts, and 6-week freeze rules for **ArthaRecall** (`cainter.heyartha.com`).

## 1. Canonical Role in the HeyArtha Ecosystem

ArthaRecall (`cainter.heyartha.com`) is the **canonical CA Intermediate (May 2027) Knowledge Vault** owning:
- **Unique Bare Act Notes & Plain-English Decoders** across all 6 ICAI papers (8 modules).
- **Audio Summaries** (neural en-IN Indian-English speech via Neerja & Prabhat with statutory speech normalization).
- **Income-tax Act 1961→2025 Section Bridges** (Finance Act, 2026 amended for Tax Year 2026–27).
- **May 2027 Amendments Tracker** (`/amendments-may-2027`).
- **Voice-First Active Recall & Spaced Repetition** (`/recall`, `/voice-notes`, Blind Recall Mode).
- **LexForge** (`/law-arcade`) — Paper 2 Law Section & Clause IQ Arcade.

### Non-Competing Sister Domains
| Domain | Canonical Responsibility |
| --- | --- |
| `cainter.heyartha.com` | Bare Act notes, Decoders, Audio summaries, 1961→2025 bridges, Amendments, Active Recall & LexForge |
| `www.heyartha.com` | Case Scenario MCQs & Mock hubs (`/exams/ca/intermediate/*`), Statutory Limits/Thresholds tables, and existing `/recall/section/*` pages |
| `checker.heyartha.com` | Handwritten Answer Evaluation (`/app`), ICAI Examiner Step-Marking Rubrics, and IRAC presentation blueprints |
| `boards.heyartha.com` | ArthaBoards — Class 10 → 12 board exam preparation |

## 2. Hard Forbidden Rules

1. **Never modify slugs in `data/frozen_slugs.json`.**
   - All 711 section IDs are permanently locked to their canonical URL slug in `artharecall.db` and mirrored in `data/frozen_slugs.json`.
   - Historical renamed slugs must only live in `section_slug_aliases` as single-hop `301` redirects to the frozen canonical URL.
2. **Never index sections overlapping `www.heyartha.com/recall/section/*`.**
   - Overlap classification is read-only against `data/www_recall_sections_snapshot.json`:
     - `exact_www_match` → Cross-domain `<link rel="canonical" href="https://www.heyartha.com/recall/section/...">`, **NO** `noindex`, excluded from `/sitemap.xml`.
     - `code_overlap_www` → Self-canonical + `<meta name="robots" content="noindex, follow">`, excluded from `/sitemap.xml`.
     - `unique_cainter` (and `>= 500` content chars, not an omitted stub) → Self-canonical + indexable, included in `/sitemap.xml`.
3. **Never emit competing indexing signals.**
   - No HTML page may emit both a cross-domain `<link rel="canonical">` and `<meta name="robots" content="noindex...">`.
   - No HTML page may emit duplicate `<link rel="canonical">` or `<meta name="robots">` tags.
4. **Never publish MCQ mock hubs competing with `www.heyartha.com/exams/*`.**
   - Do not target MCQ/Mock Test/Case Scenario/Step-Marking head terms in section `<title>` or `<meta name="description">` tags.
5. **Never churn titles, sitemaps, or `noindex` flags inside a 6-week SEO freeze window.**
   - Treat URL structure, titles, meta descriptions, sitemap inclusion, and robots directives as read-only during freeze windows to allow clean Search Console evaluation.

## 3. Automated CI Gates (`test_seo_crawl_health.py`)

Run before every commit and deployment:

```bash
pytest test_seo_crawl_health.py test_ecosystem_integration.py test_api_security.py test_fts_sync.py
```

Enforced Phase 3B gates:
- `test_phase3b_immutable_slug_lock`: Verifies every row in `data/frozen_slugs.json` resolves to the exact same canonical slug and URL in `vault_service.py`.
- `test_phase3b_zero_www_overlap_and_single_signal_in_vault`: Verifies zero `exact_www_match`, `code_overlap_www`, or thin/omitted sections leak into `/sitemap.xml`, and each emits its single expected canonical/robots signal.
- `test_phase3b_sitemap_unique_title_desc_single_signal_and_thin_gate`: Verifies every `/sitemap.xml` URL returns `200`, self-canonical, indexable, unique `<title>` and `<meta name="description">`, and every `/section/*` entry has `>= 500` combined content chars and is not an omitted stub.
- `test_phase3b_5xx_and_trailing_slash_gate`: Verifies invalid IDs return clean `404` (never `500`) and non-root trailing slashes return `301` (never `307`).
- `test_phase3b_internal_link_hygiene_gate`: Verifies links to `/api/*`, `/admin*`, and `https://checker.heyartha.com/app*` include `rel="nofollow"`, and internal `<nav>` links never carry trailing slashes.
