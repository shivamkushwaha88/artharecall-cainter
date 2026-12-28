"""
vault_service.py — Shared Read/SEO/Slug/Theme Data Layer for cainter.heyartha.com
Provides fast cached queries over artharecall.db, paper chromatic themes,
canonical URL slugs, May 2027 ICAI metadata, and heuristic flashcard extraction.
"""

from __future__ import annotations

import json
import os
import re
from datetime import date
from functools import lru_cache
from typing import Any, Dict, List, Optional, Tuple

from app_helpers import build_fts_query
from init_db import get_db

SITE_URL = "https://cainter.heyartha.com"
MAIN_SITE_URL = "https://www.heyartha.com"
CHECKER_SITE_URL = "https://checker.heyartha.com"
BOARDS_SITE_URL = "https://boards.heyartha.com"
CAGAMES_SITE_URL = "https://cagames.heyartha.com"
LINKEDIN_COMPANY_URL = "https://www.linkedin.com/company/heyartha/"
INSTAGRAM_URL = "https://www.instagram.com/hey_artha_/"
X_URL = "https://x.com/hey_artha"
FOUNDER_PROFILE_URL = "https://www.heyartha.com/about#shivam-kushwaha"
FOUNDER_ABOUT_URL = "https://www.heyartha.com/about"
TARGET_ATTEMPT = "May 2027"
EXAM_START_DATE = date(2027, 5, 1)

