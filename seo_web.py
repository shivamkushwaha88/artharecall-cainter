"""
seo_web.py - FastAPI Server-Side Rendered (SSR) Web, SEO, GEO (AI Discovery), PWA & Trust Router
Serves cainter.heyartha.com (ArthaRecall) with distinct identity, full HTML routes,
rich Schema.org JSON-LD, dynamic sitemap.xml, robots.txt, llms.txt, llms-full.txt,
PWA manifest, and Service Worker.
"""

from __future__ import annotations

import json
import os
import re
from datetime import datetime, timezone
from typing import Any, Dict, List, Optional

from fastapi import APIRouter, HTTPException, Query, Request
from fastapi.responses import FileResponse, HTMLResponse, JSONResponse, PlainTextResponse, RedirectResponse, Response
from fastapi.templating import Jinja2Templates

import og_svg
import security
import telemetry_store
import vault_service

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
TEMPLATES = Jinja2Templates(directory=os.path.join(BASE_DIR, "templates"))
STATIC_DIR = os.path.join(BASE_DIR, "static")

router = APIRouter()


def _safe_jsonld(payload: Dict[str, Any]) -> str:
    return json.dumps(payload, ensure_ascii=False).replace("</", "<\\/")


def _clean_meta_snippet(raw: Optional[str], max_len: int = 152) -> str:
    txt = " ".join(str(raw or "").split()).strip()
    if not txt:
        return ""
    if len(txt) <= max_len:
        return txt
    limit = max(1, max_len - 3)
    cut = txt[:limit].rsplit(" ", 1)[0].rstrip(" ,;:-–—(")
    return (cut or txt[:limit]) + "..."


_COMPACT_ACT_MAP: Dict[str, str] = {
    "Companies Act 2013": "Co. Act",
    "Companies Act, 2013": "Co. Act",
    "Income-tax Act 2025": "IT Act 2025",
    "Income-tax Act, 2025": "IT Act 2025",
    "CGST Act 2017": "CGST",
    "CGST Act, 2017": "CGST",
    "CGST Act & Rules": "CGST",
    "CGST Act, 2017 / Rules": "CGST",
    "IGST Act 2017": "IGST",
    "IGST Act, 2017": "IGST",
    "LLP Act 2008": "LLP Act",
    "LLP Act, 2008": "LLP Act",
    "Limited Liability Partnership Act, 2008": "LLP Act",
    "The Limited Liability Partnership Act, 2008": "LLP Act",
    "General Clauses Act 1897": "GCA 1897",
    "General Clauses Act, 1897": "GCA 1897",
    "The General Clauses Act, 1897": "GCA 1897",
    "Interpretation of Statutes": "IoS",
    "FEMA 1999": "FEMA",
    "FEMA, 1999": "FEMA",
    "Foreign Exchange Management Act, 1999": "FEMA",
    "Accounting Standards": "AS",
    "Accounting Standards (AS)": "AS",
    "Auditing SAs": "SA",
    "Standards on Auditing (SAs)": "SA",
    "Auditing & Ethics": "Audit",
    "Auditing & Ethics (ICAI)": "Audit",
    "Auditing & ICAI Module": "Audit",
    "ICAI Code of Ethics": "Ethics",
    "RBI & Banking Reg Act": "Bank Audit",
    "Costing": "Costing",
    "Cost & Management Accounting": "Costing",
    "Cost Accounting Standards": "Costing",
    "Financial Management": "FM",
    "Financial Management Formulas": "FM",
    "Financial Management Frameworks": "FM",
    "Financial Management Principles": "FM",
    "Strategic Management": "SM",
    "Strategic Management Frameworks": "SM",
}

_STOP_TAIL_WORDS = {
    "a", "an", "and", "as", "at", "by", "for", "from", "in", "into",
    "of", "on", "or", "per", "the", "to", "under", "vs", "with", "&",
}


def _clean_phrase_trim(text: str, max_len: int) -> str:
    txt = " ".join(str(text or "").split()).strip()
    if len(txt) <= max_len:
        return txt
    cut = txt[: max_len + 1].rsplit(" ", 1)[0].rstrip(" ,;:-–—(&/")
    if not cut:
        cut = txt[:max_len].rstrip(" ,;:-–—(&/")
    words = cut.split()
    while len(words) > 1 and words[-1].lower().strip(".,:;()[]{}") in _STOP_TAIL_WORDS:
        words.pop()
    return " ".join(words).rstrip(" ,;:-–—(&/")


def _build_section_title(sec: Dict[str, Any]) -> str:
    code = " ".join(str(sec.get("section_code") or "").split()).strip()
    short_act = (sec.get("short_act") or sec.get("applicable_act") or "").strip()
    compact_act = _COMPACT_ACT_MAP.get(short_act, short_act)
    dup_codes = vault_service.get_duplicate_section_codes()
    if code in dup_codes and compact_act and compact_act.lower() not in code.lower():
        prefix = f"{code} ({compact_act})"
    else:
        prefix = code

    angles = (
        "Active Recall, Audio & Bare Act Notes",
        "Active Recall, Audio & Study Notes",
        "Audio, Recall & Bare Act Notes",
        "Audio, Recall & Bare Act",
        "Active Recall & Audio",
        "Audio & Recall Notes",
        "Audio & Bare Act",
        "Recall & Audio",
        "Recall Notes",
    )
    for angle in angles:
        candidate = f"{prefix} {angle} | ArthaRecall"
        if len(candidate) <= 62:
            return candidate

    fallback_prefix = _clean_phrase_trim(prefix, 34)
    return f"{fallback_prefix} Recall & Audio | ArthaRecall"[:62].strip()


def _build_section_h1(sec: Dict[str, Any]) -> str:
    code = " ".join(str(sec.get("section_code") or "").split()).strip()
    title = " ".join(str(sec.get("title") or "").split()).strip()
    short_act = (sec.get("short_act") or sec.get("applicable_act") or "").strip()
    compact_act = _COMPACT_ACT_MAP.get(short_act, short_act)
    dup_codes = vault_service.get_duplicate_section_codes()
    if code in dup_codes and compact_act and compact_act.lower() not in code.lower():
        return f"{code} ({compact_act}): {title} — Bare Act & Recall Notes"
    return f"{code}: {title} — Bare Act & Recall Notes"


def _build_section_meta_description(sec: Dict[str, Any]) -> str:
    code = " ".join(str(sec.get("section_code") or "").split()).strip()
    raw_title = " ".join(str(sec.get("title") or "").split()).strip()
    raw_title = re.sub(r"\b(?:ICAI\s+)?Exam\s+Traps?\b", "Recall Pitfalls", raw_title, flags=re.IGNORECASE)
    raw_title = re.sub(r"\bMCQs?\b", "Recall", raw_title, flags=re.IGNORECASE).rstrip(".")
    lead_base = f"{code}: {raw_title}" if raw_title.lower() != code.lower() else code.rstrip(".")

    legacy = (sec.get("legacy_1961_ref") or "").strip()
    has_links = bool(sec.get("cross_links"))
    if legacy:
        feature_variants = (
            f"1961→2025 bridge ({legacy}), Bare Act notes, voice recall flashcards, audio summary & cross-links."
            if has_links
            else f"1961→2025 bridge ({legacy}), Bare Act notes, voice recall flashcards & Neerja/Prabhat audio summary.",
            f"1961→2025 bridge ({legacy}), voice recall flashcards, audio summary" + (" & cross-links." if has_links else " & Bare Act."),
            f"1961→2025 ({legacy}), voice recall flashcards & audio summary.",
            f"1961→2025 ({legacy}), voice recall & audio.",
        )
    else:
        feature_variants = (
            "Bare Act notes, voice recall flashcards, Neerja/Prabhat audio summary & cross-subject links."
            if has_links
            else "Bare Act study notes, voice recall flashcards & Neerja/Prabhat Indian-voice audio summary.",
            "Bare Act notes, voice recall flashcards, audio summary" + (" & cross-links." if has_links else "."),
            "Voice recall flashcards, Bare Act notes & audio summary.",
            "Voice recall flashcards & audio summary.",
        )

    for feat in feature_variants:
        full = f"{lead_base}. {feat}"
        if len(full) <= 155:
            return full

    # Trim title cleanly on a word boundary so feature suffix fits in full <= 155 chars
    for feat in feature_variants:
        avail_for_lead = 155 - len(feat) - 2  # ". "
        if avail_for_lead >= len(code) + 18:
            trimmed_lead = _clean_phrase_trim(lead_base, avail_for_lead)
            candidate = f"{trimmed_lead}. {feat}"
            if len(candidate) <= 155:
                return candidate

    return _clean_meta_snippet(f"{lead_base}. {feature_variants[-1]}", 155)


def _parent_org_ref() -> str:
    return _safe_jsonld({
        "@context": "https://schema.org",
        "@type": "Organization",
        "@id": f"{vault_service.MAIN_SITE_URL}/#organization",
        "name": "HeyArtha",
        "url": f"{vault_service.MAIN_SITE_URL}/",
    })


def _org_schema() -> str:
    return _safe_jsonld({
        "@context": "https://schema.org",
        "@type": "EducationalOrganization",
        "@id": f"{vault_service.SITE_URL}/#product",
        "name": "ArthaRecall",
        "alternateName": "ArthaRecall CA Inter",
        "url": f"{vault_service.SITE_URL}/",
        "sameAs": [
            vault_service.LINKEDIN_COMPANY_URL,
            vault_service.INSTAGRAM_URL,
            vault_service.X_URL,
        ],
        "isRelatedTo": [
            {"@type": "WebSite", "@id": f"{vault_service.MAIN_SITE_URL}/#website", "name": "HeyArtha", "url": f"{vault_service.MAIN_SITE_URL}/"},
            {"@type": "WebSite", "@id": f"{vault_service.CHECKER_SITE_URL}/#website", "name": "ArthaChecker", "url": f"{vault_service.CHECKER_SITE_URL}/"},
            {"@type": "WebSite", "@id": f"{vault_service.BOARDS_SITE_URL}/#website", "name": "ArthaBoards", "url": f"{vault_service.BOARDS_SITE_URL}/"},
            {"@type": "WebSite", "@id": f"{vault_service.CAGAMES_SITE_URL}/#website", "name": "CA Games by HeyArtha", "url": f"{vault_service.CAGAMES_SITE_URL}/"},
        ],
        "description": "Independent voice-first active recall and statutory memory vault for ICAI CA Intermediate (May 2027), built with zero-retention privacy and 3-layer API key protection.",
        "parentOrganization": {
            "@id": f"{vault_service.MAIN_SITE_URL}/#organization",
            "name": "HeyArtha",
            "url": f"{vault_service.MAIN_SITE_URL}/",
        },
        "founder": {
            "@id": vault_service.FOUNDER_PROFILE_URL,
            "name": "Shivam Kushwaha",
            "url": vault_service.FOUNDER_ABOUT_URL,
        },
        "knowsAbout": [
            "ICAI CA Intermediate May 2027 Syllabus",
            "Income-tax Act, 2025",
            "Finance Act, 2026",
            "CGST and IGST Acts",
            "Companies Act, 2013",
            "Accounting Standards (AS 1-29)",
            "Standards on Auditing (SA 200-720)",
            "Leitner Spaced Repetition",
            "Indian English Legal Speech Synthesis",
        ],
        "publishingPrinciples": f"{vault_service.SITE_URL}/editorial-standards",
        "correctionsPolicy": f"{vault_service.SITE_URL}/editorial-standards",
        "contactPoint": {
            "@type": "ContactPoint",
            "contactType": "customer support",
            "email": "support@heyartha.com",
            "url": f"{vault_service.SITE_URL}/about",
            "availableLanguage": ["English", "Hindi"],
        },
        "address": {
            "@type": "PostalAddress",
            "addressLocality": "Singrauli",
            "addressRegion": "Madhya Pradesh",
            "addressCountry": "IN",
        },
        "email": "support@heyartha.com",
        "logo": {
            "@type": "ImageObject",
            "url": f"{vault_service.SITE_URL}/static/icon-512.png",
            "width": 512,
            "height": 512,
        },
    })


