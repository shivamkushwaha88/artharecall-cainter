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

  function setButtonLabel(btn, text) {
    if (!btn) return;
    const span = btn.querySelector('span');
    if (span) span.textContent = text;
    else btn.textContent = text;
  }

  function formatINR(num) {
    return '₹' + Math.round(Number(num || 0)).toLocaleString('en-IN');
  }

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

      document.querySelectorAll('[data-bookmark-sec]').forEach((btn) => {
        const id = Number(btn.dataset.bookmarkSec);
        const saved = this.getBookmarks().includes(id);
        btn.classList.toggle('btn-amber', saved);
        setButtonLabel(btn, saved ? 'Bookmarked' : 'Bookmark');
      });
    },

    toggleTheme() {
      const next = document.body.classList.contains('theme-light') ? 'dark' : 'light';
      document.body.classList.toggle('theme-light', next === 'light');
      localStorage.setItem(STORAGE_KEYS.theme, next);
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
    // Global Quick Command Search Modal (Ctrl+K / Header Search)
    // ------------------------------------------------------------------------
    openSearchModal() {
      const modal = document.getElementById('cmd-search-modal');
      const input = document.getElementById('cmd-search-input');
      if (!modal) return;
      modal.classList.add('open');
      if (input) {
        setTimeout(() => input.focus(), 40);
      }
    },

    closeSearchModal() {
      const modal = document.getElementById('cmd-search-modal');
      if (modal) modal.classList.remove('open');
    },

    // ------------------------------------------------------------------------
    // Local JSON Study Backup & Restore + Shareable Mastery Snapshot
    // ------------------------------------------------------------------------
    exportBackup() {
      const payload = {
        app: 'ArthaRecall CA Inter (May 2027)',
        exportedAt: new Date().toISOString(),
        progress: this.getProgressMap(),
        bookmarks: this.getBookmarks(),
        meta: readJSON(STORAGE_KEYS.meta, { streak: 0, xp: 0 }),
        customCards: this.getCustomCards(),
        voice: this.getVoice(),
        speed: this.getSpeed()
      };
      const blob = new Blob([JSON.stringify(payload, null, 2)], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `artharecall-cainter-backup-${todayISO()}.json`;
      document.body.appendChild(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(url);
      const st = document.getElementById('backup-status');
      if (st) st.textContent = 'Backup downloaded';
    },

    importBackup(inputEl) {
      const file = inputEl && inputEl.files && inputEl.files[0];
      const st = document.getElementById('backup-status');
      if (!file) return;
      const reader = new FileReader();
      reader.onload = () => {
        try {
          const data = JSON.parse(String(reader.result || '{}'));
          if (data.progress && typeof data.progress === 'object') writeJSON(STORAGE_KEYS.progress, data.progress);
          if (Array.isArray(data.bookmarks)) writeJSON(STORAGE_KEYS.bookmarks, data.bookmarks);
          if (data.meta && typeof data.meta === 'object') writeJSON(STORAGE_KEYS.meta, data.meta);
          if (Array.isArray(data.customCards)) writeJSON(STORAGE_KEYS.customCards, data.customCards);
          if (data.voice) this.setVoice(data.voice);
          if (data.speed) this.setSpeed(Number(data.speed) || 1.0);
          this.refreshHeaderStats();
          this.refreshMasteryUI();
          if (st) st.textContent = 'Progress restored';
        } catch {
          if (st) st.textContent = 'Invalid JSON backup file';
        }
        inputEl.value = '';
      };
      reader.readAsText(file);
    },

    async shareMasterySnapshot() {
      const map = this.getProgressMap();
      const values = Object.values(map);
      const mastered = values.filter((x) => x.mastered).length;
      const totalCardsEl = document.getElementById('hero-total-cards');
      const total = totalCardsEl ? parseInt(totalCardsEl.dataset.total || '424', 10) : 424;
      const pct = total > 0 ? Math.min(100, Math.round((mastered / total) * 100)) : 0;
      const meta = readJSON(STORAGE_KEYS.meta, { streak: 0, xp: 0 });
      const bookmarks = this.getBookmarks().length;

      const summary = [
        'HeyArtha × CA Inter May 2027 — Mastery Snapshot',
        `Mastered: ${mastered}/${total} cards (${pct}%)`,
        `Streak: ${meta.streak || 0} days · XP: ${meta.xp || 0} · Bookmarks: ${bookmarks}`,
        'Study free at https://cainter.heyartha.com'
      ].join('\n');

      const toast = document.getElementById('mastery-share-toast');
      try {
        if (navigator.share) {
          await navigator.share({ title: 'CA Inter May 2027 Mastery Snapshot', text: summary, url: 'https://cainter.heyartha.com' });
          if (toast) toast.textContent = 'Shared!';
        } else if (navigator.clipboard && navigator.clipboard.writeText) {
          await navigator.clipboard.writeText(summary);
          if (toast) toast.textContent = 'Snapshot copied to clipboard';
        }
      } catch {
        // User dismissed share sheet
      }
      if (toast && toast.textContent) {
        setTimeout(() => { toast.textContent = ''; }, 2800);
      }
    },

    // ------------------------------------------------------------------------
    // Sticky Audio Dock (Neerja & Prabhat Only)
    // ------------------------------------------------------------------------
    playAudio({ sectionId, paperCode, chapterNum, title, voice }) {
      const dock = document.getElementById('audio-dock');
      const audio = document.getElementById('global-audio-el');
      const titleTextEl = document.getElementById('audio-dock-title-text');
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
      document.body.classList.add('audio-dock-open');
      if (titleTextEl) {
        titleTextEl.textContent = (chosenVoice === 'prabhat' ? 'Prabhat · ' : 'Neerja · ') + (title || 'Audio Lecture');
      }
      if (dlEl) {
        dlEl.href = srcUrl + '&download=1';
      }

      audio.src = srcUrl;
      audio.playbackRate = this.getSpeed();
      audio.play().catch(() => {});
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
      document.body.classList.remove('audio-dock-open');
    },

    // ------------------------------------------------------------------------
    // Speech Recognition helper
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
      const span = statusBtn ? statusBtn.querySelector('span') : null;
      const origText = span ? span.textContent : (statusBtn ? statusBtn.textContent : '');
      setButtonLabel(statusBtn, 'Listening...');
      rec.onresult = (e) => {
        const transcript = (e.results && e.results[0] && e.results[0][0]) ? e.results[0][0].transcript : '';
        box.value = (box.value ? box.value + ' ' : '') + transcript;
      };
      rec.onerror = () => setButtonLabel(statusBtn, origText);
      rec.onend = () => setButtonLabel(statusBtn, origText);
      rec.start();
    },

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
      const hits = (res.limit_hits || []).map((x) => `<span class="chip">Hit: ${escapeHTML(x)}</span>`).join(' ');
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
          ${modelAnswer ? `<details style="margin-top:8px;"><summary style="cursor:pointer;font-weight:700;color:#62e0cf;">View ICAI Model Answer</summary><p style="margin:8px 0 0;white-space:pre-line;font-size:0.9rem;color:var(--text-muted);">${escapeHTML(modelAnswer)}</p></details>` : ''}
        </div>
      `;
    }
  };

  window.ArthaApp = ArthaApp;

  // --------------------------------------------------------------------------
  // Interactive 1-Minute "Show the Working" Mini-Simulators
  // --------------------------------------------------------------------------
  function calcIT2025Slabs(ti) {
    const slabs = [
      [400000, 0],
      [400000, 0.05],
      [400000, 0.10],
      [400000, 0.15],
      [400000, 0.20],
      [400000, 0.25],
      [Infinity, 0.30]
    ];
    let rem = Math.max(0, ti);
    let tax = 0;
    for (const [cap, rate] of slabs) {
      if (rem <= 0) break;
      const take = Math.min(rem, cap);
      tax += take * rate;
      rem -= take;
    }
    return tax;
  }

  function initSimulators() {
    const itCard = document.querySelector('[data-sim="it-regime"]');
    if (itCard) {
      const gEl = document.getElementById('sim-it-gross');
      const sEl = document.getElementById('sim-it-salaried');
      const out = document.getElementById('sim-it-out');
      const runIT = () => {
        const gross = Math.max(0, Number(gEl.value || 0));
        const stdDed = Math.min(gross, Number(sEl.value || 0));
        const netTI = Math.max(0, gross - stdDed);
        const rawTax = calcIT2025Slabs(netTI);
        let rebate = 0;
        let marginalRelief = 0;
        let netBeforeCess = rawTax;
        if (netTI <= 1200000) {
          rebate = Math.min(rawTax, 60000);
          netBeforeCess = Math.max(0, rawTax - rebate);
        } else {
          const excessOver12L = netTI - 1200000;
          if (rawTax > excessOver12L) {
            marginalRelief = rawTax - excessOver12L;
            netBeforeCess = excessOver12L;
          }
        }
        const cess = netBeforeCess * 0.04;
        const total = netBeforeCess + cess;
        out.innerHTML = `
          <div>1. Taxable Income after Std Ded (${formatINR(stdDed)}): <strong>${formatINR(netTI)}</strong></div>
          <div>2. Sec 202(1) Slab Tax: <strong>${formatINR(rawTax)}</strong></div>
          <div>3. Sec 156(2) Rebate / Marginal Relief: <strong>-${formatINR(rebate + marginalRelief)}</strong> ${marginalRelief > 0 ? '<span class="badge badge-amended">Marginal Relief Active!</span>' : ''}</div>
          <div>4. Tax + 4% H&amp;EC (${formatINR(cess)}): <strong style="color:var(--p-cyan);font-size:1rem;">${formatINR(total)}</strong></div>
        `;
      };
      gEl.addEventListener('input', runIT);
      sEl.addEventListener('change', runIT);
      runIT();
    }

    const hraCard = document.querySelector('[data-sim="hra"]');
    if (hraCard) {
      const salEl = document.getElementById('sim-hra-sal');
      const recEl = document.getElementById('sim-hra-rec');
      const rntEl = document.getElementById('sim-hra-rent');
      const ctyEl = document.getElementById('sim-hra-city');
      const out = document.getElementById('sim-hra-out');
      const runHRA = () => {
        const sal = Math.max(0, Number(salEl.value || 0));
        const rec = Math.max(0, Number(recEl.value || 0));
        const rent = Math.max(0, Number(rntEl.value || 0));
        const pct = Number(ctyEl.value || 0.5);
        const l1 = rec;
        const l2 = Math.max(0, rent - 0.1 * sal);
        const l3 = pct * sal;
        const exempt = Math.min(l1, l2, l3);
        const taxable = Math.max(0, rec - exempt);
        out.innerHTML = `
          <div>(a) Actual HRA Received: <strong>${formatINR(l1)}/mo</strong></div>
          <div>(b) Rent Paid − 10% Salary: <strong>${formatINR(l2)}/mo</strong></div>
          <div>(c) ${Math.round(pct * 100)}% of Salary: <strong>${formatINR(l3)}/mo</strong></div>
          <div><strong>Exempt = ${formatINR(exempt)}/mo</strong> · <span style="color:var(--p-amber);">Taxable HRA = ${formatINR(taxable)}/mo</span></div>
        `;
      };
      [salEl, recEl, rntEl, ctyEl].forEach((el) => el.addEventListener('input', runHRA));
      runHRA();
    }

    const eoqCard = document.querySelector('[data-sim="eoq"]');
    if (eoqCard) {
      const aEl = document.getElementById('sim-eoq-a');
      const oEl = document.getElementById('sim-eoq-o');
      const cEl = document.getElementById('sim-eoq-c');
      const out = document.getElementById('sim-eoq-out');
      const runEOQ = () => {
        const A = Math.max(1, Number(aEl.value || 1));
        const O = Math.max(1, Number(oEl.value || 1));
        const C = Math.max(0.01, Number(cEl.value || 1));
        const eoq = Math.sqrt((2 * A * O) / C);
        const orders = A / eoq;
        const orderCost = orders * O;
        const carryCost = (eoq / 2) * C;
        out.innerHTML = `
          <div>1. EOQ = sqrt(2 × ${A} × ${O} / ${C}) = <strong style="color:var(--p-cyan);">${eoq.toFixed(1)} units</strong></div>
          <div>2. Optimal Orders / yr: <strong>${orders.toFixed(2)} orders</strong> (every ${(365 / orders).toFixed(0)} days)</div>
          <div>3. Ordering Cost (${formatINR(orderCost)}) = Carrying Cost (${formatINR(carryCost)}) → Combined = <strong>${formatINR(orderCost + carryCost)}/yr</strong></div>
        `;
      };
      [aEl, oEl, cEl].forEach((el) => el.addEventListener('input', runEOQ));
      runEOQ();
    }

    const levCard = document.querySelector('[data-sim="leverage"]');
    if (levCard) {
      const cEl = document.getElementById('sim-lev-c');
      const fcEl = document.getElementById('sim-lev-fc');
      const iEl = document.getElementById('sim-lev-int');
      const pdEl = document.getElementById('sim-lev-pd');
      const out = document.getElementById('sim-lev-out');
      const runLev = () => {
        const C = Number(cEl.value || 0);
        const FC = Number(fcEl.value || 0);
        const I = Number(iEl.value || 0);
        const PDadj = Number(pdEl.value || 0);
        const ebit = C - FC;
        const den = ebit - I - PDadj;
        const dol = ebit !== 0 ? (C / ebit) : NaN;
        const dfl = den !== 0 ? (ebit / den) : NaN;
        const dcl = Number.isFinite(dol) && Number.isFinite(dfl) ? (dol * dfl) : NaN;
        out.innerHTML = `
          <div>EBIT = ${ebit.toFixed(2)} L · Earnings After Pref-Adjusted Denom = ${den.toFixed(2)} L</div>
          <div>DOL (C / EBIT) = <strong>${Number.isFinite(dol) ? dol.toFixed(2) + 'x' : 'Undefined'}</strong> · DFL = <strong>${Number.isFinite(dfl) ? dfl.toFixed(2) + 'x' : 'Undefined'}</strong></div>
          <div>Combined DCL (DOL × DFL) = <strong style="color:var(--p-cyan);">${Number.isFinite(dcl) ? dcl.toFixed(2) + 'x' : 'Undefined'}</strong> (10% Sales ↑ → ${Number.isFinite(dcl) ? (dcl * 10).toFixed(1) : '—'}% EPS ↑)</div>
        `;
      };
      [cEl, fcEl, iEl, pdEl].forEach((el) => el.addEventListener('input', runLev));
      runLev();
    }
  }

  function syncDesktopFooterAccordions() {
    const isDesktop = window.innerWidth >= 768;
    document.querySelectorAll('.footer-col-group').forEach((det) => {
      if (isDesktop) det.open = true;
    });
  }

  document.addEventListener('DOMContentLoaded', () => {
    const savedTheme = localStorage.getItem(STORAGE_KEYS.theme);
    if (savedTheme === 'light') {
      document.body.classList.add('theme-light');
    }

    ArthaApp.refreshHeaderStats();
    ArthaApp.refreshMasteryUI();
    syncDesktopFooterAccordions();
    initSimulators();

    window.addEventListener('resize', () => {
      if (window.innerWidth >= 768) syncDesktopFooterAccordions();
    });

    // Modal Escape / Backdrop close + Ctrl+K Quick Search shortcut
    document.addEventListener('keydown', (e) => {
      if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') {
        e.preventDefault();
        ArthaApp.openSearchModal();
      } else if (e.key === 'Escape') {
        ArthaApp.closeSearchModal();
        ArthaApp.closeSettingsModal();
      }
    });

    ['cmd-search-modal', 'settings-modal'].forEach((id) => {
      const el = document.getElementById(id);
      if (el) {
        el.addEventListener('click', (e) => {
          if (e.target === el) el.classList.remove('open');
        });
      }
    });

    // Quick Search live FTS5 preview inside #cmd-search-modal
    const cmdInput = document.getElementById('cmd-search-input');
    const cmdResults = document.getElementById('cmd-search-results');
    if (cmdInput && cmdResults) {
      let timer = null;
      cmdInput.addEventListener('input', () => {
        clearTimeout(timer);
        const q = cmdInput.value.trim();
        if (q.length < 2) {
          cmdResults.innerHTML = '';
          return;
        }
        timer = setTimeout(async () => {
          try {
            const resp = await fetch('/api/quick-search?q=' + encodeURIComponent(q));
            const data = await resp.json();
            const rows = data.results || [];
            if (!rows.length) {
              cmdResults.innerHTML = '<p style="margin:6px 0;font-size:0.84rem;color:var(--text-dim);">No quick matches — press Enter for full search.</p>';
              return;
            }
            cmdResults.innerHTML = rows.map((r) => `
              <a class="row-card" href="${escapeHTML(r.url)}" style="padding:10px 12px;--paper-accent:${escapeHTML(r.accent)};">
                <div class="row-main">
                  <div style="display:flex;gap:6px;align-items:center;flex-wrap:wrap;">
                    <span class="badge badge-paper">${escapeHTML(r.short)}</span>
                    <span class="row-code">${escapeHTML(r.section_code)}</span>
                    ${r.legacy ? `<span class="badge badge-bridge">1961: ${escapeHTML(r.legacy)}</span>` : ''}
                  </div>
                  <div class="row-title" style="font-size:0.9rem;">${escapeHTML(r.title)}</div>
                </div>
                <span class="chip">Open →</span>
              </a>
            `).join('');
          } catch {
            // Silent ignore on offline quick search
          }
        }, 160);
      });
    }

    if ('serviceWorker' in navigator) {
      navigator.serviceWorker.register('/sw.js').catch(() => {});
    }

    const blindBtn = document.getElementById('blind-recall-btn');
    const studyRoot = document.getElementById('study-recall-root');
    if (blindBtn && studyRoot) {
      blindBtn.addEventListener('click', () => {
        const active = studyRoot.classList.toggle('blind-active');
        setButtonLabel(blindBtn, active ? 'Reveal All' : 'Blind Recall Mode');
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

    document.querySelectorAll('[data-bookmark-sec]').forEach((btn) => {
      btn.addEventListener('click', () => {
        const saved = ArthaApp.toggleBookmark(btn.dataset.bookmarkSec);
        btn.classList.toggle('btn-amber', saved);
        setButtonLabel(btn, saved ? 'Bookmarked' : 'Bookmark');
      });
    });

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
