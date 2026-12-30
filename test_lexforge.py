"""
End-to-end verification tests for LexForge (/law-arcade & /api/lexforge/*).
Uses an isolated temporary progress SQLite DB via LEXFORGE_PROGRESS_DB_PATH so
test runs never dirty local runtime progress or `artharecall.db`.
"""

import json
import os
import sqlite3

import pytest
from fastapi.testclient import TestClient

import api
import law_game_service
import player_progress_store as pps


@pytest.fixture()
def isolated_client(tmp_path, monkeypatch):
    prog_db = str(tmp_path / "test_progress.db")
    monkeypatch.setenv("LEXFORGE_PROGRESS_DB_PATH", prog_db)
    monkeypatch.delenv("MONGODB_URI", raising=False)
    pps._db_initialized_paths.clear()
    return TestClient(api.app, headers={"Origin": "https://cainter.heyartha.com"})


def test_enrichment_covers_all_218_sections():
    conn = sqlite3.connect(api.DB_FILE)
    try:
        total_p2 = conn.execute(
            """
            SELECT COUNT(*) FROM sections s
            JOIN chapters c ON s.chapter_id = c.id
            JOIN subjects sub ON c.subject_id = sub.id
            WHERE sub.paper_code = 'PAPER_2'
            """
        ).fetchone()[0]
        enriched = conn.execute("SELECT COUNT(*) FROM law_game_enrichment").fetchone()[0]
        assert total_p2 == 218
        assert enriched == 218
    finally:
        conn.close()


def test_law_arcade_redirects_permanently_to_cagames(isolated_client):
    expected = "https://cagames.heyartha.com/ca-inter/corporate-and-other-laws"
    for path in ("/law-arcade", "/law-arcade/", "/law-arcade/play", "/law-arcade/ch/1?mode=sniper"):
        resp = isolated_client.get(path, follow_redirects=False)
        assert resp.status_code == 301, f"{path} returned {resp.status_code}"
        assert resp.headers.get("location") == expected


def test_overview_and_quotes_and_rank_fields(isolated_client):
    law_game_service._load_paper2_catalog.cache_clear()
    ov_resp = isolated_client.get("/api/lexforge/overview")
    assert ov_resp.status_code == 200
    ov = ov_resp.json()
    assert len(ov.get("quotes", [])) >= 10
    assert ov["player"]["rank_title"] == "Articled Clerk"
    assert ov["player"]["next_rank_title"] == "Statutory Sleuth"


def test_overview_and_anti_spoiler_session_across_all_chapters(isolated_client):
    ov_resp = isolated_client.get("/api/lexforge/overview")
    assert ov_resp.status_code == 200
    assert "no-store" in ov_resp.headers.get("cache-control", "")
    ov = ov_resp.json()
    assert len(ov["chapters"]) == 15
    assert len(ov["tiles"]) == 218

    raw_ov = json.dumps(ov)
    for forbidden in ('"clues"', '"clauses"', '"lie_index"', '"why_fake"', '"answer_map"'):
        assert forbidden not in raw_ov

    pid = ov["player"]["player_id"]
    assert ov["player"]["recovery_code"].startswith("LF-")

    # Smoke-test every single chapter (including tiny Ch 5 and Ch 8) across all 4 modes
    for ch_num in range(1, 16):
        for mode in ("detective", "chain", "surgery", "sniper"):
            st = isolated_client.post(
                "/api/lexforge/session/start",
                json={
                    "player_id": pid,
                    "scope": "chapters",
                    "chapters": [ch_num],
                    "mode": mode,
                    "num_rounds": 4,
                },
            )
            assert st.status_code == 200, f"Failed ch={ch_num} mode={mode}: {st.text}"
            payload = st.json()
            rnd = payload["round"]
            assert rnd["mode"] == mode
            blob = json.dumps(rnd)
            assert '"answer_id"' not in blob
            assert '"answer_map"' not in blob
            assert '"answer_pairs"' not in blob
            assert '"lie_index"' not in blob
            assert '"why_fake"' not in blob
            if mode == "detective":
                assert rnd["revealed_clues"] == 1
                assert len(rnd["clues"]) == 1


