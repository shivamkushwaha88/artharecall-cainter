"""Regression tests for SEO crawlability, indexability, sitemap, CSP, CORP, and 404 responses."""

from __future__ import annotations

import xml.etree.ElementTree as ET
from fastapi.testclient import TestClient

import api
import vault_service


client = TestClient(api.app)


def test_gst_full_sections_are_indexable_and_in_sitemap():
    # Sections 21, 37, 47, 48, 50 have 6,546 chars and only footnote omission references
    sitemap_resp = client.get("/sitemap.xml")
    assert sitemap_resp.status_code == 200
    root = ET.fromstring(sitemap_resp.text)
    ns = {"s": "http://www.sitemaps.org/schemas/sitemap/0.9"}
    locs = {el.text for el in root.findall("s:url/s:loc", ns)}
    lastmods = root.findall("s:url/s:lastmod", ns)
    assert len(lastmods) == len(locs) and len(locs) >= 806

    for sec_id in (648, 659, 661, 670, 671):
        sec = vault_service.get_section_detail(sec_id)
        assert sec is not None and sec["indexable"] is True
        assert f"{vault_service.SITE_URL}{sec['url']}" in locs
        r = client.get(sec["url"])
        assert r.status_code == 200
        assert 'name="robots"' not in r.text

    # Genuinely omitted stubs (Sec 42, Sec 43) stay noindex, follow and out of sitemap
    for sec_id in (666, 667):
        sec = vault_service.get_section_detail(sec_id)
        assert sec is not None and sec["indexable"] is False
        assert f"{vault_service.SITE_URL}{sec['url']}" not in locs
        r = client.get(sec["url"])
        assert r.status_code == 200
        assert '<meta name="robots" content="noindex, follow">' in r.text


def test_head_requests_and_404_content_negotiation():
    for path in ("/", "/sitemap.xml", "/robots.txt", "/google4dbd29443243b735.html"):
        r = client.head(path)
        assert r.status_code == 200, f"HEAD {path} -> {r.status_code}"

    r_html_404 = client.get("/nonexistent-page-xyz", headers={"Accept": "text/html"})
    assert r_html_404.status_code == 404
    assert "text/html" in r_html_404.headers["content-type"]
    assert 'content="noindex, follow"' in r_html_404.text

    r_md_404 = client.get("/nonexistent-page-xyz", headers={"Accept": "text/markdown"})
    assert r_md_404.status_code == 404
    assert "text/markdown" in r_md_404.headers["content-type"]

    r_api_404 = client.get("/api/nonexistent-endpoint", headers={"Accept": "text/html"})
    assert r_api_404.status_code == 404
    assert "application/json" in r_api_404.headers["content-type"]


def test_csp_allows_clarity_and_og_uses_cross_origin_corp():
    r_home = client.get("/")
    assert r_home.status_code == 200
    csp = r_home.headers.get("content-security-policy", "")
    assert "https://*.bing.com" in csp
    assert "https://*.google-analytics.com" in csp

    r_og = client.get("/og/section/469.svg")
    assert r_og.status_code == 200
    assert r_og.headers.get("cross-origin-resource-policy") == "cross-origin"


def test_robots_and_llms_txt_allow_ai_crawlers_and_define_ecosystem_split():
    robots = client.get("/robots.txt")
    assert robots.status_code == 200
    for bot in ("GPTBot", "OAI-SearchBot", "ClaudeBot", "PerplexityBot", "Google-Extended"):
        assert f"User-agent: {bot}" in robots.text
    assert "Allow: /" in robots.text
    assert "Sitemap: https://cainter.heyartha.com/sitemap.xml" in robots.text

    for ep in ("/llms.txt", "/llms-full.txt"):
        resp = client.get(ep)
        assert resp.status_code == 200
        assert "cainter.heyartha.com" in resp.text
        assert "www.heyartha.com" in resp.text
        assert "checker.heyartha.com" in resp.text
        assert "Active Recall" in resp.text
        assert "Case Scenario MCQs" in resp.text
        assert "Step-Marking" in resp.text