def _website_schema() -> str:
    return _safe_jsonld({
        "@context": "https://schema.org",
        "@type": "WebSite",
        "@id": f"{vault_service.SITE_URL}/#website",
        "name": "ArthaRecall CA Inter",
        "url": f"{vault_service.SITE_URL}/",
        "isPartOf": {"@id": f"{vault_service.MAIN_SITE_URL}/#website"},
        "publisher": {"@id": f"{vault_service.MAIN_SITE_URL}/#organization"},
        "inLanguage": "en-IN",
        "potentialAction": {
            "@type": "SearchAction",
            "target": f"{vault_service.SITE_URL}/search?q={{search_term_string}}",
            "query-input": "required name=search_term_string",
        },
    })


def _breadcrumb_schema(items: List[tuple[str, str]]) -> str:
    return _safe_jsonld({
        "@context": "https://schema.org",
        "@type": "BreadcrumbList",
        "itemListElement": [
            {
                "@type": "ListItem",
                "position": idx + 1,
                "name": name,
                "item": f"{vault_service.SITE_URL}{path}" if path.startswith("/") else path,
            }
            for idx, (name, path) in enumerate(items)
        ],
    })


def _faq_schema(faqs: List[Dict[str, str]]) -> str:
    return _safe_jsonld({
        "@context": "https://schema.org",
        "@type": "FAQPage",
        "mainEntity": [
            {
                "@type": "Question",
                "name": f["q"],
                "acceptedAnswer": {"@type": "Answer", "text": f["a"]},
            }
            for f in faqs
        ],
    })


HOME_FAQS: List[Dict[str, str]] = [
    {
        "q": "Does ArthaRecall CA Inter follow the Income-tax Act, 2025 for May 2027 exams?",
        "a": "Yes. Paper 3A (Direct Tax) uses the Income-tax Act, 2025 (No. 30 of 2025) as amended by the Finance Act, 2026 (effective Tax Year 2026-27), including Section 202(1) slabs, Section 156(2) ₹12 lakh rebate, Section 263(1) August 31 return due date, and 1961→2025 section bridges.",
    },
    {
        "q": "Which CA Intermediate papers are covered in ArthaRecall?",
        "a": "All 6 ICAI CA Intermediate papers across Group 1 and Group 2 (8 modules): Paper 1 Advanced Accounting, Paper 2 Corporate & Other Laws, Paper 3A Direct Tax, Paper 3B GST, Paper 4 Cost & Management Accounting, Paper 5 Auditing & Ethics, Paper 6A Financial Management, and Paper 6B Strategic Management.",
    },
    {
        "q": "How does ArthaRecall's voice and audio revision work?",
        "a": "Every statutory section and chapter includes neural Indian-accent MP3 audio lectures voiced by Neerja and Prabhat (en-IN), preprocessed by a legal speech normalizer so section numbers and rupee thresholds sound clear. Students can also speak answers aloud in the Recall Arena via Voice Viva or convert spoken class takeaways into flashcards in Voice Notes.",
    },
    {
        "q": "Does ArthaRecall save my study answers or optional Gemini API key on its servers?",
        "a": "No. ArthaRecall stores zero user study data or API keys on its servers. Your Leitner progress and custom cards remain in your browser. Optional Gemini keys are protected by 3 security layers: AES-256-GCM encryption inside your browser, header-only X-Gemini-Key transit with strict Origin/CSP guards, and stateless ephemeral per-request server execution.",
    },
    {
        "q": "How does the 5-mark active recall grading work without an API key?",
        "a": "Every answer is scored out of 5 marks: 2 deterministic marks check exact statutory limits, rupee caps, percentages, and section citations (including 1961→2025 bridges), and 3 marks evaluate legal reasoning using our deterministic rubric fallback or your optional encrypted Gemini key.",
    },
    {
        "q": "Is ArthaRecall affiliated with or endorsed by ICAI or reviewed by a practicing CA?",
        "a": "No. ArthaRecall is an independent educational study tool founded by Shivam Kushwaha in Singrauli, Madhya Pradesh, India. Content is compiled from statutory Bare Acts and public ICAI BoS materials, has not been reviewed by a practicing Chartered Accountant, and is not affiliated with or endorsed by ICAI.",
    },
]