# Prismatic Subject-Coded Color DNA ("Chromatic Vault")
PAPER_META: Dict[str, Dict[str, Any]] = {
    "PAPER_1": {
        "slug": "advanced-accounting",
        "code": "PAPER_1",
        "label": "Paper 1",
        "short": "Accounts",
        "name": "Advanced Accounting",
        "group": "Group 1",
        "marks": 100,
        "accent": "#3B82F6",
        "accent2": "#60A5FA",
        "glow": "rgba(59, 130, 246, 0.22)",
        "badge_bg": "rgba(59, 130, 246, 0.14)",
        "badge_fg": "#60A5FA",
        "badge_fg_light": "#1E40AF",
        "icon": "bar-chart",
        "tagline": "AS 1 to AS 29, Schedule III, Buy-Back, Internal Reconstruction & Branch Accounts",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/advanced-accounting",
        "main_exam_label": "Paper 1 MCQ Mock Tests (Aptivya)",
        "weightage": [
            ("Section I: Framework & Accounting Standards (AS 1–29)", "55% – 65%"),
            ("Section II: Company Accounts (Sch III, Buy-back, Reconstruction, Cash Flow)", "30% – 35%"),
            ("Section III: Branch Accounting (Domestic & Foreign)", "5% – 10%"),
        ],
    },
    "PAPER_2": {
        "slug": "corporate-and-other-laws",
        "code": "PAPER_2",
        "label": "Paper 2",
        "short": "Corp Law",
        "name": "Corporate and Other Laws",
        "group": "Group 1",
        "marks": 100,
        "accent": "#10B981",
        "accent2": "#F59E0B",
        "glow": "rgba(16, 185, 129, 0.22)",
        "badge_bg": "rgba(16, 185, 129, 0.14)",
        "badge_fg": "#6EE7B7",
        "badge_fg_light": "#065F46",
        "icon": "scale",
        "tagline": "Companies Act 2013 (Ch I–X & XXII), LLP Act 2008, GCA 1897, Interpretation & FEMA",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/corporate-and-other-laws",
        "main_exam_label": "Paper 2 Law MCQ Mock Tests (Aptivya)",
        "weightage": [
            ("Company Law Sec 1–72 (Preliminary, Incorporation, Prospectus, Share Capital)", "20% – 30%"),
            ("Company Law Sec 73–122 (Deposits, Charges, Management & Admin)", "20% – 30%"),
            ("Company Law Sec 123–148 & Foreign Cos + LLP Act", "30% – 35%"),
            ("Other Laws (GCA 1897, Interpretation of Statutes, FEMA 1999)", "30 Marks"),
        ],
    },
    "PAPER_3A": {
        "slug": "income-tax-act-2025",
        "code": "PAPER_3A",
        "label": "Paper 3A",
        "short": "Income Tax",
        "name": "Income-tax Law (Income-tax Act, 2025)",
        "group": "Group 1",
        "marks": 50,
        "accent": "#8B5CF6",
        "accent2": "#C084FC",
        "glow": "rgba(139, 92, 246, 0.24)",
        "badge_bg": "rgba(139, 92, 246, 0.14)",
        "badge_fg": "#C084FC",
        "badge_fg_light": "#5B21B6",
        "icon": "landmark",
        "tagline": "Income-tax Act, 2025 + Finance Act 2026 • Sec 202 Default Regime, Sec 156, Sec 393 TDS",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/taxation-income-tax",
        "main_exam_label": "Paper 3A Direct Tax MCQs (Aptivya)",
        "main_tool_url": "https://www.heyartha.com/tools/tax",
        "main_tool_label": "Income Tax Calculators (Act 2025)",
        "weightage": [
            ("Basic Concepts, Sec 202 Slabs & Residential Status", "10% – 15%"),
            ("Five Heads of Income (Salary, HP, PGBP, Capital Gains, IFOS)", "45% – 55%"),
            ("Clubbing, Set-Off, Chapter VIII Deductions & Total Income", "20% – 25%"),
            ("Advance Tax, TDS (Sec 392–393), TCS (Sec 394) & Return Sec 263", "15% – 20%"),
        ],
    },
    "PAPER_3B": {
        "slug": "goods-and-services-tax",
        "code": "PAPER_3B",
        "label": "Paper 3B",
        "short": "GST",
        "name": "Goods and Services Tax (CGST & IGST)",
        "group": "Group 1",
        "marks": 50,
        "accent": "#14B8A6",
        "accent2": "#2DD4BF",
        "glow": "rgba(20, 184, 166, 0.22)",
        "badge_bg": "rgba(20, 184, 166, 0.14)",
        "badge_fg": "#2DD4BF",
        "badge_fg_light": "#0F766E",
        "icon": "package",
        "tagline": "Supply, RCM/ECO Sec 9(5), Place/Time/Value (FA 2026), ITC, Rule 9A/14A & Returns",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/taxation-gst",
        "main_exam_label": "Paper 3B GST MCQ Mock Tests (Aptivya)",
        "weightage": [
            ("Supply, Charge of GST, Composition & Exemptions", "25% – 35%"),
            ("Place, Time & Value of Supply (incl. FA 2026 Sec 15(3)(b))", "25% – 30%"),
            ("Input Tax Credit (Sec 16–20, ISD, Rule 86B)", "20% – 25%"),
            ("Registration (Rule 9A/14A), Invoice, E-Way Bill, Payment & Returns", "20% – 25%"),
        ],
    },
    "PAPER_4": {
        "slug": "cost-and-management-accounting",
        "code": "PAPER_4",
        "label": "Paper 4",
        "short": "Costing",
        "name": "Cost and Management Accounting",
        "group": "Group 2",
        "marks": 100,
        "accent": "#F97316",
        "accent2": "#FBBF24",
        "glow": "rgba(249, 115, 22, 0.22)",
        "badge_bg": "rgba(249, 115, 22, 0.14)",
        "badge_fg": "#FBBF24",
        "badge_fg_light": "#9A3412",
        "icon": "calculator",
        "tagline": "EOQ, Halsey/Rowan, Overheads, ABC, Cost Sheet, Process, Standard & Marginal Costing",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/cost-and-management-accounting",
        "main_exam_label": "Paper 4 Costing MCQs (Aptivya)",
        "weightage": [
            ("Intro & Cost Elements (Material, Employee, Overheads, ABC, Cost Sheet)", "30% – 35%"),
            ("Methods of Costing (Unit, Batch, Job, Contract, Process, Joint, Service)", "35% – 40%"),
            ("Cost Control & Decisions (Standard Variances, Marginal CVP, Budgets)", "25% – 35%"),
        ],
    },
    "PAPER_5": {
        "slug": "auditing-and-ethics",
        "code": "PAPER_5",
        "label": "Paper 5",
        "short": "Audit",
        "name": "Auditing and Ethics",
        "group": "Group 2",
        "marks": 100,
        "accent": "#F43F5E",
        "accent2": "#FB7185",
        "glow": "rgba(244, 63, 94, 0.22)",
        "badge_bg": "rgba(244, 63, 94, 0.14)",
        "badge_fg": "#FB7185",
        "badge_fg_light": "#9F1239",
        "icon": "shield-check",
        "tagline": "SQC 1, SAs 200–720, FS Item Assertions, CARO 2020, Bank Audit & Code of Ethics",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/auditing-and-ethics",
        "main_exam_label": "Paper 5 Audit MCQs (Aptivya)",
        "weightage": [
            ("Nature, Objective, Strategy & Audit Documentation (Ch 1, 2, 6)", "20% – 25%"),
            ("Risk Assessment, Internal Control & Audit Evidence (Ch 3, 4)", "30% – 35%"),
            ("Audit of FS Items, Reports, Special Entities & Banks (Ch 5, 7, 8, 9, 10)", "25% – 30%"),
            ("Ethics and Terms of Audit Engagements (Ch 11)", "15% – 20%"),
        ],
    },
    "PAPER_6A": {
        "slug": "financial-management",
        "code": "PAPER_6A",
        "label": "Paper 6A",
        "short": "FM",
        "name": "Financial Management",
        "group": "Group 2",
        "marks": 50,
        "accent": "#06B6D4",
        "accent2": "#38BDF8",
        "glow": "rgba(6, 182, 212, 0.22)",
        "badge_bg": "rgba(6, 182, 212, 0.14)",
        "badge_fg": "#38BDF8",
        "badge_fg_light": "#0E7490",
        "icon": "trending-up",
        "tagline": "Ratios/DuPont, Cost of Capital WACC, Capital Structure, Leverages, NPV/IRR & Working Capital",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/financial-management",
        "main_exam_label": "Paper 6A FM MCQs (Aptivya)",
        "weightage": [
            ("Scope, Sources of Finance & Ratio Analysis (Ch 1–3)", "15% – 20%"),
            ("Financing & Investment Decisions (WACC, Cap Structure, Leverages, NPV/IRR)", "45% – 50%"),
            ("Dividend Models & Working Capital Management (Ch 8–9)", "30% – 35%"),
        ],
    },
    "PAPER_6B": {
        "slug": "strategic-management",
        "code": "PAPER_6B",
        "label": "Paper 6B",
        "short": "SM",
        "name": "Strategic Management",
        "group": "Group 2",
        "marks": 50,
        "accent": "#EC4899",
        "accent2": "#818CF8",
        "glow": "rgba(236, 72, 153, 0.22)",
        "badge_bg": "rgba(236, 72, 153, 0.14)",
        "badge_fg": "#F9A8D4",
        "badge_fg_light": "#9D174D",
        "icon": "compass",
        "tagline": "PESTLE, Porter 5 Forces, Core Competence, Ansoff/BCG/GE, Blue Ocean ERRC & Balanced Scorecard",
        "main_exam_url": "https://www.heyartha.com/exams/ca/intermediate/strategic-management",
        "main_exam_label": "Paper 6B SM MCQs (Aptivya)",
        "weightage": [
            ("Introduction & External Analysis (Ch 1–2)", "30% – 35%"),
            ("Internal Analysis & Strategic Choices (Ch 3–4)", "40% – 45%"),
            ("Strategy Implementation, Change & Evaluation (Ch 5)", "20% – 25%"),
        ],
    },
}

SLUG_TO_PAPER = {meta["slug"]: code for code, meta in PAPER_META.items()}


