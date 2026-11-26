"""
api.py - ArthaRecall REST API for heyartha.com Integration
Lightweight FastAPI backend connecting ArthaRecall's SQLite Knowledge Vault
to the heyartha.com web platform (Next.js / React / Mobile).

Changes from the original:
  * CORS no longer allows a wildcard origin alongside credentials. The old
    `allow_origins=["*"]` + `allow_credentials=True` combination is rejected
    by browsers and would have exposed the API to any origin.
  * Grading now delegates to `grading.py`, the SAME module the Streamlit app
    uses. The old API graded with `2 if len(answer) > 30 else 0`, so the
    public API and the app disagreed about what a correct answer was.
  * LLM judging goes through `gemini_router`, so it is routed to a cheap
    model and counted.
  * `review_history` is now written. It was declared in the schema but never
    received a row, so there was no way to see a student's history.
  * The DB helper is imported from `init_db` instead of being duplicated.
  * `/api/recall/due` is capped; it used to return all 206 due cards at once.
  * A `/api/search` endpoint was added with a working multi-word query.
"""

from fastapi import FastAPI, HTTPException, Query
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import List, Optional
import os

import grading
from app_helpers import build_fts_query
from init_db import get_db

DB_FILE = os.path.join(os.path.dirname(__file__), "artharecall.db")

#: Explicit origins only. A wildcard cannot be combined with credentials.
ALLOWED_ORIGINS = [
    "https://heyartha.com",
    "https://www.heyartha.com",
    "https://exams.heyartha.com",
    "https://cainter.heyartha.com",
    "https://www.cainter.heyartha.com",
    "http://localhost:3000",
    "http://localhost:5173",
    "http://localhost:8501",
]


def _allowed_origins() -> List[str]:
    extra = os.environ.get("ARTHARECALL_EXTRA_ORIGINS", "")
    origins = list(ALLOWED_ORIGINS)
    for origin in (o.strip() for o in extra.split(",") if o.strip()):
        if origin not in origins:
            origins.append(origin)
    return origins


app = FastAPI(
    title="ArthaRecall API • CA Inter May 2027",
    description="Backend API for heyartha.com active recall exam prep and statutory memory vault.",
    version="1.1.0"
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=_allowed_origins(),
    allow_credentials=True,
    allow_methods=["GET", "POST", "OPTIONS"],
    allow_headers=["*"],
)


# Pydantic Schemas
class SubjectOut(BaseModel):
    id: int
    paper_code: str
    name: str


class ChapterOut(BaseModel):
    id: int
    chapter_number: int
    title: str
    section_count: int


class SectionOut(BaseModel):
    id: int
    section_code: str
    legacy_1961_ref: Optional[str]
    applicable_act: str
    tax_year: Optional[str]
    title: str
    item_type: str
    bare_act_text: Optional[str]
    key_provisions: str
    thresholds_json: str
    mnemonic: Optional[str]
    common_mistakes: Optional[str]
    exam_priority: str
    is_amended: int
    amendment_note: Optional[str]
    sort_order: int


class RecallCardOut(BaseModel):
    id: int
    section_id: int
    section_code: str
    title: str
    applicable_act: str
    scenario_question: str
    current_bucket: int
    thresholds_json: str
    required_keywords: str


class AnswerSubmission(BaseModel):
    card_id: int
    student_answer: str
    #: Optional: the student's own Gemini key. When omitted the
    #: deployment-level key is used. Students on a shared deployment should
    #: send their own so they spend their own credits.
    api_key: Optional[str] = None


class EvaluationResult(BaseModel):
    deterministic_score: int
    llm_score: int
    total_score: int
    new_bucket: int
    next_review_date: str
    examiner_feedback: str
    missing_keywords: List[str] = []
    limit_hits: List[str] = []
    limit_misses: List[str] = []
    cited: bool = False


# Endpoints
@app.get("/api/health")
def health():
    conn = get_db()
    try:
        sections = conn.execute("SELECT count(*) FROM sections").fetchone()[0]
        cards = conn.execute("SELECT count(*) FROM active_recall_cards").fetchone()[0]
        due = conn.execute(
            "SELECT count(*) FROM active_recall_cards WHERE next_review_date <= date('now')"
        ).fetchone()[0]
    finally:
        conn.close()
    return {
        "status": "ok",
        "target_attempt": "May 2027",
        "db": "connected",
        "sections": sections,
        "cards": cards,
        "cards_due": due,
    }


