"""
verify_web_platform.py — End-to-end verification of the FastAPI SSR, SEO,
PWA, Audio, Recall API, and All 416 Sections / 90 Chapters for CA Inter May 2027.
"""

from __future__ import annotations

import json
import re
import sys
import xml.etree.ElementTree as ET
from fastapi.testclient import TestClient

import api
import vault_service


def assert_jsonld_valid(html: str, path: str) -> int:
    blocks = re.findall(
        r'<script type="application/ld\+json">(.*?)</script>', html, flags=re.S
    )
    for raw in blocks:
        json.loads(raw)
    return len(blocks)


def main() -> int:
    client = TestClient(api.app)

    # 1. Core static & health endpoints (including UptimeRobot legacy path)
    for method, path in [
        ("GET", "/api/health"),
        ("HEAD", "/api/health"),
        ("GET", "/api/security/status"),
        ("HEAD", "/_stcore/health"),
        ("GET", "/_stcore/health"),
        ("HEAD", "/"),
        ("HEAD", "/sitemap.xml"),
        ("HEAD", "/robots.txt"),
        ("GET", "/robots.txt"),
        ("GET", "/llms.txt"),
        ("GET", "/llms-full.txt"),
        ("GET", "/manifest.webmanifest"),
        ("GET", "/sw.js"),
        ("GET", "/google4dbd29443243b735.html"),
        ("GET", "/static/styles.css"),
        ("GET", "/static/app.js"),
        ("GET", "/static/icon.svg"),
        ("GET", "/static/og-image.svg"),
    ]:
        resp = client.request(method, path)
        assert resp.status_code == 200, f"{method} {path} returned {resp.status_code}"
    print("[PASS] Core health, robots.txt, llms.txt, manifest, sw.js, and static assets -> 200")

    # 2. Primary HTML SSR pages + JSON-LD + Trust pages
    html_routes = [
        "/",
        "/syllabus",
        "/law-arcade",
        "/amendments-may-2027",
        "/recall",
        "/search",
        "/search?q=194I",
        "/revision-sheets",
        "/voice-notes",
        "/offline.html",
        "/about",
        "/security",
        "/methodology",
        "/sources",
        "/editorial-standards",
        "/changelog",
        "/privacy",
        "/terms",
        "/contact",
    ]
    for path in html_routes:
        resp = client.get(path)
        assert resp.status_code == 200, f"GET {path} returned {resp.status_code}"
        assert 'rel="canonical"' in resp.text, f"Missing canonical on {path}"
        assert_jsonld_valid(resp.text, path)
        for href in re.findall(r'href="(/[^"#]*)"', resp.text):
            if href.startswith("/api/") or href in ("#",):
                continue
            r_href = client.get(href, follow_redirects=False)
            assert r_href.status_code in (200, 301), f"Broken internal link {href} on {path} -> {r_href.status_code}"
    print(f"[PASS] {len(html_routes)} primary SSR + Trust pages rendered 200 with valid canonicals, JSON-LD, and zero broken internal links")

    # 3. All 8 Paper hubs, sample & full chapters, and EVERY section page
    overview = vault_service.get_vault_overview()
    checked_papers = 0
    checked_chapters = 0
    checked_sections = 0

    for p in overview["papers"]:
        rp = client.get(p["url"])
        assert rp.status_code == 200, f"Paper {p['url']} -> {rp.status_code}"
        assert_jsonld_valid(rp.text, p["url"])
        checked_papers += 1

        pd = vault_service.get_paper_detail(p["code"])
        for ch in pd["chapters"]:
            rc = client.get(ch["url"])
            assert rc.status_code == 200, f"Chapter {ch['url']} -> {rc.status_code}"
            assert_jsonld_valid(rc.text, ch["url"])
            checked_chapters += 1

            for sec in ch["sections"]:
                rs = client.get(sec["url"])
                assert rs.status_code == 200, f"Section {sec['url']} -> {rs.status_code}"
                assert_jsonld_valid(rs.text, sec["url"])
                checked_sections += 1

    print(
        f"[PASS] All {checked_papers} papers, {checked_chapters} chapters, and {checked_sections} sections rendered 200 cleanly"
    )

    # 4. Canonical redirect test (/section/1 -> /section/1/<slug>)
    redir = client.get("/section/1", follow_redirects=False)
    assert redir.status_code == 301, f"Expected 301 on /section/1, got {redir.status_code}"
    bad_slug = client.get("/section/1/wrong-slug", follow_redirects=False)
    assert bad_slug.status_code == 301, f"Expected 301 on wrong slug, got {bad_slug.status_code}"
    print("[PASS] Canonical 301 redirects verified for section URLs")

    # 5. Dynamic XML Sitemap check
    sm = client.get("/sitemap.xml")
    assert sm.status_code == 200
    root = ET.fromstring(sm.text)
    ns = {"s": "http://www.sitemaps.org/schemas/sitemap/0.9"}
    locs = root.findall("s:url/s:loc", ns)
    assert len(locs) >= 500, f"Expected 500+ URLs in sitemap, got {len(locs)}"
    print(f"[PASS] sitemap.xml parsed cleanly with {len(locs)} URLs")

    # 6. Bundle, Recall Grade, Voice Extract, and Audio Synthesis APIs
    bundle_resp = client.get("/api/vault/bundle")
    assert bundle_resp.status_code == 200
    bundle = bundle_resp.json()
    assert len(bundle) >= 400, f"Bundle too small: {len(bundle)}"

    first_card_id = next(x["card_id"] for x in bundle if x.get("card_id"))
    eval_resp = client.post(
        "/api/recall/evaluate",
        json={
            "card_id": first_card_id,
            "student_answer": "Under Section 202 and 156 rebate up to 1200000 and standard deduction 75000.",
        },
    )
    assert eval_resp.status_code == 200, eval_resp.text
    ev_data = eval_resp.json()
    assert "total_score" in ev_data and "new_bucket" in ev_data

    extract_resp = client.post(
        "/api/voice/extract",
        json={
            "text": "Sec 194C contractor TDS 1% for Individual and HUF and 2% for others, threshold 30000 single or 100000 aggregate per tax year."
        },
    )
    assert extract_resp.status_code == 200, extract_resp.text
    ex_data = extract_resp.json()
    assert len(ex_data.get("cards", [])) >= 1

    # Audio MP3 generation (Prabhat & Neerja)
    aud_n = client.get("/api/audio/synthesize?section_id=1&voice=neerja")
    assert aud_n.status_code == 200 and aud_n.headers["content-type"].startswith("audio/mpeg"), (
        f"Neerja audio failed: {aud_n.status_code} {aud_n.text}"
    )
    assert len(aud_n.content) > 1000
    aud_p = client.get("/api/audio/synthesize?section_id=1&voice=prabhat")
    assert aud_p.status_code == 200 and len(aud_p.content) > 1000

    print(
        f"[PASS] API verified: bundle={len(bundle)} items, recall score={ev_data['total_score']}/5, "
        f"extractor={len(ex_data['cards'])} cards, Neerja MP3={len(aud_n.content)}B, Prabhat MP3={len(aud_p.content)}B"
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())
