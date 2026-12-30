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
    assert len(lastmods) == len(locs) and len(locs) == 571
    assert f"{vault_service.SITE_URL}/developers" in locs
    assert f"{vault_service.SITE_URL}/law-arcade" not in locs

    for sec_id in (648, 659, 661, 670, 671):
        sec = vault_service.get_section_detail(sec_id)
        assert sec is not None and vault_service.is_section_indexable(sec) is True
        if sec.get("www_overlap") == "unique_cainter":
            assert f"{vault_service.SITE_URL}{sec['url']}" in locs
            r = client.get(sec["url"])
            assert r.status_code == 200
            assert 'name="robots"' not in r.text

    # Genuinely omitted stubs (Sec 42, Sec 43) and < 500-char stubs (628, 655) stay noindex, follow and out of sitemap
    for sec_id in (666, 667, 628, 655):
        sec = vault_service.get_section_detail(sec_id)
        assert sec is not None and vault_service.is_section_indexable(sec) is False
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
    assert "application/problem+json" in r_api_404.headers["content-type"]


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
        assert "boards.heyartha.com" in resp.text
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
    assert len(locs) == 571

    # Check Sec 2(87) exact differentiation (exact_www_match -> cross-domain canonical, NO noindex)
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
    assert len(sec_locs) == 455
    for loc in sec_locs:
        sec_id = int(loc.split("/section/")[1].split("/", 1)[0])
        sec = vault_service.get_section_detail(sec_id)
        assert sec is not None and sec["indexable"] is True
        assert sec.get("www_overlap") == "unique_cainter"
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


def test_phase1b_frozen_slugs_www_dedup_and_trailing_slash_301():
    import re
    from init_db import get_db

    # 1. Trailing slashes return 301 (never 307)
    for path in ("/amendments-may-2027/", "/section/136/", "/paper/corporate-and-other-laws/"):
        r = client.get(path, follow_redirects=False)
        assert r.status_code == 301, f"Expected 301 for {path}, got {r.status_code}"
        assert r.headers["location"] == path.rstrip("/")
        rh = client.head(path, follow_redirects=False)
        assert rh.status_code == 301

    # 2. All 711 sections have frozen slug column + 5 known GSC aliases redirect single-hop 301
    conn = get_db()
    frozen_cnt = conn.execute("SELECT COUNT(*) FROM sections WHERE slug IS NOT NULL AND TRIM(slug) != ''").fetchone()[0]
    alias_cnt = conn.execute("SELECT COUNT(*) FROM section_slug_aliases").fetchone()[0]
    conn.close()
    assert frozen_cnt == 711
    assert alias_cnt >= 5

    for old_slug, sec_id in [
        ("sec-109-demand-for-poll", 351),
        ("sec-101-notice-of-general-meeting", 58),
        ("sec-2-68-definition-of-private-company-the-200-members-limit", 145),
        ("sec-34-35-criminal-and-civil-liabilities-for-misstatements-in-prospectus", 188),
        ("sec-2-6-definition-of-associate-company", 137),
    ]:
        sec = vault_service.get_section_detail(sec_id)
        assert sec is not None
        r = client.get(f"/section/{sec_id}/{old_slug}", follow_redirects=False)
        assert r.status_code == 301
        assert r.headers["location"] == sec["url"]

    # 3. Cross-domain canonical (NO noindex) on exact_www_match; noindex+self-canonical on code_overlap_www
    sec_exact = vault_service.get_section_detail(148)  # Sec 2(87)
    if sec_exact and sec_exact["www_overlap"] == "exact_www_match":
        r_ex = client.get(sec_exact["url"])
        assert r_ex.status_code == 200
        assert 'name="robots"' not in r_ex.text
        canons = re.findall(r'<link rel="canonical" href="(.*?)">', r_ex.text, re.S)
        assert len(canons) == 1 and canons[0].startswith("https://www.heyartha.com/recall/section/")

    sec_code_ov = vault_service.get_section_detail(58)  # Sec 101 Companies Act
    if sec_code_ov and sec_code_ov["www_overlap"] == "code_overlap_www":
        r_co = client.get(sec_code_ov["url"])
        assert r_co.status_code == 200
        assert '<meta name="robots" content="noindex, follow">' in r_co.text
        canons = re.findall(r'<link rel="canonical" href="(.*?)">', r_co.text, re.S)
        assert canons == [f"{vault_service.SITE_URL}{sec_code_ov['url']}"]

    # 4. Duplicate section_code titles & h1 include short Act disambiguator
    import seo_web
    conn = get_db()
    sec6_ids = [r["id"] for r in conn.execute("SELECT id FROM sections WHERE TRIM(section_code) = 'Sec 6'").fetchall()]
    conn.close()
    assert len(sec6_ids) >= 2
    seen_h1 = set()
    for sid in sec6_ids:
        s = vault_service.get_section_detail(sid)
        h1 = seo_web._build_section_h1(s)
        assert "(" in h1 and ")" in h1, f"Missing Act disambiguator in h1: {h1}"
        assert h1 not in seen_h1
        seen_h1.add(h1)