@app.get("/api/subjects", response_model=List[SubjectOut])
def get_subjects():
    conn = get_db()
    try:
        rows = [dict(r) for r in conn.execute(
            "SELECT id, paper_code, name FROM subjects ORDER BY id").fetchall()]
    finally:
        conn.close()
    return rows


@app.get("/api/chapters/{paper_code}", response_model=List[ChapterOut])
def get_chapters(paper_code: str):
    conn = get_db()
    try:
        rows = [dict(r) for r in conn.execute("""
        SELECT ch.id, ch.chapter_number, ch.title, count(s.id) as section_count
        FROM chapters ch
        JOIN subjects sub ON ch.subject_id = sub.id
        LEFT JOIN sections s ON ch.id = s.chapter_id
        WHERE sub.paper_code = ?
        GROUP BY ch.id
        ORDER BY ch.chapter_number ASC
        """, (paper_code.upper(),)).fetchall()]
    finally:
        conn.close()
    return rows


@app.get("/api/sections/chapter/{chapter_id}", response_model=List[SectionOut])
def get_sections(chapter_id: int, amendments_only: bool = False,
                 limit: int = Query(default=200, ge=1, le=500)):
    conn = get_db()
    try:
        query = "SELECT * FROM sections WHERE chapter_id = ?"
        params = [chapter_id]
        if amendments_only:
            query += " AND is_amended = 1"
        query += " ORDER BY sort_order ASC, id ASC LIMIT ?"
        params.append(limit)
        rows = [dict(r) for r in conn.execute(query, params).fetchall()]
    finally:
        conn.close()
    return rows


@app.get("/api/amendments/may2027", response_model=List[SectionOut])
def get_may2027_amendments():
    conn = get_db()
    try:
        rows = [dict(r) for r in conn.execute("""
        SELECT * FROM sections
        WHERE is_amended = 1
        ORDER BY applicable_act, sort_order ASC, id ASC
        """).fetchall()]
    finally:
        conn.close()
    return rows


@app.get("/api/recall/due", response_model=List[RecallCardOut])
def get_due_recall_cards(limit: int = Query(default=20, ge=1, le=200)):
    """Cards due for review.

    Capped by default. The uncapped version returned all 206 due cards in one
    response, which no client could use.
    """
    conn = get_db()
    try:
        rows = [dict(r) for r in conn.execute("""
        SELECT c.id, c.section_id, s.section_code, s.title, s.applicable_act,
               c.scenario_question, c.current_bucket, s.thresholds_json, c.required_keywords
        FROM active_recall_cards c
        JOIN sections s ON c.section_id = s.id
        WHERE c.next_review_date <= date('now')
        ORDER BY c.current_bucket ASC, c.id ASC
        LIMIT ?
        """, (limit,)).fetchall()]
    finally:
        conn.close()
    return rows


@app.get("/api/search")
def search_sections(q: str, limit: int = Query(default=20, ge=1, le=100),
                    act: Optional[str] = None):
    """Full-text search across the vault.

    Uses the same token-preserving query builder as the Streamlit app, so
    multi-word queries work ('capital gains' returns hits; the old
    sanitizer stripped the space and returned zero).
    """
    conn = get_db()
    try:
        match = build_fts_query(q)
        sql = """
        SELECT s.id, s.section_code, s.title, s.applicable_act,
               s.key_provisions, s.common_mistakes, s.mnemonic, s.exam_priority
        FROM sections s
        JOIN vault_fts f ON s.id = f.rowid
        WHERE vault_fts MATCH ?
        """
        params = [match]
        if act:
            sql += " AND s.applicable_act = ?"
            params.append(act)
        sql += " ORDER BY (s.exam_priority = 'HIGH') DESC, s.sort_order ASC LIMIT ?"
        params.append(limit)
        rows = [dict(r) for r in conn.execute(sql, params).fetchall()]
    finally:
        conn.close()
    return {"query": q, "fts": match, "count": len(rows), "results": rows}


