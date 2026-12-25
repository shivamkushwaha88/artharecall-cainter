"""
test_ecosystem_integration.py - Verify HeyArtha & ArthaChecker ecosystem integration,
synergy banner, contextual section/chapter/revision links, and Schema.org sameAs alignment.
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
    "https://checker.heyartha.com/ca-inter-may-2027-amendments",
    "https://checker.heyartha.com/icai-step-marking-guide",
    "https://boards.heyartha.com",
]


def _extract_jsonlds(html: str) -> list[dict]:
    blocks = re.findall(r'<script type="application/ld\+json">(.*?)</script>', html, flags=re.S)
    return [json.loads(b) for b in blocks]


def test_ecosystem_bar_and_synergy_banner_on_core_pages():
    for path in ["/", "/syllabus", "/amendments-may-2027", "/recall", "/revision-sheets", "/search"]:
        resp = client.get(path)
        assert resp.status_code == 200, f"{path} returned {resp.status_code}"
        html = resp.text
        for url in ECOSYSTEM_URLS:
            assert url in html, f"Missing ecosystem link {url} on {path}"
        assert "Next Step After Recall: Test Your Answer on Paper" in html, f"Missing synergy banner on {path}"
        assert "711-section ICAI Vault" in html, f"Missing 711-section ICAI Vault copy on {path}"
        assert "Write &amp; Grade Your Handwritten Answer on ArthaChecker" in html or "Write & Grade Your Handwritten Answer on ArthaChecker" in html


def test_section_chapter_and_paper_contextual_links():
    for path in [
        "/paper/corporate-and-other-laws",
        "/chapter/corporate-and-other-laws/1",
        "/section/136",
    ]:
        resp = client.get(path, follow_redirects=True)
        assert resp.status_code == 200, f"{path} returned {resp.status_code}"
        html = resp.text
        assert "https://www.heyartha.com/exams/ca/intermediate" in html
        assert "https://checker.heyartha.com" in html
        assert "https://checker.heyartha.com/app" in html
        assert "Write &amp; Grade Your Handwritten Answer on ArthaChecker" in html
        assert "Next Step After Recall: Test Your Answer on Paper" in html


def test_seo_schema_same_as_alignment():
    resp = client.get("/")
    assert resp.status_code == 200
    lds = _extract_jsonlds(resp.text)
    expected_same_as = {
        "https://www.heyartha.com",
        "https://cainter.heyartha.com",
        "https://checker.heyartha.com",
        "https://boards.heyartha.com",
    }

    orgs = [ld for ld in lds if ld.get("@type") == "Organization"]
    websites = [ld for ld in lds if ld.get("@type") == "WebSite"]
    assert orgs, "Missing Organization JSON-LD on /"
    assert websites, "Missing WebSite JSON-LD on /"
    assert expected_same_as.issubset(set(orgs[0].get("sameAs", [])))
    assert expected_same_as.issubset(set(websites[0].get("sameAs", [])))


def test_sitemap_preserves_400_plus_indexed_pages():
    resp = client.get("/sitemap.xml")
    assert resp.status_code == 200
    locs = re.findall(r"<loc>(.*?)</loc>", resp.text)
    assert len(locs) >= 400, f"Expected >= 400 sitemap URLs, got {len(locs)}"
