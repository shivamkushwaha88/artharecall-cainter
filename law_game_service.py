"""
LexForge (CA Law Section & Clause IQ Arcade) — Authoritative Server Game Engine.

Security & Anti-Spoiler Architecture:
- Reads statutory sections + `law_game_enrichment` strictly read-only from `artharecall.db`.
- Stores active round answers/solutions on the server (`player_progress_store`),
  NEVER dumping answers, clues 2/3, or `lie_index` to client responses prematurely.
- Persists player XP, streaks, daily blitz scores, weak sections, and per-section
  mastery tiers immediately on every answered round.
"""

from __future__ import annotations

import hashlib
import json
import random
import re
import secrets
from functools import lru_cache
from typing import Any, Dict, List, Optional, Tuple

import init_db
import player_progress_store as pps
import vault_service


ACT_PACKS: List[Dict[str, str]] = [
    {"id": "all", "label": "All 15 Chapters", "desc": "Full 218-Section Corporate & Other Laws Matrix"},
    {"id": "companies_all", "label": "Companies Act, 2013", "desc": "Ch 1–10 & Ch 15 Foreign Companies (182 Sections)"},
    {"id": "other_laws", "label": "Other Laws Pack", "desc": "GCA 1897, IoS, FEMA 1999 & LLP 2008 (36 Sections)"},
    {"id": "amended_2027", "label": "May '27 Amendments", "desc": "Small Co 10Cr/100Cr, CSR ZCZP, e-ADT-4, Sec 134/136"},
    {"id": "high_yield", "label": "High-Yield Core", "desc": "ICAI Highest-Weightage Sections Across Paper 2"},
]

VALID_SCOPES = {"all", "chapters", "act", "weak", "daily"}
VALID_MODES = {"mix", "detective", "chain", "surgery", "sniper"}
VALID_STYLES = {"arcade", "zen"}

LAW_RANKS: List[Tuple[int, str, str]] = [
    (0, "Articled Clerk", "#38bdf8"),
    (500, "Statutory Sleuth", "#34d399"),
    (1500, "Courtroom Counsel", "#a78bfa"),
    (3500, "Advocate-on-Record", "#f59e0b"),
    (7000, "Senior Partner", "#fb923c"),
    (12000, "Supreme Jurisconsult", "#f472b6"),
]

COUNSEL_QUOTES: List[Dict[str, str]] = [
    {"text": "Ignorantia juris non excusat — Ignorance of the law excuses no one.", "source": "Foundational Legal Maxim"},
    {"text": "The company is at law a different person altogether from its subscribers.", "source": "Salomon v. Salomon & Co. Ltd. (1897)"},
    {"text": "Sunshine is the best of disinfectants; statutory disclosure protects every stakeholder.", "source": "Justice Louis D. Brandeis"},
    {"text": "One clear section number plus one exact proviso turns an average CA answer into a distinction.", "source": "LexForge Chamber Maxim"},
    {"text": "Procedure is the handmaid of justice — know both the timeline and the exception.", "source": "Supreme Court of India Dictum"},
    {"text": "Vigilantibus non dormientibus jura subveniunt — The law aids the vigilant, not those who sleep.", "source": "Classical Equity Maxim"},
    {"text": "Ultra vires acts bind neither the company nor the statute; memorize the boundaries of capacity.", "source": "Ashbury Railway Carriage Rule (1875)"},
    {"text": "Verbis legis non est recedendum — From the plain words of the statute there must be no departure.", "source": "Literal Rule of Construction"},
    {"text": "Read not merely what suits the case, read the proviso that flips the result.", "source": "ICAI Examiner Golden Habit"},
    {"text": "Precision in law is built one clause, one limit, and one daily drill at a time.", "source": "Nani Palkhivala Tradition"},
    {"text": "Actus curiae neminem gravabit — An act of the court shall prejudice no one.", "source": "Constitutional & Procedural Maxim"},
    {"text": "Lex posterior derogat priori — A later specific enactment overrides an earlier general one.", "source": "Statutory Interpretation Principle"},
]


def _section_slug(title: str) -> str:
    s = re.sub(r"[^a-z0-9]+", "-", (title or "").lower()).strip("-")
    return s[:72] or "section"


def _section_url(sec_id: int, title: str) -> str:
    return f"/section/{sec_id}/{_section_slug(title)}"