TRUST_PAGES: Dict[str, Dict[str, Any]] = {
    "security": {
        "slug": "/security",
        "breadcrumb": "3-Layer API Security",
        "badge": "ZERO-RETENTION ARCHITECTURE",
        "title": "3-Layer API & Zero-Data Protection Architecture",
        "subtitle": "Built so we never save user study data or API keys on our servers — delivering pure active recall value across three independent security layers.",
        "updated": "November 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "Layer 1 — Zero-Knowledge Browser Key Vault & Local-Only State",
                "paragraphs": [
                    "Your study progress (Leitner buckets, bookmarks, streaks, custom voice flashcards) stays strictly inside your own browser. If you provide an optional Google Gemini API key for AI viva grading or lecture note structuring, it is never stored in plaintext localStorage and never populated back into visible DOM inputs.",
                ],
                "list_items": [
                    "Persistent AES-256-GCM Browser Vault (Default): Uses the Web Crypto API to generate a non-extractable 256-bit AES-GCM CryptoKey inside browser IndexedDB while storing only ciphertext + random 12-byte IV in localStorage (stays saved across restarts without plaintext exposure).",
                    "Tab-Only Ephemeral Mode (Optional): Stores ciphertext strictly in sessionStorage for shared/public computers so it auto-wipes when the tab closes.",
                    "Automatic Legacy Purge & 1-Click Wipe: Any legacy plaintext localStorage key is migrated/purged on load, sensitive inputs carry telemetry masking (data-clarity-mask), and the Wipe Key button clears IndexedDB, sessionStorage, and localStorage instantaneously.",
                ],
            },
            {
                "box_class": "box-analysis",
                "heading": "Layer 2 — Transport, Origin & API Gateway Shield",
                "paragraphs": [
                    "Every API transaction between your browser and FastAPI passes strict gateway and header controls designed to block XSS exfiltration, clickjacking, CSRF, and accidental URL/log leakage:",
                ],
                "list_items": [
                    "Header-Only Key Transit (X-Gemini-Key): Keys travel strictly inside volatile HTTPS request headers—never in URL query parameters (any ?api_key= request is immediately rejected with HTTP 400 so keys never enter proxy or access logs).",
                    "Origin, Referer & Fetch-Metadata CSRF Blocking: Mutating compute endpoints verify Origin, Referer, and Sec-Fetch-Site headers against an explicit allowlist and block cross-site browser requests (HTTP 403) while disabling credentialed wildcard CORS (allow_credentials=False).",
                    "Hardened Response Security Headers: Enforces Content-Security-Policy (blocking object-src, base-uri hijacking, unauthorized connect-src exfiltration, and frame-ancestors), X-Frame-Options: DENY, X-Content-Type-Options: nosniff, Referrer-Policy: no-referrer on APIs, and Cache-Control: no-store on evaluation/extraction responses.",
                    "Strict Input & Payload Bounds: Enforces a 32 KB body cap (HTTP 413), control-character stripping, strict Gemini key regex validation before invoking any SDK, and strict voice allowlists.",
                ],
            },
            {
                "box_class": "box-limits",
                "heading": "Layer 3 — Stateless Ephemeral Runtime & Abuse Shield",
                "paragraphs": [
                    "Our goal is not to harvest or store user data—just to deliver accurate statutory recall. On web deployments, the backend executes every request ephemerally without retaining user text or keys:",
                ],
                "list_items": [
                    "Ephemeral Single-Request Clients: Each API call builds a short-lived Gemini client inside a try/finally block, passes store=False to upstream APIs, destroys the client reference immediately upon completion, and never places user keys into shared RAM dictionaries or response caches.",
                    "Zero Server Database Retention: Web evaluations never write student answers, transcripts, or token records into SQLite review_history or global card state.",
                    "Prompt-Injection Isolation & Secret Scrubbing: Student answers and lecture notes are wrapped inside untrusted XML delimiters, and any AIza... or Bearer token pattern is scrubbed from exception strings before handling.",
                    "Sliding-Window Rate Limiter & Bad-Key Cooldown: Protects AI compute (20 req/min), neural audio synthesis (30 req/min + singleflight concurrency lock), and search (60 req/min) per client IP, plus a 180-second cooldown after repeated invalid-key probes.",
                ],
            },
            {
                "box_class": "box-hook",
                "heading": "Live Verification & Vulnerability Disclosure",
                "paragraphs": [
                    "Inspect our live non-sensitive security posture at GET /api/security/status. If you discover any potential security weakness on cainter.heyartha.com, report it directly to support@heyartha.com or grievance@heyartha.com.",
                ],
                "list_items": [],
            },
        ],
    },
    "methodology": {
        "slug": "/methodology",
        "breadcrumb": "Methodology",
        "badge": "ACTIVE RECALL, VOICE & SCORING",
        "title": "Recall, Voice Revision & Grading Methodology",
        "subtitle": "How ArthaRecall combines dual-coding visual triggers, Indian-accent voice revision, Leitner 1-3-7-21 intervals, and deterministic threshold verification.",
        "updated": "November 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "1. Color-Coded Dual Coding + Blind Recall",
                "paragraphs": [
                    "Every statutory section splits dense legal provisions into distinct cognitive roles: Cobalt Bare Act anchors, Emerald Legal Analysis, Gold Tabular Threshold Chips, Violet Memory Hooks, and Coral Exam Traps.",
                    "Activating Blind Recall blurs key clauses and rupee limits until tapped so students perform effortful active retrieval rather than passive re-reading.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-analysis",
                "heading": "2. Voice-First Revision (Neerja/Prabhat Audio + Voice Viva)",
                "paragraphs": [
                    "ArthaRecall is engineered for auditory and spoken reinforcement alongside reading:",
                ],
                "list_items": [
                    "Legal Speech Cleaning: Converts statutory abbreviations ('u/s', 'w.e.f.', 'Cr', '₹12,00,000', 'Sec 393(1)', 'SA 700', 'AS 10') into crisp spoken Indian English prior to TTS synthesis.",
                    "Dual Indian Neural Voices: Listen online or download MP3 summaries per section or chapter in Neerja (en-IN-NeerjaNeural) or Prabhat (en-IN-PrabhatNeural) at 0.9x–2.0x speeds.",
                    "Hands-Free Voice Viva & Brain-Dump Extraction: Dictate recall answers directly in Chrome/Edge (en-IN) or turn post-class voice notes into local Leitner cards on /voice-notes.",
                ],
            },
            {
                "box_class": "box-limits",
                "heading": "3. 5-Mark ICAI-Style Hybrid Evaluation & Leitner 1-3-7-21",
                "paragraphs": [
                    "Every answer submitted in the Grill Master Recall Arena or inline section test is graded on a 5-mark ICAI rubric:",
                ],
                "list_items": [
                    "2 Deterministic Marks: Automated pattern normalization checks exact statutory figures (e.g., '5000000', '50 lakhs', 'fifty lakh', '6 months', '15 days') and provision citations—including legacy 1961→2025 Income-tax Act cross-references.",
                    "3 Legal Logic Marks: Evaluates statutory reasoning and mandatory keyword coverage using either deterministic rubric scoring offline or your encrypted ephemeral Gemini key.",
                    "Leitner 1-3-7-21 Scheduling: Scoring ≥ 3/5 promotes a card across Bucket 2 (3 days), Bucket 3 (7 days), and Bucket 4 (21 days). Scoring < 3/5 resets the card to Bucket 1 (1 day). All progress remains in browser localStorage.",
                ],
            },
        ],
    },
    "sources": {
        "slug": "/sources",
        "breadcrumb": "Primary Sources",
        "badge": "STATUTORY VERIFICATION",
        "title": "Primary Statutory & ICAI Syllabus Sources",
        "subtitle": "Acts, Finance Act 2026 amendments, Accounting & Auditing Standards, and ICAI BoS blueprints powering the May 2027 vault.",
        "updated": "November 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "Group 1 Legislation & Accounting Standards (Papers 1, 2, 3A, 3B)",
                "paragraphs": [
                    "For the May 2027 CA Intermediate cycle (Tax Year 2026-27), Direct Tax transitions from the Income-tax Act, 1961 to the Income-tax Act, 2025 (No. 30 of 2025) as amended by the Finance Act, 2026.",
                ],
                "list_items": [
                    "Paper 1 (Advanced Accounting): ICAI Accounting Standards (AS 1 to AS 29), Companies (Accounting Standards) Rules, and Schedule III Financial Statements framework.",
                    "Paper 2 (Corporate & Other Laws): Companies Act, 2013 & Rules (Ch I–X & XXII Foreign Companies, incl. Small Company ₹10 Cr / ₹100 Cr update), LLP Act, 2008, General Clauses Act, 1897, Interpretation of Statutes, and FEMA, 1999.",
                    "Paper 3A (Direct Tax): The Income-tax Act, 2025 (Act No. 30 of 2025) incorporating Finance Act, 2026 amendments (effective 1 April 2026), with 1961→2025 section bridge mapping.",
                    "Paper 3B (GST): Central Goods and Services Tax (CGST) Act, 2017 & IGST Act, 2017 as amended by Finance Act, 2026 (including Sec 15(3)(b)/Sec 34(1) post-supply discounts, Sec 54(6) provisional refunds, Rule 9A/14A 3-day registration, and Notification 12/2017 / 18/2025).",
                ],
            },
            {
                "box_class": "box-analysis",
                "heading": "Group 2 Standards, Costing & Strategic Frameworks (Papers 4, 5, 6A, 6B)",
                "paragraphs": [
                    "Group 2 modules align directly with ICAI Board of Studies (BoS) May 2027 New Scheme syllabus blueprints:",
                ],
                "list_items": [
                    "Paper 4 (Cost & Management Accounting): Inventory EOQ/levels, Employee Halsey/Rowan, Overheads, ABC, Cost Sheet, Process/Joint/Service Costing, Standard Costing Variances, Marginal CVP, and Budgetary Control.",
                    "Paper 5 (Auditing & Ethics): SQC 1, Standards on Auditing (SA 200 through SA 720), CARO 2020 clauses, Audit of Financial Statement Items, Special Entities & Bank Audits, and ICAI Code of Ethics.",
                    "Paper 6A & 6B (FM & SM): Financial Ratios/DuPont, Cost of Capital (WACC), Capital Structure, Leverages (DOL/DFL/DCL), Capital Budgeting (NPV/IRR), Working Capital, PESTLE, Porter's 5 Forces, Ansoff/BCG/GE, Blue Ocean ERRC, and Balanced Scorecard.",
                ],
            },
            {
                "box_class": "box-limits",
                "heading": "Verification Disclaimer",
                "paragraphs": [
                    "ArthaRecall is not affiliated with ICAI and content has not been reviewed by a practicing Chartered Accountant. Always cross-check notifications published on icai.org BoS Knowledge Portal prior to exam day.",
                ],
                "list_items": [],
            },
        ],
    },
    "editorial-standards": {
        "slug": "/editorial-standards",
        "breadcrumb": "Editorial Standards",
        "badge": "ACCURACY, AI DISCLOSURE & ERRATA",
        "title": "Editorial, AI Transparency & Correction Standards",
        "subtitle": "Our statute-first citation policy, honest disclosure of AI-assisted curation, and errata correction timeline.",
        "updated": "November 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "Statute-First Anchoring & Clear Disclaimers",
                "paragraphs": [
                    "Every statutory figure (such as the ₹12,00,000 resident individual rebate u/s 156(2), August 31 return due date u/s 263(1), TDS thresholds u/s 393, Small Company 10 Cr/100 Cr caps, and AS/SA limits) is anchored directly to official legislative texts and ICAI study blueprints.",
                    "ArthaRecall uses AI tooling for flashcard structuring, legal speech normalization, and optional user-triggered viva grading. Content has not been reviewed by a practicing Chartered Accountant and is strictly for educational exam practice—not tax, audit, or legal advice.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-analysis",
                "heading": "Errata & Amendment Correction SLA",
                "paragraphs": [
                    "Found an outdated threshold, broken cross-link, or newly notified ICAI clarification? Email support@heyartha.com with the section URL and official notification reference. Verified statutory updates are patched directly in our master vault and logged publicly on /changelog.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-limits",
                "heading": "5-Site HeyArtha Ecosystem & Scope",
                "paragraphs": [
                    "ArthaRecall (cainter.heyartha.com) is one of five specialized, non-competing public properties in the HeyArtha ecosystem:",
                ],
                "list_items": [
                    "HeyArtha Main (www.heyartha.com): Case Scenario MCQs, timed mock tests, statutory threshold tables, and finance utilities.",
                    "ArthaRecall (cainter.heyartha.com — this site): Bare Act notes, Plain-English Decoders, 1961→2025 IT Act bridges, Indian-voice audio summaries, and 1-3-7-21 active recall.",
                    "ArthaChecker (checker.heyartha.com): Handwritten answer evaluation, examiner step-marking blueprints, and IRAC presentation rubrics.",
                    "CA Games by HeyArtha (cagames.heyartha.com): Timed memory drills, section/limit sprints, and head-to-head duels.",
                    "ArthaBoards (boards.heyartha.com): Class 10 to 12 board exam preparation.",
                ],
            },
        ],
    },
    "changelog": {
        "slug": "/changelog",
        "breadcrumb": "Changelog",
        "badge": "RELEASE & STATUTE LOG",
        "title": "ArthaRecall May 2027 Changelog",
        "subtitle": "History of syllabus expansions, security hardening, voice upgrades, and Income-tax Act 2025 transitions.",
        "updated": "December 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "December 2026 — Unified 5-Site Knowledge Graph, Raster Social Previews & 4-Way Study Loop",
                "paragraphs": [
                    "Cross-domain discoverability and social sharing upgrade across all five public HeyArtha sites:",
                ],
                "list_items": [
                    "Generated crisp 1200×630 PNG social preview (/static/og-image.png), 180×180 apple-touch-icon.png, and 512×512 icon-512.png raster logo.",
                    "Unified JSON-LD Knowledge Graph with master www.heyartha.com/#organization and #website @ids, added external brand sameAs profiles, and shipped BreadcrumbList across all hubs and sections.",
                    "Integrated CA Games by HeyArtha (cagames.heyartha.com) across navigation, footer, /about, /editorial-standards, /llms.txt, and the new 4-Way CA Inter Study Loop on every section page.",
                    "Published /.well-known/security.txt and /humans.txt, and audited all 571 sitemap URLs for zero 5xx, zero redirect, and zero noindex leaks.",
                ],
            },
            {
                "box_class": "box-analysis",
                "heading": "Late November 2026 — 3-Layer Security Shield, Distinct Brand & Voice Expansion",
                "paragraphs": [
                    "Major security, visual clarity, and AI-discovery release establishing ArthaRecall's independent identity on cainter.heyartha.com:",
                ],
                "list_items": [
                    "Built 3-Layer Zero-Retention API Protection: AES-256-GCM browser key vault (non-extractable Web Crypto key in IndexedDB + encrypted localStorage persistence, plus optional tab-only ephemeral mode), header-only X-Gemini-Key transit with strict CSP/Origin/CSRF checks, and stateless ephemeral backend execution that stores zero user data or keys.",
                    "Launched original ArthaRecall Prism brand mark, calm Midnight Slate & Cobalt visual system, uncluttered responsive layout, and expanded /about, /security, /methodology, /sources, and /llms-full.txt documentation.",
                ],
            },
            {
                "box_class": "box-analysis",
                "heading": "November 2026 — FastAPI SSR PWA & Complete 6-Paper May 2027 Expansion",
                "paragraphs": [
                    "Full syllabus expansion and performance migration to instant server-rendered HTML + offline PWA caching:",
                ],
                "list_items": [
                    "Expanded the Knowledge Vault to 416 sections, 90 chapters, and 424 active recall flashcards across all 6 CA Intermediate papers (8 modules).",
                    "Migrated Direct Tax (Paper 3A) to the Income-tax Act, 2025 as amended by Finance Act, 2026 with 1961→2025 bridge mappings.",
                    "Updated GST (Paper 3B) with FA 2026 Sec 15(3)(b)/Sec 34(1) post-supply discount rule, Sec 54(6) 90% IDS provisional refund, and Rule 9A/14A 3-day GST registration.",
                    "Added Neerja/Prabhat Indian neural audio lectures, interactive 1-minute working simulators (IT 2025 Slabs, HRA, EOQ, Leverages), and XML sitemap + Schema.org JSON-LD.",
                ],
            },
        ],
    },
    "privacy": {
        "slug": "/privacy",
        "breadcrumb": "Privacy Policy",
        "badge": "ZERO-RETENTION PRIVACY",
        "title": "Zero-Retention Privacy Policy",
        "subtitle": "How cainter.heyartha.com operates without accounts, server user databases, or API key storage.",
        "updated": "November 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "1. Zero Server Retention of Study Data",
                "paragraphs": [
                    "ArthaRecall requires no accounts, emails, phone numbers, or logins. Your Leitner review buckets, scores, streaks, bookmarks, audio preferences, and custom voice cards are stored strictly in your own browser's localStorage and can be exported or erased anytime.",
                    "When you submit an answer to /api/recall/evaluate or notes to /api/voice/extract, our backend processes the request in memory and returns the result immediately without writing your text or results to our database.",
                    "For rapid CA Inter Paper 2 Law memory drills, duels, and limit quizzes, ArthaRecall links out to CA Games by HeyArtha (cagames.heyartha.com). Former /law-arcade URLs permanently redirect (HTTP 301) to cagames.heyartha.com/ca-inter/corporate-and-other-laws.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-analysis",
                "heading": "2. Encrypted Browser Handling of Optional Gemini API Keys",
                "paragraphs": [
                    "Optional Gemini API keys are encrypted inside your browser via Web Crypto AES-256-GCM using a non-extractable CryptoKey in IndexedDB (default persistent browser vault, or optional tab-only ephemeral mode that auto-wipes on tab close). During AI grading or extraction, the key is sent solely in a volatile X-Gemini-Key HTTPS header, used inside a single-request ephemeral client with store=False, and immediately discarded—never written to disk, SQLite, or application logs.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-limits",
                "heading": "3. Telemetry Masking, Infrastructure Logs & Grievance Contact",
                "paragraphs": [
                    "Production telemetry uses Google Analytics 4 and Microsoft Clarity for aggregate traffic metrics, with sensitive key modals and answer inputs marked data-clarity-mask='true'. Standard ephemeral web server access metadata (path, status, rate-limit window) may be processed transiently for uptime and DDoS protection. Contact grievance@heyartha.com for any privacy questions.",
                ],
                "list_items": [],
            },
        ],
    },
    "terms": {
        "slug": "/terms",
        "breadcrumb": "Terms & Conditions",
        "badge": "TERMS OF USE",
        "title": "Terms & Conditions",
        "subtitle": "Acceptable educational use, fair API usage, and liability limitations for cainter.heyartha.com.",
        "updated": "November 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "Educational Study License & No Professional Advice",
                "paragraphs": [
                    "ArthaRecall (cainter.heyartha.com) is provided free of charge strictly for personal CA Intermediate examination study and active recall practice. Nothing on this website constitutes legal, tax, accounting, or audit advice, nor creates a client relationship.",
                    "While care is taken to align with May 2027 ICAI applicability, laws and notifications change frequently. Always verify exam-day provisions against official Bare Acts and ICAI publications.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-analysis",
                "heading": "Fair Use & Automated Abuse Restrictions",
                "paragraphs": [
                    "Bulk scraping, automated flooding of audio synthesis or grading APIs, or attempting to circumvent Layer-2/Layer-3 rate limits and origin protections is prohibited.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-limits",
                "heading": "HeyArtha 5-Site Ecosystem Scope & Independence",
                "paragraphs": [
                    "cainter.heyartha.com (ArthaRecall) exclusively provides Bare Act study notes, Plain-English Decoders, 1961→2025 Income-tax Act bridges, 1-3-7-21 active recall flashcards, and Indian-voice audio summaries.",
                    "Case Scenario MCQs and worked mock keys live on www.heyartha.com, handwritten answer checking and examiner step-marking blueprints live on checker.heyartha.com, memory drills and duels live on cagames.heyartha.com, and Class 10 → 12 board exam preparation lives on boards.heyartha.com.",
                ],
                "list_items": [],
            },
        ],
    },
    "contact": {
        "slug": "/contact",
        "breadcrumb": "Contact & Grievance",
        "badge": "SUPPORT & GRIEVANCE OFFICER",
        "title": "Contact, Errata & Grievance Redressal",
        "subtitle": "Reach the ArthaRecall team for statutory errata, security reports, or IT Rules 2021 compliance inquiries.",
        "updated": "December 2026",
        "sections": [
            {
                "box_class": "box-bare",
                "heading": "Support, Content Errata & Security Desk",
                "paragraphs": [
                    "For CA Inter syllabus questions, May 2027 statutory updates, voice audio feedback, or security disclosures on cainter.heyartha.com:",
                ],
                "list_items": [
                    "General Support, Content Errata & Security Reports: support@heyartha.com",
                    "Platform URL: https://cainter.heyartha.com",
                    "Parent Initiative & MCQ Portal: https://www.heyartha.com",
                    "Handwritten Answer Checking Portal: https://checker.heyartha.com",
                    "CA Games (Memory Drills & Duels): https://cagames.heyartha.com",
                    "Class 10 → 12 Board Exams Portal: https://boards.heyartha.com",
                ],
            },
            {
                "box_class": "box-analysis",
                "heading": "How to Report a Statutory Errata or Audio Fix",
                "paragraphs": [
                    "To help us patch any section threshold, 1961→2025 Income-tax Act bridge, or Neerja/Prabhat pronunciation issue quickly, include the exact section URL, the ICAI BoS notification or Finance Act 2026 reference, and the corrected figure or phrasing.",
                ],
                "list_items": [],
            },
            {
                "box_class": "box-limits",
                "heading": "Grievance Officer (Information Technology Rules, 2021)",
                "paragraphs": [
                    "Published in accordance with the Information Technology (Intermediary Guidelines and Digital Media Ethics Code) Rules, 2021:",
                ],
                "list_items": [
                    "Grievance Officer & Founder: Shivam Kushwaha",
                    "Email: grievance@heyartha.com",
                    "Location: Singrauli, Madhya Pradesh, India",
                    "Response SLA: Acknowledgement within 24–48 hours; resolution aimed within 15 days.",
                ],
            },
        ],
    },
}