@app.post("/api/recall/evaluate", response_model=EvaluationResult)
def evaluate_card(sub: AnswerSubmission):
    conn = get_db()
    try:
        card = conn.execute("""
        SELECT c.*, s.section_code, s.title, s.thresholds_json, s.key_provisions,
               s.legacy_1961_ref
        FROM active_recall_cards c
        JOIN sections s ON c.section_id = s.id
        WHERE c.id = ?
        """, (sub.card_id,)).fetchone()
        if not card:
            raise HTTPException(status_code=404, detail="Recall card not found")

        # 1. Deterministic scoring (2 marks) — shared with the Streamlit app.
        det = grading.deterministic_score(
            card["thresholds_json"],
            card["section_code"],
            sub.student_answer,
            legacy_ref=card["legacy_1961_ref"],
        )

        # 2. Legal logic (3 marks) — via the cost-routed Gemini client.
        judge = None
        api_key = (sub.api_key or os.environ.get("GEMINI_API_KEY", "")).strip()
        if api_key:
            try:
                import gemini_router
                prompt = grading.build_grader_prompt(
                    question=card["scenario_question"],
                    model_answer=card["model_answer"],
                    required_keywords=card["required_keywords"],
                    student_answer=sub.student_answer,
                )
                text = gemini_router.call("grade", prompt, api_key=api_key)
                judge = grading.parse_grader_response(text)
            except Exception:
                judge = None

        evaluation = grading.evaluate(
            question=card["scenario_question"],
            model_answer=card["model_answer"],
            required_keywords=card["required_keywords"],
            section_code=card["section_code"],
            thresholds_json=card["thresholds_json"],
            student_answer=sub.student_answer,
            legacy_ref=card["legacy_1961_ref"],
            llm_judge=judge,
        )

        # 3. Spaced repetition update + history (skipped on public shared deploy where browsers keep local Leitner state).
        new_bucket, next_date, _demoted = grading.bucket_update(
            card["current_bucket"], evaluation.total_score
        )
        import config_manager
        if not config_manager.is_shared_deploy():
            conn.execute("""
            UPDATE active_recall_cards
            SET current_bucket = ?, next_review_date = ?, last_score = ?, total_reviews = total_reviews + 1
            WHERE id = ?
            """, (new_bucket, next_date.isoformat(), evaluation.total_score, card["id"]))

            conn.execute("""
            INSERT INTO review_history (card_id, student_response, deterministic_score, llm_score,
                                        total_score, missing_keywords, examiner_feedback)
            VALUES (?, ?, ?, ?, ?, ?, ?)
            """, (card["id"], sub.student_answer, evaluation.deterministic_score,
                  evaluation.llm_score, evaluation.total_score,
                  ", ".join(evaluation.missing_keywords), evaluation.examiner_feedback))
            conn.commit()
    finally:
        conn.close()

    return EvaluationResult(
        deterministic_score=evaluation.deterministic_score,
        llm_score=evaluation.llm_score,
        total_score=evaluation.total_score,
        new_bucket=new_bucket,
        next_review_date=next_date.isoformat(),
        examiner_feedback=evaluation.examiner_feedback,
        missing_keywords=evaluation.missing_keywords,
        limit_hits=evaluation.limit_hits,
        limit_misses=evaluation.limit_misses,
        cited=evaluation.cited,
    )


# ---------------------------------------------------------------------------
# FastAPI SSR Web, SEO, Bundle, Audio & Voice Endpoints for cainter.heyartha.com
# ---------------------------------------------------------------------------

import hashlib
from fastapi import Request
from fastapi.middleware.gzip import GZipMiddleware
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles

import audio_generator
import speech_cleaner
import vault_service
import seo_web

app.add_middleware(GZipMiddleware, minimum_size=500)


@app.middleware("http")
async def _security_and_cache_headers(request: Request, call_next):
    response = await call_next(request)
    response.headers.setdefault("X-Content-Type-Options", "nosniff")
    response.headers.setdefault("Referrer-Policy", "strict-origin-when-cross-origin")
    if request.url.path.startswith("/static/"):
        response.headers.setdefault("Cache-Control", "public, max-age=86400")
    elif request.url.path in ("/sitemap.xml", "/robots.txt", "/llms.txt"):
        response.headers.setdefault("Cache-Control", "public, max-age=3600")
    return response


_STATIC_DIR = os.path.join(os.path.dirname(os.path.abspath(__file__)), "static")
if os.path.isdir(_STATIC_DIR):
    app.mount("/static", StaticFiles(directory=_STATIC_DIR), name="static")


@app.api_route("/_stcore/health", methods=["GET", "HEAD"])
def stcore_health_alias():
    """Keep legacy UptimeRobot monitor green after migrating from Streamlit to FastAPI."""
    return {"status": "ok", "engine": "fastapi"}


@app.get("/api/vault/bundle")
def api_vault_bundle():
    """Lightweight JSON bundle of all 416 sections & recall cards for instant mobile recall."""
    return vault_service.get_recall_bundle()