def test_detective_clues_progression_and_server_persistence(isolated_client):
    ov = isolated_client.get("/api/lexforge/overview").json()
    pid = ov["player"]["player_id"]
    recovery_code = ov["player"]["recovery_code"]

    # Start a 4-round Detective game in Chapter 8
    start = isolated_client.post(
        "/api/lexforge/session/start",
        json={"player_id": pid, "scope": "chapters", "chapters": [8], "mode": "detective", "num_rounds": 4},
    ).json()
    sid = start["session_id"]

    # Reveal Clue 2 and Clue 3 server-side -> points cap drops 300 -> 200 -> 100
    c2 = isolated_client.post(
        "/api/lexforge/round/clue",
        json={"player_id": pid, "session_id": sid, "round_index": 0},
    )
    assert c2.status_code == 200
    assert c2.json()["round"]["revealed_clues"] == 2
    assert c2.json()["round"]["max_points"] == 200

    c3 = isolated_client.post(
        "/api/lexforge/round/clue",
        json={"player_id": pid, "session_id": sid, "round_index": 0},
    )
    assert c3.status_code == 200
    assert c3.json()["round"]["revealed_clues"] == 3
    assert c3.json()["round"]["max_points"] == 100

    # Look up authoritative answer on server ONLY inside test to play through rounds
    for r_idx in range(3):
        state = pps.load_game_session(sid, pid)
        ans_id = state["rounds"][r_idx]["answer_id"]
        res = isolated_client.post(
            "/api/lexforge/round/answer",
            json={
                "player_id": pid,
                "session_id": sid,
                "round_index": r_idx,
                "elapsed_ms": 3000,
                "answer": {"section_id": ans_id},
            },
        )
        assert res.status_code == 200
        body = res.json()
        assert body["is_correct"] is True
        assert body["session"]["combo"] == r_idx + 1
        assert body["solution"]["quote"]["text"]
        assert body["player"]["rank_title"]

    # By combo 3, Gavel Shield must activate; intentional wrong answer on Round 3 is absorbed by shield!
    assert body["session"]["shield"] is True
    wrong = isolated_client.post(
        "/api/lexforge/round/answer",
        json={
            "player_id": pid,
            "session_id": sid,
            "round_index": 3,
            "elapsed_ms": 5000,
            "answer": {"section_id": 999999},
        },
    )
    assert wrong.status_code == 200
    wbody = wrong.json()
    assert wbody["is_correct"] is False
    assert wbody["shield_used"] is True
    assert wbody["session"]["lives"] == 3  # Shield saved the Gavel life!
    assert wbody["session"]["finished"] is True
    assert len(wbody["player"]["weak_ids"]) >= 1

    # Simulate tab close + revisit with saved player_id -> server returns exact persisted XP & mastery
    revisit = isolated_client.get(f"/api/lexforge/overview?player_id={pid}").json()
    assert revisit["player"]["xp"] > 0
    assert revisit["player"]["games_played"] == 1
    assert len(revisit["player"]["mastery"]) >= 3

    # Simulate cleared browser / new device restore via LF-XXXX-XXXX code
    restored = isolated_client.post(
        "/api/lexforge/progress/restore",
        json={"recovery_code": recovery_code.lower()},
    )
    assert restored.status_code == 200
    assert restored.json()["player"]["player_id"] == pid
    assert restored.json()["player"]["xp"] == revisit["player"]["xp"]


def test_all_four_modes_scoring_and_daily_determinism(isolated_client):
    ov = isolated_client.get("/api/lexforge/overview").json()
    pid = ov["player"]["player_id"]

    # Two players launching Daily Blitz today must get identical round targets & order
    d1 = isolated_client.post(
        "/api/lexforge/session/start",
        json={"player_id": pid, "scope": "daily", "mode": "mix"},
    ).json()
    d2 = isolated_client.post(
        "/api/lexforge/session/start",
        json={"scope": "daily", "mode": "mix"},
    ).json()
    assert d1["round"] == d2["round"]

    # Play mixed modes (chain, surgery, sniper) directly from server state
    mix = isolated_client.post(
        "/api/lexforge/session/start",
        json={"player_id": pid, "scope": "act", "act_pack": "other_laws", "mode": "mix", "num_rounds": 4},
    ).json()
    sid = mix["session_id"]

    for r_idx in range(4):
        state = pps.load_game_session(sid, pid)
        rnd = state["rounds"][r_idx]
        if rnd["mode"] == "detective":
            ans = {"section_id": rnd["answer_id"]}
        elif rnd["mode"] == "chain":
            ans = {"placements": rnd["answer_map"]}
        elif rnd["mode"] == "surgery":
            ans = {"pairs": rnd["answer_pairs"]}
        else:
            ans = {"choice_idx": rnd["lie_index"]}

        res = isolated_client.post(
            "/api/lexforge/round/answer",
            json={"player_id": pid, "session_id": sid, "round_index": r_idx, "elapsed_ms": 4000, "answer": ans},
        )
        assert res.status_code == 200
        assert res.json()["is_correct"] is True


def test_untrusted_origin_blocked_on_lexforge(tmp_path, monkeypatch):
    monkeypatch.setenv("LEXFORGE_PROGRESS_DB_PATH", str(tmp_path / "sec.db"))
    monkeypatch.delenv("MONGODB_URI", raising=False)
    pps._db_initialized_paths.clear()
    bad_client = TestClient(api.app, headers={"Origin": "https://evil.example.com"})
    resp = bad_client.post("/api/lexforge/session/start", json={"scope": "all"})
    assert resp.status_code == 403


def test_artharecall_review_history_untouched(isolated_client):
    conn = sqlite3.connect(api.DB_FILE)
    before = conn.execute("SELECT COUNT(*) FROM review_history").fetchone()[0]
    conn.close()

    st = isolated_client.post("/api/lexforge/session/start", json={"scope": "all", "mode": "sniper"}).json()
    isolated_client.post(
        "/api/lexforge/round/answer",
        json={
            "player_id": st["player"]["player_id"],
            "session_id": st["session_id"],
            "round_index": 0,
            "answer": {"choice_idx": 0},
        },
    )

    conn = sqlite3.connect(api.DB_FILE)
    after = conn.execute("SELECT COUNT(*) FROM review_history").fetchone()[0]
    conn.close()
    assert before == after