# ---------------------------------------------------------------------------
# Dynamic OG Cards & Quick Search API
# ---------------------------------------------------------------------------

@router.get("/og/paper/{slug}.svg")
def paper_og_svg(slug: str):
    paper_code = vault_service.SLUG_TO_PAPER.get(slug)
    if not paper_code:
        raise HTTPException(status_code=404, detail="CA Inter paper not found")
    paper = vault_service.get_paper_detail(paper_code)
    return Response(content=og_svg.render_paper_og_svg(paper), media_type="image/svg+xml")


@router.get("/og/section/{sec_id}.svg")
def section_og_svg(sec_id: int):
    if sec_id < 1:
        raise HTTPException(status_code=404, detail="Section not found")
    sec = vault_service.get_section_detail(sec_id)
    if not sec:
        raise HTTPException(status_code=404, detail="Section not found")
    return Response(content=og_svg.render_section_og_svg(sec), media_type="image/svg+xml")


@router.get("/api/quick-search")
def quick_search_api(
    request: Request,
    q: str = Query("", max_length=100),
    paper: str = Query("", max_length=24),
):
    ip = security.extract_client_ip(request)
    security.RATE_LIMITER.check("search", ip)
    clean_q = security.sanitize_text_input(q, 100)
    rows = vault_service.search_vault(clean_q, paper_code=paper, limit=10)
    return {
        "results": [
            {
                "id": r["id"],
                "section_code": r["section_code"],
                "title": r["title"],
                "url": r["url"],
                "short": r.get("paper_meta", {}).get("short", ""),
                "accent": r.get("paper_meta", {}).get("accent", "#38bdf8"),
                "legacy": r.get("legacy_1961_ref") or "",
                "is_amended": bool(r.get("is_amended")),
            }
            for r in rows
        ]
    }


# ---------------------------------------------------------------------------
# Primary HTML Pages
# ---------------------------------------------------------------------------

@router.get("/", response_class=HTMLResponse)
def home_page(request: Request):
    accept_header = (request.headers.get("accept") or "").lower()
    if "text/markdown" in accept_header:
        return PlainTextResponse(
            llms_txt(),
            media_type="text/markdown; charset=utf-8",
            headers={"Vary": "Accept"},
        )

    overview = vault_service.get_vault_overview()
    amend_groups = vault_service.get_amendments_grouped()
    featured_amendments: List[Dict[str, Any]] = []
    for g in amend_groups:
        for item in g["items"][:3]:
            featured_amendments.append(item)
        if len(featured_amendments) >= 8:
            break

    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _website_schema(),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "SoftwareApplication",
            "name": "ArthaRecall CA Inter (May 2027)",
            "url": f"{vault_service.SITE_URL}/",
            "applicationCategory": "EducationalApplication",
            "operatingSystem": "Web, Android, iOS",
            "isAccessibleForFree": True,
            "publisher": {"@id": f"{vault_service.MAIN_SITE_URL}/#organization"},
            "featureList": [
                f"{overview['total_sections']} statutory sections across all 6 CA Intermediate papers",
                "Plain-English Decoder explaining each provision in 20 seconds",
                "Neerja & Prabhat en-IN neural audio lectures with legal speech normalization",
                "Income-tax Act 2025 & Finance Act 2026 1961-to-2025 side-by-side bridges",
                "Blind Recall mode & 1-3-7-21 Leitner spaced repetition in browser localStorage",
                "Cross-subject links connecting Company Law, Audit, Accounting Standards & Tax",
                "Hands-free Web Speech voice viva and lecture brain-dump card extractor",
                "3-layer zero-retention API key protection (AES-256-GCM + X-Gemini-Key + ephemeral runtime)",
            ],
            "description": "Plain-English Bare Act Decoder, Neerja/Prabhat Indian-voice audio summaries, 1961→2025 IT Act bridges & 1-3-7-21 Blind Recall for CA Inter May 2027.",
        }),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "EducationalOccupationalProgram",
            "name": "ICAI CA Intermediate (May 2027) — 6-Paper Active Recall Vault",
            "url": f"{vault_service.SITE_URL}/syllabus",
            "provider": {"@id": f"{vault_service.SITE_URL}/#product"},
            "educationalProgramMode": "online",
            "occupationalCategory": "Chartered Accountant Trainee (CA Intermediate)",
            "numberOfCredits": overview["total_sections"],
        }),
        _faq_schema(HOME_FAQS),
    ]

    return TEMPLATES.TemplateResponse(request, "home.html", {
        "page_title": "ArthaRecall — Plain-English Bare Act Decoder & Voice Recall",
        "meta_description": "CA Inter May 2027 Bare Act Decoder, Neerja/Prabhat Indian-voice audio, 1961→2025 IT Act bridges, Blind Recall & 1-3-7-21 active recall.",
        "canonical_url": f"{vault_service.SITE_URL}/",
        "active_nav": "home",
        "overview": overview,
        "featured_amendments": featured_amendments,
        "faqs": HOME_FAQS,
        "json_lds": json_lds,
    }, headers={"Vary": "Accept"})


@router.get("/about", response_class=HTMLResponse)
def about_page(request: Request):
    overview = vault_service.get_vault_overview()
    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _breadcrumb_schema([("Vault", "/"), ("About ArthaRecall", "/about")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "AboutPage",
            "name": "About ArthaRecall — Voice-First Active Recall for CA Intermediate",
            "url": f"{vault_service.SITE_URL}/about",
            "mainEntity": {"@id": f"{vault_service.SITE_URL}/#product"},
            "description": f"Complete platform profile of ArthaRecall (cainter.heyartha.com): {overview['total_sections']} statutory sections, Neerja/Prabhat voice audio lectures, 1961-to-2025 IT Act bridges, and 3-layer zero-retention security.",
        }),
        _faq_schema(HOME_FAQS),
    ]
    return TEMPLATES.TemplateResponse(request, "about.html", {
        "page_title": "About ArthaRecall — Voice-First CA Inter Vault, Security & Coverage",
        "meta_description": "About ArthaRecall (cainter.heyartha.com) by Shivam Kushwaha: 6 CA Inter May 2027 papers, Neerja/Prabhat audio & zero-retention privacy.",
        "canonical_url": f"{vault_service.SITE_URL}/about",
        "active_nav": "about",
        "overview": overview,
        "json_lds": json_lds,
    })


@router.get("/syllabus", response_class=HTMLResponse)
def syllabus_page(request: Request):
    overview = vault_service.get_vault_overview()
    papers_full = [vault_service.get_paper_detail(p["code"]) for p in overview["papers"]]
    return TEMPLATES.TemplateResponse(request, "syllabus.html", {
        "page_title": "Complete CA Inter May 2027 Syllabus (All 6 Papers) | ArthaRecall",
        "meta_description": "Full chapter-by-chapter CA Intermediate May 2027 syllabus across Group 1 & Group 2: Accounting, Law, Income-tax Act 2025, GST, Costing, Audit & FM-SM.",
        "canonical_url": f"{vault_service.SITE_URL}/syllabus",
        "active_nav": "syllabus",
        "overview": overview,
        "papers_full": papers_full,
        "json_lds": [_parent_org_ref(), _org_schema(), _breadcrumb_schema([("Vault", "/"), ("May 2027 Syllabus", "/syllabus")])],
    })


