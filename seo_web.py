"""
seo_web.py - FastAPI Server-Side Rendered (SSR) Web, SEO, PWA & Trust Router
Serves cainter.heyartha.com with full HTML routes, JSON-LD structured data,
dynamic sitemap.xml, robots.txt, llms.txt, PWA manifest, and Service Worker.
"""

from __future__ import annotations

import json
import os
from typing import Any, Dict, List, Optional

from fastapi import APIRouter, HTTPException, Query, Request
from fastapi.responses import FileResponse, HTMLResponse, PlainTextResponse, RedirectResponse, Response
from fastapi.templating import Jinja2Templates

import og_svg
import vault_service

BASE_DIR = os.path.dirname(os.path.abspath(__file__))
TEMPLATES = Jinja2Templates(directory=os.path.join(BASE_DIR, "templates"))
STATIC_DIR = os.path.join(BASE_DIR, "static")

router = APIRouter()


def _safe_jsonld(payload: Dict[str, Any]) -> str:
    return json.dumps(payload, ensure_ascii=False).replace("</", "<\\/")


def _org_schema() -> str:
    return _safe_jsonld({
        "@context": "https://schema.org",
        "@type": "Organization",
        "@id": f"{vault_service.SITE_URL}/#organization",
        "name": "ArthaRecall — CA Inter (HeyArtha)",
        "url": vault_service.SITE_URL,
        "parentOrganization": {
            "@type": "Organization",
            "@id": f"{vault_service.MAIN_SITE_URL}/#identity",
            "name": "HeyArtha",
            "url": vault_service.MAIN_SITE_URL,
        },
        "sameAs": [
            vault_service.MAIN_SITE_URL,
            f"{vault_service.MAIN_SITE_URL}/ca-inter",
            f"{vault_service.MAIN_SITE_URL}/exams/ca/intermediate",
        ],
        "founder": {"@type": "Person", "name": "Shivam Kushwaha"},
        "email": "support@heyartha.com",
        "logo": f"{vault_service.SITE_URL}/static/icon.svg",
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
        "q": "Which CA Intermediate papers are covered in this study vault?",
        "a": "All 6 ICAI CA Intermediate papers across Group 1 and Group 2 (8 modules): Paper 1 Advanced Accounting, Paper 2 Corporate & Other Laws, Paper 3A Direct Tax, Paper 3B GST, Paper 4 Cost & Management Accounting, Paper 5 Auditing & Ethics, Paper 6A Financial Management, and Paper 6B Strategic Management.",
    },
    {
        "q": "Do I need to create an account or log in to save my spaced-repetition progress?",
        "a": "No login is required. Your Leitner 1-3-7-21 review buckets, study streaks, bookmarks, custom voice flashcards, and optional Gemini API key are stored locally inside your own browser via localStorage.",
    },
    {
        "q": "How does the Grill Master 5-mark active recall grading work?",
        "a": "Every answer is scored out of 5 marks: 2 deterministic marks verify exact statutory thresholds, rupee limits, percentages, and section citations; 3 marks evaluate legal logic and keyword coverage (either with deterministic rubric fallback or your optional Gemini API key).",
    },
    {
        "q": "Is ArthaRecall affiliated with or endorsed by ICAI or reviewed by a practicing CA?",
        "a": "No. ArthaRecall is an independent educational study tool built by Shivam Kushwaha at heyartha.com. Content is compiled from statutory Bare Acts and public ICAI BoS materials, has not been reviewed by a practicing Chartered Accountant, and is not affiliated with or endorsed by ICAI.",
    },
]