def slugify(text: str, max_len: int = 72) -> str:
    s = re.sub(r"[^a-z0-9]+", "-", (text or "").lower()).strip("-")
    if len(s) > max_len:
        s = s[:max_len].rstrip("-")
    return s or "section"


def section_slug(section_code: str, title: str, frozen_slug: Optional[str] = None) -> str:
    """Return the immutable DB-frozen slug when available; only compute for new rows."""
    if frozen_slug and str(frozen_slug).strip():
        return str(frozen_slug).strip()
    return slugify(f"{section_code}-{title}", max_len=78)


def section_url(sec_id: int, section_code: str, title: str, frozen_slug: Optional[str] = None) -> str:
    return f"/section/{sec_id}/{section_slug(section_code, title, frozen_slug)}"


# ---------------------------------------------------------------------------
# www.heyartha.com Overlap Snapshot & Deterministic Classifier (Read-Only)
# ---------------------------------------------------------------------------

_WWW_SNAPSHOT_PATH = os.path.join(
    os.path.dirname(os.path.abspath(__file__)), "data", "www_recall_sections_snapshot.json"
)


def _norm_code_token(code: str) -> str:
    return re.sub(r"[^a-z0-9]+", "-", (code or "").lower()).strip("-")


def _classify_act_from_www_slug(slug: str) -> str:
    s = (slug or "").lower()
    if any(k in s for k in ("cgst", "igst", "gst", "supply", "itc", "gstr", "rcm", "e-way", "composition-levy", "input-tax")):
        return "GST"
    if any(k in s for k in ("llp", "designated-partner", "limited-liability-partnership")):
        return "LLP"
    if any(k in s for k in ("fema", "foreign-exchange", "lrs", "capital-account", "current-account")):
        return "FEMA"
    if any(k in s for k in ("gca", "general-clauses")):
        return "GCA"
    if s.startswith("as-") or "accounting-standard" in s:
        return "AS"
    if s.startswith("sa-") or s.startswith("sqc-") or s.startswith("caro-"):
        return "SA"
    if s.startswith("cost-"):
        return "COST"
    if s.startswith("fm-"):
        return "FM"
    if s.startswith("sm-"):
        return "SM"
    if any(k in s for k in ("income-tax", "tds", "tcs", "pgbp", "capital-gain", "deduction", "rebate", "tax-regime", "salary", "house-property", "ifos", "clubbing", "set-off", "return-of-income", "advance-tax")):
        return "IT"
    if s.startswith("sec-"):
        return "CO"
    return "OTHER"


def _classify_act_from_db(applicable_act: Optional[str]) -> str:
    a = (applicable_act or "").lower()
    if "cgst" in a or "igst" in a:
        return "GST"
    if "llp" in a:
        return "LLP"
    if "fema" in a:
        return "FEMA"
    if "general clauses" in a:
        return "GCA"
    if "accounting standard" in a:
        return "AS"
    if "auditing" in a or "sa" in a:
        return "SA"
    if "cost" in a:
        return "COST"
    if "financial management" in a:
        return "FM"
    if "strategic management" in a:
        return "SM"
    if "income-tax" in a:
        return "IT"
    if "companies act" in a:
        return "CO"
    return "OTHER"


@lru_cache(maxsize=1)
def _load_www_overlap_index() -> Tuple[frozenset[str], Dict[str, str], Tuple[Tuple[str, str, str], ...]]:
    """Load verified snapshot of www.heyartha.com /recall/section/* URLs."""
    if not os.path.exists(_WWW_SNAPSHOT_PATH):
        return frozenset(), {}, ()
    try:
        with open(_WWW_SNAPSHOT_PATH, encoding="utf-8") as f:
            snap = json.load(f)
    except Exception:
        return frozenset(), {}, ()
    exact: set[str] = set()
    by_78: Dict[str, str] = {}
    entries: List[Tuple[str, str, str]] = []
    for item in snap.get("sections") or []:
        wslug = str(item.get("slug") or "").strip().lower()
        if not wslug:
            continue
        exact.add(wslug)
        by_78.setdefault(wslug[:78].rstrip("-"), wslug)
        entries.append((wslug, _classify_act_from_www_slug(wslug), str(item.get("url") or f"{MAIN_SITE_URL}/recall/section/{wslug}")))
    return frozenset(exact), by_78, tuple(entries)


def classify_www_overlap(sec: Dict[str, Any]) -> Tuple[str, Optional[str]]:
    """Classify a cainter section against www.heyartha.com's 256 /recall/section/* pages.

    Returns (classification, www_canonical_url):
      - ('exact_www_match', 'https://www.heyartha.com/recall/section/<slug>'):
          Exact slug match (or exact 78-char prefix of the same www slug).
          Keep live on cainter with cross-domain canonical and NO noindex; exclude from sitemap.
      - ('code_overlap_www', None):
          Same normalized section code & Act family as a www page, different/grouped slug.
          Keep live on cainter with self-canonical + noindex, follow; exclude from sitemap.
      - ('unique_cainter', None):
          Unique to cainter.heyartha.com. Self-canonical, index, follow (if quality gate passes).
    """
    exact_set, by_78, entries = _load_www_overlap_index()
    if not exact_set:
        return "unique_cainter", None

    f_slug = section_slug(
        str(sec.get("section_code") or ""),
        str(sec.get("title") or ""),
        sec.get("slug"),
    ).lower()

    if f_slug in exact_set:
        return "exact_www_match", f"{MAIN_SITE_URL}/recall/section/{f_slug}"
    if f_slug in by_78:
        return "exact_www_match", f"{MAIN_SITE_URL}/recall/section/{by_78[f_slug]}"

    nc = _norm_code_token(str(sec.get("section_code") or ""))
    if nc and len(nc) >= 2:
        db_act = _classify_act_from_db(sec.get("applicable_act"))
        pat_prefix = nc + "-"
        for wslug, wact, _wurl in entries:
            if wslug == nc or wslug.startswith(pat_prefix):
                if db_act == wact:
                    return "code_overlap_www", None

    return "unique_cainter", None