# ---------------------------------------------------------------------------
# Phase 3B Permanent Freeze-Readiness Regression Gates
# ---------------------------------------------------------------------------

def _get_sitemap_locs() -> list[str]:
    resp = client.get("/sitemap.xml")
    assert resp.status_code == 200
    root = ET.fromstring(resp.text)
    ns = {"s": "http://www.sitemaps.org/schemas/sitemap/0.9"}
    return [el.text for el in root.findall("s:url/s:loc", ns) if el.text]


def _assert_single_seo_signal(html_text: str, label: str, expected_canonical_prefix: str | None = None, expect_noindex: bool | None = None):
    import re

    canons = re.findall(r'<link\s+rel="canonical"\s+href="([^"]*)"', html_text, re.I)
    robots = re.findall(r'<meta\s+name="robots"\s+content="([^"]*)"', html_text, re.I)
    assert len(canons) == 1, f"{label}: expected exactly 1 canonical tag, got {len(canons)}: {canons}"
    assert len(robots) <= 1, f"{label}: duplicate robots meta tags: {robots}"

    canon_url = canons[0]
    is_cross_domain = not canon_url.startswith(vault_service.SITE_URL)
    has_noindex = any("noindex" in r.lower() for r in robots)
    assert not (is_cross_domain and has_noindex), (
        f"{label}: emits BOTH cross-domain canonical ({canon_url}) AND noindex ({robots})"
    )
    if expected_canonical_prefix is not None:
        assert canon_url.startswith(expected_canonical_prefix), (
            f"{label}: canonical {canon_url} does not start with {expected_canonical_prefix}"
        )
    if expect_noindex is True:
        assert has_noindex, f"{label}: expected noindex meta tag, got {robots}"
    elif expect_noindex is False:
        assert not has_noindex, f"{label}: unexpected noindex meta tag: {robots}"


def test_phase3b_immutable_slug_lock():
    import json
    import os

    frozen_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data", "frozen_slugs.json")
    assert os.path.exists(frozen_path), "data/frozen_slugs.json is missing"
    with open(frozen_path, encoding="utf-8") as f:
        frozen = json.load(f)

    assert len(frozen) >= 711, f"Expected >= 711 frozen slugs, found {len(frozen)}"
    mismatches = []
    for sec_id_str, expected_slug in frozen.items():
        sec_id = int(sec_id_str)
        sec = vault_service.get_section_detail(sec_id)
        if sec is None:
            mismatches.append(f"section_id={sec_id}: missing in vault_service")
            continue
        actual_slug = sec.get("canonical_slug")
        actual_url = sec.get("url")
        expected_url = f"/section/{sec_id}/{expected_slug}"
        if actual_slug != expected_slug or actual_url != expected_url:
            mismatches.append(
                f"section_id={sec_id}: expected '{expected_url}', got '{actual_url}'"
            )
    assert not mismatches, f"Immutable slug lock violated ({len(mismatches)}):\n" + "\n".join(mismatches[:20])