def test_section_seo_differentiation_and_sitemap_integrity():
    import html
    import json
    import re

    sitemap_resp = client.get("/sitemap.xml")
    assert sitemap_resp.status_code == 200
    root = ET.fromstring(sitemap_resp.text)
    ns = {"s": "http://www.sitemaps.org/schemas/sitemap/0.9"}
    locs = [el.text for el in root.findall("s:url/s:loc", ns)]
    assert len(locs) >= 806

    # Check Sec 2(87) exact differentiation
    sec_287 = vault_service.get_section_detail(148)
    assert sec_287 is not None
    r_287 = client.get(sec_287["url"], follow_redirects=False)
    assert r_287.status_code == 200
    t_287 = html.unescape(re.findall(r"<title>(.*?)</title>", r_287.text, re.S)[0].strip())
    assert t_287 == "Sec 2(87) Active Recall, Audio & Bare Act Notes | ArthaRecall"
    assert len(t_287) <= 62
    assert 'class="study-lead-summary"' in r_287.text
    assert "https://www.heyartha.com/exams/ca/intermediate" in r_287.text
    assert "https://checker.heyartha.com" in r_287.text

    # Verify every indexable section's title & meta description rules across the full vault
    import seo_web

    dangling_re = re.compile(r"\b(?:of|for|and|in|to|on|the|with|by|under|or|vs|from|at|as)\s*\|", re.I)
    sec_titles = set()
    sec_descs = set()
    sec_locs = [loc for loc in locs if "/section/" in loc]
    assert len(sec_locs) >= 680
    for loc in sec_locs:
        sec_id = int(loc.split("/section/")[1].split("/", 1)[0])
        sec = vault_service.get_section_detail(sec_id)
        assert sec is not None and sec["indexable"] is True
        t = seo_web._build_section_title(sec)
        d = seo_web._build_section_meta_description(sec)
        assert len(t) <= 62, f"Title > 62 ({len(t)}): {t}"
        assert t.count("(") == t.count(")"), f"Unbalanced parens in title: {t}"
        assert not dangling_re.search(t) and "& |" not in t, f"Dangling title: {t}"
        assert "ArthaRecall" in t
        assert t not in sec_titles, f"Duplicate section title: {t}"
        sec_titles.add(t)

        assert len(d) <= 155, f"Desc > 155 ({len(d)}): {d}"
        assert ".." not in d, f"Double dot in desc: {d}"
        assert d not in sec_descs, f"Duplicate section desc: {d}"
        sec_descs.add(d)
        for bad_tok in ("icai exam trap", "exam trap", "limits & mcqs", "mcq", "step-marking", "step marking"):
            assert bad_tok not in t.lower(), f"Cannibal term '{bad_tok}' in title: {t}"
            assert bad_tok not in d.lower(), f"Cannibal term '{bad_tok}' in desc: {d}"
        if sec.get("legacy_1961_ref"):
            assert "1961→2025" in d, f"Missing 1961->2025 bridge in desc: {d}"

    # Verify every non-section hub & utility page in sitemap for JSON-LD, meta length, canonical, and SSR word count
    non_sec_locs = [loc for loc in locs if "/section/" not in loc]
    seen_titles = set()
    seen_descs = set()
    for loc in non_sec_locs:
        path = loc.replace(vault_service.SITE_URL, "")
        r = client.get(path, follow_redirects=False)
        assert r.status_code == 200, f"{path} -> {r.status_code}"
        assert 'name="robots"' not in r.text, f"noindex found in sitemap page {path}"
        titles = re.findall(r"<title>(.*?)</title>", r.text, re.S)
        assert len(titles) == 1, f"{path} has {len(titles)} titles"
        t = html.unescape(titles[0].strip())
        assert t not in seen_titles
        seen_titles.add(t)

        descs = re.findall(r'<meta name="description" content="(.*?)">', r.text, re.S)
        assert len(descs) == 1
        d = html.unescape(descs[0].strip())
        assert len(d) <= 155, f"{path} desc too long ({len(d)}): {d}"
        assert d not in seen_descs
        seen_descs.add(d)

        canons = re.findall(r'<link rel="canonical" href="(.*?)">', r.text, re.S)
        assert canons == [loc], f"{path} canonical mismatch: {canons} != {loc}"

        lds = re.findall(r'<script type="application/ld\+json">(.*?)</script>', r.text, re.S)
        assert lds, f"Missing JSON-LD on {path}"
        types = [json.loads(raw).get("@type") for raw in lds]
        assert len(types) == len(set(types)), f"Duplicate JSON-LD @type on {path}: {types}"

        m = re.search(r"<main[^>]*>(.*?)</main>", r.text, re.S)
        main_html = m.group(1) if m else r.text
        words = len(re.sub(r"<script.*?</script>|<style.*?</style>|<[^>]+>", " ", main_html, flags=re.S).split())
        assert words >= 150, f"Thin SSR page {path}: {words} words"