TRUST_PAGES: Dict[str, Dict[str, Any]] = {
    "about": {
        "slug": "/about",
        "breadcrumb": "About",
        "badge": "PLATFORM & CREATOR",
        "title": "About ArthaRecall CA Inter",
        "subtitle": "Built to eliminate passive reading and turn ICAI statutory provisions, thresholds, and standards into rapid recall.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "Why ArthaRecall Exists",
                "paragraphs": [
                    "CA Intermediate students do not fail because they lack notes—they lose marks under 3-hour exam pressure when statutory section numbers, rupee limits, provisos, and amendment updates blur together.",
                    "ArthaRecall (cainter.heyartha.com) is the CA Intermediate companion platform under Artha (heyartha.com), founded by Shivam Kushwaha in Singrauli, Madhya Pradesh, India. It combines color-coded visual memory triggers, Leitner spaced repetition (1-3-7-21 day intervals), Indian-accent audio lectures (Neerja & Prabhat), and exact statutory threshold checking.",
                ],
                "list_items": [
                    "Covers all 6 CA Intermediate papers across Group 1 and Group 2 (May 2027 attempt).",
                    "Zero-login mobile-first PWA: opens instantly and works offline for cached cards.",
                    "Transparent primary statutory references including the Income-tax Act, 2025 & Finance Act, 2026.",
                ],
            },
            {
                "heading": "Independence & Editorial Disclaimer",
                "paragraphs": [
                    "ArthaRecall is an independent educational study aid. It is NOT affiliated with, sponsored by, or endorsed by the Institute of Chartered Accountants of India (ICAI). Study summaries are AI-assisted and developer-curated from public statutes and BoS resources, and have not been reviewed by a practicing Chartered Accountant. Always cross-verify critical provisions against the latest official Bare Act and ICAI Study Material / RTPs.",
                ],
                "list_items": [],
            },
        ],
    },
    "methodology": {
        "slug": "/methodology",
        "breadcrumb": "Methodology",
        "badge": "ACTIVE RECALL & SCORING",
        "title": "Recall & Grading Methodology",
        "subtitle": "How ArthaRecall combines the Leitner 1-3-7-21 algorithm with deterministic statutory threshold checks.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "1. Color-Coded Dual Coding + Blind Recall",
                "paragraphs": [
                    "Every section splits legal text into distinct visual roles: electric-blue Bare Act anchors, emerald Legal Analysis, amber-gold tabular Threshold Chips, violet Memory Hooks, and coral-red Exam Traps. Activating Blind Recall blurs key elements until tapped so your brain performs active retrieval rather than passive recognition.",
                ],
                "list_items": [],
            },
            {
                "heading": "2. 5-Mark ICAI-Style Evaluation",
                "paragraphs": [
                    "Answers in the Grill Master Arena and inline section quizzes follow a structured 5-mark rubric:",
                ],
                "list_items": [
                    "2 Deterministic Marks: Automated pattern checks for exact statutory limits (rupee caps, percentages, day/month periods) and section citations (including legacy 1961→2025 Income-tax cross-references).",
                    "3 Logic Marks: Keyword coverage and legal reasoning evaluated either with your optional client-supplied Gemini API key or deterministic offline self-check.",
                    "Leitner 1-3-7-21 Scheduling: Scoring ≥ 3/5 advances a card up to Bucket 2 (3 days), Bucket 3 (7 days), or Bucket 4 (21 days). Scoring < 3/5 resets the card to Bucket 1 (1 day).",
                ],
            },
        ],
    },
    "sources": {
        "slug": "/sources",
        "breadcrumb": "Primary Sources",
        "badge": "STATUTORY VERIFICATION",
        "title": "Primary Statutory & Syllabus Sources",
        "subtitle": "Acts, notifications, and ICAI syllabus documents referenced for the May 2027 edition.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "Direct Tax & GST Legislation (Paper 3A & Paper 3B)",
                "paragraphs": [
                    "For the May 2027 examination cycle (Tax Year 2026-27), ICAI has transitioned Paper 3A from the repealed Income-tax Act, 1961 to the new Income-tax Act, 2025 (No. 30 of 2025) as amended by the Finance Act, 2026.",
                ],
                "list_items": [
                    "The Income-tax Act, 2025 (Act No. 30 of 2025), incorporating Finance Act, 2026 amendments (effective 1 April 2026).",
                    "Central Goods and Services Tax (CGST) Act, 2017 & IGST Act, 2017 as amended by Finance Act, 2026 (including Sec 15(3)(b), Sec 34(1), Sec 54(6)/(14) & Exemption Notifications 12/2017 / 18/2025).",
                    "Companies Act, 2013 & Rules, General Clauses Act, 1897, Foreign Exchange Management Act (FEMA), 1999, and ICAI Accounting Standards (AS 1 to AS 29).",
                    "ICAI Board of Studies (BoS) May 2027 New Scheme syllabus blueprints, study materials, and Standards on Auditing (SA 200–720) & SQC 1.",
                ],
            },
            {
                "heading": "Verify Official Exam Notifications",
                "paragraphs": [
                    "Students should always check icai.org BoS Knowledge Portal announcements and statutory notifications published 6 months prior to the May 2027 exam window.",
                ],
                "list_items": [],
            },
        ],
    },
    "editorial-standards": {
        "slug": "/editorial-standards",
        "breadcrumb": "Editorial Standards",
        "badge": "ACCURACY & CORRECTIONS",
        "title": "Editorial & Correction Standards",
        "subtitle": "Our verification policy, AI transparency disclosure, and rapid statutory errata SLA.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "Statute-First Rule & Clear Disclaimers",
                "paragraphs": [
                    "Threshold figures (such as ₹12,00,000 rebate u/s 156(2), 31st August due date u/s 263(1), TDS caps u/s 393, and AS/Company Law limits) are anchored directly to statutory PDFs in our vault.",
                    "ArthaRecall uses AI tooling for flashcard structuring, voice cleaning, and optional grading. Content is not reviewed by a practicing Chartered Accountant, and this resource is educational only—not professional tax, audit, or legal advice.",
                ],
                "list_items": [],
            },
            {
                "heading": "Report an Amendment or Typo",
                "paragraphs": [
                    "Spotted an outdated threshold, typo, or new ICAI BoS clarification? Email support@heyartha.com with the section URL and official reference. Confirmed statutory fixes are updated directly in the vault changelog.",
                ],
                "list_items": [],
            },
        ],
    },
    "changelog": {
        "slug": "/changelog",
        "breadcrumb": "Changelog",
        "badge": "RELEASE & STATUTE LOG",
        "title": "May 2027 Vault Changelog",
        "subtitle": "History of syllabus expansions, Income-tax Act 2025 migrations, and platform upgrades.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "November 2026 — Prismatic FastAPI PWA & Complete May 2027 Expansion",
                "paragraphs": [
                    "Major speed and syllabus overhaul replacing slow heavyweight views with instant server-rendered HTML routes and offline-ready PWA caching:",
                ],
                "list_items": [
                    "Expanded the Knowledge Vault to 416 sections, 90 chapters, and 424 active recall flashcards across all 6 CA Intermediate papers (Group 1 + Group 2).",
                    "Migrated Direct Tax (Paper 3A) to the Income-tax Act, 2025 as amended by Finance Act, 2026 with 1961→2025 bridge mappings.",
                    "Updated GST (Paper 3B) with FA 2026 Sec 15(3)(b)/Sec 34(1) post-supply discount rule, Sec 54(6) 90% IDS provisional refund, and Rule 9A/14A 3-day GST registration.",
                    "Launched Prismatic Subject-Coded Bento UI with Neerja/Prabhat Indian audio lectures, mobile bottom nav, sitemap.xml, and Schema.org JSON-LD.",
                ],
            },
        ],
    },
    "privacy": {
        "slug": "/privacy",
        "breadcrumb": "Privacy Policy",
        "badge": "ZERO-LOGIN PRIVACY",
        "title": "Privacy Policy",
        "subtitle": "Local-first storage architecture for cainter.heyartha.com.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "Data Stored Locally in Your Browser",
                "paragraphs": [
                    "ArthaRecall CA Inter operates without mandatory accounts, logins, or tracking profiles. Your study progress (Leitner buckets, exam scores, streaks), bookmarks, audio preferences, and custom voice flashcards are stored solely inside your own browser's localStorage.",
                ],
                "list_items": [],
            },
            {
                "heading": "Optional Gemini API Key Handling",
                "paragraphs": [
                    "If you enter a personal Google Gemini API key in Settings for optional AI viva grading or note extraction, the key is stored locally in your browser and transmitted over HTTPS only during that explicit API request. When ARTHARECALL_SHARED_DEPLOY is enabled, keys are never written to server disk or logs.",
                ],
                "list_items": [],
            },
            {
                "heading": "Infrastructure Logs & Grievance Contact",
                "paragraphs": [
                    "Standard web server access logs (request path, status code, timestamp) may be processed temporarily by our cloud host (Render) for security and uptime reliability. For privacy inquiries or deletion requests regarding any submitted communication, contact grievance@heyartha.com.",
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
        "subtitle": "Acceptable educational use and liability limitations for cainter.heyartha.com.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "Educational License & No Professional Advice",
                "paragraphs": [
                    "ArthaRecall (cainter.heyartha.com) is provided strictly for personal CA Intermediate examination study and active recall practice. Nothing on this website constitutes legal, tax, accounting, or audit advice, nor does it establish an advisor-client relationship.",
                    "While care is taken to reflect May 2027 ICAI applicability, laws and notifications change. Users must verify exam-day applicability against official Bare Acts and ICAI publications.",
                ],
                "list_items": [],
            },
            {
                "heading": "Fair Use & Acceptable Conduct",
                "paragraphs": [
                    "Automated scraping or abuse of the public audio synthesis or grading API endpoints to bypass rate/resource limits is prohibited.",
                ],
                "list_items": [],
            },
        ],
    },
    "contact": {
        "slug": "/contact",
        "breadcrumb": "Contact & Grievance",
        "badge": "SUPPORT & GRIEVANCE OFFICER",
        "title": "Contact & Grievance Redressal",
        "subtitle": "Report statutory errata, technical bugs, or compliance inquiries under IT Rules 2021.",
        "updated": "November 2026",
        "sections": [
            {
                "heading": "Support & Statutory Errata Desk",
                "paragraphs": [
                    "For CA Inter syllabus questions, broken links, May 2027 amendment suggestions, or feedback on heyartha.com / cainter.heyartha.com:",
                ],
                "list_items": [
                    "General Support & Content Errata: support@heyartha.com",
                    "Parent Platform: https://heyartha.com",
                ],
            },
            {
                "heading": "Grievance Officer (Information Technology Rules, 2021)",
                "paragraphs": [
                    "In compliance with the Information Technology (Intermediary Guidelines and Digital Media Ethics Code) Rules, 2021:",
                ],
                "list_items": [
                    "Grievance Officer: Shivam Kushwaha",
                    "Email: grievance@heyartha.com",
                    "Location: Singrauli, Madhya Pradesh, India",
                    "Response Timeline: Acknowledgement within 24–48 hours; resolution aimed within 15 days.",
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
    sec = vault_service.get_section_detail(sec_id)
    if not sec:
        raise HTTPException(status_code=404, detail="Section not found")
    return Response(content=og_svg.render_section_og_svg(sec), media_type="image/svg+xml")


@router.get("/api/quick-search")
def quick_search_api(q: str = Query("", max_length=100), paper: str = Query("", max_length=24)):
    rows = vault_service.search_vault(q.strip(), paper_code=paper, limit=10)
    return {
        "results": [
            {
                "id": r["id"],
                "section_code": r["section_code"],
                "title": r["title"],
                "url": r["url"],
                "short": r.get("paper_meta", {}).get("short", ""),
                "accent": r.get("paper_meta", {}).get("accent", "#62e0cf"),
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
    overview = vault_service.get_vault_overview()
    amend_groups = vault_service.get_amendments_grouped()
    featured_amendments: List[Dict[str, Any]] = []
    for g in amend_groups:
        for item in g["items"][:3]:
            featured_amendments.append(item)
        if len(featured_amendments) >= 8:
            break

    json_lds = [
        _org_schema(),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "WebApplication",
            "name": "ArthaRecall CA Inter (May 2027)",
            "url": vault_service.SITE_URL,
            "applicationCategory": "EducationalApplication",
            "operatingSystem": "Web, Android, iOS",
            "isAccessibleForFree": True,
            "description": "Mobile-first active recall flashcards, Income-tax Act 2025 & FA 2026 GST amendments, and Neerja/Prabhat audio lectures for all 6 ICAI CA Intermediate papers.",
        }),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "EducationalOccupationalProgram",
            "name": "ICAI CA Intermediate (May 2027) — 6-Paper Active Recall Vault",
            "url": f"{vault_service.SITE_URL}/syllabus",
            "provider": {"@type": "Organization", "name": "HeyArtha", "url": vault_service.MAIN_SITE_URL},
            "educationalProgramMode": "online",
            "occupationalCategory": "Chartered Accountant Trainee (CA Intermediate)",
            "numberOfCredits": overview["total_sections"],
        }),
        _faq_schema(HOME_FAQS),
    ]

    return TEMPLATES.TemplateResponse(request, "home.html", {
        "page_title": "ArthaRecall CA Inter (May 2027) — Active Recall Vault for All 6 Papers",
        "meta_description": "Master all 6 ICAI CA Intermediate May 2027 papers with Income-tax Act 2025 bridges, FA 2026 GST amendments, Leitner 1-3-7-21 recall, and Neerja/Prabhat audio.",
        "canonical_url": f"{vault_service.SITE_URL}/",
        "active_nav": "home",
        "overview": overview,
        "featured_amendments": featured_amendments,
        "faqs": HOME_FAQS,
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
        "json_lds": [_org_schema(), _breadcrumb_schema([("Vault", "/"), ("May 2027 Syllabus", "/syllabus")])],
    })


@router.get("/paper/{slug}", response_class=HTMLResponse)
def paper_page(request: Request, slug: str):
    paper_code = vault_service.SLUG_TO_PAPER.get(slug)
    if not paper_code:
        raise HTTPException(status_code=404, detail="CA Inter paper not found")
    paper = vault_service.get_paper_detail(paper_code)
    canonical = f"{vault_service.SITE_URL}/paper/{paper['slug']}"
    json_lds = [
        _breadcrumb_schema([("Vault", "/"), ("Syllabus", "/syllabus"), (paper["short"], f"/paper/{paper['slug']}")]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "Course",
            "name": f"CA Inter May 2027 — {paper['name']}",
            "description": paper["tagline"],
            "provider": {"@type": "Organization", "name": "ArthaRecall (HeyArtha)", "url": vault_service.SITE_URL},
            "isAccessibleForFree": True,
            "url": canonical,
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "paper.html", {
        "page_title": f"{paper['short']}: {paper['name']} (May 2027 Notes & Recall) | ArthaRecall",
        "meta_description": f"Study {paper['total_sections']} curated sections across {len(paper['chapters'])} chapters for CA Inter {paper['name']} (May 2027). {paper['tagline']}",
        "canonical_url": canonical,
        "og_image": f"{vault_service.SITE_URL}/og/paper/{paper['slug']}.svg",
        "active_nav": "syllabus",
        "paper": paper,
        "paper_meta": paper,
        "json_lds": json_lds,
    })


@router.get("/chapter/{slug}/{chapter_num}", response_class=HTMLResponse)
def chapter_page(request: Request, slug: str, chapter_num: int):
    paper_code = vault_service.SLUG_TO_PAPER.get(slug)
    if not paper_code:
        raise HTTPException(status_code=404, detail="Paper not found")
    detail = vault_service.get_chapter_detail(paper_code, chapter_num)
    if not detail:
        raise HTTPException(status_code=404, detail="Chapter not found")
    p = detail["paper"]
    ch = detail["chapter"]
    canonical = f"{vault_service.SITE_URL}{ch['url']}"
    audio_url = f"{vault_service.SITE_URL}/api/audio/synthesize?paper_code={p['code']}&chapter_number={ch['chapter_number']}&voice=neerja"
    json_lds = [
        _breadcrumb_schema([
            ("Vault", "/"),
            (p["short"], f"/paper/{p['slug']}"),
            (f"Chapter {ch['chapter_number']}", ch["url"]),
        ]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "AudioObject",
            "name": f"Audio Lecture: {p['short']} Chapter {ch['chapter_number']} — {ch['title']}",
            "contentUrl": audio_url,
            "encodingFormat": "audio/mpeg",
            "inLanguage": "en-IN",
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "chapter.html", {
        "page_title": f"Ch {ch['chapter_number']}: {ch['title']} — {p['short']} (May 2027) | ArthaRecall",
        "meta_description": f"Revision notes, statutory limits, Blind Recall mode, and Neerja/Prabhat audio lecture for {p['name']} Chapter {ch['chapter_number']}: {ch['title']}.",
        "canonical_url": canonical,
        "og_image": f"{vault_service.SITE_URL}/og/paper/{p['slug']}.svg",
        "active_nav": "syllabus",
        "detail": detail,
        "paper_meta": p,
        "json_lds": json_lds,
    })


@router.get("/section/{sec_id}")
def section_id_redirect(sec_id: int):
    sec = vault_service.get_section_detail(sec_id)
    if not sec:
        raise HTTPException(status_code=404, detail="Section not found")
    return RedirectResponse(url=sec["url"], status_code=301)


@router.get("/section/{sec_id}/{slug}", response_class=HTMLResponse)
def section_page(request: Request, sec_id: int, slug: str):
    sec = vault_service.get_section_detail(sec_id)
    if not sec:
        raise HTTPException(status_code=404, detail="Section not found")
    if slug != sec["canonical_slug"]:
        return RedirectResponse(url=sec["url"], status_code=301)

    p = sec["paper_meta"]
    canonical = f"{vault_service.SITE_URL}{sec['url']}"
    snippet = (sec["key_provisions"] or sec["bare_act_text"] or "")[:155].replace("\n", " ")
    audio_url = f"{vault_service.SITE_URL}/api/audio/synthesize?section_id={sec['id']}&voice=neerja"
    json_lds = [
        _breadcrumb_schema([
            ("Vault", "/"),
            (p["short"], sec["paper_url"]),
            (f"Ch {sec['chapter_number']}", sec["chapter_url"]),
            (sec["section_code"], sec["url"]),
        ]),
        _safe_jsonld({
            "@context": "https://schema.org",
            "@type": "LearningResource",
            "name": f"{sec['section_code']} — {sec['title']}",
            "description": snippet,
            "educationalLevel": "CA Intermediate (May 2027)",
            "learningResourceType": "Study Guide & Active Recall Flashcard",
            "isAccessibleForFree": True,
            "url": canonical,
            "inLanguage": "en-IN",
            "speakable": {
                "@type": "SpeakableSpecification",
                "cssSelector": [".study-title", ".box-bare .box-body", ".box-hook .box-body"],
            },
            "audio": {
                "@type": "AudioObject",
                "name": f"Neerja Audio Summary: {sec['section_code']}",
                "contentUrl": audio_url,
                "encodingFormat": "audio/mpeg",
                "inLanguage": "en-IN",
            },
        }),
    ]
    return TEMPLATES.TemplateResponse(request, "section.html", {
        "page_title": f"{sec['section_code']}: {sec['title']} ({p['short']} May 2027) | ArthaRecall",
        "meta_description": f"{sec['section_code']} ({sec['applicable_act']}): {snippet}",
        "canonical_url": canonical,
        "og_image": f"{vault_service.SITE_URL}/og/section/{sec_id}.svg",
        "active_nav": "syllabus",
        "sec": sec,
        "paper_meta": p,
        "json_lds": json_lds,
    })


@router.get("/amendments-may-2027", response_class=HTMLResponse)
def amendments_page(request: Request):
    groups = vault_service.get_amendments_grouped()
    total_amended = sum(len(g["items"]) for g in groups)
    return TEMPLATES.TemplateResponse(request, "amendments.html", {
        "page_title": "CA Inter May 2027 Amendments & Income-tax Act 2025 Tracker | ArthaRecall",
        "meta_description": f"All {total_amended} May 2027 ICAI CA Inter statutory updates: Income-tax Act 2025 with Finance Act 2026 amendments, CGST Sec 15(3)(b)/54(6), and Law/AS changes.",
        "canonical_url": f"{vault_service.SITE_URL}/amendments-may-2027",
        "active_nav": "amendments",
        "groups": groups,
        "total_amended": total_amended,
        "json_lds": [_breadcrumb_schema([("Vault", "/"), ("May 2027 Amendments", "/amendments-may-2027")])],
    })


@router.get("/recall", response_class=HTMLResponse)
def recall_page(request: Request):
    overview = vault_service.get_vault_overview()
    return TEMPLATES.TemplateResponse(request, "recall.html", {
        "page_title": "Grill Master Active Recall Arena — CA Inter May 2027 | ArthaRecall",
        "meta_description": "Practice rapid flashcards and 5-mark ICAI examiner grading across 424 CA Intermediate May 2027 active recall cards with Android voice viva and Leitner scheduling.",
        "canonical_url": f"{vault_service.SITE_URL}/recall",
        "active_nav": "recall",
        "papers": overview["papers"],
        "json_lds": [_breadcrumb_schema([("Vault", "/"), ("Grill Master Recall", "/recall")])],
    })


@router.get("/search", response_class=HTMLResponse)
def search_page(
    request: Request,
    q: str = Query("", max_length=120),
    paper: str = Query("", max_length=24),
):
    overview = vault_service.get_vault_overview()
    query = q.strip()
    results = vault_service.search_vault(query, paper_code=paper, limit=45)
    return TEMPLATES.TemplateResponse(request, "search.html", {
        "page_title": f"Search{' ' + query if query else ''} — CA Inter May 2027 Vault | ArthaRecall",
        "meta_description": "Instant FTS5 search across 416 CA Inter May 2027 sections, 1961→2025 Income-tax Act bridges, GST rules, AS, and SA.",
        "canonical_url": f"{vault_service.SITE_URL}/search",
        "active_nav": "search",
        "query": query,
        "selected_paper": paper,
        "papers": overview["papers"],
        "results": results,
    })


@router.get("/revision-sheets", response_class=HTMLResponse)
def revision_sheets_page(request: Request, paper: str = Query("", max_length=24)):
    overview = vault_service.get_vault_overview()
    rows = vault_service.get_revision_sheet_rows()
    return TEMPLATES.TemplateResponse(request, "revision_sheets.html", {
        "page_title": "Exam-Eve Cram Sheets & Threshold Tables — CA Inter May 2027 | ArthaRecall",
        "meta_description": "Printable and Markdown/CSV-exportable CA Inter May 2027 exam-eve cram sheets with rupee limits, rates, due dates, memory hooks, and ICAI traps.",
        "canonical_url": f"{vault_service.SITE_URL}/revision-sheets",
        "active_nav": "sheets",
        "papers": overview["papers"],
        "selected_paper": paper,
        "rows": rows,
    })


@router.get("/voice-notes", response_class=HTMLResponse)
def voice_notes_page(request: Request):
    return TEMPLATES.TemplateResponse(request, "voice_notes.html", {
        "page_title": "Lecture Voice & Brain-Dump Flashcard Extractor | ArthaRecall",
        "meta_description": "Convert spoken or typed CA Inter coaching notes into active recall flashcards saved privately in your browser.",
        "canonical_url": f"{vault_service.SITE_URL}/voice-notes",
        "active_nav": "voice",
    })


@router.get("/offline.html", response_class=HTMLResponse)
def offline_page(request: Request):
    return TEMPLATES.TemplateResponse(request, "offline.html", {
        "page_title": "Offline Mode — ArthaRecall CA Inter",
        "meta_description": "Study cached CA Intermediate flashcards offline.",
        "canonical_url": f"{vault_service.SITE_URL}/offline.html",
        "active_nav": "home",
    })


# ---------------------------------------------------------------------------
# Trust, Methodology & Legal Pages
# ---------------------------------------------------------------------------

def _render_trust(request: Request, key: str):
    page = TRUST_PAGES[key]
    return TEMPLATES.TemplateResponse(request, "trust.html", {
        "page_title": f"{page['title']} | ArthaRecall CA Inter",
        "meta_description": page["subtitle"],
        "canonical_url": f"{vault_service.SITE_URL}{page['slug']}",
        "active_nav": "home",
        "trust_page": page,
        "json_lds": [_breadcrumb_schema([("Vault", "/"), (page["breadcrumb"], page["slug"])])],
    })


@router.get("/about", response_class=HTMLResponse)
def trust_about(request: Request): return _render_trust(request, "about")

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
# SEO Sitemap, Robots, llms.txt, PWA Manifest & Root Service Worker
# ---------------------------------------------------------------------------

@router.get("/sitemap.xml")
def sitemap_xml():
    entries = vault_service.get_all_sitemap_entries()
    trust_paths = [
        ("/about", "monthly", "0.5"),
        ("/methodology", "monthly", "0.5"),
        ("/sources", "monthly", "0.5"),
        ("/editorial-standards", "monthly", "0.5"),
        ("/changelog", "weekly", "0.6"),
        ("/privacy", "yearly", "0.3"),
        ("/terms", "yearly", "0.3"),
        ("/contact", "yearly", "0.4"),
    ]
    seen = {e["loc"] for e in entries}
    for path, cf, prio in trust_paths:
        loc = f"{vault_service.SITE_URL}{path}"
        if loc not in seen:
            entries.append({"loc": loc, "changefreq": cf, "priority": prio})

    url_blocks = "\n".join(
        f"  <url><loc>{e['loc']}</loc><changefreq>{e['changefreq']}</changefreq><priority>{e['priority']}</priority></url>"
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
    return (
        "User-agent: *\n"
        "Allow: /\n"
        "Disallow: /api/\n"
        "Disallow: /_stcore/\n"
        f"Sitemap: {vault_service.SITE_URL}/sitemap.xml\n"
    )


@router.get("/llms.txt", response_class=PlainTextResponse)
def llms_txt():
    return (
        "# ArthaRecall — CA Intermediate (May 2027) Knowledge Vault\n"
        f"> URL: {vault_service.SITE_URL}\n"
        f"> Parent platform: {vault_service.MAIN_SITE_URL} (Artha · Founder: Shivam Kushwaha)\n\n"
        "## Purpose\n"
        "Free, zero-login active-recall platform for ICAI CA Intermediate (May 2027 attempt) covering all 6 papers (8 modules):\n"
        "- Paper 1: Advanced Accounting (AS 1–29, Schedule III, Amalgamation, Buyback)\n"
        "- Paper 2: Corporate & Other Laws (Companies Act 2013, LLP Act, General Clauses, FEMA)\n"
        "- Paper 3A: Direct Tax — Income-tax Act, 2025 (No. 30 of 2025) as amended by Finance Act, 2026 (1961->2025 bridges)\n"
        "- Paper 3B: Indirect Taxes — CGST/IGST Act with Finance Act, 2026 updates\n"
        "- Paper 4: Cost & Management Accounting\n"
        "- Paper 5: Auditing & Ethics (SA 200–720, SQC 1, CARO 2020)\n"
        "- Paper 6A: Financial Management & Paper 6B: Strategic Management\n\n"
        "## Canonical Entry Points\n"
        f"- Home: {vault_service.SITE_URL}/\n"
        f"- Complete Syllabus: {vault_service.SITE_URL}/syllabus\n"
        f"- May 2027 Amendments Tracker: {vault_service.SITE_URL}/amendments-may-2027\n"
        f"- Active Recall Arena: {vault_service.SITE_URL}/recall\n"
        f"- Exam-Eve Cram Sheets: {vault_service.SITE_URL}/revision-sheets\n"
        f"- Statutory Sources & Disclaimers: {vault_service.SITE_URL}/sources\n\n"
        "## Disclaimer\n"
        "Independent educational preparation aid. Not affiliated with or endorsed by ICAI; not reviewed by a practicing CA.\n"
    )


@router.get("/manifest.webmanifest")
def manifest_webmanifest():
    data = {
        "name": "ArthaRecall CA Inter — May 2027 Vault",
        "short_name": "ArthaRecall",
        "description": "Prismatic active recall flashcards, Income-tax Act 2025 & FA 2026 GST updates, and audio lectures for CA Inter May 2027.",
        "start_url": "/",
        "display": "standalone",
        "background_color": "#060c0d",
        "theme_color": "#060c0d",
        "icons": [
            {
                "src": "/static/icon.svg",
                "sizes": "any",
                "type": "image/svg+xml",
                "purpose": "any maskable",
            }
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