def _clean_text(text: Optional[str]) -> str:
    if not text:
        return ""
    s = str(text).replace("\t", " ").replace("\\text{", " ").replace("ext{", " ")
    s = s.replace("$", "").replace("{", " ").replace("}", " ")
    return re.sub(r"\s+", " ", s).strip()


@lru_cache(maxsize=1)
def _load_paper2_catalog() -> Dict[str, Any]:
    """Load and cache all 218 Paper 2 sections and enrichment (strictly read-only)."""
    conn = init_db.get_db()
    try:
        rows = conn.execute(
            """
            SELECT s.id, s.chapter_id, s.section_code, s.title, s.applicable_act,
                   s.common_mistakes, s.mnemonic, s.exam_priority, s.is_amended,
                   s.sort_order, c.chapter_number, c.title AS chapter_name,
                   e.clauses_json, e.clues_json, e.trap_json, e.neighbors_json, e.quote_json
            FROM sections s
            JOIN chapters c ON s.chapter_id = c.id
            JOIN subjects sub ON c.subject_id = sub.id
            JOIN law_game_enrichment e ON e.section_id = s.id
            WHERE sub.paper_code = 'PAPER_2'
            ORDER BY c.chapter_number, s.sort_order, s.id
            """
        ).fetchall()
    finally:
        conn.close()

    sections: List[Dict[str, Any]] = []
    by_id: Dict[int, Dict[str, Any]] = {}
    chapters_map: Dict[int, Dict[str, Any]] = {}

    for r in rows:
        item = {
            "id": int(r["id"]),
            "ch": int(r["chapter_number"]),
            "chapter_name": str(r["chapter_name"]),
            "code": str(r["section_code"]).strip(),
            "title": str(r["title"]).strip(),
            "act": _clean_text(r["applicable_act"] or "Companies Act, 2013"),
            "prio": str(r["exam_priority"] or "MEDIUM").upper(),
            "amended": bool(r["is_amended"]),
            "mistake": _clean_text(r["common_mistakes"] or ""),
            "mnemonic": _clean_text(r["mnemonic"] or ""),
            "url": _section_url(int(r["id"]), str(r["title"])),
            "clauses": json.loads(r["clauses_json"]),
            "clues": json.loads(r["clues_json"]),
            "trap": json.loads(r["trap_json"]),
            "neighbors": json.loads(r["neighbors_json"]),
            "quote": json.loads(r["quote_json"]) if r["quote_json"] else {"text": COUNSEL_QUOTES[0]["text"], "source": COUNSEL_QUOTES[0]["source"]},
        }
        sections.append(item)
        by_id[item["id"]] = item

        ch_num = item["ch"]
        if ch_num not in chapters_map:
            short_t = re.sub(r"^Chapter\s+[IVXLC]+:\s*", "", item["chapter_name"]).split("(")[0].strip()
            chapters_map[ch_num] = {
                "chapter_number": ch_num,
                "title": item["chapter_name"],
                "short_title": short_t,
                "section_ids": [],
                "acts": set(),
                "amended_count": 0,
                "high_count": 0,
            }
        ch_entry = chapters_map[ch_num]
        ch_entry["section_ids"].append(item["id"])
        ch_entry["acts"].add(item["act"])
        if item["amended"]:
            ch_entry["amended_count"] += 1
        if item["prio"] == "HIGH":
            ch_entry["high_count"] += 1

    chapters: List[Dict[str, Any]] = []
    for ch_num in sorted(chapters_map.keys()):
        c = chapters_map[ch_num]
        sec_ids = c["section_ids"]
        first_code = by_id[sec_ids[0]]["code"] if sec_ids else ""
        last_code = by_id[sec_ids[-1]]["code"] if sec_ids else ""
        chapters.append(
            {
                "chapter_number": ch_num,
                "title": c["title"],
                "short_title": c["short_title"],
                "total_sections": len(sec_ids),
                "acts": sorted(c["acts"]),
                "amended_count": c["amended_count"],
                "high_count": c["high_count"],
                "range_label": f"{first_code} – {last_code}" if first_code != last_code else first_code,
            }
        )

    return {"sections": sections, "by_id": by_id, "chapters": chapters}