def test_phase3b_zero_www_overlap_and_single_signal_in_vault():
    import json
    import os
    from init_db import get_db

    snap_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "data", "www_recall_sections_snapshot.json")
    assert os.path.exists(snap_path), "data/www_recall_sections_snapshot.json is missing"
    with open(snap_path, encoding="utf-8") as f:
        snap = json.load(f)
    assert snap.get("sections"), "www_recall_sections_snapshot.json contains no sections"

    sitemap_locs = set(_get_sitemap_locs())
    conn = get_db()
    all_ids = [int(r["id"]) for r in conn.execute("SELECT id FROM sections ORDER BY id ASC").fetchall()]
    conn.close()

    checked_exact = 0
    checked_code = 0
    for sid in all_ids:
        sec = vault_service.get_section_detail(sid)
        assert sec is not None
        overlap = sec.get("www_overlap")
        abs_url = f"{vault_service.SITE_URL}{sec['url']}"

        if overlap == "exact_www_match":
            checked_exact += 1
            assert abs_url not in sitemap_locs, f"exact_www_match leaked into sitemap: {abs_url}"
            r = client.get(sec["url"], follow_redirects=False)
            assert r.status_code == 200, f"{sec['url']} -> {r.status_code}"
            _assert_single_seo_signal(
                r.text,
                f"exact_www_match:{sid}",
                expected_canonical_prefix="https://www.heyartha.com/recall/section/",
                expect_noindex=False,
            )
        elif overlap == "code_overlap_www":
            checked_code += 1
            assert abs_url not in sitemap_locs, f"code_overlap_www leaked into sitemap: {abs_url}"
            r = client.get(sec["url"], follow_redirects=False)
            assert r.status_code == 200, f"{sec['url']} -> {r.status_code}"
            _assert_single_seo_signal(
                r.text,
                f"code_overlap_www:{sid}",
                expected_canonical_prefix=abs_url,
                expect_noindex=True,
            )
        elif not vault_service.is_section_indexable(sec):
            assert abs_url not in sitemap_locs, f"thin/omitted section leaked into sitemap: {abs_url}"
            r = client.get(sec["url"], follow_redirects=False)
            assert r.status_code == 200, f"{sec['url']} -> {r.status_code}"
            _assert_single_seo_signal(
                r.text,
                f"thin_stub:{sid}",
                expected_canonical_prefix=abs_url,
                expect_noindex=True,
            )

    assert checked_exact > 0 and checked_code > 0


def test_phase3b_sitemap_unique_title_desc_single_signal_and_thin_gate():
    import html
    import re

    locs = _get_sitemap_locs()
    assert len(locs) == len(set(locs)), "Duplicate URLs found in /sitemap.xml"

    seen_titles: dict[str, str] = {}
    seen_descs: dict[str, str] = {}

    for loc in locs:
        path = loc.replace(vault_service.SITE_URL, "")
        r = client.get(path, follow_redirects=False)
        assert r.status_code == 200, f"Sitemap URL {path} returned {r.status_code}"

        # Single-signal check: every sitemap URL must be self-canonical and indexable (no noindex)
        _assert_single_seo_signal(
            r.text,
            f"sitemap:{path}",
            expected_canonical_prefix=loc,
            expect_noindex=False,
        )

        # Unique title gate
        titles = re.findall(r"<title>(.*?)</title>", r.text, re.S)
        assert len(titles) == 1, f"{path} has {len(titles)} <title> tags"
        t = html.unescape(titles[0].strip())
        assert t, f"{path} has empty <title>"
        assert t not in seen_titles, f"Duplicate <title> between {seen_titles[t]} and {path}: {t}"
        seen_titles[t] = path

        # Unique meta description gate
        descs = re.findall(r'<meta\s+name="description"\s+content="([^"]*)"', r.text, re.S | re.I)
        assert len(descs) == 1, f"{path} has {len(descs)} meta description tags"
        d = html.unescape(descs[0].strip())
        assert d, f"{path} has empty meta description"
        assert d not in seen_descs, f"Duplicate meta description between {seen_descs[d]} and {path}: {d}"
        seen_descs[d] = path

        # Thin content gate for /section/* URLs in sitemap
        if "/section/" in path:
            sec_id = int(path.split("/section/")[1].split("/", 1)[0])
            sec = vault_service.get_section_detail(sec_id)
            assert sec is not None, f"Missing section for sitemap URL {path}"
            assert not sec.get("is_omitted_stub"), f"Omitted stub in sitemap: {path}"
            combined_chars = sum(
                len((sec.get(k) or "").strip())
                for k in ("bare_act_text", "decoder_text", "key_provisions", "examples_text", "mnemonic", "common_mistakes")
            )
            assert combined_chars >= vault_service.MIN_INDEXABLE_CONTENT_CHARS, (
                f"Thin section in sitemap ({combined_chars} chars < {vault_service.MIN_INDEXABLE_CONTENT_CHARS}): {path}"
            )