def get_alias_target_section_id(old_slug: str) -> Optional[int]:
    """Return canonical section_id for a previously renamed slug, if recorded."""
    if not old_slug or not str(old_slug).strip():
        return None
    conn = get_db()
    try:
        row = conn.execute(
            "SELECT section_id FROM section_slug_aliases WHERE old_slug = ? LIMIT 1",
            (str(old_slug).strip().lower(),),
        ).fetchone()
        return int(row["section_id"]) if row else None
    except Exception:
        return None
    finally:
        conn.close()


def clean_chapter_title(title: str) -> str:
    """Strip redundant leading 'Chapter N:' / 'Ch N:' prefix so headings don't double it."""
    raw = (title or "").strip()
    cleaned = re.sub(r"^(?:Chapter|Ch\.?)\s+\d+\s*[:\-–—]\s*", "", raw, flags=re.IGNORECASE).strip()
    return cleaned or raw


_SHORT_ACT_MAP = {
    "Companies Act, 2013": "Companies Act 2013",
    "Income-tax Act, 2025": "Income-tax Act 2025",
    "CGST Act, 2017": "CGST Act 2017",
    "IGST Act, 2017": "IGST Act 2017",
    "CGST Act, 2017 / Rules": "CGST Act & Rules",
    "The Limited Liability Partnership Act, 2008": "LLP Act 2008",
    "LLP Act, 2008": "LLP Act 2008",
    "The General Clauses Act, 1897": "General Clauses Act 1897",
    "General Clauses Act, 1897": "General Clauses Act 1897",
    "Interpretation of Statutes": "Interpretation of Statutes",
    "Foreign Exchange Management Act, 1999": "FEMA 1999",
    "FEMA, 1999": "FEMA 1999",
    "Accounting Standards": "Accounting Standards",
    "Accounting Standards (AS)": "Accounting Standards",
    "Standards on Auditing (SAs)": "Auditing SAs",
    "Auditing & Ethics (ICAI)": "Auditing & Ethics",
    "Cost & Management Accounting": "Costing",
    "Financial Management": "Financial Management",
    "Strategic Management": "Strategic Management",
}


def short_act_label(applicable_act: Optional[str]) -> str:
    act = (applicable_act or "").strip()
    return _SHORT_ACT_MAP.get(act, act or "CA Inter")


@lru_cache(maxsize=1)
def get_duplicate_section_codes() -> frozenset[str]:
    """Return section_code values shared across more than one statutory item."""
    conn = get_db()
    try:
        rows = conn.execute(
            """
            SELECT section_code
            FROM sections
            GROUP BY TRIM(section_code)
            HAVING COUNT(*) > 1
            """
        ).fetchall()
        return frozenset((r["section_code"] or "").strip() for r in rows if (r["section_code"] or "").strip())
    finally:
        conn.close()


_OMITTED_STUB_RE = re.compile(r"^\s*\*?\s*Section\s+\d+[A-Z]*\.\s*\d*\s*\[\*\*\*\]", re.IGNORECASE)


MIN_INDEXABLE_CONTENT_CHARS = 500


def is_section_indexable(sec: Dict[str, Any]) -> bool:
    """Return True if a section has enough unique study content (>= 500 chars) to be indexed."""
    if sec.get("is_omitted_stub"):
        return False
    if "content_len" in sec:
        return int(sec["content_len"] or 0) >= MIN_INDEXABLE_CONTENT_CHARS
    bare = (sec.get("bare_act_text") or "").strip()
    kp = (sec.get("key_provisions") or "").strip()
    if _OMITTED_STUB_RE.match(bare) and not kp:
        return False
    total = sum(
        len((sec.get(k) or "").strip())
        for k in ("bare_act_text", "decoder_text", "key_provisions", "examples_text", "mnemonic", "common_mistakes")
    )
    if "Omitted (w.e.f." in bare and not kp and total < MIN_INDEXABLE_CONTENT_CHARS:
        return False
    return total >= MIN_INDEXABLE_CONTENT_CHARS


def parse_thresholds(th_json: Optional[str]) -> List[Dict[str, str]]:
    if not th_json or th_json == "{}":
        return []
    try:
        obj = json.loads(th_json)
        if isinstance(obj, dict):
            return [
                {"label": k.replace("_", " ").title(), "value": str(v)}
                for k, v in obj.items()
                if str(v).strip()
            ]
    except Exception:
        pass
    return []


def days_to_exam() -> int:
    return max(0, (EXAM_START_DATE - date.today()).days)


@lru_cache(maxsize=1)
def get_vault_overview() -> Dict[str, Any]:
    conn = get_db()
    try:
        rows = conn.execute(
            """
            SELECT sub.id, sub.paper_code, sub.name,
                   COUNT(DISTINCT ch.id) AS chapter_count,
                   COUNT(s.id) AS section_count,
                   SUM(CASE WHEN s.is_amended = 1 THEN 1 ELSE 0 END) AS amended_count,
                   SUM(CASE WHEN s.exam_priority = 'HIGH' THEN 1 ELSE 0 END) AS high_count
            FROM subjects sub
            LEFT JOIN chapters ch ON sub.id = ch.subject_id
            LEFT JOIN sections s ON ch.id = s.chapter_id
            GROUP BY sub.id
            ORDER BY sub.id ASC
            """
        ).fetchall()
        papers = []
        total_sections = 0
        total_chapters = 0
        total_amended = 0
        for r in rows:
            pcode = r["paper_code"]
            meta = dict(PAPER_META.get(pcode, {}))
            meta.update(
                {
                    "id": r["id"],
                    "chapter_count": r["chapter_count"] or 0,
                    "section_count": r["section_count"] or 0,
                    "amended_count": r["amended_count"] or 0,
                    "high_count": r["high_count"] or 0,
                    "url": f"/paper/{meta.get('slug', pcode.lower())}",
                }
            )
            papers.append(meta)
            total_sections += meta["section_count"]
            total_chapters += meta["chapter_count"]
            total_amended += meta["amended_count"]

        card_count = conn.execute("SELECT COUNT(*) FROM active_recall_cards").fetchone()[0]
        return {
            "papers": papers,
            "total_sections": total_sections,
            "total_chapters": total_chapters,
            "total_amended": total_amended,
            "total_cards": card_count,
            "days_to_exam": days_to_exam(),
        }
    finally:
        conn.close()