def _compute_rank(xp: int) -> Dict[str, Any]:
    cur_floor, cur_title, cur_color = LAW_RANKS[0]
    next_floor: Optional[int] = None
    next_title: Optional[str] = None
    for idx, (floor, title, color) in enumerate(LAW_RANKS):
        if xp >= floor:
            cur_floor, cur_title, cur_color = floor, title, color
            if idx + 1 < len(LAW_RANKS):
                next_floor, next_title, _ = LAW_RANKS[idx + 1]
            else:
                next_floor, next_title = None, None
    if next_floor is not None and next_floor > cur_floor:
        pct = min(100, max(0, int(round(((xp - cur_floor) / (next_floor - cur_floor)) * 100))))
        xp_to_next = max(0, next_floor - xp)
    else:
        pct = 100
        xp_to_next = 0
    return {
        "rank_title": cur_title,
        "rank_color": cur_color,
        "next_rank_title": next_title,
        "rank_progress_pct": pct,
        "xp_to_next": xp_to_next,
    }


def _safe_player_summary(profile: Dict[str, Any]) -> Dict[str, Any]:
    today = pps.ist_today_str()
    xp_val = int(profile["xp"])
    rank = _compute_rank(xp_val)
    return {
        "player_id": profile["player_id"],
        "recovery_code": profile["recovery_code"],
        "xp": xp_val,
        "rank_title": rank["rank_title"],
        "rank_color": rank["rank_color"],
        "next_rank_title": rank["next_rank_title"],
        "rank_progress_pct": rank["rank_progress_pct"],
        "xp_to_next": rank["xp_to_next"],
        "streak": profile["streak"],
        "best_combo": profile["best_combo"],
        "games_played": profile["games_played"],
        "rounds_solved": profile["rounds_solved"],
        "rounds_correct": profile["rounds_correct"],
        "mastery": profile["mastery"],
        "weak_ids": profile["weak_ids"],
        "today_ist": today,
        "today_daily_best": profile["daily_best"].get(today),
        "tracker_backend": pps.tracker_backend_name(),
    }


def get_overview(player_id: Optional[str]) -> Dict[str, Any]:
    """Return spoiler-free Paper 2 catalog skeleton + persistent player mastery summary."""
    cat = _load_paper2_catalog()
    profile = pps.get_or_create_player(player_id)
    mastery = profile["mastery"]
    weak_set = set(profile["weak_ids"])

    tiles = [
        {
            "id": s["id"],
            "ch": s["ch"],
            "code": s["code"],
            "title": s["title"],
            "act": s["act"],
            "prio": s["prio"],
            "amended": s["amended"],
            "url": s["url"],
            "tier": int(mastery.get(str(s["id"]), 0)),
            "weak": s["id"] in weak_set,
        }
        for s in cat["sections"]
    ]

    return {
        "game_name": "LexForge",
        "subtitle": "CA Law Section & Clause IQ Arcade",
        "paper": "Paper 2: Corporate & Other Laws (May 2027)",
        "total_sections": len(cat["sections"]),
        "quotes": COUNSEL_QUOTES,
        "act_packs": ACT_PACKS,
        "chapters": cat["chapters"],
        "tiles": tiles,
        "player": _safe_player_summary(profile),
    }


def restore_by_code(raw_code: str) -> Optional[Dict[str, Any]]:
    profile = pps.restore_player_by_recovery_code(raw_code)
    if not profile:
        return None
    cat = _load_paper2_catalog()
    mastery = profile["mastery"]
    weak_set = set(profile["weak_ids"])
    tiles = [
        {"id": s["id"], "tier": int(mastery.get(str(s["id"]), 0)), "weak": s["id"] in weak_set}
        for s in cat["sections"]
    ]
    return {"player": _safe_player_summary(profile), "tiles": tiles}


