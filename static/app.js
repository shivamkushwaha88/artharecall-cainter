/* ==========================================================================
   ArthaRecall CA Inter (May 2027) — Zero-Login PWA Client Engine
   ========================================================================== */

(() => {
  'use strict';

  const STORAGE_KEYS = {
    progress: 'artha_progress_v1',
    bookmarks: 'artha_bookmarks_v1',
    meta: 'artha_meta_v1',
    voice: 'artha_voice_v1',
    speed: 'artha_audio_speed_v1',
    theme: 'artha_theme_v1',
    apiKey: 'artha_gemini_key',
    customCards: 'artha_custom_cards_v1',
    bundle: 'artha_bundle_cache_v1'
  };

  function readJSON(key, fallback) {
    try {
      const raw = localStorage.getItem(key);
      return raw ? JSON.parse(raw) : fallback;
    } catch {
      return fallback;
    }
  }

  function writeJSON(key, val) {
    try {
      localStorage.setItem(key, JSON.stringify(val));
    } catch {
      // Ignore quota errors in private browsing
    }
  }

  function todayISO() {
    return new Date().toISOString().slice(0, 10);
  }

  function addDaysISO(days) {
    const d = new Date();
    d.setDate(d.getDate() + days);
    return d.toISOString().slice(0, 10);
  }

  function escapeHTML(str) {
    return String(str || '')
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;')
      .replace(/'/g, '&#39;');
  }

  // --------------------------------------------------------------------------
  // Theme, Streak, Bookmarks, Settings & Custom Cards State
  // --------------------------------------------------------------------------

  const ArthaApp = {
    getProgressMap() {
      return readJSON(STORAGE_KEYS.progress, {});
    },

    saveCardResult(cardId, score, bucket, nextDate) {
      const map = this.getProgressMap();
      const k = String(cardId);
      const prev = map[k] || { reviews: 0 };
      map[k] = {
        bucket: bucket || (score >= 3 ? Math.min(4, (prev.bucket || 1) + 1) : 1),
        nextDate: nextDate || addDaysISO(score >= 3 ? 3 : 1),
        lastScore: score,
        reviews: (prev.reviews || 0) + 1,
        mastered: score >= 3,
        updatedAt: todayISO()
      };
      writeJSON(STORAGE_KEYS.progress, map);

      // Update streak & XP
      const meta = readJSON(STORAGE_KEYS.meta, { streak: 0, xp: 0, lastStudyDate: '' });
      const today = todayISO();
      if (meta.lastStudyDate !== today) {
        const yest = addDaysISO(-1);
        meta.streak = meta.lastStudyDate === yest ? (meta.streak || 0) + 1 : 1;
        meta.lastStudyDate = today;
      }
      meta.xp = (meta.xp || 0) + 10 + (score * 4);
      writeJSON(STORAGE_KEYS.meta, meta);
      this.refreshHeaderStats();
      this.refreshMasteryUI();
    },

    getBookmarks() {
      return readJSON(STORAGE_KEYS.bookmarks, []);
    },

    toggleBookmark(secId) {
      const id = Number(secId);
      let list = this.getBookmarks();
      if (list.includes(id)) {
        list = list.filter((x) => x !== id);
      } else {
        list.push(id);
      }
      writeJSON(STORAGE_KEYS.bookmarks, list);
      return list.includes(id);
    },

    getVoice() {
      return localStorage.getItem(STORAGE_KEYS.voice) || 'neerja';
    },

    setVoice(v) {
      localStorage.setItem(STORAGE_KEYS.voice, v === 'prabhat' ? 'prabhat' : 'neerja');
    },

    getSpeed() {
      return parseFloat(localStorage.getItem(STORAGE_KEYS.speed) || '1.0') || 1.0;
    },

    setSpeed(s) {
      localStorage.setItem(STORAGE_KEYS.speed, String(s));
      const audio = document.getElementById('global-audio-el');
      if (audio) audio.playbackRate = s;
    },

    getApiKey() {
      return (localStorage.getItem(STORAGE_KEYS.apiKey) || '').trim();
    },

    setApiKey(k) {
      const clean = (k || '').trim();
      if (clean) localStorage.setItem(STORAGE_KEYS.apiKey, clean);
      else localStorage.removeItem(STORAGE_KEYS.apiKey);
    },

    getCustomCards() {
      return readJSON(STORAGE_KEYS.customCards, []);
    },

    addCustomCards(cards) {
      const existing = this.getCustomCards();
      const merged = cards.map((c, idx) => ({
        ...c,
        id: 'custom_' + Date.now() + '_' + idx,
        createdAt: todayISO()
      })).concat(existing);
      writeJSON(STORAGE_KEYS.customCards, merged);
      return merged;
    },

    clearCustomCard(id) {
      const next = this.getCustomCards().filter((c) => c.id !== id);
      writeJSON(STORAGE_KEYS.customCards, next);
      return next;
    },

    async fetchBundle() {
      const cached = readJSON(STORAGE_KEYS.bundle, null);
      if (cached && Array.isArray(cached.items) && (Date.now() - cached.ts < 600000)) {
        return cached.items;
      }
      const res = await fetch('/api/vault/bundle');
      if (!res.ok) throw new Error('Failed to load recall bundle');
      const items = await res.json();
      writeJSON(STORAGE_KEYS.bundle, { ts: Date.now(), items });
      return items;
    },

    refreshHeaderStats() {
      const meta = readJSON(STORAGE_KEYS.meta, { streak: 0, xp: 0 });
      const elStreak = document.getElementById('hdr-streak');
      const elXp = document.getElementById('hdr-xp');
      if (elStreak) elStreak.textContent = String(meta.streak || 0);
      if (elXp) elXp.textContent = String(meta.xp || 0);
    },

    refreshMasteryUI() {
      const map = this.getProgressMap();
      const values = Object.values(map);
      const mastered = values.filter((x) => x.mastered).length;
      const totalCardsEl = document.getElementById('hero-total-cards');
      const totalCards = totalCardsEl ? parseInt(totalCardsEl.dataset.total || '424', 10) : 424;
      const pct = totalCards > 0 ? Math.min(100, Math.round((mastered / totalCards) * 100)) : 0;

      const pctEl = document.getElementById('hero-mastery-pct');
      const ringEl = document.getElementById('hero-mastery-ring');
      const countEl = document.getElementById('hero-mastered-count');
      if (pctEl) pctEl.textContent = pct + '%';
      if (countEl) countEl.textContent = mastered + ' / ' + totalCards + ' mastered';
      if (ringEl) {
        const circ = 175.9;
        ringEl.style.strokeDashoffset = String(circ - (pct / 100) * circ);
      }

      // Highlight individual card statuses if present on page
      document.querySelectorAll('[data-bookmark-sec]').forEach((btn) => {
        const id = Number(btn.dataset.bookmarkSec);
        const saved = this.getBookmarks().includes(id);
        btn.classList.toggle('btn-amber', saved);
        btn.textContent = saved ? '★ Bookmarked' : '☆ Bookmark';
      });
    },

    toggleTheme() {
      const next = document.body.classList.contains('theme-light') ? 'dark' : 'light';
      document.body.classList.toggle('theme-light', next === 'light');
      localStorage.setItem(STORAGE_KEYS.theme, next);
      const btn = document.getElementById('theme-toggle-btn');
      if (btn) btn.textContent = next === 'light' ? '🌙' : '☀️';
    },

    openSettingsModal() {
      const modal = document.getElementById('settings-modal');
      if (!modal) return;
      const keyInput = document.getElementById('settings-gemini-key');
      const voiceSel = document.getElementById('settings-voice');
      const speedSel = document.getElementById('settings-speed');
      if (keyInput) keyInput.value = this.getApiKey();
      if (voiceSel) voiceSel.value = this.getVoice();
      if (speedSel) speedSel.value = String(this.getSpeed());
      modal.classList.add('open');
    },

    closeSettingsModal() {
      const modal = document.getElementById('settings-modal');
      if (modal) modal.classList.remove('open');
    },

    saveSettings() {
      const keyInput = document.getElementById('settings-gemini-key');
      const voiceSel = document.getElementById('settings-voice');
      const speedSel = document.getElementById('settings-speed');
      if (keyInput) this.setApiKey(keyInput.value);
      if (voiceSel) this.setVoice(voiceSel.value);
      if (speedSel) this.setSpeed(parseFloat(speedSel.value || '1.0'));
      this.closeSettingsModal();
      const msg = document.getElementById('settings-toast');
      if (msg) {
        msg.textContent = 'Saved in this browser';
        setTimeout(() => { msg.textContent = ''; }, 2500);
      }
    },

    // ------------------------------------------------------------------------
    // Sticky Audio Dock (Neerja & Prabhat Only)
    // ------------------------------------------------------------------------
    playAudio({ sectionId, chapterId, paperCode, chapterNum, title, voice }) {
      const dock = document.getElementById('audio-dock');
      const audio = document.getElementById('global-audio-el');
      const titleEl = document.getElementById('audio-dock-title');
      const dlEl = document.getElementById('audio-dock-dl');
      const voiceSel = document.getElementById('audio-dock-voice');
      if (!dock || !audio) return;

      const chosenVoice = voice || (voiceSel ? voiceSel.value : this.getVoice()) || 'neerja';
      this.setVoice(chosenVoice);
      if (voiceSel) voiceSel.value = chosenVoice;

      const params = new URLSearchParams();
      if (sectionId) params.set('section_id', String(sectionId));
      else if (paperCode && chapterNum) {
        params.set('paper_code', String(paperCode));
        params.set('chapter_number', String(chapterNum));
      }
      params.set('voice', chosenVoice);

      const srcUrl = '/api/audio/synthesize?' + params.toString();
      dock.dataset.lastQuery = JSON.stringify({ sectionId, paperCode, chapterNum, title });
      dock.classList.add('open');
      if (titleEl) titleEl.textContent = (chosenVoice === 'prabhat' ? '🎙️ Prabhat · ' : '🎙️ Neerja · ') + (title || 'Audio Lecture');
      if (dlEl) {
        dlEl.href = srcUrl + '&download=1';
      }

      audio.src = srcUrl;
      audio.playbackRate = this.getSpeed();
      audio.play().catch(() => {
        // User interaction will start playback via native controls
      });
    },

    switchDockVoice(voice) {
      const dock = document.getElementById('audio-dock');
      if (!dock || !dock.dataset.lastQuery) {
        this.setVoice(voice);
        return;
      }
      const meta = JSON.parse(dock.dataset.lastQuery);
      meta.voice = voice;
      this.playAudio(meta);
    },

    closeAudioDock() {
      const dock = document.getElementById('audio-dock');
      const audio = document.getElementById('global-audio-el');
      if (audio) audio.pause();
      if (dock) dock.classList.remove('open');
    },

    // ------------------------------------------------------------------------
    // Speech Recognition helper (Mobile Android Chrome Viva / Voice Notes)
    // ------------------------------------------------------------------------
    startSpeechToInput(targetTextareaId, statusBtn) {
      const SR = window.SpeechRecognition || window.webkitSpeechRecognition;
      const box = document.getElementById(targetTextareaId);
      if (!box) return;
      if (!SR) {
        alert('Voice microphone input works in Chrome/Edge on Android or Desktop. Type your answer below!');
        return;
      }
      const rec = new SR();
      rec.lang = 'en-IN';
      rec.interimResults = false;
      rec.maxAlternatives = 1;
      const origText = statusBtn ? statusBtn.textContent : '';
      if (statusBtn) statusBtn.textContent = '🔴 Listening...';
      rec.onresult = (e) => {
        const transcript = (e.results && e.results[0] && e.results[0][0]) ? e.results[0][0].transcript : '';
        box.value = (box.value ? box.value + ' ' : '') + transcript;
      };
      rec.onerror = () => {
        if (statusBtn) statusBtn.textContent = origText;
      };
      rec.onend = () => {
        if (statusBtn) statusBtn.textContent = origText;
      };
      rec.start();
    },

    // ------------------------------------------------------------------------
    // Evaluate answer against FastAPI /api/recall/evaluate (deterministic + optional Gemini)
    // ------------------------------------------------------------------------
    async evaluateAnswer({ cardId, answer, modelAnswer, requiredKeywords }) {
      const apiKey = this.getApiKey();
      try {
        const res = await fetch('/api/recall/evaluate', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            card_id: Number(cardId),
            student_answer: answer,
            api_key: apiKey || null
          })
        });
        if (!res.ok) throw new Error('Server error ' + res.status);
        const data = await res.json();
        this.saveCardResult(cardId, data.total_score, data.new_bucket, data.next_review_date);
        return data;
      } catch (err) {
        // Offline client-side keyword fallback
        const ans = (answer || '').toLowerCase();
        const kws = String(requiredKeywords || '')
          .split(/[,;|]/)
          .map((x) => x.trim().toLowerCase())
          .filter(Boolean);
        const hits = kws.filter((k) => ans.includes(k));
        const misses = kws.filter((k) => !ans.includes(k));
        const ratio = kws.length ? hits.length / kws.length : (ans.length > 20 ? 0.6 : 0.2);
        const total = Math.max(0, Math.min(5, Math.round(ratio * 5)));
        const bucket = total >= 3 ? 2 : 1;
        const nextDate = addDaysISO(total >= 3 ? 3 : 1);
        this.saveCardResult(cardId, total, bucket, nextDate);
        return {
          deterministic_score: Math.min(2, Math.round(ratio * 2)),
          llm_score: Math.max(0, total - Math.min(2, Math.round(ratio * 2))),
          total_score: total,
          new_bucket: bucket,
          next_review_date: nextDate,
          examiner_feedback: 'Offline self-check score (' + hits.length + '/' + (kws.length || 1) + ' key terms matched). Reconnect for full ICAI statutory check.',
          missing_keywords: misses,
          limit_hits: hits,
          limit_misses: misses,
          cited: false,
          model_answer: modelAnswer
        };
      }
    },

    renderVerdictHTML(res, modelAnswer) {
      const pass = res.total_score >= 3;
      const badgeCls = pass ? 'badge-amended' : 'badge-high';
      const hits = (res.limit_hits || []).map((x) => `<span class="chip">✓ ${escapeHTML(x)}</span>`).join(' ');
      const misses = (res.missing_keywords || []).concat(res.limit_misses || [])
        .map((x) => `<span class="chip">Missing: ${escapeHTML(x)}</span>`).join(' ');
      return `
        <div class="verdict-box">
          <div class="score-row">
            <span class="badge ${badgeCls}">${res.total_score} / 5 Marks · ${pass ? 'PASSED' : 'REVISE AGAIN'}</span>
            <span class="chip">Limits: ${res.deterministic_score}/2</span>
            <span class="chip">Logic: ${res.llm_score}/3</span>
            <span class="chip">Next Review: ${escapeHTML(res.next_review_date)} (Bucket ${res.new_bucket})</span>
          </div>
          <p style="margin:6px 0;font-size:0.92rem;"><strong>Examiner Verdict:</strong> ${escapeHTML(res.examiner_feedback)}</p>
          ${hits || misses ? `<div style="display:flex;flex-wrap:wrap;gap:6px;margin:8px 0;">${hits} ${misses}</div>` : ''}
          ${modelAnswer ? `<details style="margin-top:8px;"><summary style="cursor:pointer;font-weight:700;color:#7dd3fc;">View ICAI Model Answer</summary><p style="margin:8px 0 0;white-space:pre-line;font-size:0.9rem;color:var(--text-muted);">${escapeHTML(modelAnswer)}</p></details>` : ''}
        </div>
      `;
    }
  };

  window.ArthaApp = ArthaApp;

  // --------------------------------------------------------------------------
  // DOM Initialization on Page Load
  // --------------------------------------------------------------------------

  document.addEventListener('DOMContentLoaded', () => {
    // Restore theme
    const savedTheme = localStorage.getItem(STORAGE_KEYS.theme);
    if (savedTheme === 'light') {
      document.body.classList.add('theme-light');
      const tbtn = document.getElementById('theme-toggle-btn');
      if (tbtn) tbtn.textContent = '🌙';
    }

    ArthaApp.refreshHeaderStats();
    ArthaApp.refreshMasteryUI();

    // Register Service Worker for installable PWA + offline fallback
    if ('serviceWorker' in navigator) {
      navigator.serviceWorker.register('/sw.js').catch(() => {});
    }

    // Blind Recall Toggle + tap-to-reveal per box
    const blindBtn = document.getElementById('blind-recall-btn');
    const studyRoot = document.getElementById('study-recall-root');
    if (blindBtn && studyRoot) {
      blindBtn.addEventListener('click', () => {
        const active = studyRoot.classList.toggle('blind-active');
        blindBtn.textContent = active ? '👁️ Reveal All' : '🙈 Blind Recall Mode';
        blindBtn.classList.toggle('btn-violet', active);
        if (!active) {
          studyRoot.querySelectorAll('.blind-target').forEach((el) => el.classList.remove('revealed'));
        }
      });
      studyRoot.querySelectorAll('.blind-target').forEach((el) => {
        el.addEventListener('click', () => {
          if (studyRoot.classList.contains('blind-active')) {
            el.classList.toggle('revealed');
          }
        });
      });
    }

    // Bookmark button
    document.querySelectorAll('[data-bookmark-sec]').forEach((btn) => {
      btn.addEventListener('click', () => {
        const saved = ArthaApp.toggleBookmark(btn.dataset.bookmarkSec);
        btn.classList.toggle('btn-amber', saved);
        btn.textContent = saved ? '★ Bookmarked' : '☆ Bookmark';
      });
    });

    // Inline Quick Recall Evaluator on Section pages
    const secForm = document.getElementById('section-quick-recall-form');
    if (secForm) {
      secForm.addEventListener('submit', async (e) => {
        e.preventDefault();
        const cardId = secForm.dataset.cardId;
        const modelAns = secForm.dataset.modelAnswer || '';
        const kws = secForm.dataset.keywords || '';
        const txt = document.getElementById('section-recall-input');
        const out = document.getElementById('section-recall-output');
        const submitBtn = secForm.querySelector('button[type="submit"]');
        if (!txt || !out || !txt.value.trim()) return;
        if (submitBtn) submitBtn.disabled = true;
        out.innerHTML = '<p style="color:var(--text-dim);">Evaluating against ICAI statutory thresholds...</p>';
        const res = await ArthaApp.evaluateAnswer({
          cardId,
          answer: txt.value,
          modelAnswer: modelAns,
          requiredKeywords: kws
        });
        out.innerHTML = ArthaApp.renderVerdictHTML(res, modelAns);
        if (submitBtn) submitBtn.disabled = false;
      });
    }
  });
})();