@lru_cache(maxsize=16)
def get_paper_detail(paper_code: str) -> Optional[Dict[str, Any]]:
    meta = PAPER_META.get(paper_code)
    if not meta:
        return None
    conn = get_db()
    try:
        chapters = [
            dict(r)
            for r in conn.execute(
                """
                SELECT ch.id, ch.chapter_number, ch.title,
                       COUNT(s.id) AS section_count,
                       SUM(CASE WHEN s.is_amended = 1 THEN 1 ELSE 0 END) AS amended_count,
                       SUM(CASE WHEN s.exam_priority = 'HIGH' THEN 1 ELSE 0 END) AS high_count
                FROM chapters ch
                JOIN subjects sub ON ch.subject_id = sub.id
                LEFT JOIN sections s ON ch.id = s.chapter_id
                WHERE sub.paper_code = ?
                GROUP BY ch.id
                HAVING section_count > 0
                ORDER BY ch.chapter_number ASC
                """,
                (paper_code,),
            ).fetchall()
        ]
        sections = [
            dict(r)
            for r in conn.execute(
                """
                SELECT s.id, s.chapter_id, s.section_code, s.title, s.slug, s.applicable_act,
                       s.legacy_1961_ref, s.exam_priority, s.is_amended, s.item_type,
                       s.mnemonic, s.thresholds_json, s.updated_at, ch.chapter_number,
                       LENGTH(
                           COALESCE(s.bare_act_text,'') || COALESCE(s.decoder_text,'') ||
                           COALESCE(s.key_provisions,'') || COALESCE(s.examples_text,'') ||
                           COALESCE(s.mnemonic,'') || COALESCE(s.common_mistakes,'')
                       ) AS content_len,
                       CASE
                           WHEN (
                               COALESCE(s.bare_act_text,'') LIKE '%[***]%'
                               OR COALESCE(s.bare_act_text,'') LIKE '%Omitted (w.e.f.%'
                           )
                                AND LENGTH(TRIM(COALESCE(s.key_provisions,''))) = 0
                                AND LENGTH(TRIM(COALESCE(s.decoder_text,''))) = 0
                                AND LENGTH(
                                    COALESCE(s.bare_act_text,'') || COALESCE(s.decoder_text,'') ||
                                    COALESCE(s.key_provisions,'') || COALESCE(s.examples_text,'') ||
                                    COALESCE(s.mnemonic,'') || COALESCE(s.common_mistakes,'')
                                ) < 500
                           THEN 1 ELSE 0
                       END AS is_omitted_stub
                FROM sections s
                JOIN chapters ch ON s.chapter_id = ch.id
                JOIN subjects sub ON ch.subject_id = sub.id
                WHERE sub.paper_code = ?
                ORDER BY ch.chapter_number ASC, s.sort_order ASC, s.id ASC
                """,
                (paper_code,),
            ).fetchall()
        ]
        by_ch: Dict[int, List[Dict[str, Any]]] = {}
        for sec in sections:
            sec["url"] = section_url(sec["id"], sec["section_code"], sec["title"], sec.get("slug"))
            sec["thresholds"] = parse_thresholds(sec.get("thresholds_json"))
            by_ch.setdefault(sec["chapter_id"], []).append(sec)

        for ch in chapters:
            ch["display_title"] = clean_chapter_title(ch["title"])
            ch["url"] = f"/chapter/{meta['slug']}/{ch['chapter_number']}"
            ch["sections"] = by_ch.get(ch["id"], [])

        return {
            **meta,
            "chapters": chapters,
            "total_sections": len(sections),
            "amended_count": sum(1 for s in sections if s["is_amended"]),
            "high_count": sum(1 for s in sections if s["exam_priority"] == "HIGH"),
        }
    finally:
        conn.close()


@lru_cache(maxsize=128)
def get_chapter_detail(paper_code: str, chapter_num: int) -> Optional[Dict[str, Any]]:
    paper = get_paper_detail(paper_code)
    if not paper:
        return None
    conn = get_db()
    try:
        ch_idx = None
        for idx, ch in enumerate(paper["chapters"]):
            if ch["chapter_number"] == chapter_num:
                ch_idx = idx
                break
        if ch_idx is None:
            return None

        ch_info = paper["chapters"][ch_idx]
        rows = [
            dict(r)
            for r in conn.execute(
                """
                SELECT s.*, c.id AS card_id, c.scenario_question, c.model_answer, c.required_keywords
                FROM sections s
                LEFT JOIN active_recall_cards c ON s.id = c.section_id
                WHERE s.chapter_id = ?
                ORDER BY s.sort_order ASC, s.id ASC
                """,
                (ch_info["id"],),
            ).fetchall()
        ]
        seen_ids = set()
        sections = []
        for r in rows:
            if r["id"] in seen_ids:
                continue
            seen_ids.add(r["id"])
            r["url"] = section_url(r["id"], r["section_code"], r["title"], r.get("slug"))
            r["thresholds"] = parse_thresholds(r.get("thresholds_json"))
            sections.append(r)

        prev_ch = paper["chapters"][ch_idx - 1] if ch_idx > 0 else None
        next_ch = paper["chapters"][ch_idx + 1] if ch_idx < len(paper["chapters"]) - 1 else None
        return {
            "paper": paper,
            "chapter": ch_info,
            "sections": sections,
            "prev_chapter": prev_ch,
            "next_chapter": next_ch,
        }
    finally:
        conn.close()