def test_phase3b_5xx_and_trailing_slash_gate():
    # Invalid IDs / paths must return clean 404 (never 500)
    for bad_path in (
        "/section/999999",
        "/section/999999/nonexistent-slug",
        "/section/abc/xyz",
        "/chapter/bad/99",
        "/paper/nonexistent",
    ):
        r = client.get(bad_path, follow_redirects=False)
        assert r.status_code == 404, f"Expected 404 for {bad_path}, got {r.status_code}"

    # Non-root trailing slashes must return 301 (never 307)
    sample_sec = vault_service.get_section_detail(1)
    assert sample_sec is not None
    for slash_path in (
        "/amendments-may-2027/",
        "/syllabus/",
        f"{sample_sec['url']}/",
    ):
        r = client.get(slash_path, follow_redirects=False)
        assert r.status_code == 301, f"Expected 301 for {slash_path}, got {r.status_code}"
        assert r.headers.get("location") == slash_path.rstrip("/")


def test_phase3b_internal_link_hygiene_gate():
    import re

    sample_pages = [
        "/",
        "/syllabus",
        "/amendments-may-2027",
        "/recall",
        "/revision-sheets",
        "/voice-notes",
        "/search",
        "/about",
        "/paper/corporate-and-other-laws",
        "/chapter/corporate-and-other-laws/1",
        "/section/1/sec-85-capital-gains-exemption-on-long-term-specified-bonds-nhai-rec-pfc-irfc",
        "/section/2/sec-17-5-blocked-credits-under-gst",
    ]
    anchor_re = re.compile(r"<a\b([^>]*)>", re.I | re.S)
    href_re = re.compile(r'\bhref\s*=\s*"([^"]+)"', re.I)
    rel_re = re.compile(r'\brel\s*=\s*"([^"]*)"', re.I)

    for path in sample_pages:
        r = client.get(path, follow_redirects=False)
        assert r.status_code == 200, f"{path} -> {r.status_code}"
        body = r.text

        # Check all <a> tags for nofollow on /api/, /admin, and checker.heyartha.com/app*
        for m in anchor_re.finditer(body):
            attrs = m.group(1)
            hm = href_re.search(attrs)
            if not hm:
                continue
            href = hm.group(1).strip()
            needs_nofollow = (
                href.startswith("/api/")
                or href == "/admin"
                or href.startswith("/admin/")
                or href.startswith("/admin?")
                or href.startswith("https://checker.heyartha.com/app")
            )
            if needs_nofollow:
                rm = rel_re.search(attrs)
                rel_tokens = set(rm.group(1).lower().split()) if rm else set()
                assert "nofollow" in rel_tokens, f"{path}: link missing rel='nofollow': href={href} attrs={attrs!r}"

        # Check internal nav links do not carry non-root trailing slashes
        for nav_html in re.findall(r"<nav\b[^>]*>(.*?)</nav>", body, re.I | re.S):
            for m in anchor_re.finditer(nav_html):
                hm = href_re.search(m.group(1))
                if not hm:
                    continue
                href = hm.group(1).strip()
                href_no_q = href.split("#", 1)[0].split("?", 1)[0]
                if href_no_q.startswith("/") and href_no_q != "/" and href_no_q.endswith("/"):
                    assert False, f"{path}: internal nav link carries trailing slash: {href}"