def _select_section_pool(
    scope: str,
    chapters: List[int],
    act_pack: str,
    profile: Dict[str, Any],
) -> List[Dict[str, Any]]:
    cat = _load_paper2_catalog()
    all_secs = cat["sections"]

    if scope == "chapters" and chapters:
        ch_set = set(int(c) for c in chapters)
        pool = [s for s in all_secs if s["ch"] in ch_set]
        if pool:
            return pool

    if scope == "act":
        if act_pack == "companies_all":
            return [s for s in all_secs if "Companies Act" in s["act"]]
        if act_pack == "other_laws":
            return [s for s in all_secs if "Companies Act" not in s["act"]]
        if act_pack == "amended_2027":
            am = [s for s in all_secs if s["amended"]]
            return am if len(am) >= 4 else [s for s in all_secs if s["amended"] or s["prio"] == "HIGH"]
        if act_pack == "high_yield":
            return [s for s in all_secs if s["prio"] == "HIGH"]

    if scope == "weak":
        weak_set = set(profile.get("weak_ids") or [])
        pool = [s for s in all_secs if s["id"] in weak_set]
        if pool:
            return pool

    if scope == "daily":
        # Curated broad pool favoring HIGH priority & May 2027 amendments
        return [s for s in all_secs if s["prio"] == "HIGH" or s["amended"]]

    return all_secs


def _make_detective_round(
    round_idx: int,
    target: Dict[str, Any],
    scope_pool: List[Dict[str, Any]],
    all_sections: List[Dict[str, Any]],
    rng: random.Random,
) -> Dict[str, Any]:
    same_ch = [s for s in scope_pool if s["ch"] == target["ch"] and s["id"] != target["id"]]
    if len(same_ch) < 3:
        same_pool = [s for s in scope_pool if s["id"] != target["id"]]
        same_act = [s for s in all_sections if s["act"] == target["act"] and s["id"] != target["id"]]
        distractor_src = same_pool if len(same_pool) >= 3 else same_act
    else:
        distractor_src = same_ch

    num_distractors = min(5, max(3, len(distractor_src)))
    distractors = rng.sample(distractor_src, k=min(num_distractors, len(distractor_src)))
    candidates = [target] + distractors
    rng.shuffle(candidates)

    return {
        "round_index": round_idx,
        "mode": "detective",
        "target_id": target["id"],
        "revealed_clues": 1,
        "max_points": 300,
        "clues_all": target["clues"],
        "candidates": [
            {"section_id": c["id"], "section_code": c["code"], "title": c["title"], "ch": c["ch"]}
            for c in candidates
        ],
        "answer_id": target["id"],
    }