@lru_cache(maxsize=512)
def get_section_detail(sec_id: int) -> Optional[Dict[str, Any]]:
    conn = get_db()
    try:
        row = conn.execute(
            """
            SELECT s.*, ch.chapter_number, ch.title AS chapter_title,
                   sub.paper_code, sub.name AS subject_name
            FROM sections s
            JOIN chapters ch ON s.chapter_id = ch.id
            JOIN subjects sub ON ch.subject_id = sub.id
            WHERE s.id = ?
            """,
            (sec_id,),
        ).fetchone()
        if not row:
            return None
        sec = dict(row)
        paper_meta = PAPER_META.get(sec["paper_code"], {})
        sec["paper_meta"] = paper_meta
        sec["display_chapter_title"] = clean_chapter_title(sec.get("chapter_title", ""))
        sec["short_act"] = short_act_label(sec.get("applicable_act"))
        sec["canonical_slug"] = section_slug(sec["section_code"], sec["title"], sec.get("slug"))
        sec["url"] = f"/section/{sec['id']}/{sec['canonical_slug']}"
        overlap_kind, www_canon = classify_www_overlap(sec)
        sec["www_overlap"] = overlap_kind
        sec["www_canonical_url"] = www_canon
        sec["indexable"] = is_section_indexable(sec) and overlap_kind == "unique_cainter"
        sec["chapter_url"] = f"/chapter/{paper_meta.get('slug', '')}/{sec['chapter_number']}"
        sec["paper_url"] = f"/paper/{paper_meta.get('slug', '')}"
        sec["thresholds"] = parse_thresholds(sec.get("thresholds_json"))

        card = conn.execute(
            "SELECT id, scenario_question, model_answer, required_keywords FROM active_recall_cards WHERE section_id = ? LIMIT 1",
            (sec_id,),
        ).fetchone()
        sec["card"] = dict(card) if card else None

        siblings = [
            dict(r)
            for r in conn.execute(
                """
                SELECT id, section_code, title, slug, exam_priority, is_amended
                FROM sections
                WHERE chapter_id = ?
                ORDER BY sort_order ASC, id ASC
                """,
                (sec["chapter_id"],),
            ).fetchall()
        ]
        prev_sec = None
        next_sec = None
        related = []
        for idx, sib in enumerate(siblings):
            sib["url"] = section_url(sib["id"], sib["section_code"], sib["title"], sib.get("slug"))
            if sib["id"] == sec_id:
                if idx > 0:
                    prev_sec = siblings[idx - 1]
                    prev_sec["url"] = section_url(prev_sec["id"], prev_sec["section_code"], prev_sec["title"], prev_sec.get("slug"))
                if idx < len(siblings) - 1:
                    next_sec = siblings[idx + 1]
                    next_sec["url"] = section_url(next_sec["id"], next_sec["section_code"], next_sec["title"], next_sec.get("slug"))
            elif len(related) < 6:
                related.append(sib)

        # Also include explicit section_links cross-references if present
        raw_links = [
            dict(r)
            for r in conn.execute(
                """
                SELECT s.id, s.section_code, s.title, s.slug, sl.relation_type, sl.note, sub.paper_code
                FROM section_links sl
                JOIN sections s ON sl.target_section_id = s.id
                JOIN chapters ch ON s.chapter_id = ch.id
                JOIN subjects sub ON ch.subject_id = sub.id
                WHERE sl.source_section_id = ? AND s.id != ?
                ORDER BY CASE WHEN sub.paper_code != ? THEN 0 ELSE 1 END, sub.id ASC, s.id ASC
                LIMIT 10
                """,
                (sec_id, sec_id, sec["paper_code"]),
            ).fetchall()
        ]
        seen_links = set()
        links = []
        for lk in raw_links:
            if lk["id"] in seen_links:
                continue
            seen_links.add(lk["id"])
            lk["url"] = section_url(lk["id"], lk["section_code"], lk["title"], lk.get("slug"))
            lk["paper_meta"] = PAPER_META.get(lk["paper_code"], {})
            links.append(lk)

        sec["prev_section"] = prev_sec
        sec["next_section"] = next_sec
        sec["chapter_sections"] = siblings
        sec["related_sections"] = related
        sec["cross_links"] = links
        return sec
    finally:
        conn.close()


@lru_cache(maxsize=1)
def get_amendments_grouped() -> List[Dict[str, Any]]:
    conn = get_db()
    try:
        rows = [
            dict(r)
            for r in conn.execute(
                """
                SELECT s.*, ch.chapter_number, ch.title AS chapter_title, sub.paper_code
                FROM sections s
                JOIN chapters ch ON s.chapter_id = ch.id
                JOIN subjects sub ON ch.subject_id = sub.id
                WHERE s.is_amended = 1
                ORDER BY sub.id ASC, ch.chapter_number ASC, s.sort_order ASC
                """
            ).fetchall()
        ]
        groups: Dict[str, List[Dict[str, Any]]] = {}
        for r in rows:
            r["url"] = section_url(r["id"], r["section_code"], r["title"], r.get("slug"))
            r["thresholds"] = parse_thresholds(r.get("thresholds_json"))
            r["paper_meta"] = PAPER_META.get(r["paper_code"], {})
            groups.setdefault(r["paper_code"], []).append(r)

        out = []
        for pcode in PAPER_META:
            if pcode in groups:
                out.append({"paper": PAPER_META[pcode], "items": groups[pcode]})
        return out
    finally:
        conn.close()


