"""
test_agent_readiness.py — Verification suite for AI-agent readiness, OpenAPI 3.1.0,
RFC 9727 api-catalog, RFC 9457 problem+json, Markdown negotiation, rate-limit headers,
and immutable caching for cainter.heyartha.com.
"""

from __future__ import annotations

import warnings

from fastapi.testclient import TestClient

import api
import security


def _client() -> TestClient:
    security.RATE_LIMITER.reset()
    api.app.openapi_schema = None
    return TestClient(api.app)


def test_openapi_unique_operation_ids_problem_details_and_typed_schemas() -> None:
    client = _client()
    with warnings.catch_warnings(record=True) as caught:
        warnings.simplefilter("always")
        resp = client.get("/openapi.json")

    assert resp.status_code == 200
    assert "max-age=3600" in resp.headers.get("cache-control", "")
    dup_warnings = [w for w in caught if "Duplicate Operation ID" in str(w.message)]
    assert dup_warnings == [], f"Unexpected duplicate op ID warnings: {dup_warnings}"

    spec = resp.json()
    assert spec["openapi"].startswith("3.1.")
    assert "ProblemDetails" in spec["components"]["schemas"]
    assert "x-api-versioning" in spec["info"]
    assert spec["info"]["x-api-versioning"]["major_version"] == "v2"

    seen_ids: set[str] = set()
    ops_checked = 0
    for path, methods in spec["paths"].items():
        assert path.startswith("/api/"), f"Non-API path leaked into OpenAPI: {path}"
        assert "head" not in methods, f"HEAD duplicate leaked into OpenAPI: {path}"
        for method, op in methods.items():
            ops_checked += 1
            op_id = op["operationId"]
            assert op_id not in seen_ids, f"Duplicate operationId: {op_id}"
            seen_ids.add(op_id)
            assert op.get("description"), f"Missing description on {method.upper()} {path}"
            for err_code in ("400", "404", "429"):
                assert err_code in op["responses"], f"Missing {err_code} on {method.upper()} {path}"
            for code, r in op["responses"].items():
                if str(code).startswith("2"):
                    json_ct = r.get("content", {}).get("application/json")
                    if json_ct is not None:
                        assert json_ct.get("schema"), f"Empty 2xx schema on {method.upper()} {path}"

    assert ops_checked > 0


def test_rfc9727_api_catalog() -> None:
    client = _client()
    resp = client.get("/.well-known/api-catalog")
    assert resp.status_code == 200
    assert "application/linkset+json" in resp.headers.get("content-type", "")
    data = resp.json()
    assert isinstance(data.get("linkset"), list) and len(data["linkset"]) >= 1
    entry = data["linkset"][0]
    assert entry["service-desc"][0]["href"].endswith("/openapi.json")
    assert any(item["href"].endswith("/developers") for item in entry["service-doc"])
    assert entry["status"][0]["href"].endswith("/api/health")


def test_ai_catalog_json() -> None:
    client = _client()
    resp = client.get("/.well-known/ai-catalog.json")
    assert resp.status_code == 200
    data = resp.json()
    assert data["name"] == "ArthaRecall"
    assert data["discovery"]["api_catalog"].endswith("/.well-known/api-catalog")
    assert data["discovery"]["openapi"].endswith("/openapi.json")
    assert data["discovery"]["developer_docs"].endswith("/developers")


def test_developers_page_html_and_markdown_negotiation() -> None:
    client = _client()
    html_resp = client.get("/developers", headers={"Accept": "text/html"})
    assert html_resp.status_code == 200
    assert "text/html" in html_resp.headers.get("content-type", "")
    assert "accept" in html_resp.headers.get("vary", "").lower()
    assert html_resp.text.count("<h1") == 1
    assert "/openapi.json" in html_resp.text
    assert "/.well-known/api-catalog" in html_resp.text

    md_resp = client.get("/developers", headers={"Accept": "text/markdown"})
    assert md_resp.status_code == 200
    assert "text/markdown" in md_resp.headers.get("content-type", "")
    assert "accept" in md_resp.headers.get("vary", "").lower()
    assert "# ArthaRecall API & Developer Docs" in md_resp.text


def test_homepage_links_developers_and_llms_txt_guidance() -> None:
    client = _client()
    home = client.get("/", headers={"Accept": "text/html"})
    assert home.status_code == 200
    assert 'href="/developers"' in home.text

    home_md = client.get("/", headers={"Accept": "text/markdown"})
    assert home_md.status_code == 200
    assert "text/markdown" in home_md.headers.get("content-type", "")
    assert "accept" in home_md.headers.get("vary", "").lower()

    llms = client.get("/llms.txt")
    assert llms.status_code == 200
    assert "## When to Use / When NOT to Use" in llms.text
    assert "/developers" in llms.text
    assert "/.well-known/api-catalog" in llms.text
    assert "/.well-known/ai-catalog.json" in llms.text
    assert "/openapi.json" in llms.text


def test_markdown_404_and_rfc9457_problem_json() -> None:
    client = _client()
    md_404 = client.get("/nonexistent-agent-probe-xyz", headers={"Accept": "text/markdown"})
    assert md_404.status_code == 404
    assert "text/markdown" in md_404.headers.get("content-type", "")
    assert "accept" in md_404.headers.get("vary", "").lower()
    assert len(md_404.text) >= 20
    assert "/llms.txt" in md_404.text

    # Unknown API route returns 404 problem+json before any auth check
    api_404 = client.get("/api/admin/definitely-does-not-exist", headers={"Accept": "application/json"})
    assert api_404.status_code == 404
    assert "application/problem+json" in api_404.headers.get("content-type", "")
    body = api_404.json()
    assert body["status"] == 404
    assert body["code"] == "route_not_found"
    assert body["resolution"]
    assert body["detail"]

    # Query key leak returns 400 problem+json
    bad_q = client.get("/api/search?q=194C&api_key=AIzaSyDummyKey12345678901234567890")
    assert bad_q.status_code == 400
    assert "application/problem+json" in bad_q.headers.get("content-type", "")
    assert bad_q.json()["code"] == "query_key_blocked"
    assert bad_q.json()["resolution"]


def test_rate_limit_headers_and_immutable_versioned_static_cache() -> None:
    client = _client()
    health = client.get("/api/health")
    assert health.status_code == 200
    assert health.headers.get("ratelimit-limit") == "120"
    assert health.headers.get("ratelimit-remaining") is not None
    assert health.headers.get("x-ratelimit-remaining") is not None
    assert "w=60" in health.headers.get("ratelimit-policy", "")

    versioned_css = client.get("/static/styles.css?v=202717")
    assert versioned_css.status_code == 200
    cc = versioned_css.headers.get("cache-control", "")
    assert "max-age=31536000" in cc and "immutable" in cc

    unversioned_svg = client.get("/static/icon.svg")
    assert unversioned_svg.status_code == 200
    assert "immutable" not in unversioned_svg.headers.get("cache-control", "")