def _make_chain_round(
    round_idx: int,
    target: Dict[str, Any],
    all_sections: List[Dict[str, Any]],
    rng: random.Random,
) -> Dict[str, Any]:
    ch_secs = [s for s in all_sections if s["ch"] == target["ch"]]
    slot_len = min(5, len(ch_secs))
    try:
        t_pos = next(i for i, s in enumerate(ch_secs) if s["id"] == target["id"])
    except StopIteration:
        t_pos = 0

    max_start = max(0, len(ch_secs) - slot_len)
    start = max(0, min(max_start, t_pos - (slot_len // 2)))
    window = ch_secs[start : start + slot_len]

    # Always hide 2 middle positions (or indices 1 & 2 on 4-slot chapters like Ch 8)
    missing_indices = [1, 3] if slot_len >= 5 else [1, 2]
    missing_ids = [window[i]["id"] for i in missing_indices]

    # Pick 2 distractors from same chapter outside window (or adjacent chapter if small chapter)
    ext_pool = [s for s in ch_secs if s["id"] not in {w["id"] for w in window}]
    if len(ext_pool) < 2:
        ext_pool = [
            s for s in all_sections
            if s["act"] == target["act"] and s["id"] not in {w["id"] for w in window}
        ]
    distractors = rng.sample(ext_pool, k=min(2, len(ext_pool)))

    bank = [window[i] for i in missing_indices] + distractors
    rng.shuffle(bank)

    slots_payload = []
    answer_map: Dict[str, int] = {}
    for idx, sec in enumerate(window):
        if idx in missing_indices:
            answer_map[str(idx)] = sec["id"]
            slots_payload.append(
                {
                    "slot_index": idx,
                    "fixed": False,
                    "hint": sec["clues"][0],
                }
            )
        else:
            slots_payload.append(
                {
                    "slot_index": idx,
                    "fixed": True,
                    "section_id": sec["id"],
                    "section_code": sec["code"],
                    "title": sec["title"],
                }
            )

    return {
        "round_index": round_idx,
        "mode": "chain",
        "target_id": target["id"],
        "chapter_number": target["ch"],
        "chapter_name": target["chapter_name"],
        "max_points": 320,
        "slots": slots_payload,
        "bank": [
            {"section_id": b["id"], "section_code": b["code"], "title": b["title"], "ch": b["ch"]}
            for b in bank
        ],
        "answer_map": answer_map,
    }


def _make_surgery_round(round_idx: int, target: Dict[str, Any], rng: random.Random) -> Dict[str, Any]:
    clauses = list(target["clauses"][:4])
    left_indices = list(range(len(clauses)))
    right_indices = list(range(len(clauses)))
    rng.shuffle(right_indices)
    # Avoid trivially identical unshuffled mapping if possible
    if len(clauses) >= 2 and right_indices == left_indices:
        right_indices[0], right_indices[1] = right_indices[1], right_indices[0]

    prompts = [{"slot_id": f"L{i}", "label": clauses[i]["label"]} for i in left_indices]
    options = [{"opt_id": f"R{j}", "text": clauses[orig_idx]["text"]} for j, orig_idx in enumerate(right_indices)]
    orig_to_opt = {orig_idx: f"R{j}" for j, orig_idx in enumerate(right_indices)}
    answer_pairs = {f"L{i}": orig_to_opt[i] for i in left_indices}

    return {
        "round_index": round_idx,
        "mode": "surgery",
        "target_id": target["id"],
        "section_code": target["code"],
        "title": target["title"],
        "ch": target["ch"],
        "act": target["act"],
        "amended": target["amended"],
        "max_points": 340,
        "prompts": prompts,
        "options": options,
        "answer_pairs": answer_pairs,
    }


def _make_sniper_round(round_idx: int, target: Dict[str, Any], rng: random.Random) -> Dict[str, Any]:
    trap = target["trap"]
    indexed = list(enumerate(trap["statements"]))
    rng.shuffle(indexed)
    statements = [{"opt_idx": pos, "text": txt} for pos, (_, txt) in enumerate(indexed)]
    shuffled_lie_idx = next(pos for pos, (orig_idx, _) in enumerate(indexed) if orig_idx == trap["lie_index"])

    return {
        "round_index": round_idx,
        "mode": "sniper",
        "target_id": target["id"],
        "section_code": target["code"],
        "title": target["title"],
        "ch": target["ch"],
        "act": target["act"],
        "amended": target["amended"],
        "max_points": 280,
        "statements": statements,
        "lie_index": shuffled_lie_idx,
        "why_fake": trap["why_fake"],
    }


def _strip_round_for_client(rnd: Dict[str, Any]) -> Dict[str, Any]:
    """Strict anti-spoiler projection: NEVER expose targets in Detective or answer keys."""
    mode = rnd["mode"]
    base = {
        "round_index": rnd["round_index"],
        "mode": mode,
        "max_points": rnd["max_points"],
    }
    if mode == "detective":
        k = int(rnd["revealed_clues"])
        base.update(
            {
                "revealed_clues": k,
                "clues": rnd["clues_all"][:k],
                "clues_total": 3,
                "candidates": rnd["candidates"],
            }
        )
    elif mode == "chain":
        base.update(
            {
                "chapter_number": rnd["chapter_number"],
                "chapter_name": rnd["chapter_name"],
                "slots": rnd["slots"],
                "bank": rnd["bank"],
            }
        )
    elif mode == "surgery":
        base.update(
            {
                "section_code": rnd["section_code"],
                "title": rnd["title"],
                "ch": rnd["ch"],
                "act": rnd["act"],
                "amended": rnd["amended"],
                "prompts": rnd["prompts"],
                "options": rnd["options"],
            }
        )
    elif mode == "sniper":
        base.update(
            {
                "section_code": rnd["section_code"],
                "title": rnd["title"],
                "ch": rnd["ch"],
                "act": rnd["act"],
                "amended": rnd["amended"],
                "statements": rnd["statements"],
            }
        )
    return base


def start_session(
    player_id: Optional[str],
    scope: str = "all",
    chapters: Optional[List[int]] = None,
    act_pack: str = "all",
    mode: str = "mix",
    style: str = "arcade",
    num_rounds: int = 10,
) -> Dict[str, Any]:
    scope = scope if scope in VALID_SCOPES else "all"
    mode = mode if mode in VALID_MODES else "mix"
    style = style if style in VALID_STYLES else "arcade"
    num_rounds = max(4, min(15, int(num_rounds or 10)))

    profile = pps.get_or_create_player(player_id)
    cat = _load_paper2_catalog()
    pool = _select_section_pool(scope, chapters or [], act_pack, profile)

    # Deterministic seed on Daily Blitz so all CA students face the same daily challenge
    if scope == "daily":
        today = pps.ist_today_str()
        seed_int = int(hashlib.sha256(f"lexforge-daily-{today}".encode("utf-8")).hexdigest()[:8], 16)
        rng = random.Random(seed_int)
        num_rounds = 10
        style = "arcade"
    else:
        rng = random.Random(secrets.randbits(64))

    # Build round target list (prioritize unmastered / weak sections first when available)
    mastery = profile.get("mastery") or {}
    unmastered = [s for s in pool if int(mastery.get(str(s["id"]), 0)) < 2]
    mastered = [s for s in pool if int(mastery.get(str(s["id"]), 0)) >= 2]
    rng.shuffle(unmastered)
    rng.shuffle(mastered)
    ordered_pool = unmastered + mastered
    if not ordered_pool:
        ordered_pool = list(cat["sections"])
        rng.shuffle(ordered_pool)

    chosen_targets: List[Dict[str, Any]] = []
    while len(chosen_targets) < num_rounds:
        remaining = num_rounds - len(chosen_targets)
        batch = list(ordered_pool)
        if len(chosen_targets) > 0:
            rng.shuffle(batch)
        chosen_targets.extend(batch[:remaining])

    # Mode rotation in 'mix' ensures varied brain shifts every round!
    mix_cycle = ["detective", "sniper", "surgery", "chain", "detective", "surgery", "sniper", "chain", "detective", "sniper"]
    rounds_full: List[Dict[str, Any]] = []
    for idx, target in enumerate(chosen_targets):
        r_mode = mix_cycle[idx % len(mix_cycle)] if mode == "mix" else mode
        if r_mode == "detective":
            rounds_full.append(_make_detective_round(idx, target, pool, cat["sections"], rng))
        elif r_mode == "chain":
            rounds_full.append(_make_chain_round(idx, target, cat["sections"], rng))
        elif r_mode == "surgery":
            rounds_full.append(_make_surgery_round(idx, target, rng))
        else:
            rounds_full.append(_make_sniper_round(idx, target, rng))

    session_id = f"lfs_{secrets.token_urlsafe(16)}"
    state = {
        "session_id": session_id,
        "player_id": profile["player_id"],
        "scope": scope,
        "chapters": chapters or [],
        "act_pack": act_pack,
        "mode": mode,
        "style": style,
        "total_rounds": len(rounds_full),
        "current_index": 0,
        "score": 0,
        "combo": 0,
        "max_combo": 0,
        "shield": False,
        "lives": 3 if style == "arcade" else 99,
        "correct_count": 0,
        "answered_indices": [],
        "rounds": rounds_full,
        "finished": False,
    }
    pps.save_game_session(session_id, profile["player_id"], state)

    return {
        "session_id": session_id,
        "scope": scope,
        "mode": mode,
        "style": style,
        "total_rounds": state["total_rounds"],
        "lives": state["lives"],
        "shield": state["shield"],
        "score": 0,
        "combo": 0,
        "round": _strip_round_for_client(rounds_full[0]),
        "player": _safe_player_summary(profile),
    }


def reveal_clue(session_id: str, player_id: str, round_index: int) -> Tuple[Optional[Dict[str, Any]], Optional[str]]:
    """Reveal clue 2 or 3 on the active Detective round server-side."""
    state = pps.load_game_session(session_id, player_id)
    if not state:
        return None, "Session not found or expired."
    if state.get("finished"):
        return None, "Session already completed."
    if int(round_index) != int(state["current_index"]):
        return None, "Round index mismatch."
    rnd = state["rounds"][round_index]
    if rnd["mode"] != "detective":
        return None, "Clues are only available in Section Detective mode."

    cur_k = int(rnd["revealed_clues"])
    if cur_k < 3:
        cur_k += 1
        rnd["revealed_clues"] = cur_k
        rnd["max_points"] = 300 if cur_k == 1 else (200 if cur_k == 2 else 100)
        pps.save_game_session(session_id, player_id, state)

    return _strip_round_for_client(rnd), None


def submit_answer(
    session_id: str,
    player_id: str,
    round_index: int,
    answer: Dict[str, Any],
    elapsed_ms: int = 8000,
) -> Tuple[Optional[Dict[str, Any]], Optional[str]]:
    """Verify player's round submission authoritatively and persist updated progress."""
    state = pps.load_game_session(session_id, player_id)
    if not state:
        return None, "Session not found or expired."
    if state.get("finished"):
        return None, "Session already completed."
    if int(round_index) != int(state["current_index"]) or round_index in state["answered_indices"]:
        return None, "Invalid or duplicate round submission."

    cat = _load_paper2_catalog()
    rnd = state["rounds"][round_index]
    target = cat["by_id"][int(rnd["target_id"])]
    mode = rnd["mode"]

    # Evaluate mode-specific correctness & exact per-item breakdown
    is_correct = False
    detail: Dict[str, Any] = {}
    partial_ratio = 0.0

    if mode == "detective":
        picked = int(answer.get("section_id") or 0)
        is_correct = picked == int(rnd["answer_id"])
        partial_ratio = 1.0 if is_correct else 0.0
        detail = {"picked_id": picked, "correct_id": rnd["answer_id"]}
        explanation = f"{target['code']} — {target['title']}. {target['clues'][0]}"

    elif mode == "chain":
        placements = answer.get("placements") or {}
        ans_map: Dict[str, int] = rnd["answer_map"]
        matches = sum(1 for slot_k, exp_id in ans_map.items() if int(placements.get(slot_k) or 0) == int(exp_id))
        total_slots = max(1, len(ans_map))
        is_correct = matches == total_slots
        partial_ratio = matches / total_slots
        detail = {"matches": matches, "total_slots": total_slots, "correct_map": ans_map}
        ordered_seq = " -> ".join(
            s["section_code"] if s.get("fixed") else cat["by_id"][ans_map[str(s["slot_index"])]]["code"]
            for s in rnd["slots"]
        )
        explanation = f"Exact Statutory Sequence: {ordered_seq}."

    elif mode == "surgery":
        pairs = answer.get("pairs") or {}
        exp_pairs: Dict[str, str] = rnd["answer_pairs"]
        matches = sum(1 for k, exp_v in exp_pairs.items() if str(pairs.get(k) or "") == exp_v)
        total_pairs = max(1, len(exp_pairs))
        is_correct = matches == total_pairs
        partial_ratio = matches / total_pairs
        detail = {"matches": matches, "total_pairs": total_pairs, "correct_pairs": exp_pairs}
        explanation = f"{target['code']}: all {total_pairs} statutory clause & threshold links verified."

    else:  # sniper
        picked_idx = int(answer.get("choice_idx") if answer.get("choice_idx") is not None else -1)
        is_correct = picked_idx == int(rnd["lie_index"])
        partial_ratio = 1.0 if is_correct else 0.0
        detail = {"picked_idx": picked_idx, "lie_index": rnd["lie_index"]}
        explanation = rnd["why_fake"]

    # Combo / Shield / Multiplier / Lives logic
    shield_used = False
    speed_bonus = 0
    points_earned = 0

    if is_correct:
        state["combo"] = int(state["combo"]) + 1
        state["max_combo"] = max(int(state["max_combo"]), state["combo"])
        state["correct_count"] = int(state["correct_count"]) + 1
        mult = min(5, 1 + (state["combo"] - 1) // 2)
        if state["combo"] >= 3:
            state["shield"] = True
        if state["style"] == "arcade" and elapsed_ms <= 6500:
            speed_bonus = 45
        points_earned = int(round((rnd["max_points"] + speed_bonus) * (1.0 + 0.18 * (mult - 1))))
        state["score"] = int(state["score"]) + points_earned
    else:
        mult = 1
        if partial_ratio > 0 and state["style"] == "zen":
            points_earned = int(round(rnd["max_points"] * partial_ratio * 0.4))
            state["score"] = int(state["score"]) + points_earned
        if state["shield"] and state["style"] == "arcade":
            shield_used = True
            state["shield"] = False
            # Shield absorbs penalty — combo drops smoothly instead of harsh wipe, no life lost!
            state["combo"] = max(1, int(state["combo"]) - 1)
        else:
            state["combo"] = 0
            if state["style"] == "arcade":
                state["lives"] = max(0, int(state["lives"]) - 1)

    state["answered_indices"].append(round_index)
    next_idx = round_index + 1
    out_of_lives = state["style"] == "arcade" and int(state["lives"]) <= 0
    reached_end = next_idx >= int(state["total_rounds"])
    completed = reached_end and not out_of_lives
    finished = out_of_lives or reached_end
    state["current_index"] = next_idx
    state["finished"] = finished

    # Persist progress immediately to server player tracker!
    profile = pps.get_or_create_player(player_id)
    today = pps.ist_today_str()
    last_d = profile.get("last_play_date")
    if last_d != today:
        if last_d:
            # Check consecutive IST calendar day
            from datetime import date, timedelta
            try:
                y, m, d = map(int, today.split("-"))
                prev_day = (date(y, m, d) - timedelta(days=1)).isoformat()
                profile["streak"] = int(profile["streak"]) + 1 if last_d == prev_day else 1
            except Exception:
                profile["streak"] = 1
        else:
            profile["streak"] = 1
        profile["last_play_date"] = today

    profile["rounds_solved"] = int(profile["rounds_solved"]) + 1
    if is_correct:
        profile["rounds_correct"] = int(profile["rounds_correct"]) + 1
    profile["xp"] = int(profile["xp"]) + max(15, points_earned // 2)
    profile["best_combo"] = max(int(profile["best_combo"]), int(state["max_combo"]))

    # Update mastery tier (0 -> 1 -> 2 -> 3) & weak list
    sid_str = str(target["id"])
    cur_tier = int((profile.get("mastery") or {}).get(sid_str, 0))
    weak_list: List[int] = list(profile.get("weak_ids") or [])
    if is_correct:
        step_up = 2 if (mode == "detective" and rnd.get("revealed_clues", 1) == 1) else 1
        new_tier = min(3, max(1, cur_tier + step_up))
        profile["mastery"][sid_str] = new_tier
        if target["id"] in weak_list and new_tier >= 2:
            weak_list.remove(target["id"])
    else:
        profile["mastery"][sid_str] = max(0, cur_tier - 1) if cur_tier > 1 else 1
        if target["id"] not in weak_list:
            weak_list.insert(0, target["id"])
    profile["weak_ids"] = weak_list[:200]

    if finished:
        profile["games_played"] = int(profile["games_played"]) + 1
        if state["scope"] == "daily":
            prev_daily = (profile.get("daily_best") or {}).get(today) or {}
            if int(state["score"]) >= int(prev_daily.get("score") or 0):
                profile["daily_best"][today] = {
                    "score": int(state["score"]),
                    "correct": int(state["correct_count"]),
                    "total": int(state["total_rounds"]),
                }

    saved_profile = pps.save_player_profile(profile)
    pps.save_game_session(session_id, player_id, state)

    next_round = _strip_round_for_client(state["rounds"][next_idx]) if not finished else None

    return (
        {
            "round_index": round_index,
            "mode": mode,
            "is_correct": is_correct,
            "partial_ratio": round(partial_ratio, 2),
            "shield_used": shield_used,
            "points_earned": points_earned,
            "speed_bonus": speed_bonus,
            "detail": detail,
            "solution": {
                "section_id": target["id"],
                "section_code": target["code"],
                "title": target["title"],
                "chapter_number": target["ch"],
                "applicable_act": target["act"],
                "explanation": explanation,
                "mnemonic": target["mnemonic"],
                "exam_trap": target["mistake"],
                "quote": target.get("quote") or COUNSEL_QUOTES[int(target["id"]) % len(COUNSEL_QUOTES)],
                "url": target["url"],
            },
            "session": {
                "session_id": session_id,
                "score": state["score"],
                "combo": state["combo"],
                "max_combo": state["max_combo"],
                "multiplier": min(5, 1 + max(0, state["combo"] - 1) // 2) if state["combo"] else 1,
                "shield": state["shield"],
                "lives": state["lives"],
                "correct_count": state["correct_count"],
                "total_rounds": state["total_rounds"],
                "answered_count": len(state["answered_indices"]),
                "completed": completed,
                "game_over": out_of_lives,
                "finished": finished,
            },
            "next_round": next_round,
            "player": _safe_player_summary(saved_profile),
        },
        None,
    )