@lru_cache(maxsize=1)
def get_revision_sheet_rows() -> List[Dict[str, Any]]:
    conn = get_db()
    try:
        rows = conn.execute(
            """
            SELECT s.id, s.section_code, s.title, s.slug, s.applicable_act, s.legacy_1961_ref,
                   s.thresholds_json, s.mnemonic, s.common_mistakes, s.exam_priority,
                   s.is_amended, ch.chapter_number, ch.title AS chapter_title, sub.paper_code
            FROM sections s
            JOIN chapters ch ON s.chapter_id = ch.id
            JOIN subjects sub ON ch.subject_id = sub.id
            ORDER BY sub.id ASC, ch.chapter_number ASC, s.sort_order ASC, s.id ASC
            """
        ).fetchall()
        out = []
        for r in rows:
            d = dict(r)
            d["url"] = section_url(d["id"], d["section_code"], d["title"], d.get("slug"))
            d["thresholds"] = parse_thresholds(d.get("thresholds_json"))
            out.append(d)
        return out
    finally:
        conn.close()


@lru_cache(maxsize=1)
def get_recall_bundle() -> List[Dict[str, Any]]:
    """Compact deck of all recall cards + section metadata for 0ms browser drill."""
    conn = get_db()
    try:
        rows = conn.execute(
            """
            SELECT c.id AS card_id, c.section_id, c.scenario_question, c.model_answer,
                   c.required_keywords, s.section_code, s.title, s.slug, s.applicable_act,
                   s.legacy_1961_ref, s.thresholds_json, s.key_provisions, s.mnemonic,
                   s.common_mistakes, s.exam_priority, s.is_amended,
                   ch.chapter_number, ch.title AS chapter_title, sub.paper_code
            FROM active_recall_cards c
            JOIN sections s ON c.section_id = s.id
            JOIN chapters ch ON s.chapter_id = ch.id
            JOIN subjects sub ON ch.subject_id = sub.id
            ORDER BY sub.id ASC, ch.chapter_number ASC, s.sort_order ASC, c.id ASC
            """
        ).fetchall()
        seen_secs = set()
        cards = []
        for r in rows:
            if r["section_id"] in seen_ids_safe(seen_secs):
                continue
            seen_secs.add(r["section_id"])
            d = dict(r)
            d["url"] = section_url(d["section_id"], d["section_code"], d["title"], d.get("slug"))
            d["thresholds"] = parse_thresholds(d.get("thresholds_json"))
            cards.append(d)
        return cards
    finally:
        conn.close()


def seen_ids_safe(seen: set) -> set:
    return seen


def search_vault(query: str, paper_code: str = "", limit: int = 50) -> List[Dict[str, Any]]:
    conn = get_db()
    try:
        q = (query or "").strip()
        if q:
            match = build_fts_query(q)
            sql = """
            SELECT s.id, s.section_code, s.title, s.slug, s.applicable_act, s.legacy_1961_ref,
                   s.key_provisions, s.thresholds_json, s.mnemonic, s.common_mistakes,
                   s.decoder_text, s.exam_angle,
                   s.exam_priority, s.is_amended, ch.chapter_number, ch.title AS chapter_title,
                   sub.paper_code
            FROM sections s
            JOIN vault_fts f ON s.id = f.rowid
            JOIN chapters ch ON s.chapter_id = ch.id
            JOIN subjects sub ON ch.subject_id = sub.id
            WHERE vault_fts MATCH ?
            """
            params: List[Any] = [match]
            if paper_code and paper_code in PAPER_META:
                sql += " AND sub.paper_code = ?"
                params.append(paper_code)
            sql += " ORDER BY (s.exam_priority = 'HIGH') DESC, (s.is_amended = 1) DESC, sub.id ASC, ch.chapter_number ASC LIMIT ?"
            params.append(limit)
            rows = conn.execute(sql, params).fetchall()
        else:
            sql = """
            SELECT s.id, s.section_code, s.title, s.slug, s.applicable_act, s.legacy_1961_ref,
                   s.key_provisions, s.thresholds_json, s.mnemonic, s.common_mistakes,
                   s.decoder_text, s.exam_angle,
                   s.exam_priority, s.is_amended, ch.chapter_number, ch.title AS chapter_title,
                   sub.paper_code
            FROM sections s
            JOIN chapters ch ON s.chapter_id = ch.id
            JOIN subjects sub ON ch.subject_id = sub.id
            WHERE 1=1
            """
            params = []
            if paper_code and paper_code in PAPER_META:
                sql += " AND sub.paper_code = ?"
                params.append(paper_code)
            sql += " ORDER BY (s.is_amended = 1) DESC, (s.exam_priority = 'HIGH') DESC, sub.id ASC, ch.chapter_number ASC LIMIT ?"
            params.append(limit)
            rows = conn.execute(sql, params).fetchall()

        results = []
        for r in rows:
            d = dict(r)
            d["url"] = section_url(d["id"], d["section_code"], d["title"], d.get("slug"))
            d["thresholds"] = parse_thresholds(d.get("thresholds_json"))
            d["paper_meta"] = PAPER_META.get(d["paper_code"], {})
            results.append(d)
        return results
    finally:
        conn.close()