@app.get("/api/audio/synthesize")
def api_audio_synthesize(
    section_id: Optional[int] = Query(None, ge=1),
    paper_code: Optional[str] = Query(None, max_length=24),
    chapter_number: Optional[int] = Query(None, ge=1),
    voice: str = Query("neerja", max_length=16),
    download: int = Query(0),
):
    """Synthesize Indian-accent Neerja or Prabhat MP3 audio for a section or chapter."""
    chosen_voice = (
        audio_generator.VOICE_MALE
        if voice.strip().lower() == "prabhat"
        else audio_generator.VOICE_PRIMARY
    )
    speech_parts: List[str] = []
    label = "artharecall"

    if section_id:
        sec = vault_service.get_section_detail(section_id)
        if not sec:
            raise HTTPException(status_code=404, detail="Section not found")
        label = f"sec_{sec['id']}_{sec['section_code']}"
        raw_text = (
            f"{sec['section_code']}. {sec['title']}. "
            f"{sec['key_provisions'] or sec['bare_act_text']}. "
            + (f"Memory Hook: {sec['mnemonic']}. " if sec.get("mnemonic") else "")
            + (f"Exam Trap: {sec['common_mistakes']}." if sec.get("common_mistakes") else "")
        )
        speech_parts.append(speech_cleaner.advanced_legal_speech_cleaner(raw_text))
    elif paper_code and chapter_number:
        chap = vault_service.get_chapter_detail(paper_code, chapter_number)
        if not chap:
            raise HTTPException(status_code=404, detail="Chapter not found")
        label = f"{paper_code}_ch_{chapter_number}"
        speech_parts.append(
            f"{chap['paper']['name']}, Chapter {chapter_number}: {chap['chapter']['title']}."
        )
        for s in chap["sections"][:12]:
            snippet = f"{s['section_code']}. {s['title']}. {s['key_provisions'] or s['bare_act_text']}"
            speech_parts.append(speech_cleaner.advanced_legal_speech_cleaner(snippet))
    else:
        raise HTTPException(status_code=400, detail="Provide section_id or paper_code + chapter_number")

    spoken_text = " ".join(p for p in speech_parts if p).strip()
    digest = hashlib.md5(f"{chosen_voice}:{spoken_text}".encode("utf-8")).hexdigest()[:12]
    safe_base = "".join(ch if ch.isalnum() or ch in ("_", "-") else "_" for ch in f"{label}_{voice}_{digest}")

    try:
        mp3_path = audio_generator.generate_audio_file(
            spoken_text[:4500], safe_base, voice=chosen_voice, rate="-2%"
        )
    except Exception as exc:
        raise HTTPException(status_code=503, detail=f"Audio synthesis unavailable: {exc}")

    if not mp3_path or not os.path.exists(mp3_path):
        raise HTTPException(status_code=503, detail="Audio generation returned empty file")

    headers = {}
    if download:
        headers["Content-Disposition"] = f'attachment; filename="{safe_base}.mp3"'
    return FileResponse(mp3_path, media_type="audio/mpeg", headers=headers)


class VoiceExtractRequest(BaseModel):
    text: str
    api_key: Optional[str] = None


@app.post("/api/voice/extract")
def api_voice_extract(req: VoiceExtractRequest):
    """Extract structured CA Inter flashcards from lecture text/dictation."""
    clean_text = (req.text or "").strip()
    if len(clean_text) < 10:
        raise HTTPException(status_code=400, detail="Note text is too short")

    api_key = (req.api_key or os.environ.get("GEMINI_API_KEY", "")).strip()
    if api_key:
        try:
            import gemini_router
            prompt = (
                "Convert these CA Intermediate May 2027 study notes into a JSON array (max 3 items). "
                "Each object must have keys: paper_code, section_code, title, applicable_act, "
                "key_provisions, thresholds (object of limit name->value), mnemonic, common_mistakes, "
                "scenario_question, model_answer, required_keywords (comma string).\n\nNotes:\n"
                + clean_text[:4000]
            )
            parsed = gemini_router.call_json("extract", prompt, api_key=api_key)
            if isinstance(parsed, dict) and "cards" in parsed:
                parsed = parsed["cards"]
            if isinstance(parsed, list) and parsed:
                return {"cards": parsed, "engine": "gemini-flash"}
        except Exception:
            pass

    cards = vault_service.heuristic_extract_cards(clean_text)
    return {"cards": cards, "engine": "deterministic-extractor"}


app.include_router(seo_web.router)

