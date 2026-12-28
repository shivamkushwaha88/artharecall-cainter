"""
test_ecosystem_integration.py - Verify 5-site HeyArtha ecosystem integration,
Knowledge Graph unification, raster social preview images, Study Loop,
anchor hygiene, security.txt/humans.txt/llms.txt, and social profile links.
"""

from __future__ import annotations

import json
import re
from fastapi.testclient import TestClient

import api


client = TestClient(api.app)

ECOSYSTEM_URLS = [
    "https://www.heyartha.com/products",
    "https://checker.heyartha.com",
    "https://cagames.heyartha.com/",
    "https://checker.heyartha.com/ca-inter-may-2027-amendments",
    "https://checker.heyartha.com/icai-step-marking-guide",
    "https://boards.heyartha.com",
]

SOCIAL_URLS = [
    "https://www.linkedin.com/company/heyartha/",
    "https://www.instagram.com/hey_artha_/",
    "https://x.com/hey_artha",
]


def _extract_jsonlds(html: str) -> list[dict]:
    blocks = re.findall(r'<script type="application/ld\+json">(.*?)</script>', html, flags=re.S)
    return [json.loads(b) for b in blocks]


def test_raster_social_and_icon_assets():
    og = client.get("/static/og-image.png")
    assert og.status_code == 200
    assert og.headers.get("content-type", "").startswith("image/png")
    assert len(og.content) > 10_000

    ai = client.get("/static/apple-touch-icon.png")
    assert ai.status_code == 200
    assert ai.headers.get("content-type", "").startswith("image/png")

    logo = client.get("/static/icon-512.png")
    assert logo.status_code == 200
    assert logo.headers.get("content-type", "").startswith("image/png")

    for path in ["/", "/paper/corporate-and-other-laws", "/chapter/corporate-and-other-laws/1", "/section/136", "/amendments-may-2027"]:
        resp = client.get(path, follow_redirects=True)
        assert resp.status_code == 200
        html = resp.text
        assert 'property="og:image" content="https://cainter.heyartha.com/static/og-image.png"' in html
        assert 'property="og:image:width" content="1200"' in html
        assert 'property="og:image:height" content="630"' in html
        assert 'property="og:image:alt"' in html
        assert 'name="twitter:card" content="summary_large_image"' in html
        assert 'name="twitter:image" content="https://cainter.heyartha.com/static/og-image.png"' in html
        assert 'rel="apple-touch-icon" sizes="180x180" href="/static/apple-touch-icon.png"' in html
        assert "og-image.svg" not in html


def test_ecosystem_bar_and_synergy_banner_on_core_pages():
    for path in ["/", "/syllabus", "/amendments-may-2027", "/recall", "/revision-sheets", "/search", "/about"]:
        resp = client.get(path)
        assert resp.status_code == 200, f"{path} returned {resp.status_code}"
        html = resp.text
        assert "myangrybird" not in html.lower()
        for url in ECOSYSTEM_URLS:
            assert url in html, f"Missing ecosystem link {url} on {path}"
        for surl in SOCIAL_URLS:
            assert surl in html, f"Missing social link {surl} on {path}"
        assert 'rel="me noopener"' in html
        assert "CA Games by HeyArtha (Memory Drills &amp; Duels)" in html
        assert "711-Section ICAI Vault" not in html
        assert "711-section ICAI Vault" not in html
        assert "Examiner Step-Marking Blueprints (ArthaChecker)" in html or path == "/about"
        # No noreferrer on public cross-subdomain links
        for tag in re.findall(r'<a\b[^>]*heyartha\.com[^>]*>', html, re.I):
            assert "noreferrer" not in tag.lower(), f"Unexpected noreferrer on {path}: {tag}"