@lru_cache(maxsize=1)
def get_all_sitemap_entries() -> List[Dict[str, str]]:
    entries: List[Dict[str, str]] = [
        {"loc": f"{SITE_URL}/", "changefreq": "daily", "priority": "1.0", "lastmod": "2026-12-28"},
        {"loc": f"{SITE_URL}/syllabus", "changefreq": "weekly", "priority": "0.95", "lastmod": "2026-12-25"},
        {"loc": f"{SITE_URL}/amendments-may-2027", "changefreq": "weekly", "priority": "0.95", "lastmod": "2026-12-28"},
        {"loc": f"{SITE_URL}/recall", "changefreq": "daily", "priority": "0.90", "lastmod": "2026-12-28"},
        {"loc": f"{SITE_URL}/law-arcade", "changefreq": "weekly", "priority": "0.92", "lastmod": "2026-12-22"},
        {"loc": f"{SITE_URL}/search", "changefreq": "weekly", "priority": "0.85", "lastmod": "2026-12-22"},
        {"loc": f"{SITE_URL}/revision-sheets", "changefreq": "weekly", "priority": "0.90", "lastmod": "2026-12-25"},
        {"loc": f"{SITE_URL}/voice-notes", "changefreq": "monthly", "priority": "0.75", "lastmod": "2026-12-06"},
        {"loc": f"{SITE_URL}/about", "changefreq": "monthly", "priority": "0.80", "lastmod": "2026-12-28"},
        {"loc": f"{SITE_URL}/security", "changefreq": "monthly", "priority": "0.75", "lastmod": "2026-11-27"},
        {"loc": f"{SITE_URL}/methodology", "changefreq": "monthly", "priority": "0.75", "lastmod": "2026-11-27"},
        {"loc": f"{SITE_URL}/sources", "changefreq": "monthly", "priority": "0.75", "lastmod": "2026-12-22"},
        {"loc": f"{SITE_URL}/editorial-standards", "changefreq": "monthly", "priority": "0.70", "lastmod": "2026-12-28"},
        {"loc": f"{SITE_URL}/changelog", "changefreq": "weekly", "priority": "0.70", "lastmod": "2026-12-28"},
        {"loc": f"{SITE_URL}/privacy", "changefreq": "yearly", "priority": "0.50", "lastmod": "2026-11-27"},
        {"loc": f"{SITE_URL}/terms", "changefreq": "yearly", "priority": "0.50", "lastmod": "2026-12-28"},
        {"loc": f"{SITE_URL}/contact", "changefreq": "yearly", "priority": "0.60", "lastmod": "2026-12-28"},
    ]
    for pcode, meta in PAPER_META.items():
        detail = get_paper_detail(pcode)
        paper_lastmod = ""
        if detail:
            all_dates = [
                str(s.get("updated_at") or "")[:10]
                for ch in detail["chapters"]
                for s in ch["sections"]
                if s.get("updated_at")
            ]
            if all_dates:
                paper_lastmod = max(all_dates)
        entries.append({"loc": f"{SITE_URL}/paper/{meta['slug']}", "changefreq": "weekly", "priority": "0.90", "lastmod": paper_lastmod})
        if detail:
            for ch in detail["chapters"]:
                ch_dates = [str(s.get("updated_at") or "")[:10] for s in ch["sections"] if s.get("updated_at")]
                ch_lastmod = max(ch_dates) if ch_dates else paper_lastmod
                entries.append({"loc": f"{SITE_URL}{ch['url']}", "changefreq": "weekly", "priority": "0.85", "lastmod": ch_lastmod})
                for sec in ch["sections"]:
                    if is_section_indexable(sec):
                        overlap_kind, _ = classify_www_overlap(sec)
                        if overlap_kind == "unique_cainter":
                            sec_lastmod = str(sec.get("updated_at") or "")[:10] or ch_lastmod
                            entries.append({"loc": f"{SITE_URL}{sec['url']}", "changefreq": "monthly", "priority": "0.80", "lastmod": sec_lastmod})
    return entries


def heuristic_extract_cards(text: str) -> List[Dict[str, Any]]:
    """Fast deterministic fallback extractor for Voice/Text Brain Dumps when offline."""
    clean = (text or "").strip()
    if not clean:
        return []
    blocks = [b.strip() for b in re.split(r"(?:\n{2,}|(?=\b(?:Sec(?:tion)?|SA|AS|Rule)\s+[0-9]))", clean) if len(b.strip()) > 15]
    if not blocks:
        blocks = [clean]

    cards = []
    for idx, blk in enumerate(blocks[:8]):
        m = re.search(r"\b(Section|Sec\.?|SA|AS|Rule)\s*([0-9]+[A-Za-z0-9\(\)\/]*)", blk, re.I)
        sec_code = f"{m.group(1).title()} {m.group(2)}" if m else f"Note {idx + 1}"
        if sec_code.lower().startswith("sec."):
            sec_code = "Sec " + m.group(2)
        low = blk.lower()
        if any(k in low for k in ["gst", "cgst", "igst", "itc", "gstr", "e-way"]):
            pcode, act = "PAPER_3B", "CGST Act, 2017"
        elif any(k in low for k in ["income-tax", "tax year", "tds", "tcs", "pgbp", "capital gain", "202", "393", "156", "263"]):
            pcode, act = "PAPER_3A", "Income-tax Act, 2025"
        elif any(k in low for k in ["sa ", "sqc", "caro", "audit", "auditor"]):
            pcode, act = "PAPER_5", "Standards on Auditing (SAs)"
        elif any(k in low for k in ["as ", "ind as", "schedule iii", "buy-back", "reconstruction"]):
            pcode, act = "PAPER_1", "Accounting Standards"
        elif any(k in low for k in ["eoq", "variance", "marginal", "cost", "halsey", "rowan"]):
            pcode, act = "PAPER_4", "Cost Accounting Standards"
        elif any(k in low for k in ["wacc", "npv", "irr", "leverage", "baumol", "dividend"]):
            pcode, act = "PAPER_6A", "Financial Management Formulas"
        elif any(k in low for k in ["porter", "bcg", "ansoff", "swot", "blue ocean", "pestle"]):
            pcode, act = "PAPER_6B", "Strategic Management Frameworks"
        else:
            pcode, act = "PAPER_2", "Companies Act, 2013"

        nums = re.findall(r"\b\d+(?:\.\d+)?\s*(?:crore|lakh|%|days|months|years|rs\.?|₹)\b", blk, re.I)
        th = [{"label": f"Limit {i+1}", "value": n.strip()} for i, n in enumerate(nums[:4])]
        cards.append(
            {
                "paper_code": pcode,
                "section_code": sec_code,
                "applicable_act": act,
                "title": f"{sec_code} — Study Note",
                "key_provisions": blk,
                "thresholds": th,
                "mnemonic": "Review exact statutory limits & exceptions.",
                "common_mistakes": "Verify May 2027 thresholds & section reference.",
                "scenario_question": f"Explain the statutory rules, thresholds, and exam traps governing {sec_code}.",
                "model_answer": blk,
                "required_keywords": ", ".join([sec_code] + [t["value"] for t in th[:2]]),
            }
        )
    return cards
