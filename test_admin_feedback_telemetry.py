"""
test_admin_feedback_telemetry.py — End-to-end tests for Zero-PII Telemetry,
Universal Feedback/Error Reporting, and the Protected /admin Command Center.
"""

from __future__ import annotations

import json
import sqlite3

import pytest
from fastapi.testclient import TestClient

import api
import player_progress_store as pps
import security
import telemetry_store


@pytest.fixture()
def admin_env(tmp_path, monkeypatch):
    security.RATE_LIMITER.reset()
    tel_db = str(tmp_path / "test_telemetry.db")
    prog_db = str(tmp_path / "test_progress.db")
    monkeypatch.setenv("ARTHARECALL_TELEMETRY_DB_PATH", tel_db)
    monkeypatch.setenv("LEXFORGE_PROGRESS_DB_PATH", prog_db)
    monkeypatch.setenv("ARTHARECALL_ADMIN_KEY", "ArthaFounderSecret2027!")
    monkeypatch.setenv("ARTHARECALL_SHARED_DEPLOY", "1")
    monkeypatch.delenv("MONGODB_URI", raising=False)
    telemetry_store._SQLITE_INIT_PATHS.clear()
    pps._db_initialized_paths.clear()
    client = TestClient(api.app, headers={"Origin": "https://cainter.heyartha.com"})
    yield client, tel_db
    security.RATE_LIMITER.reset()


def test_public_admin_shell_is_sealed_and_noindex(admin_env):
    client, _ = admin_env
    # Unauthenticated /admin returns 200 login gate with zero metrics & strict SEO/cache headers
    r_page = client.get("/admin")
    assert r_page.status_code == 200
    assert "noindex, nofollow" in r_page.text
    assert "X-Robots-Tag" in r_page.headers
    assert "noindex" in r_page.headers["X-Robots-Tag"]
    assert "no-store" in r_page.headers.get("cache-control", "")
    assert "ArthaRecall Growth, Engagement" not in r_page.text
    assert 'class="admin-standalone"' in r_page.text
    for student_chrome in (
        'class="topbar"',
        'class="site-footer',
        'class="bottom-nav"',
        'id="global-feedback-fab"',
        '/static/app.js',
    ):
        assert student_chrome not in r_page.text, f"Student chrome leaked into /admin: {student_chrome}"

    # robots.txt disallows /admin and sitemap excludes /admin
    robots = client.get("/robots.txt")
    assert robots.status_code == 200
    assert "Disallow: /admin" in robots.text
    sitemap = client.get("/sitemap.xml")
    assert "/admin" not in sitemap.text

    # Unauthenticated /api/admin/* must reject 401
    for ep in (
        "/api/admin/overview",
        "/api/admin/pages",
        "/api/admin/opportunities",
        "/api/admin/tools-and-game",
        "/api/admin/feedback",
        "/api/admin/export",
    ):
        r = client.get(ep)
        assert r.status_code == 401, f"Expected 401 on {ep}, got {r.status_code}"