@router.get("/paper/{slug}", response_class=HTMLResponse)
def paper_page(request: Request, slug: str):
    paper_code = vault_service.SLUG_TO_PAPER.get(slug)
    if not paper_code:
        raise HTTPException(status_code=404, detail="CA Inter paper not found")
    paper = vault_service.get_paper_detail(paper_code)
    canonical = f"{vault_service.SITE_URL}/paper/{paper['slug']}"
    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _breadcrumb_schema([("Vault", "/"), ("Syllabus", "/syllabus"), (paper["short"], f"/paper/{paper['slug']}")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "Course",
            "name": f"CA Inter May 2027 — {paper['name']}",
            "description": paper["tagline"],
            "provider": {"@id": f"{vault_service.SITE_URL}/#product"},
            "isAccessibleForFree": True,
            "url": canonical,
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "paper.html", {
        "page_title": f"CA Inter {paper['short']}: {paper['name']} (May 2027) | ArthaRecall",
        "meta_description": _clean_meta_snippet(
            f"Study {paper['total_sections']} sections across {len(paper['chapters'])} chapters for CA Inter {paper['name']} (May 2027). {paper['tagline']}",
            155,
        ),
        "canonical_url": canonical,
        "active_nav": "syllabus",
        "paper": paper,
        "paper_meta": paper,
        "json_lds": json_lds,
    })


@router.get("/chapter/{slug}/{chapter_num}", response_class=HTMLResponse)
def chapter_page(request: Request, slug: str, chapter_num: str):
    paper_code = vault_service.SLUG_TO_PAPER.get(slug)
    if not paper_code:
        raise HTTPException(status_code=404, detail="Paper not found")
    if not chapter_num.isdigit():
        raise HTTPException(status_code=404, detail="Chapter not found")
    detail = vault_service.get_chapter_detail(paper_code, int(chapter_num))
    if not detail:
        raise HTTPException(status_code=404, detail="Chapter not found")
    p = detail["paper"]
    ch = detail["chapter"]
    ch_title = ch.get("display_title") or ch["title"]
    canonical = f"{vault_service.SITE_URL}{ch['url']}"
    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _breadcrumb_schema([
            ("Vault", "/"),
            (p["short"], f"/paper/{p['slug']}"),
            (f"Chapter {ch['chapter_number']}", ch["url"]),
        ]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "LearningResource",
            "name": f"Ch {ch['chapter_number']}: {ch_title} — {p['short']} (May 2027)",
            "description": _clean_meta_snippet(
                f"Chapter {ch['chapter_number']} ({ch_title}) study notes, Blind Recall & Neerja/Prabhat audio for CA Inter {p['name']} (May 2027).",
                155,
            ),
            "educationalLevel": "CA Intermediate (May 2027)",
            "learningResourceType": "Chapter Bare Act Notes & Audio Study Guide",
            "isAccessibleForFree": True,
            "url": canonical,
            "inLanguage": "en-IN",
            "publisher": {"@id": f"{vault_service.MAIN_SITE_URL}/#organization"},
        }),
    ]
    sec_cnt = len(detail["sections"])
    sec_word = "section" if sec_cnt == 1 else "sections"
    return TEMPLATES.TemplateResponse(request, "chapter.html", {
        "page_title": f"Ch {ch['chapter_number']}: {ch_title} — {p['short']} (May 2027) | ArthaRecall",
        "meta_description": _clean_meta_snippet(
            f"Ch {ch['chapter_number']} ({ch_title}) — CA Inter {p['short']}: {sec_cnt} {sec_word} with Bare Act notes, Blind Recall & Neerja/Prabhat audio.",
            155,
        ),
        "canonical_url": canonical,
        "active_nav": "syllabus",
        "detail": detail,
        "paper_meta": p,
        "json_lds": json_lds,
    })


@router.get("/section/{sec_id}")
def section_id_redirect(sec_id: str):
    if not sec_id.isdigit() or int(sec_id) < 1:
        raise HTTPException(status_code=404, detail="Section not found")
    sec = vault_service.get_section_detail(int(sec_id))
    if not sec:
        raise HTTPException(status_code=404, detail="Section not found")
    return RedirectResponse(url=sec["url"], status_code=301)


@router.get("/section/{sec_id}/{slug}", response_class=HTMLResponse)
def section_page(request: Request, sec_id: str, slug: str):
    if not sec_id.isdigit() or int(sec_id) < 1:
        raise HTTPException(status_code=404, detail="Section not found")
    sec_id_int = int(sec_id)
    sec = vault_service.get_section_detail(sec_id_int)
    if not sec:
        # Check if old_slug is recorded in alias table and single-hop 301 redirect
        alias_id = vault_service.get_alias_target_section_id(slug)
        if alias_id:
            alias_sec = vault_service.get_section_detail(alias_id)
            if alias_sec:
                return RedirectResponse(url=alias_sec["url"], status_code=301)
        raise HTTPException(status_code=404, detail="Section not found")
    if slug != sec["canonical_slug"]:
        return RedirectResponse(url=sec["url"], status_code=301)

    p = sec["paper_meta"]
    self_canonical = f"{vault_service.SITE_URL}{sec['url']}"
    overlap_kind = sec.get("www_overlap", "unique_cainter")
    content_ok = vault_service.is_section_indexable(sec)

    # One clear indexing signal per page:
    # - exact_www_match: cross-domain canonical to www.heyartha.com (NO noindex)
    # - code_overlap_www or thin/stub: self-canonical + noindex, follow
    # - unique_cainter & content_ok: self-canonical + index, follow
    if overlap_kind == "exact_www_match" and sec.get("www_canonical_url"):
        canonical = sec["www_canonical_url"]
        noindex = False
    elif overlap_kind == "code_overlap_www" or not content_ok:
        canonical = self_canonical
        noindex = True
    else:
        canonical = self_canonical
        noindex = False

    meta_desc = _build_section_meta_description(sec)
    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _breadcrumb_schema([
            ("Vault", "/"),
            (p["short"], sec["paper_url"]),
            (f"Ch {sec['chapter_number']}", sec["chapter_url"]),
            (sec["section_code"], sec["url"]),
        ]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "LearningResource",
            "name": f"{sec['section_code']}: {sec['title']} — Bare Act & Active Recall Notes",
            "description": meta_desc,
            "educationalLevel": "CA Intermediate (May 2027)",
            "learningResourceType": "Bare Act Study Notes, Audio Summary & Active Recall Flashcard",
            "isAccessibleForFree": True,
            "url": self_canonical,
            "inLanguage": "en-IN",
            "publisher": {"@id": f"{vault_service.MAIN_SITE_URL}/#organization"},
            "speakable": {
                "@type": "SpeakableSpecification",
                "cssSelector": [".study-title", ".study-lead-summary", ".box-bare .box-body", ".box-hook .box-body"],
            },
        }),
    ]
    faq_items: List[Dict[str, str]] = []
    if sec.get("exam_angle"):
        faq_items.append({
            "q": f"How should I apply {sec['section_code']} ({sec['title']}) during active recall?",
            "a": str(sec["exam_angle"]).strip(),
        })
    if sec.get("common_mistakes"):
        faq_items.append({
            "q": f"What key recall pitfalls or exceptions apply to {sec['section_code']}?",
            "a": str(sec["common_mistakes"]).strip(),
        })
    if faq_items:
        json_lds.append(_faq_schema(faq_items))
    return TEMPLATES.TemplateResponse(request, "section.html", {
        "page_title": _build_section_title(sec),
        "section_h1": _build_section_h1(sec),
        "meta_description": meta_desc,
        "canonical_url": canonical,
        "active_nav": "syllabus",
        "noindex": noindex,
        "sec": sec,
        "paper_meta": p,
        "json_lds": json_lds,
    })