def test_section_chapter_and_paper_contextual_links_and_study_loop():
    for path in [
        "/paper/corporate-and-other-laws",
        "/chapter/corporate-and-other-laws/1",
        "/section/136",
    ]:
        resp = client.get(path, follow_redirects=True)
        assert resp.status_code == 200, f"{path} returned {resp.status_code}"
        html = resp.text
        assert "https://www.heyartha.com/exams/ca/intermediate" in html
        assert "https://cagames.heyartha.com/ca-inter" in html
        assert "https://checker.heyartha.com" in html
        assert "https://checker.heyartha.com/app" in html
        assert "https://checker.heyartha.com/icai-sections" in html
        assert "Write &amp; Grade Your Handwritten Answer on ArthaChecker" in html
        assert "Next Step After Recall: Test Your Answer on Paper" in html
        assert "711-Section ICAI Vault" not in html
        assert "711-section ICAI Vault" not in html
        if path.startswith("/section/"):
            assert "4-Way CA Inter Study Loop" in html
            assert "Practice MCQs on HeyArtha" in html
            assert "Drill this section/limit on CA Games" in html
            assert "Write &amp; grade on ArthaChecker" in html


def test_unified_knowledge_graph_schema_and_breadcrumbs():
    resp = client.get("/")
    assert resp.status_code == 200
    lds = _extract_jsonlds(resp.text)

    master_orgs = [ld for ld in lds if ld.get("@id") == "https://www.heyartha.com/#organization"]
    products = [ld for ld in lds if ld.get("@id") == "https://cainter.heyartha.com/#product"]
    websites = [ld for ld in lds if ld.get("@id") == "https://cainter.heyartha.com/#website"]

    assert master_orgs and master_orgs[0]["name"] == "HeyArtha"
    assert products, "Missing #product EducationalOrganization JSON-LD on /"
    prod = products[0]
    assert prod["@type"] == "EducationalOrganization"
    assert prod["parentOrganization"]["@id"] == "https://www.heyartha.com/#organization"
    assert prod["founder"]["@id"] == "https://www.heyartha.com/about#shivam-kushwaha"
    assert prod["logo"]["url"] == "https://cainter.heyartha.com/static/icon-512.png"
    assert set(prod["sameAs"]) == set(SOCIAL_URLS)
    for sa in prod["sameAs"]:
        assert "heyartha.com" not in sa, f"Subdomain leaked into sameAs: {sa}"
    related_urls = {r["url"] for r in prod.get("isRelatedTo", [])}
    assert "https://cagames.heyartha.com/" in related_urls

    assert websites, "Missing #website JSON-LD on /"
    ws = websites[0]
    assert ws["url"] == "https://cainter.heyartha.com/"
    assert ws["isPartOf"]["@id"] == "https://www.heyartha.com/#website"
    assert ws["publisher"]["@id"] == "https://www.heyartha.com/#organization"
    assert "sameAs" not in ws

    for path in [
        "/paper/corporate-and-other-laws",
        "/chapter/corporate-and-other-laws/1",
        "/section/136",
        "/amendments-may-2027",
    ]:
        r = client.get(path, follow_redirects=True)
        assert r.status_code == 200
        page_lds = _extract_jsonlds(r.text)
        types = {ld.get("@type") for ld in page_lds}
        assert "BreadcrumbList" in types, f"Missing BreadcrumbList on {path}"


def test_discovery_files_and_sitemap():
    sec_txt = client.get("/.well-known/security.txt")
    assert sec_txt.status_code == 200
    assert "Contact: mailto:support@heyartha.com" in sec_txt.text
    assert "Expires:" in sec_txt.text

    hum_txt = client.get("/humans.txt")
    assert hum_txt.status_code == 200
    assert "Shivam Kushwaha" in hum_txt.text
    assert "cagames.heyartha.com" in hum_txt.text
    assert "myangrybird" not in hum_txt.text.lower()

    for ep in ("/llms.txt", "/llms-full.txt"):
        llm = client.get(ep)
        assert llm.status_code == 200
        assert "5-Site HeyArtha Ecosystem" in llm.text
        assert "cagames.heyartha.com" in llm.text
        assert "myangrybird" not in llm.text.lower()

    resp = client.get("/sitemap.xml")
    assert resp.status_code == 200
    locs = re.findall(r"<loc>(.*?)</loc>", resp.text)
    assert len(locs) >= 400, f"Expected >= 400 sitemap URLs, got {len(locs)}"