def test_telemetry_feedback_and_zero_pii_guarantees(admin_env):
    client, tel_db = admin_env

    # Snapshot artharecall.db review_history before test
    vconn = sqlite3.connect(api.DB_FILE)
    before_reviews = vconn.execute("SELECT COUNT(*) FROM review_history").fetchone()[0]
    first_card = vconn.execute("SELECT id, section_id FROM active_recall_cards LIMIT 1").fetchone()
    vconn.close()
    card_id, sec_id = int(first_card[0]), int(first_card[1])

    # 1. Batch telemetry events (views, impressions, dwell, scroll, section actions)
    b_resp = client.post(
        "/api/telemetry/batch",
        json={
            "events": [
                {
                    "type": "page_view",
                    "path": f"/section/{sec_id}/test",
                    "title": "Test Section",
                    "is_daily_new": True,
                    "is_returning": False,
                    "is_session_start": True,
                    "device": "mobile",
                    "ref": "google",
                    "section_id": sec_id,
                },
                {
                    "type": "impression",
                    "path": "/amendments-may-2027",
                    "section_ids": [sec_id],
                    "count": 3,
                },
                {
                    "type": "dwell",
                    "path": f"/section/{sec_id}/test",
                    "dwell_ms": 42000,
                    "engaged": True,
                    "section_id": sec_id,
                },
                {
                    "type": "scroll",
                    "path": f"/section/{sec_id}/test",
                    "depth": 50,
                    "section_id": sec_id,
                },
                {
                    "type": "section_action",
                    "path": f"/section/{sec_id}/test",
                    "action": "blind_toggle",
                    "section_id": sec_id,
                },
            ]
        },
    )
    assert b_resp.status_code == 200
    assert b_resp.json()["accepted"] == 5

    # 2. Server-side search, recall, tutor, and LexForge hooks
    client.get("/api/search?q=nonexistent_xyz_topic_999")
    client.get("/api/search?q=202")

    secret_answer = "Student secret text under Sec 202 with key AIzaSyShouldNeverBeStored1234567890"
    r_eval = client.post(
        "/api/recall/evaluate",
        json={"card_id": card_id, "student_answer": secret_answer},
    )
    assert r_eval.status_code == 200

    r_tut = client.post(
        "/api/tutor/ask",
        json={"section_id": sec_id, "question": "What is the unique tutor doubt secret question?"},
    )
    assert r_tut.status_code == 200

    # LexForge session start + answer
    st = client.post(
        "/api/lexforge/session/start",
        json={"scope": "chapters", "chapters": [1], "mode": "sniper", "num_rounds": 4},
    ).json()
    client.post(
        "/api/lexforge/round/answer",
        json={
            "player_id": st["player"]["player_id"],
            "session_id": st["session_id"],
            "round_index": 0,
            "elapsed_ms": 3500,
            "answer": {"choice_idx": 0},
        },
    )

    # 3. Universal Feedback, Error Report, Reaction & Post-Game Pulse (including secret scrubbing)
    fb_resp = client.post(
        "/api/feedback/submit",
        json={
            "kind": "report",
            "surface": "section",
            "category": "wrong_limit",
            "tags": ["Wrong Statutory Limit"],
            "message": "Limit should be 10 Cr; accidental key AIzaSySecretKeyInsideFeedback1234567890",
            "page_path": f"/section/{sec_id}/test",
            "section_id": sec_id,
        },
    )
    assert fb_resp.status_code == 200
    report_id = fb_resp.json()["item"]["id"]

    game_fb_resp = client.post(
        "/api/feedback/submit",
        json={
            "kind": "game_feedback",
            "surface": "lexforge_complete",
            "rating": 5,
            "sentiment": "positive",
            "tags": ["Loved the Flow", "More Trap Sniper"],
            "message": "Awesome game!",
            "page_path": "/law-arcade",
            "paper_code": "PAPER_2",
            "meta": {"mode": "sniper", "score": 900, "accuracy_pct": 90},
        },
    )
    assert game_fb_resp.status_code == 200

    # Verify Zero-PII & Zero-DB-Mutation on artharecall.db
    vconn = sqlite3.connect(api.DB_FILE)
    after_reviews = vconn.execute("SELECT COUNT(*) FROM review_history").fetchone()[0]
    vconn.close()
    assert before_reviews == after_reviews

    # Verify secret key was scrubbed and student answer/tutor question text NEVER touched telemetry DB
    tconn = sqlite3.connect(tel_db)
    dump = "\n".join(
        str(row)
        for tbl in (
            "daily_overview",
            "page_daily_stats",
            "section_daily_stats",
            "search_daily_stats",
            "game_daily_stats",
            "feedback_reports",
        )
        for row in tconn.execute(f"SELECT * FROM {tbl}").fetchall()
    )
    tconn.close()
    assert "Student secret text" not in dump
    assert "unique tutor doubt secret question" not in dump
    assert "AIzaSy" not in dump
    assert "[REDACTED_KEY]" in dump

    # 4. Login -> Verify all Admin APIs & Triage Workflow
    bad_login = client.post("/api/admin/login", json={"passcode": "wrong-pass"})
    assert bad_login.status_code == 401

    good_login = client.post("/api/admin/login", json={"passcode": "ArthaFounderSecret2027!"})
    assert good_login.status_code == 200
    assert "artha_admin_session" in good_login.cookies

    # Once logged in as admin, client telemetry beacons skip polluting student stats
    skip_resp = client.post(
        "/api/telemetry/batch",
        json={"events": [{"type": "page_view", "path": "/syllabus"}]},
    )
    assert skip_resp.json().get("skipped") == "admin"

    ov = client.get("/api/admin/overview?days=30").json()
    assert ov["kpis"]["unique_visitors"] == 1
    assert ov["kpis"]["page_views"] == 1
    assert ov["kpis"]["impressions"] >= 3
    assert ov["kpis"]["open_reports"] == 1
    assert ov["kpis"]["avg_rating"] == 5.0

    pages = client.get("/api/admin/pages?days=30").json()
    assert any(p["path"] == f"/section/{sec_id}/test" for p in pages["items"])

    opps = client.get("/api/admin/opportunities?days=30").json()
    assert any(o["section_id"] == sec_id and o["open_reports"] == 1 for o in opps["opportunities"])
    assert any(s["query"] == "nonexistent_xyz_topic_999" and s["zero_hits"] == 1 for s in opps["zero_result_searches"])

    tg = client.get("/api/admin/tools-and-game?days=30").json()
    assert tg["recall"]["exam_attempts"] == 1
    assert tg["tutor_and_tools"]["tutor_asks"] == 1
    assert tg["lexforge"]["runs_started"] == 1
    assert tg["lexforge"]["rounds_played"] == 1
    assert tg["lexforge"]["feedback_count"] == 1

    # Triage report new -> fixed
    upd = client.post(
        f"/api/admin/feedback/{report_id}/status",
        json={"status": "fixed", "admin_note": "Patched statutory limit."},
    )
    assert upd.status_code == 200
    assert upd.json()["item"]["status"] == "fixed"

    ov_after = client.get("/api/admin/overview?days=30").json()
    assert ov_after["kpis"]["open_reports"] == 0
    assert ov_after["kpis"]["fixed_reports"] == 1

    # CSV & JSON exports
    csv_resp = client.get("/api/admin/export?fmt=csv")
    assert csv_resp.status_code == 200
    assert "Patched statutory limit." in csv_resp.text

    json_resp = client.get("/api/admin/export?fmt=json&days=30")
    assert json_resp.status_code == 200
    assert json_resp.json()["zero_pii_guarantee"] is True

    # Delete & Logout
    del_resp = client.delete(f"/api/admin/feedback/{report_id}")
    assert del_resp.status_code == 200

    out_resp = client.post("/api/admin/logout", json={})
    assert out_resp.status_code == 200
    assert client.get("/api/admin/overview").status_code == 401


def test_admin_login_rate_limiting_and_csrf_guards(admin_env):
    client, _ = admin_env
    # Cross-site POST to feedback or telemetry is blocked 403
    evil_client = TestClient(api.app, headers={"Origin": "https://evil.example"})
    assert evil_client.post("/api/feedback/submit", json={"message": "hi"}).status_code == 403
    assert evil_client.post("/api/telemetry/batch", json={"events": []}).status_code == 403

    # Brute-force admin login rate limit (10 attempts / 5 min -> 11th returns 429)
    for _ in range(10):
        r = client.post("/api/admin/login", json={"passcode": "wrong-attempt"})
        assert r.status_code == 401
    r_locked = client.post("/api/admin/login", json={"passcode": "wrong-attempt"})
    assert r_locked.status_code == 429