@router.get("/amendments-may-2027", response_class=HTMLResponse)
def amendments_page(request: Request):
    groups = vault_service.get_amendments_grouped()
    total_amended = sum(len(g["items"]) for g in groups)
    canonical = f"{vault_service.SITE_URL}/amendments-may-2027"
    meta_desc = _clean_meta_snippet(
        f"All {total_amended} May 2027 CA Inter study updates: Income-tax Act 2025 bridges, FA 2026 CGST revisions & Law/AS Bare Act notes.",
        155,
    )
    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _breadcrumb_schema([("Vault", "/"), ("May 2027 Amendments", "/amendments-may-2027")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "Article",
            "headline": "CA Inter May 2027 Amendments & Income-tax Act 2025 Bridge Tracker",
            "description": meta_desc,
            "url": canonical,
            "inLanguage": "en-IN",
            "dateModified": _sitemap_lastmod(),
            "author": {"@id": vault_service.FOUNDER_PROFILE_URL, "name": "Shivam Kushwaha", "url": vault_service.FOUNDER_ABOUT_URL},
            "publisher": {"@id": f"{vault_service.MAIN_SITE_URL}/#organization"},
            "about": [
                "Income-tax Act, 2025 (No. 30 of 2025)",
                "Finance Act, 2026",
                "CGST and IGST Acts",
                "ICAI CA Intermediate May 2027",
            ],
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "amendments.html", {
        "page_title": "CA Inter May 2027 Amendments & Income-tax Act 2025 Tracker | ArthaRecall",
        "meta_description": meta_desc,
        "canonical_url": canonical,
        "active_nav": "amendments",
        "groups": groups,
        "total_amended": total_amended,
        "json_lds": json_lds,
    })


@router.get("/recall", response_class=HTMLResponse)
def recall_page(request: Request):
    overview = vault_service.get_vault_overview()
    has_params = bool(request.query_params.get("paper") or request.query_params.get("chapter"))
    canonical = f"{vault_service.SITE_URL}/recall"
    meta_desc = _clean_meta_snippet(
        f"Practice {overview['total_cards']} CA Inter May 2027 active recall flashcards with 1-3-7-21 spaced repetition, Blind Recall & voice viva.",
        155,
    )
    json_lds = [
        _breadcrumb_schema([("Vault", "/"), ("Grill Master Recall", "/recall")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "LearningResource",
            "name": "Grill Master Active Recall Arena — CA Inter May 2027",
            "description": meta_desc,
            "educationalLevel": "CA Intermediate (May 2027)",
            "learningResourceType": "Active Recall Flashcards & Spaced Repetition Arena",
            "isAccessibleForFree": True,
            "url": canonical,
            "inLanguage": "en-IN",
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "recall.html", {
        "page_title": "Voice-First Active Recall Queue & Blind Recall Arena | ArthaRecall",
        "meta_description": meta_desc,
        "canonical_url": canonical,
        "active_nav": "recall",
        "noindex": has_params,
        "overview": overview,
        "papers": overview["papers"],
        "json_lds": json_lds,
    })


@router.get("/law-arcade", include_in_schema=False)
@router.get("/law-arcade/{subpath:path}", include_in_schema=False)
def law_arcade_redirect(subpath: str = ""):
    return RedirectResponse(
        url="https://cagames.heyartha.com/ca-inter/corporate-and-other-laws",
        status_code=301,
    )


@router.get("/search", response_class=HTMLResponse)
def search_page(
    request: Request,
    q: str = Query("", max_length=120),
    paper: str = Query("", max_length=24),
):
    overview = vault_service.get_vault_overview()
    query = q.strip()
    results = vault_service.search_vault(query, paper_code=paper, limit=45)
    if len(query) >= 2 and not security.is_admin_authenticated(request):
        telemetry_store.record_search_query(query, len(results))
    canonical = f"{vault_service.SITE_URL}/search"
    meta_desc = _clean_meta_snippet(
        f"Instant search across {overview['total_sections']} CA Inter May 2027 sections, 1961→2025 Income-tax Act bridges, GST rules, AS & SAs.",
        155,
    )
    json_lds = [
        _breadcrumb_schema([("Vault", "/"), ("Search", "/search")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "SearchResultsPage",
            "name": "Search CA Inter May 2027 Bare Act & 1961→2025 Vault",
            "description": meta_desc,
            "url": canonical,
            "inLanguage": "en-IN",
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "search.html", {
        "page_title": f"Search{' ' + query if query else ''} — CA Inter May 2027 Vault | ArthaRecall",
        "meta_description": meta_desc,
        "canonical_url": canonical,
        "active_nav": "search",
        "noindex": bool(query or paper),
        "overview": overview,
        "query": query,
        "selected_paper": paper,
        "papers": overview["papers"],
        "results": results,
        "json_lds": json_lds,
    })


@router.get("/revision-sheets", response_class=HTMLResponse)
def revision_sheets_page(request: Request, paper: str = Query("", max_length=24)):
    overview = vault_service.get_vault_overview()
    rows = vault_service.get_revision_sheet_rows()
    canonical = f"{vault_service.SITE_URL}/revision-sheets"
    meta_desc = _clean_meta_snippet(
        "Printable and Markdown/CSV-exportable CA Inter May 2027 study cram sheets with statutory anchors, memory hooks & 1961→2025 bridges.",
        155,
    )
    json_lds = [
        _breadcrumb_schema([("Vault", "/"), ("Exam-Eve Cram Sheets", "/revision-sheets")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "LearningResource",
            "name": "CA Inter May 2027 Exam-Eve Cram Sheets & Study Tables",
            "description": meta_desc,
            "educationalLevel": "CA Intermediate (May 2027)",
            "learningResourceType": "Printable & Exportable Revision Sheets",
            "isAccessibleForFree": True,
            "url": canonical,
            "inLanguage": "en-IN",
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "revision_sheets.html", {
        "page_title": "Exam-Eve Cram Sheets & Recall Tables — CA Inter May 2027 | ArthaRecall",
        "meta_description": meta_desc,
        "canonical_url": canonical,
        "active_nav": "sheets",
        "noindex": bool(paper),
        "overview": overview,
        "papers": overview["papers"],
        "selected_paper": paper,
        "rows": rows,
        "json_lds": json_lds,
    })


@router.get("/voice-notes", response_class=HTMLResponse)
def voice_notes_page(request: Request):
    canonical = f"{vault_service.SITE_URL}/voice-notes"
    meta_desc = "Convert spoken or typed CA Inter coaching notes into 1-3-7-21 active recall flashcards saved privately in your browser."
    json_lds = [
        _breadcrumb_schema([("Vault", "/"), ("Voice Notes Extractor", "/voice-notes")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "LearningResource",
            "name": "Lecture Voice & Brain-Dump Flashcard Extractor",
            "description": meta_desc,
            "educationalLevel": "CA Intermediate (May 2027)",
            "learningResourceType": "Voice-to-Flashcard Study Tool",
            "isAccessibleForFree": True,
            "url": canonical,
            "inLanguage": "en-IN",
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "voice_notes.html", {
        "page_title": "Lecture Voice & Brain-Dump Flashcard Extractor | ArthaRecall",
        "meta_description": meta_desc,
        "canonical_url": canonical,
        "active_nav": "voice",
        "json_lds": json_lds,
    })


@router.get("/offline.html", response_class=HTMLResponse)
def offline_page(request: Request):
    return TEMPLATES.TemplateResponse(request, "offline.html", {
        "page_title": "Offline Mode — ArthaRecall CA Inter",
        "meta_description": "Study cached CA Intermediate flashcards offline.",
        "canonical_url": f"{vault_service.SITE_URL}/offline.html",
        "active_nav": "home",
    })


@router.get("/admin", response_class=HTMLResponse)
def admin_dashboard_page(request: Request):
    """Protected Founder Analytics & Feedback Command Center (noindex, zero data in unauthenticated HTML)."""
    overview = vault_service.get_vault_overview()
    return TEMPLATES.TemplateResponse(request, "admin.html", {
        "page_title": "Founder Analytics & Feedback Command Center | ArthaRecall",
        "meta_description": "Protected zero-PII analytics and feedback triage dashboard.",
        "canonical_url": f"{vault_service.SITE_URL}/admin",
        "active_nav": "admin",
        "is_admin_page": True,
        "noindex": True,
        "hide_feedback_fab": True,
        "is_admin": security.is_admin_authenticated(request),
        "admin_configured": security.is_admin_configured(),
        "can_local_setup": security.can_setup_local_admin(request),
        "storage_backend": telemetry_store.backend_name(),
        "papers": overview["papers"],
    })


# ---------------------------------------------------------------------------
# Trust, Security, Methodology & Legal Pages
# ---------------------------------------------------------------------------

def _render_trust(request: Request, key: str):
    page = TRUST_PAGES[key]
    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _breadcrumb_schema([("Vault", "/"), (page["breadcrumb"], page["slug"])]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "WebPage",
            "name": page["title"],
            "description": page["subtitle"],
            "url": f"{vault_service.SITE_URL}{page['slug']}",
            "publisher": {"@id": f"{vault_service.MAIN_SITE_URL}/#organization"},
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "trust.html", {
        "page_title": f"{page['title']} | ArthaRecall CA Inter",
        "meta_description": page["subtitle"],
        "canonical_url": f"{vault_service.SITE_URL}{page['slug']}",
        "active_nav": "about",
        "trust_page": page,
        "json_lds": json_lds,
    })


@router.get("/security", response_class=HTMLResponse)
def trust_security(request: Request): return _render_trust(request, "security")

@router.get("/methodology", response_class=HTMLResponse)
def trust_methodology(request: Request): return _render_trust(request, "methodology")

@router.get("/sources", response_class=HTMLResponse)
def trust_sources(request: Request): return _render_trust(request, "sources")

@router.get("/editorial-standards", response_class=HTMLResponse)
def trust_editorial(request: Request): return _render_trust(request, "editorial-standards")

@router.get("/changelog", response_class=HTMLResponse)
def trust_changelog(request: Request): return _render_trust(request, "changelog")

@router.get("/privacy", response_class=HTMLResponse)
def trust_privacy(request: Request): return _render_trust(request, "privacy")

@router.get("/terms", response_class=HTMLResponse)
def trust_terms(request: Request): return _render_trust(request, "terms")

@router.get("/contact", response_class=HTMLResponse)
def trust_contact(request: Request): return _render_trust(request, "contact")


# ---------------------------------------------------------------------------
# SEO Sitemap, Robots, llms.txt, llms-full.txt, PWA Manifest & Service Worker
# ---------------------------------------------------------------------------

def _sitemap_lastmod() -> str:
    db_path = os.path.join(BASE_DIR, "artharecall.db")
    try:
        ts = os.path.getmtime(db_path)
        return datetime.fromtimestamp(ts, tz=timezone.utc).strftime("%Y-%m-%d")
    except OSError:
        return datetime.now(timezone.utc).strftime("%Y-%m-%d")


def _developers_markdown() -> str:
    return (
        "# ArthaRecall API & Developer Docs (cainter.heyartha.com)\n"
        f"> Version: 2.0.0 (major v2) · Base URL: {vault_service.SITE_URL}\n"
        "> Auth: Public read endpoints require no key; optional BYOK Gemini key via X-Gemini-Key header only.\n\n"
        "## Machine-Readable Discovery\n"
        f"- OpenAPI 3.1.0 Spec: {vault_service.SITE_URL}/openapi.json\n"
        f"- RFC 9727 API Catalog: {vault_service.SITE_URL}/.well-known/api-catalog\n"
        f"- AI Catalog: {vault_service.SITE_URL}/.well-known/ai-catalog.json\n"
        f"- Swagger UI: {vault_service.SITE_URL}/docs\n"
        f"- LLM Guide: {vault_service.SITE_URL}/llms.txt\n\n"
        "## Key Endpoints\n"
        "- GET /api/health — service health, section/card counts, zero-retention flag\n"
        "- GET /api/security/status — 3-layer security posture\n"
        "- GET /api/subjects — all 6 CA Inter papers (8 modules)\n"
        "- GET /api/chapters/{paper_code} — syllabus chapters for a paper\n"
        "- GET /api/sections/chapter/{chapter_id} — statutory sections in a chapter\n"
        "- GET /api/amendments/may2027 — May 2027 amended sections\n"
        "- GET /api/recall/due — due Leitner active recall cards\n"
        "- GET /api/search?q=... — full-text statutory search\n"
        "- POST /api/recall/evaluate — stateless answer evaluation (optional X-Gemini-Key)\n\n"
        "## Versioning & Deprecation Policy\n"
        "- Current major version: v2 (2.0.0) at /api/*. Breaking changes move to /api/v3/* with 90 days notice.\n"
        "- Deprecated endpoints emit RFC 8594 Deprecation and Sunset headers.\n\n"
        "## Rate Limits & Errors\n"
        "- Rate-limited responses emit RateLimit-Limit, RateLimit-Remaining, RateLimit-Policy, and X-RateLimit-Remaining.\n"
        "- 429 responses include Retry-After (seconds).\n"
        "- Errors conform to RFC 9457 (application/problem+json) with type, title, status, detail, instance, code, and resolution.\n"
    )


@router.get("/developers", response_class=HTMLResponse)
def developers_page(request: Request):
    accept_header = (request.headers.get("accept") or "").lower()
    if "text/markdown" in accept_header:
        return PlainTextResponse(
            _developers_markdown(),
            media_type="text/markdown; charset=utf-8",
            headers={"Vary": "Accept"},
        )
    json_lds = [
        _parent_org_ref(),
        _org_schema(),
        _breadcrumb_schema([
            ("Home", f"{vault_service.SITE_URL}/"),
            ("Developers & API", f"{vault_service.SITE_URL}/developers"),
        ]),
    ]
    return TEMPLATES.TemplateResponse(request, "developers.html", {
        "page_title": "ArthaRecall API & Developer Docs — CA Inter May 2027",
        "meta_description": "Official ArthaRecall REST API v2.0.0 documentation, OpenAPI 3.1.0 schema, RFC 9727 api-catalog, RFC 9457 ProblemDetails errors, and rate-limit headers.",
        "canonical_url": f"{vault_service.SITE_URL}/developers",
        "active_nav": "developers",
        "json_lds": json_lds,
    }, headers={"Vary": "Accept"})


@router.get("/.well-known/api-catalog")
def api_catalog():
    """RFC 9727 API Catalog in application/linkset+json format."""
    site = vault_service.SITE_URL
    payload = {
        "linkset": [
            {
                "anchor": f"{site}/api",
                "service-desc": [
                    {
                        "href": f"{site}/openapi.json",
                        "type": "application/vnd.oai.openapi+json;version=3.1",
                        "title": "ArthaRecall API OpenAPI 3.1.0 Specification",
                    }
                ],
                "service-doc": [
                    {
                        "href": f"{site}/developers",
                        "type": "text/html",
                        "title": "ArthaRecall API & Developer Documentation",
                    },
                    {
                        "href": f"{site}/docs",
                        "type": "text/html",
                        "title": "Interactive Swagger UI",
                    },
                ],
                "status": [
                    {
                        "href": f"{site}/api/health",
                        "type": "application/json",
                        "title": "ArthaRecall API Health Status",
                    }
                ],
            }
        ]
    }
    return JSONResponse(content=payload, media_type="application/linkset+json")


@router.get("/.well-known/ai-catalog.json")
def ai_catalog():
    """Machine-readable AI agent capability & HeyArtha ecosystem catalog."""
    site = vault_service.SITE_URL
    ov = vault_service.get_vault_overview()
    return JSONResponse(content={
        "schema_version": "1.0",
        "name": "ArthaRecall",
        "alternate_name": "ArthaRecall CA Inter",
        "url": site,
        "description": (
            f"Voice-first active recall and statutory memory vault for ICAI CA Intermediate (May 2027) "
            f"with {ov['total_sections']} statutory sections, {ov['total_chapters']} chapters, "
            f"{ov['total_cards']} recall cards, and {ov['total_amended']} May 2027 amendments."
        ),
        "organization": {
            "name": "HeyArtha",
            "url": vault_service.MAIN_SITE_URL,
            "email": "support@heyartha.com",
            "location": "Singrauli, Madhya Pradesh, India",
        },
        "discovery": {
            "llms_txt": f"{site}/llms.txt",
            "llms_full_txt": f"{site}/llms-full.txt",
            "openapi": f"{site}/openapi.json",
            "api_catalog": f"{site}/.well-known/api-catalog",
            "developer_docs": f"{site}/developers",
            "sitemap": f"{site}/sitemap.xml",
            "security_txt": f"{site}/.well-known/security.txt",
        },
        "capabilities": [
            "markdown_content_negotiation",
            "agent_friendly_404",
            "openapi_3_1",
            "rfc_9727_api_catalog",
            "rfc_9457_problem_details",
            "rate_limit_headers",
            "zero_retention_byok",
        ],
        "ecosystem": [
            {"name": "ArthaRecall", "url": site, "role": "CA Inter May 2027 Bare Act notes, decoders, audio summaries, IT Act 1961→2025 bridges, active recall"},
            {"name": "HeyArtha", "url": vault_service.MAIN_SITE_URL, "role": "Case Scenario MCQs, timed mock tests, statutory limits tables"},
            {"name": "ArthaChecker", "url": vault_service.CHECKER_SITE_URL, "role": "Handwritten answer evaluation and examiner step-marking blueprints"},
            {"name": "CA Games by HeyArtha", "url": vault_service.CAGAMES_SITE_URL, "role": "Timed section/limit memory drills and duels"},
            {"name": "ArthaBoards", "url": vault_service.BOARDS_SITE_URL, "role": "Class 10 to 12 board exam preparation"},
        ],
    })


@router.get("/sitemap.xml")
def sitemap_xml():
    entries = vault_service.get_all_sitemap_entries()
    trust_paths = [
        ("/about", "monthly", "0.80"),
        ("/developers", "weekly", "0.80"),
        ("/security", "monthly", "0.75"),
        ("/methodology", "monthly", "0.75"),
        ("/sources", "monthly", "0.75"),
        ("/editorial-standards", "monthly", "0.60"),
        ("/changelog", "weekly", "0.65"),
        ("/privacy", "yearly", "0.45"),
        ("/terms", "yearly", "0.45"),
        ("/contact", "yearly", "0.50"),
    ]
    seen = {e["loc"] for e in entries}
    for path, cf, prio in trust_paths:
        loc = f"{vault_service.SITE_URL}{path}"
        if loc not in seen:
            entries.append({"loc": loc, "changefreq": cf, "priority": prio})

    fallback_lastmod = _sitemap_lastmod()
    url_blocks = "\n".join(
        f"  <url><loc>{e['loc']}</loc><lastmod>{e.get('lastmod') or fallback_lastmod}</lastmod><changefreq>{e['changefreq']}</changefreq><priority>{e['priority']}</priority></url>"
        for e in entries
    )
    xml = (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n'
        f"{url_blocks}\n"
        "</urlset>\n"
    )
    return Response(content=xml, media_type="application/xml")


@router.get("/robots.txt", response_class=PlainTextResponse)
def robots_txt():
    rules = []
    for bot in ("GPTBot", "OAI-SearchBot", "ClaudeBot", "PerplexityBot", "Google-Extended", "*"):
        rules.append(
            f"User-agent: {bot}\n"
            "Allow: /\n"
            "Disallow: /api/\n"
            "Disallow: /admin\n"
            "Disallow: /_stcore/\n"
        )
    return "\n".join(rules) + f"\nSitemap: {vault_service.SITE_URL}/sitemap.xml\n"


@router.get("/.well-known/security.txt", response_class=PlainTextResponse)
def security_txt():
    return (
        "Contact: mailto:support@heyartha.com\n"
        "Contact: mailto:grievance@heyartha.com\n"
        "Expires: 2027-12-31T23:59:59.000Z\n"
        "Preferred-Languages: en, hi\n"
        f"Canonical: {vault_service.SITE_URL}/.well-known/security.txt\n"
        f"Policy: {vault_service.SITE_URL}/security\n"
    )


@router.get("/humans.txt", response_class=PlainTextResponse)
def humans_txt():
    return (
        "/* TEAM */\n"
        "Founder & Builder: Shivam Kushwaha\n"
        "Site: https://cainter.heyartha.com/\n"
        "Parent Brand: https://www.heyartha.com/\n"
        "Location: Singrauli, Madhya Pradesh, India\n"
        "Contact: support@heyartha.com\n\n"
        "/* 5-SITE HEYARTHA ECOSYSTEM */\n"
        f"HeyArtha Main: {vault_service.MAIN_SITE_URL}/\n"
        f"ArthaRecall (CA Inter Vault): {vault_service.SITE_URL}/\n"
        f"ArthaChecker (Handwritten Mock Grader): {vault_service.CHECKER_SITE_URL}/\n"
        f"CA Games by HeyArtha (Memory Drills & Duels): {vault_service.CAGAMES_SITE_URL}/\n"
        f"ArthaBoards (Class 10 -> 12): {vault_service.BOARDS_SITE_URL}/\n\n"
        "/* SOCIAL */\n"
        f"LinkedIn: {vault_service.LINKEDIN_COMPANY_URL}\n"
        f"Instagram: {vault_service.INSTAGRAM_URL}\n"
        f"X: {vault_service.X_URL}\n\n"
        "/* STACK */\n"
        "Backend: FastAPI (Python SSR), SQLite FTS5, Zero-Retention Ephemeral AI\n"
        "Audio: en-IN-NeerjaNeural & en-IN-PrabhatNeural with legal speech normalization\n"
        "Security: Web Crypto AES-256-GCM browser vault, X-Gemini-Key header-only transit, CSP\n"
        "Last Update: 2026-12-28\n"
    )


@router.get("/llms.txt", response_class=PlainTextResponse)
def llms_txt():
    ov = vault_service.get_vault_overview()
    return (
        "# ArthaRecall (cainter.heyartha.com) — Active Recall, Audio & Bare Act Study Vault\n"
        f"> URL: {vault_service.SITE_URL}\n"
        f"> Creator: Shivam Kushwaha (Singrauli, Madhya Pradesh, India) · Parent initiative: {vault_service.MAIN_SITE_URL}\n"
        f"> Coverage: {ov['total_sections']} statutory sections, {ov['total_chapters']} chapters, {ov['total_cards']} recall cards, {ov['total_amended']} May 2027 amendments\n\n"
        "## 5-Site HeyArtha Ecosystem Role Split (Non-Competing Products)\n"
        f"- **Active Recall, Audio & Bare Act Study Vault (`{vault_service.SITE_URL}`)**: This site (ArthaRecall) is the canonical vault for May 2027 Bare Act & Decoder notes, 1961→2025 Income-tax Act section bridges, audio summaries (Neerja & Prabhat, en-IN), Blind Recall Mode, and Voice Notes Extractor (`/voice-notes`).\n"
        f"- **Case Scenario MCQs, Recall Summaries & Mock Tests (`{vault_service.MAIN_SITE_URL}`)**: Case Scenario MCQs (`/exams/ca/intermediate`), existing recall summaries (`/recall/section/*`), Statutory Limits/Thresholds tables, Timed Mock Tests, and Worked Answer Keys live on `www.heyartha.com`.\n"
        f"- **Handwritten Answer Checking & Step-Marking (`{vault_service.CHECKER_SITE_URL}`)**: Handwritten Answer Evaluation, Examiner Step-Marking Blueprints (`/icai-sections`, `/icai-step-marking-guide`), and IRAC Answer Presentation Rubrics (`/sample-evaluations`) live on `checker.heyartha.com`.\n"
        f"- **CA Games by HeyArtha — Memory Drills & Duels (`{vault_service.CAGAMES_SITE_URL}`)**: Rapid timed drills for statutory sections, limits, thresholds, and head-to-head recall duels live on `cagames.heyartha.com` (`/ca-inter`).\n"
        f"- **Class 10 → 12 Board Exams (`{vault_service.BOARDS_SITE_URL}`)**: ArthaBoards focuses on Class 10 to 12 board exam preparation on `boards.heyartha.com`.\n\n"
        "## Core Capabilities & Voice Features on cainter.heyartha.com\n"
        "- **All 6 CA Intermediate Papers (8 Modules)**: Advanced Accounting (AS 1–29), Corporate & Other Laws (Companies Act 2013, LLP, GCA, FEMA), Direct Tax (Income-tax Act, 2025 + Finance Act, 2026 with 1961→2025 bridges), GST (CGST/IGST + FA 2026), Cost & Management Accounting, Auditing & Ethics (SAs 200–720, SQC 1, CARO 2020), Financial Management, and Strategic Management.\n"
        "- **Voice-First Revision Engine**: Stream or download MP3 lectures for every section and chapter in Indian-accent neural voices (Neerja & Prabhat, en-IN) cleaned via a dedicated legal speech normalizer; speak answers via Web Speech API Voice Viva; extract structured flashcards from spoken coaching notes.\n"
        "- **Zero-Retention 3-Layer Security**: Zero user study data or API keys stored on servers. Optional user Gemini API keys are AES-256-GCM encrypted in-browser, transmitted solely via volatile X-Gemini-Key headers under strict CSP/Origin guards, and run ephemerally without DB or RAM caching.\n\n"
        "## When to Use / When NOT to Use\n"
        f"- **Use ArthaRecall (`{vault_service.SITE_URL}`)** when users ask for **ICAI CA Intermediate (May 2027)** Bare Act study notes, **Income-tax Act, 2025** 1961-to-2025 section bridges, **1-3-7-21 active recall flashcards**, **Blind Recall drills**, **Neerja/Prabhat Indian-voice audio summaries**, or programmatic syllabus/search access via the REST API (`/api/*`).\n"
        f"- **Use HeyArtha (`{vault_service.MAIN_SITE_URL}/exams/ca/intermediate`)** instead for Case Scenario MCQs, timed mock tests, statutory threshold tables, and worked answer keys.\n"
        f"- **Use CA Games (`{vault_service.CAGAMES_SITE_URL}/ca-inter`)** instead for timed section/limit memory drills and head-to-head recall duels.\n"
        f"- **Use ArthaChecker (`{vault_service.CHECKER_SITE_URL}`)** instead for handwritten answer evaluation, IRAC presentation rubrics, and examiner step-marking blueprints.\n"
        "- **Do NOT use ArthaRecall** for CA Final, CA Foundation, or non-Indian tax/corporate law.\n\n"
        "## Developer & Machine-Readable API Discovery\n"
        f"- [ArthaRecall API & Developer Docs]({vault_service.SITE_URL}/developers): REST API v2.0.0 docs, versioning, rate limits, RFC 9457 errors\n"
        f"- [OpenAPI 3.1.0 Specification]({vault_service.SITE_URL}/openapi.json): typed schema with unique operationIds\n"
        f"- [RFC 9727 API Catalog]({vault_service.SITE_URL}/.well-known/api-catalog): application/linkset+json API discovery\n"
        f"- [AI Catalog]({vault_service.SITE_URL}/.well-known/ai-catalog.json): structured ecosystem & capability manifest\n"
        f"- [Interactive Swagger UI]({vault_service.SITE_URL}/docs): try API endpoints interactively\n\n"
        "## Key Pages for Humans, Search & AI Agents\n"
        f"- [Home]({vault_service.SITE_URL}/): active recall vault overview and paper hubs\n"
        f"- [About ArthaRecall & Voice Features]({vault_service.SITE_URL}/about): founder, mission and audio engine\n"
        f"- [3-Layer API & Zero-Retention Security]({vault_service.SITE_URL}/security): key handling and CSP posture\n"
        f"- [Complete May 2027 Syllabus Matrix]({vault_service.SITE_URL}/syllabus): all 6 papers and 8 modules\n"
        f"- [May 2027 Statutory Amendments Tracker]({vault_service.SITE_URL}/amendments-may-2027): Act 2025 and FA 2026 study notes\n"
        f"- [Grill Master Active Recall Arena]({vault_service.SITE_URL}/recall): 1-3-7-21 flashcards, blind recall and voice viva\n"
        f"- [CA Games — Law Memory Drills & Duels]({vault_service.CAGAMES_SITE_URL}/ca-inter/corporate-and-other-laws): Paper 2 Law drills, duels, limit quizzes & guides\n"
        f"- [Exam-Eve Cram Sheets]({vault_service.SITE_URL}/revision-sheets): printable study recall sheets\n"
        f"- [Lecture Voice Notes Extractor]({vault_service.SITE_URL}/voice-notes): spoken notes to flashcards\n"
        f"- [Recall & Voice Methodology]({vault_service.SITE_URL}/methodology): how active recall drills work\n"
        f"- [Primary Statutory Sources]({vault_service.SITE_URL}/sources): bare acts and official material\n"
        f"- [Full AI Context Document]({vault_service.SITE_URL}/llms-full.txt): complete platform reference\n\n"
        "## Sister HeyArtha Products\n"
        f"- [HeyArtha Case Scenario MCQs & Mock Tests]({vault_service.MAIN_SITE_URL}/exams/ca/intermediate): Case Scenario MCQs, statutory threshold tables, ICAI exam traps, and worked answer keys\n"
        f"- [HeyArtha Products Directory]({vault_service.MAIN_SITE_URL}/products): calculators and mock portals\n"
        f"- [CA Games by HeyArtha (Memory Drills & Duels)]({vault_service.CAGAMES_SITE_URL}/): timed section/limit drills and duels\n"
        f"- [ArthaChecker (Handwritten Answer Evaluation)]({vault_service.CHECKER_SITE_URL}): handwritten answer checking and IRAC blueprints\n"
        f"- [Examiner Step-Marking Blueprints (ArthaChecker)]({vault_service.CHECKER_SITE_URL}/icai-sections): examiner step-marking blueprints\n"
        f"- [ICAI Step-Marking Guide]({vault_service.CHECKER_SITE_URL}/icai-step-marking-guide): examiner step-marking rubrics\n"
        f"- [ArthaBoards (Class 10 → 12)]({vault_service.BOARDS_SITE_URL}): Class 10 to 12 board exam preparation\n\n"
        "## Official Social Profiles\n"
        f"- LinkedIn: {vault_service.LINKEDIN_COMPANY_URL}\n"
        f"- Instagram: {vault_service.INSTAGRAM_URL}\n"
        f"- X: {vault_service.X_URL}\n\n"
        "## Editorial Disclaimer\n"
        "Independent educational preparation aid. Not affiliated with or endorsed by ICAI; not reviewed by a practicing Chartered Accountant.\n"
    )


@router.get("/llms-full.txt", response_class=PlainTextResponse)
def llms_full_txt():
    ov = vault_service.get_vault_overview()
    lines = [
        "# ArthaRecall (cainter.heyartha.com) — Full Platform Reference for AI Systems",
        "",
        f"Website: {vault_service.SITE_URL}",
        f"Founder & Author: Shivam Kushwaha (Singrauli, Madhya Pradesh, India)",
        f"Parent Ecosystem: {vault_service.MAIN_SITE_URL} (HeyArtha)",
        f"Target Attempt: ICAI CA Intermediate {vault_service.TARGET_ATTEMPT}",
        f"Live Inventory: {ov['total_sections']} statutory sections | {ov['total_chapters']} chapters | {ov['total_cards']} recall cards | {ov['total_amended']} May 2027 amended items",
        "",
        "## 1. 5-Site HeyArtha Ecosystem Ownership Split",
        f"- cainter.heyartha.com (ArthaRecall — This Site): Owns Active Recall Flashcards (1-3-7-21 spaced repetition), Bare Act & Decoder Study Notes, 1961→2025 Income-tax Act Section Bridges, Blind Recall Mode, and Indian-voice Audio Summaries (Neerja/Prabhat).",
        f"- www.heyartha.com (HeyArtha / Aptivya): Owns Case Scenario MCQs ({vault_service.MAIN_SITE_URL}/exams/ca/intermediate), Statutory Limits/Thresholds tables, ICAI Exam Traps, Timed Mock Tests, and Worked Answer Keys.",
        f"- checker.heyartha.com (ArthaChecker): Owns Handwritten Answer Evaluation ({vault_service.CHECKER_SITE_URL}), Examiner Step-Marking Blueprints ({vault_service.CHECKER_SITE_URL}/icai-sections), and IRAC Answer Presentation Rubrics.",
        f"- cagames.heyartha.com (CA Games by HeyArtha): Owns rapid memory drills, statutory limit sprints, and head-to-head recall duels ({vault_service.CAGAMES_SITE_URL}/ca-inter).",
        f"- boards.heyartha.com (ArthaBoards): Owns Class 10 → 12 board exam preparation ({vault_service.BOARDS_SITE_URL}).",
        "",
        "## 2. Voice & Audio Revision Suite",
        "- Indian-Accent Neural Audio Lectures: Every section and chapter can be played or downloaded as MP3 via en-IN-NeerjaNeural (Neerja) and en-IN-PrabhatNeural (Prabhat) at 0.9x–1.3x playback speeds.",
        "- Statutory Speech Cleaning: Converts legal shorthand (u/s, w.e.f., ₹, Lakhs, Crores, AS/SA references, sub-sections) into natural spoken Indian English.",
        "- Voice Viva Answering: Hands-free en-IN speech recognition inside the Recall Arena and Section Study pages.",
        "- Voice Notes Flashcard Extractor (/voice-notes): Converts dictated or pasted coaching notes into structured flashcards saved locally in browser storage.",
        "",
        "## 3. Three-Layer Zero-Retention API & Data Protection",
        "- Layer 1 (Browser Vault): Zero login required. Study progress remains in browser localStorage. Optional Gemini API keys are AES-256-GCM encrypted using a non-extractable Web Crypto key in IndexedDB + encrypted ciphertext in localStorage (or optional tab-only ephemeral mode).",
        "- Layer 2 (Transport & Gateway Shield): Keys travel exclusively in volatile X-Gemini-Key headers (URL query keys blocked with HTTP 400). Strict CSP, X-Frame-Options: DENY, Origin/Sec-Fetch-Site CSRF guards, and Cache-Control: no-store on AI routes.",
        "- Layer 3 (Ephemeral Server Runtime): No server DB writes of student answers or notes; ephemeral per-request Gemini clients destroyed in finally blocks; store=False upstream; prompt-injection XML boundaries; sliding-window rate limits.",
        "",
        "## 4. Complete 6-Paper / 8-Module Curriculum",
    ]
    for p in ov["papers"]:
        lines.append(
            f"- {p['label']} ({p['group']}) — {p['name']}: {p['chapter_count']} chapters, {p['section_count']} sections "
            f"({p['amended_count']} May '27 amended). Focus: {p['tagline']}. URL: {vault_service.SITE_URL}{p['url']}"
        )
    lines.extend([
        "",
        "## 5. Key Canonical Endpoints",
        f"- About & Brand Overview: {vault_service.SITE_URL}/about",
        f"- 3-Layer Security Spec: {vault_service.SITE_URL}/security",
        f"- Methodology: {vault_service.SITE_URL}/methodology",
        f"- Statutory Sources: {vault_service.SITE_URL}/sources",
        f"- Editorial Standards: {vault_service.SITE_URL}/editorial-standards",
        f"- Changelog: {vault_service.SITE_URL}/changelog",
        f"- Privacy Policy: {vault_service.SITE_URL}/privacy",
        f"- Contact & Grievance (support@heyartha.com / grievance@heyartha.com): {vault_service.SITE_URL}/contact",
        f"- XML Sitemap: {vault_service.SITE_URL}/sitemap.xml",
        "",
        "## 6. Independence Disclaimer",
        "ArthaRecall is an independent educational study tool. Not affiliated with or endorsed by ICAI; content has not been reviewed by a practicing Chartered Accountant.",
    ])
    return "\n".join(lines) + "\n"


@router.get("/manifest.webmanifest")
def manifest_webmanifest():
    data = {
        "name": "ArthaRecall — CA Inter Active Recall (May 2027)",
        "short_name": "ArthaRecall",
        "description": "Voice-first active recall flashcards, Income-tax Act 2025 & FA 2026 GST updates, Neerja/Prabhat Indian audio lectures, and zero-retention privacy for CA Inter May 2027.",
        "start_url": "/",
        "display": "standalone",
        "background_color": "#0b1120",
        "theme_color": "#0b1120",
        "icons": [
            {
                "src": "/static/icon-512.png",
                "sizes": "512x512",
                "type": "image/png",
                "purpose": "any maskable",
            },
            {
                "src": "/static/apple-touch-icon.png",
                "sizes": "180x180",
                "type": "image/png",
                "purpose": "any",
            },
            {
                "src": "/static/icon.svg",
                "sizes": "any",
                "type": "image/svg+xml",
                "purpose": "any",
            },
        ],
    }
    return Response(content=json.dumps(data, indent=2), media_type="application/manifest+json")


@router.get("/sw.js")
def service_worker():
    return FileResponse(os.path.join(STATIC_DIR, "sw.js"), media_type="application/javascript")


@router.get("/google4dbd29443243b735.html")
def google_site_verification():
    return FileResponse(
        os.path.join(STATIC_DIR, "google4dbd29443243b735.html"),
        media_type="text/html",
    )
