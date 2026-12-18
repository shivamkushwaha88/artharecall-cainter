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
