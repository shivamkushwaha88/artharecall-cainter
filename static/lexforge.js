/* ==========================================================================
   LexForge — CA Law Section & Clause IQ Arcade (/law-arcade)
   Zero-Spoiler Client Engine + Web Audio SFX + Server Progress Tracker
   ========================================================================== */

(() => {
  'use strict';

  const LS_PLAYER_KEY = 'lexforge_player_id_v1';
  const LS_SFX_KEY = 'lexforge_sfx_enabled_v1';
  const CK_PLAYER_KEY = 'lexforge_pid';

  function esc(str) {
    return String(str == null ? '' : str)
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;')
      .replace(/'/g, '&#39;');
  }

  function readCookie(name) {
    const parts = (document.cookie || '').split(';');
    for (const part of parts) {
      const [k, ...rest] = part.trim().split('=');
      if (k === name) return decodeURIComponent(rest.join('=') || '');
    }
    return '';
  }

  function persistPlayerId(pid) {
    if (!pid) return;
    try {
      localStorage.setItem(LS_PLAYER_KEY, pid);
    } catch (_) {}
    try {
      const maxAge = 60 * 60 * 24 * 365;
      const secure = window.location.protocol === 'https:' ? '; Secure' : '';
      document.cookie = `${CK_PLAYER_KEY}=${encodeURIComponent(pid)}; Max-Age=${maxAge}; Path=/; SameSite=Lax${secure}`;
    } catch (_) {}
  }

  function getSavedPlayerId() {
    try {
      const ls = localStorage.getItem(LS_PLAYER_KEY);
      if (ls && ls.length >= 12) return ls;
    } catch (_) {}
    const ck = readCookie(CK_PLAYER_KEY);
    if (ck && ck.length >= 12) {
      persistPlayerId(ck);
      return ck;
    }
    return '';
  }

  // -------------------------------------------------------------------------
  // Web Audio API Synthesized Arcade SFX (Zero External Audio Dependencies)
  // -------------------------------------------------------------------------
  const SoundFX = {
    enabled: true,
    ctx: null,
    init() {
      try {
        const saved = localStorage.getItem(LS_SFX_KEY);
        if (saved === '0') this.enabled = false;
      } catch (_) {}
    },
    toggle() {
      this.enabled = !this.enabled;
      try {
        localStorage.setItem(LS_SFX_KEY, this.enabled ? '1' : '0');
      } catch (_) {}
      if (this.enabled) this.playTap();
      return this.enabled;
    },
    _ensureCtx() {
      if (!this.enabled) return null;
      const AudioCtx = window.AudioContext || window.webkitAudioContext;
      if (!AudioCtx) return null;
      if (!this.ctx) this.ctx = new AudioCtx();
      if (this.ctx.state === 'suspended') {
        this.ctx.resume().catch(() => {});
      }
      return this.ctx;
    },
    _tone(freq, startOffset, duration, type = 'sine', gainVal = 0.08) {
      const ctx = this._ensureCtx();
      if (!ctx) return;
      const now = ctx.currentTime + startOffset;
      const osc = ctx.createOscillator();
      const gain = ctx.createGain();
      osc.type = type;
      osc.frequency.setValueAtTime(freq, now);
      gain.gain.setValueAtTime(0.0001, now);
      gain.gain.exponentialRampToValueAtTime(gainVal, now + 0.015);
      gain.gain.exponentialRampToValueAtTime(0.0001, now + duration);
      osc.connect(gain);
      gain.connect(ctx.destination);
      osc.start(now);
      osc.stop(now + duration + 0.02);
    },
    playTap() {
      this._tone(680, 0, 0.06, 'triangle', 0.05);
    },
    playClue() {
      this._tone(523.25, 0, 0.09, 'sine', 0.06);
      this._tone(659.25, 0.06, 0.11, 'sine', 0.06);
    },
    playCorrect(combo) {
      const boost = Math.min(4, Math.max(0, (combo || 1) - 1)) * 28;
      this._tone(523.25 + boost, 0, 0.11, 'triangle', 0.08);
      this._tone(659.25 + boost, 0.07, 0.12, 'triangle', 0.08);
      this._tone(783.99 + boost, 0.14, 0.18, 'sine', 0.09);
    },
    playShield() {
      this._tone(440, 0, 0.14, 'triangle', 0.08);
      this._tone(880, 0.08, 0.18, 'sine', 0.07);
    },
    playWrong() {
      this._tone(210, 0, 0.14, 'sawtooth', 0.055);
      this._tone(160, 0.1, 0.18, 'sawtooth', 0.05);
    },
    playVictory() {
      const notes = [523.25, 659.25, 783.99, 1046.5];
      notes.forEach((n, i) => this._tone(n, i * 0.08, 0.22, 'triangle', 0.08));
    },
  };

  // -------------------------------------------------------------------------
  // State & DOM Refs
  // -------------------------------------------------------------------------
  const state = {
    overview: null,
    player: null,
    tiles: [],
    selectedChapters: new Set(),
    selectedMode: 'mix',
    selectedStyle: 'arcade',
    selectedActPack: 'all',
    activeView: 'lobby', // 'lobby' | 'arena' | 'wall'

    // Active run state
    sessionId: null,
    runMeta: null,
    currentRound: null,
    roundStartedAt: 0,
    timerHandle: null,
    roundTimeLimitSec: 32,
    pendingNextRound: null,
    lastResult: null,
    lockedSubmission: false,

    // Mode sub-state
    chainPlacements: {},   // slot_index -> section_id
    chainActiveSlot: null, // int
    surgeryPairs: {},      // Lx -> Ry
    surgeryActiveLeft: 'L0',
  };

  const CH_ACCENTS = [
    '#38bdf8', '#34d399', '#a78bfa', '#f59e0b', '#fb7185',
    '#22d3ee', '#818cf8', '#fb923c', '#2dd4bf', '#f472b6',
    '#eab308', '#c084fc', '#4ade80', '#38bdf8', '#f59e0b',
  ];

  const els = {};
  let quoteIdx = 0;

  function cacheDom() {
    const ids = [
      'lf-tab-lobby', 'lf-tab-wall', 'lf-stat-rank', 'lf-stat-xp', 'lf-stat-mastery',
      'lf-stat-streak', 'lf-stat-weak', 'lf-tracker-status', 'lf-recovery-code',
      'lf-quote-text', 'lf-quote-source', 'lf-rank-next-label', 'lf-rank-fill', 'lf-next-quote-btn',
      'lf-copy-code-btn', 'lf-toggle-restore-btn', 'lf-sound-btn',
      'lf-restore-drawer', 'lf-restore-input', 'lf-restore-submit-btn', 'lf-restore-msg',
      'lf-view-lobby', 'lf-view-arena', 'lf-view-wall',
      'lf-daily-date', 'lf-daily-best-chip', 'lf-launch-daily',
      'lf-launch-all', 'lf-launch-weak', 'lf-weak-count-chip',
      'lf-style-arcade', 'lf-style-zen', 'lf-mode-picker',
      'lf-select-all-ch', 'lf-clear-ch', 'lf-launch-custom', 'lf-selected-summary',
      'lf-act-pills', 'lf-chapter-grid',
      'lf-hud-round', 'lf-hud-score', 'lf-hud-combo', 'lf-hud-shield', 'lf-hud-lives',
      'lf-hud-timer', 'lf-timer-bar', 'lf-quit-run-btn', 'lf-round-report-btn',
      'lf-arena-stage', 'lf-feedback-card',
      'lf-wall-ch-filter', 'lf-wall-status-filter', 'lf-wall-inspector', 'lf-wall-grid',
    ];
    ids.forEach((id) => {
      els[id] = document.getElementById(id);
    });
  }

  async function apiJson(url, method = 'GET', body = null) {
    const opts = {
      method,
      headers: { Accept: 'application/json' },
    };
    if (body !== null) {
      opts.headers['Content-Type'] = 'application/json';
      opts.body = JSON.stringify(body);
    }
    const resp = await fetch(url, opts);
    const data = await resp.json().catch(() => ({}));
    if (!resp.ok) {
      throw new Error(data.detail || `Server returned HTTP ${resp.status}`);
    }
    return data;
  }

  function applyPlayerUpdate(player) {
    if (!player) return;
    state.player = player;
    persistPlayerId(player.player_id);

    // Sync tile tiers cleanly
    const mastery = player.mastery || {};
    const weakSet = new Set((player.weak_ids || []).map((x) => Number(x)));
    state.tiles.forEach((t) => {
      t.tier = Number(mastery[String(t.id)] || 0);
      t.weak = weakSet.has(Number(t.id));
    });

    const masteredCount = state.tiles.filter((t) => t.tier >= 2).length;
    const goldCount = state.tiles.filter((t) => t.tier >= 3).length;
    const weakCount = (player.weak_ids || []).length;

    els['lf-stat-xp'].querySelector('span').textContent = `${player.xp || 0} XP`;
    if (els['lf-stat-rank'] && player.rank_title) {
      els['lf-stat-rank'].querySelector('span').textContent = player.rank_title;
    }
    if (els['lf-rank-fill'] && typeof player.rank_progress_pct === 'number') {
      els['lf-rank-fill'].style.width = `${player.rank_progress_pct}%`;
    }
    if (els['lf-rank-next-label']) {
      els['lf-rank-next-label'].textContent = player.next_rank_title
        ? `Next: ${player.next_rank_title} (${player.xp_to_next} XP left)`
        : 'Max Rank Achieved!';
    }
    els['lf-stat-mastery'].querySelector('span').textContent = `${masteredCount} / ${state.tiles.length || 218} Sharp (${goldCount} Gold)`;
    els['lf-stat-streak'].querySelector('span').textContent = `${player.streak || 0} Day Streak`;
    if (weakCount > 0) {
      els['lf-stat-weak'].style.display = 'inline-flex';
      els['lf-stat-weak'].querySelector('span').textContent = `${weakCount} Weak Traps`;
    } else {
      els['lf-stat-weak'].style.display = 'none';
    }
    els['lf-weak-count-chip'].textContent = `${weakCount} Queued`;
    els['lf-launch-weak'].disabled = weakCount === 0;
    els['lf-recovery-code'].textContent = player.recovery_code || 'LF-....-....';

    const backendLabel = player.tracker_backend === 'mongodb' ? 'Cloud Tracked' : 'Server Tracked';
    els['lf-tracker-status'].lastChild.textContent = ` ${backendLabel}`;

    if (player.today_ist) {
      els['lf-daily-date'].textContent = player.today_ist;
    }
    if (player.today_daily_best) {
      const db = player.today_daily_best;
      els['lf-daily-best-chip'].textContent = `Today Best: ${db.score} pts (${db.correct}/${db.total})`;
    } else {
      els['lf-daily-best-chip'].textContent = 'Ready · 10 Shared Questions';
    }

    if (state.overview) {
      renderChapterGrid();
      if (state.activeView === 'wall') renderWall();
    }
  }

  function switchView(viewName) {
    state.activeView = viewName;
    els['lf-view-lobby'].style.display = viewName === 'lobby' ? 'flex' : 'none';
    els['lf-view-arena'].style.display = viewName === 'arena' ? 'flex' : 'none';
    els['lf-view-wall'].style.display = viewName === 'wall' ? 'flex' : 'none';

    els['lf-tab-lobby'].classList.toggle('btn-paper', viewName === 'lobby' || viewName === 'arena');
    els['lf-tab-wall'].classList.toggle('btn-paper', viewName === 'wall');

    if (viewName === 'wall') renderWall();
    if (viewName !== 'arena') stopTimer();
  }

  // -------------------------------------------------------------------------
  // Lobby Rendering
  // -------------------------------------------------------------------------
  function renderActPills() {
    const packs = (state.overview && state.overview.act_packs) || [];
    els['lf-act-pills'].innerHTML = packs
      .map(
        (p) =>
          `<button class="filter-pill ${state.selectedActPack === p.id && state.selectedChapters.size === 0 ? 'active' : ''}" type="button" data-pack="${esc(p.id)}" title="${esc(p.desc)}">${esc(p.label)}</button>`
      )
      .join('');

    els['lf-act-pills'].querySelectorAll('.filter-pill').forEach((btn) => {
      btn.addEventListener('click', () => {
        SoundFX.playTap();
        state.selectedChapters.clear();
        state.selectedActPack = btn.dataset.pack;
        renderActPills();
        renderChapterGrid();
        updateLaunchSummary();
      });
    });
  }

  function renderChapterGrid() {
    const chapters = (state.overview && state.overview.chapters) || [];
    const wallSelect = els['lf-wall-ch-filter'];
    if (wallSelect && wallSelect.options.length <= 1) {
      chapters.forEach((ch) => {
        const opt = document.createElement('option');
        opt.value = String(ch.chapter_number);
        opt.textContent = `Ch ${ch.chapter_number}: ${ch.short_title} (${ch.total_sections})`;
        wallSelect.appendChild(opt);
      });
    }

    els['lf-chapter-grid'].innerHTML = chapters
      .map((ch) => {
        const chTiles = state.tiles.filter((t) => t.ch === ch.chapter_number);
        const mastered = chTiles.filter((t) => t.tier >= 2).length;
        const pct = chTiles.length ? Math.round((mastered / chTiles.length) * 100) : 0;
        const isSelected = state.selectedChapters.has(ch.chapter_number);
        const chAccent = CH_ACCENTS[(ch.chapter_number - 1) % CH_ACCENTS.length];
        return `
          <div class="lf-ch-card ${isSelected ? 'selected' : ''}" data-ch="${ch.chapter_number}" style="--ch-accent:${chAccent};" role="button" tabindex="0" aria-pressed="${isSelected}">
            <div style="display:flex;justify-content:space-between;align-items:center;gap:6px;">
              <span class="row-code" style="color:${chAccent};">Chapter ${ch.chapter_number}</span>
              <span class="chip" style="font-size:0.7rem;">${esc(ch.total_sections)} Secs</span>
            </div>
            <div>
              <div style="font-weight:700;font-size:0.92rem;line-height:1.25;">${esc(ch.short_title)}</div>
              <div style="font-size:0.74rem;color:var(--text-dim);margin-top:2px;">${esc(ch.range_label)}</div>
            </div>
            <div>
              <div style="display:flex;justify-content:space-between;font-size:0.72rem;color:var(--text-muted);margin-bottom:4px;">
                <span>Mastered: ${mastered}/${ch.total_sections}</span>
                <span>${pct}%</span>
              </div>
              <div class="lf-prog-track"><div class="lf-prog-fill" style="width:${pct}%;"></div></div>
            </div>
            <div style="display:flex;justify-content:space-between;align-items:center;gap:6px;margin-top:2px;">
              ${ch.amended_count ? `<span class="badge badge-amended" style="font-size:0.65rem;">May '27</span>` : `<span style="font-size:0.72rem;color:var(--text-dim);">${esc((ch.acts || [])[0] || '')}</span>`}
              <button class="btn btn-sm lf-play-one-ch" type="button" data-solo-ch="${ch.chapter_number}" style="padding:3px 9px;font-size:0.74rem;">Play Ch ${ch.chapter_number} →</button>
            </div>
          </div>`;
      })
      .join('');

    els['lf-chapter-grid'].querySelectorAll('.lf-ch-card').forEach((card) => {
      const chNum = Number(card.dataset.ch);
      const toggle = () => {
        SoundFX.playTap();
        if (state.selectedChapters.has(chNum)) {
          state.selectedChapters.delete(chNum);
        } else {
          state.selectedChapters.add(chNum);
        }
        renderActPills();
        renderChapterGrid();
        updateLaunchSummary();
      };
      card.addEventListener('click', (e) => {
        if (e.target.closest('.lf-play-one-ch')) return;
        toggle();
      });
      card.addEventListener('keydown', (e) => {
        if (e.key === 'Enter' || e.key === ' ') {
          e.preventDefault();
          toggle();
        }
      });
    });

    els['lf-chapter-grid'].querySelectorAll('.lf-play-one-ch').forEach((btn) => {
      btn.addEventListener('click', (e) => {
        e.stopPropagation();
        SoundFX.playTap();
        const ch = Number(btn.dataset.soloCh);
        launchGame({ scope: 'chapters', chapters: [ch] });
      });
    });
  }

  function updateLaunchSummary() {
    const count = state.selectedChapters.size;
    if (count > 0) {
      const sorted = Array.from(state.selectedChapters).sort((a, b) => a - b);
      els['lf-selected-summary'].textContent = count === 1 ? `Chapter ${sorted[0]}` : `${count} Chapters Selected`;
    } else {
      const packs = (state.overview && state.overview.act_packs) || [];
      const pack = packs.find((p) => p.id === state.selectedActPack);
      els['lf-selected-summary'].textContent = pack ? pack.label : 'All 15 Chapters';
    }
  }

  // -------------------------------------------------------------------------
  // Mastery Wall Rendering
  // -------------------------------------------------------------------------
  function renderWall() {
    const chVal = els['lf-wall-ch-filter'].value;
    const statusVal = els['lf-wall-status-filter'].value;
    const list = state.tiles.filter((t) => {
      if (chVal !== 'ALL' && String(t.ch) !== chVal) return false;
      if (statusVal === 'MASTERED' && t.tier < 3) return false;
      if (statusVal === 'WEAK' && !t.weak) return false;
      if (statusVal === 'UNSEEN' && t.tier !== 0) return false;
      if (statusVal === 'AMENDED' && !t.amended) return false;
      return true;
    });

    els['lf-wall-grid'].innerHTML = list
      .map((t) => {
        const tierLabel = t.tier >= 3 ? 'GOLD' : t.tier === 2 ? 'SHARP' : t.tier === 1 ? 'SEEN' : 'NEW';
        return `
          <button type="button" class="lf-tile tier-${t.tier} ${t.weak ? 'is-weak' : ''}" data-tile-id="${t.id}">
            <div style="display:flex;justify-content:space-between;align-items:center;gap:4px;">
              <strong style="font-size:0.78rem;color:var(--p-cyan);">${esc(t.code)}</strong>
              <span style="font-size:0.62rem;font-weight:800;opacity:0.85;">${t.weak ? 'TRAP' : tierLabel}</span>
            </div>
            <div style="font-size:0.71rem;line-height:1.25;color:var(--text-muted);display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;">
              ${esc(t.title)}
            </div>
          </button>`;
      })
      .join('');

    els['lf-wall-grid'].querySelectorAll('.lf-tile').forEach((tileBtn) => {
      tileBtn.addEventListener('click', () => {
        SoundFX.playTap();
        const tid = Number(tileBtn.dataset.tileId);
        const item = state.tiles.find((x) => x.id === tid);
        if (!item) return;
        const insp = els['lf-wall-inspector'];
        insp.style.display = 'block';
        const statusDesc = item.weak
          ? 'Missed recently — queued in Weak Rescue'
          : item.tier >= 3
          ? 'Gold Mastered (Tier 3)'
          : item.tier === 2
          ? 'Sharp Recall (Tier 2)'
          : item.tier === 1
          ? 'Practiced Once (Tier 1)'
          : 'Unplayed — Ready for Drill';
        insp.innerHTML = `
          <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;">
            <div>
              <span class="row-code">Chapter ${item.ch} · ${esc(item.code)}</span>
              <h3 style="margin:4px 0;">${esc(item.title)}</h3>
              <span style="font-size:0.82rem;color:var(--text-dim);">${esc(item.act)} · Status: <strong>${esc(statusDesc)}</strong></span>
            </div>
            <div style="display:flex;gap:8px;flex-wrap:wrap;">
              <button class="btn btn-sm btn-paper" type="button" id="lf-insp-drill">Drill Ch ${item.ch} Now →</button>
              <button class="btn btn-sm" type="button" id="lf-insp-audio">Listen Neerja Audio</button>
              <a class="btn btn-sm" href="${esc(item.url)}" target="_blank" rel="noopener">Full Bare Act ↗</a>
            </div>
          </div>`;
        document.getElementById('lf-insp-drill').addEventListener('click', () => {
          launchGame({ scope: 'chapters', chapters: [item.ch] });
        });
        document.getElementById('lf-insp-audio').addEventListener('click', () => {
          if (window.ArthaApp && ArthaApp.playAudio) {
            ArthaApp.playAudio({ sectionId: item.id, voice: 'neerja', title: `${item.code} — ${item.title}` });
          }
        });
      });
    });
  }

  // -------------------------------------------------------------------------
  // Active Game Session Flow
  // -------------------------------------------------------------------------
  async function launchGame({ scope, chapters = [], actPack = null, mode = null, style = null }) {
    const chosenScope = scope || (chapters.length ? 'chapters' : 'act');
    const chosenMode = mode || state.selectedMode;
    const chosenStyle = style || state.selectedStyle;
    const chosenAct = actPack || state.selectedActPack;

    try {
      els['lf-arena-stage'].innerHTML = `<p style="color:var(--text-dim);">Generating anti-spoiler Paper 2 challenge rounds on server...</p>`;
      els['lf-feedback-card'].style.display = 'none';
      switchView('arena');

      const data = await apiJson('/api/lexforge/session/start', 'POST', {
        player_id: (state.player && state.player.player_id) || getSavedPlayerId() || null,
        scope: chosenScope,
        chapters,
        act_pack: chosenAct,
        mode: chosenMode,
        style: chosenStyle,
        num_rounds: chosenScope === 'chapters' && chapters.length === 1 ? 8 : 10,
      });

      state.sessionId = data.session_id;
      state.runMeta = {
        scope: data.scope,
        mode: data.mode,
        style: data.style,
        totalRounds: data.total_rounds,
      };
      if (data.player) applyPlayerUpdate(data.player);

      updateHud({
        roundIndex: 0,
        totalRounds: data.total_rounds,
        score: 0,
        combo: 0,
        multiplier: 1,
        shield: data.shield,
        lives: data.lives,
      });
      renderActiveRound(data.round);
    } catch (err) {
      els['lf-arena-stage'].innerHTML = `<div class="study-box box-mistakes"><strong>Could not start game:</strong> ${esc(err.message)}<div style="margin-top:10px;"><button class="btn btn-sm" type="button" id="lf-err-back">Back to Lobby</button></div></div>`;
      document.getElementById('lf-err-back').addEventListener('click', () => switchView('lobby'));
    }
  }

  function updateHud({ roundIndex, totalRounds, score, combo, multiplier, shield, lives }) {
    els['lf-hud-round'].textContent = `Round ${Math.min(totalRounds, roundIndex + 1)} / ${totalRounds}`;
    els['lf-hud-score'].textContent = `${score} pts`;
    els['lf-hud-combo'].textContent = combo >= 2 ? `${multiplier}x OVERDRIVE (${combo} streak)` : `${multiplier}x Combo`;
    els['lf-hud-combo'].classList.toggle('lf-pill-emerald', combo >= 3);

    els['lf-hud-shield'].style.opacity = shield ? '1' : '0.45';
    els['lf-hud-shield'].classList.toggle('lf-pill-emerald', Boolean(shield));
    els['lf-hud-shield'].lastChild.textContent = shield ? ' Shield ACTIVE' : ' Shield @ 3x';

    if (state.runMeta && state.runMeta.style === 'zen') {
      els['lf-hud-lives'].textContent = 'Zen Mode (∞)';
    } else {
      const h = Math.max(0, Math.min(3, lives));
      els['lf-hud-lives'].textContent = '♥'.repeat(h) + '♡'.repeat(3 - h);
    }
  }

  function stopTimer() {
    if (state.timerHandle) {
      clearInterval(state.timerHandle);
      state.timerHandle = null;
    }
  }

  function startRoundTimer(limitSec) {
    stopTimer();
    state.roundStartedAt = Date.now();
    state.roundTimeLimitSec = limitSec;

    if (state.runMeta && state.runMeta.style === 'zen') {
      els['lf-hud-timer'].textContent = 'Zen (Untimed)';
      els['lf-timer-bar'].style.width = '100%';
      return;
    }

    const updateTick = () => {
      const elapsedSec = (Date.now() - state.roundStartedAt) / 1000;
      const rem = Math.max(0, limitSec - elapsedSec);
      els['lf-hud-timer'].textContent = `${Math.ceil(rem)}s`;
      const pct = Math.max(0, Math.min(100, (rem / limitSec) * 100));
      els['lf-timer-bar'].style.width = `${pct}%`;
      if (rem <= 0) {
        stopTimer();
      }
    };
    updateTick();
    state.timerHandle = setInterval(updateTick, 250);
  }

  function renderActiveRound(rnd) {
    state.currentRound = rnd;
    state.lockedSubmission = false;
    state.pendingNextRound = null;
    els['lf-feedback-card'].style.display = 'none';
    const stageEl = els['lf-arena-stage'];
    stageEl.classList.remove('lf-shake', 'mode-detective', 'mode-chain', 'mode-surgery', 'mode-sniper');
    stageEl.classList.add(`mode-${rnd.mode}`);

    const mode = rnd.mode;
    const limitSec = mode === 'surgery' || mode === 'chain' ? 40 : 28;
    startRoundTimer(limitSec);

    if (mode === 'detective') renderDetectiveBoard(rnd);
    else if (mode === 'chain') renderChainBoard(rnd);
    else if (mode === 'surgery') renderSurgeryBoard(rnd);
    else renderSniperBoard(rnd);
  }

  // -------------------------------------------------------------------------
  // Mode 1: Section Detective (1-3 Clues + Candidate Radar)
  // -------------------------------------------------------------------------
  function renderDetectiveBoard(rnd) {
    const cluesHtml = rnd.clues
      .map(
        (txt, i) => `
        <div class="lf-clue-card clue-${i + 1}">
          <div style="font-size:0.72rem;font-weight:800;letter-spacing:0.05em;color:var(--text-dim);margin-bottom:3px;">
            CLUE ${i + 1} OF 3 · ${i === 0 ? 'BARE STATUTE RULE' : i === 1 ? 'QUANTITATIVE BENCHMARKS & TRAP' : 'ACT CONTEXT & MNEMONIC'}
          </div>
          <div style="font-size:0.96rem;line-height:1.45;">${esc(txt)}</div>
        </div>`
      )
      .join('');

    const unlockBtnHtml =
      rnd.revealed_clues < 3
        ? `<button class="btn btn-sm" type="button" id="lf-unlock-clue-btn">Unlock Clue ${rnd.revealed_clues + 1} (-100 max pts)</button>`
        : `<span class="chip">All 3 Clues Revealed</span>`;

    const candidatesHtml = rnd.candidates
      .map(
        (c, idx) => `
        <button class="lf-opt-btn" type="button" data-sec-id="${c.section_id}" data-key="${idx + 1}">
          <span class="lf-key-cap">${idx + 1}</span>
          <div>
            <div style="font-weight:800;color:var(--p-cyan);font-size:0.96rem;">${esc(c.section_code)}</div>
            <div style="font-size:0.84rem;color:var(--text-muted);margin-top:2px;">${esc(c.title)}</div>
          </div>
        </button>`
      )
      .join('');

    els['lf-arena-stage'].innerHTML = `
      <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:12px;">
        <span class="badge badge-paper">MODE: SECTION DETECTIVE · MAX ${rnd.max_points} PTS</span>
        ${unlockBtnHtml}
      </div>
      <h2 style="margin:0 0 12px;font-size:1.12rem;">Identify the Exact Statutory Section From Clues</h2>
      <div id="lf-detective-clues">${cluesHtml}</div>
      <div class="lf-opt-grid">${candidatesHtml}</div>
    `;

    const unlockBtn = document.getElementById('lf-unlock-clue-btn');
    if (unlockBtn) {
      unlockBtn.addEventListener('click', async () => {
        if (state.lockedSubmission) return;
        try {
          unlockBtn.disabled = true;
          const res = await apiJson('/api/lexforge/round/clue', 'POST', {
            player_id: state.player.player_id,
            session_id: state.sessionId,
            round_index: rnd.round_index,
          });
          SoundFX.playClue();
          state.currentRound = res.round;
          renderDetectiveBoard(res.round);
        } catch (err) {
          unlockBtn.disabled = false;
        }
      });
    }

    els['lf-arena-stage'].querySelectorAll('.lf-opt-btn').forEach((btn) => {
      btn.addEventListener('click', () => {
        submitRoundAnswer({ section_id: Number(btn.dataset.secId) }, btn);
      });
    });
  }

  // -------------------------------------------------------------------------
  // Mode 2: Chain Link (Sequence Builder)
  // -------------------------------------------------------------------------
  function renderChainBoard(rnd) {
    state.chainPlacements = {};
    const blanks = rnd.slots.filter((s) => !s.fixed);
    state.chainActiveSlot = blanks.length ? blanks[0].slot_index : null;
    drawChainState(rnd);
  }

  function drawChainState(rnd) {
    const usedIds = new Set(Object.values(state.chainPlacements));
    const blanks = rnd.slots.filter((s) => !s.fixed);
    const allFilled = blanks.every((s) => state.chainPlacements[String(s.slot_index)]);

    const slotsHtml = rnd.slots
      .map((s) => {
        if (s.fixed) {
          return `
            <div class="lf-chain-slot">
              <span class="badge badge-paper" style="font-size:0.62rem;">ANCHOR</span>
              <strong style="color:var(--p-cyan);font-size:0.95rem;">${esc(s.section_code)}</strong>
              <span style="font-size:0.75rem;color:var(--text-dim);line-height:1.25;">${esc(s.title)}</span>
            </div>`;
        }
        const placedId = state.chainPlacements[String(s.slot_index)];
        const chip = placedId ? rnd.bank.find((b) => b.section_id === placedId) : null;
        const isActive = state.chainActiveSlot === s.slot_index;
        return `
          <button type="button" class="lf-chain-slot is-blank ${isActive ? 'active-slot' : ''} ${chip ? 'filled' : ''}" data-slot-idx="${s.slot_index}">
            <span class="badge badge-amended" style="font-size:0.62rem;">${chip ? 'FILLED (TAP TO CLEAR)' : isActive ? 'SELECT CHIP ↓' : 'MISSING LINK'}</span>
            ${
              chip
                ? `<strong style="color:var(--p-amber);font-size:0.95rem;">${esc(chip.section_code)}</strong>
                   <span style="font-size:0.75rem;color:var(--text-muted);line-height:1.2;">${esc(chip.title)}</span>`
                : `<span style="font-size:0.76rem;color:var(--text-dim);line-height:1.3;">${esc(s.hint)}</span>`
            }
          </button>`;
      })
      .join('');

    const bankHtml = rnd.bank
      .map((b) => {
        const disabled = usedIds.has(b.section_id);
        return `
          <button type="button" class="lf-bank-chip" data-bank-id="${b.section_id}" ${disabled ? 'disabled' : ''}>
            <strong style="color:var(--p-cyan);">${esc(b.section_code)}</strong> · ${esc(b.title)}
          </button>`;
      })
      .join('');

    els['lf-arena-stage'].innerHTML = `
      <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:10px;">
        <span class="badge badge-paper">MODE: CHAIN LINK · ${esc(rnd.chapter_name)}</span>
        <span class="chip">Max ${rnd.max_points} pts</span>
      </div>
      <h2 style="margin:0 0 4px;font-size:1.1rem;">Lock the Missing Statutory Sections Into Bare Act Sequence</h2>
      <p style="margin:0;font-size:0.84rem;color:var(--text-dim);">Select a glowing dashed slot, then tap the matching section chip below.</p>
      <div class="lf-chain-row">${slotsHtml}</div>
      <div style="margin-top:16px;font-size:0.78rem;font-weight:700;color:var(--text-dim);">SECTION CHIP BANK:</div>
      <div class="lf-chip-bank">${bankHtml}</div>
      <div style="margin-top:16px;display:flex;justify-content:flex-end;">
        <button type="button" class="btn btn-paper" id="lf-chain-submit" ${allFilled ? '' : 'disabled'}>Lock Sequence &amp; Verify →</button>
      </div>
    `;

    els['lf-arena-stage'].querySelectorAll('.lf-chain-slot.is-blank').forEach((btn) => {
      btn.addEventListener('click', () => {
        if (state.lockedSubmission) return;
        SoundFX.playTap();
        const sIdx = Number(btn.dataset.slotIdx);
        if (state.chainPlacements[String(sIdx)]) {
          delete state.chainPlacements[String(sIdx)];
        }
        state.chainActiveSlot = sIdx;
        drawChainState(rnd);
      });
    });

    els['lf-arena-stage'].querySelectorAll('.lf-bank-chip').forEach((btn) => {
      btn.addEventListener('click', () => {
        if (state.lockedSubmission) return;
        SoundFX.playTap();
        const bid = Number(btn.dataset.bankId);
        let targetSlot = state.chainActiveSlot;
        if (targetSlot === null || state.chainPlacements[String(targetSlot)]) {
          const nextBlank = blanks.find((s) => !state.chainPlacements[String(s.slot_index)]);
          targetSlot = nextBlank ? nextBlank.slot_index : blanks[0].slot_index;
        }
        state.chainPlacements[String(targetSlot)] = bid;
        const upcomingBlank = blanks.find((s) => !state.chainPlacements[String(s.slot_index)]);
        state.chainActiveSlot = upcomingBlank ? upcomingBlank.slot_index : null;
        drawChainState(rnd);
      });
    });

    document.getElementById('lf-chain-submit').addEventListener('click', () => {
      submitRoundAnswer({ placements: state.chainPlacements });
    });
  }

  // -------------------------------------------------------------------------
  // Mode 3: Clause Surgery (2-Column Link Builder)
  // -------------------------------------------------------------------------
  function renderSurgeryBoard(rnd) {
    state.surgeryPairs = {};
    state.surgeryActiveLeft = rnd.prompts.length ? rnd.prompts[0].slot_id : null;
    drawSurgeryState(rnd);
  }

  function drawSurgeryState(rnd) {
    const slotNumByLeft = {};
    rnd.prompts.forEach((p, idx) => {
      slotNumByLeft[p.slot_id] = idx + 1;
    });
    const optAssignedNum = {};
    Object.entries(state.surgeryPairs).forEach(([lid, oid]) => {
      optAssignedNum[oid] = slotNumByLeft[lid];
    });
    const allLinked = rnd.prompts.every((p) => Boolean(state.surgeryPairs[p.slot_id]));

    const leftHtml = rnd.prompts
      .map((p, idx) => {
        const isActive = state.surgeryActiveLeft === p.slot_id;
        const pairedOpt = state.surgeryPairs[p.slot_id];
        return `
          <button type="button" class="lf-pair-item ${isActive ? 'active-left' : ''}" data-left-id="${esc(p.slot_id)}">
            <div>
              <span class="lf-pair-badge" style="margin-right:8px;">${idx + 1}</span>
              <strong>${esc(p.label)}</strong>
            </div>
            <span class="chip" style="font-size:0.72rem;">${pairedOpt ? 'Linked ✓' : 'Select →'}</span>
          </button>`;
      })
      .join('');

    const rightHtml = rnd.options
      .map((o) => {
        const num = optAssignedNum[o.opt_id];
        return `
          <button type="button" class="lf-pair-item" data-opt-id="${esc(o.opt_id)}">
            <span style="line-height:1.38;">${esc(o.text)}</span>
            ${num ? `<span class="lf-pair-badge" style="background:var(--p-amber);">${num}</span>` : `<span class="chip" style="font-size:0.7rem;">Tap</span>`}
          </button>`;
      })
      .join('');

    els['lf-arena-stage'].innerHTML = `
      <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:10px;">
        <span class="badge badge-amended">MODE: CLAUSE SURGERY · ${esc(rnd.section_code)}</span>
        <span class="chip">Max ${rnd.max_points} pts</span>
      </div>
      <h2 style="margin:0 0 4px;font-size:1.12rem;">${esc(rnd.section_code)} — ${esc(rnd.title)}</h2>
      <p style="margin:0;font-size:0.84rem;color:var(--text-dim);">Tap a numbered Trigger/Sub-section on the left, then tap its exact Statutory Rule on the right.</p>
      <div class="lf-surgery-grid">
        <div class="lf-pair-col">${leftHtml}</div>
        <div class="lf-pair-col">${rightHtml}</div>
      </div>
      <div style="margin-top:16px;display:flex;justify-content:flex-end;">
        <button type="button" class="btn btn-paper" id="lf-surgery-submit" ${allLinked ? '' : 'disabled'}>Verify All ${rnd.prompts.length} Links →</button>
      </div>
    `;

    els['lf-arena-stage'].querySelectorAll('[data-left-id]').forEach((btn) => {
      btn.addEventListener('click', () => {
        if (state.lockedSubmission) return;
        SoundFX.playTap();
        state.surgeryActiveLeft = btn.dataset.leftId;
        drawSurgeryState(rnd);
      });
    });

    els['lf-arena-stage'].querySelectorAll('[data-opt-id]').forEach((btn) => {
      btn.addEventListener('click', () => {
        if (state.lockedSubmission) return;
        SoundFX.playTap();
        const oid = btn.dataset.optId;
        // Remove previous link if this right option was used elsewhere
        Object.keys(state.surgeryPairs).forEach((k) => {
          if (state.surgeryPairs[k] === oid) delete state.surgeryPairs[k];
        });
        let leftId = state.surgeryActiveLeft;
        if (!leftId) leftId = rnd.prompts[0].slot_id;
        state.surgeryPairs[leftId] = oid;
        const nextUnlinked = rnd.prompts.find((p) => !state.surgeryPairs[p.slot_id]);
        state.surgeryActiveLeft = nextUnlinked ? nextUnlinked.slot_id : leftId;
        drawSurgeryState(rnd);
      });
    });

    document.getElementById('lf-surgery-submit').addEventListener('click', () => {
      submitRoundAnswer({ pairs: state.surgeryPairs });
    });
  }

  // -------------------------------------------------------------------------
  // Mode 4: Trap Sniper (3 True + 1 Mutated Statutory Lie)
  // -------------------------------------------------------------------------
  function renderSniperBoard(rnd) {
    const cardsHtml = rnd.statements
      .map(
        (st, idx) => `
        <button type="button" class="lf-sniper-card" data-choice-idx="${st.opt_idx}" data-key="${idx + 1}">
          <span class="lf-key-cap">${idx + 1}</span>
          <span style="font-size:0.93rem;">${esc(st.text)}</span>
        </button>`
      )
      .join('');

    els['lf-arena-stage'].innerHTML = `
      <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:10px;">
        <span class="badge badge-high">MODE: TRAP SNIPER · SPOT THE 1 STATUTORY LIE</span>
        <span class="chip">Max ${rnd.max_points} pts</span>
      </div>
      <h2 style="margin:0 0 4px;font-size:1.12rem;">${esc(rnd.section_code)} — ${esc(rnd.title)}</h2>
      <p style="margin:0;font-size:0.84rem;color:var(--text-dim);">3 statements accurately reflect Bare Act / ICAI May 2027 law. Click the ONE subtle false trap!</p>
      <div class="lf-sniper-list">${cardsHtml}</div>
    `;

    els['lf-arena-stage'].querySelectorAll('.lf-sniper-card').forEach((btn) => {
      btn.addEventListener('click', () => {
        submitRoundAnswer({ choice_idx: Number(btn.dataset.choiceIdx) }, btn);
      });
    });
  }

  // -------------------------------------------------------------------------
  // Authoritative Server Scoring + Feedback Card
  // -------------------------------------------------------------------------
  async function submitRoundAnswer(answerPayload, clickedBtn = null) {
    if (state.lockedSubmission || !state.currentRound) return;
    state.lockedSubmission = true;
    stopTimer();
    const elapsedMs = Math.max(0, Date.now() - state.roundStartedAt);

    // Disable all buttons inside stage cleanly
    els['lf-arena-stage'].querySelectorAll('button').forEach((b) => {
      b.disabled = true;
    });

    try {
      const res = await apiJson('/api/lexforge/round/answer', 'POST', {
        player_id: state.player.player_id,
        session_id: state.sessionId,
        round_index: state.currentRound.round_index,
        elapsed_ms: elapsedMs,
        answer: answerPayload,
      });

      state.lastResult = res;
      state.pendingNextRound = res.next_round;
      applyPlayerUpdate(res.player);

      const sess = res.session;
      els['lf-arena-stage'].classList.toggle('is-overdrive', sess.combo >= 3);
      updateHud({
        roundIndex: Math.min(sess.total_rounds - 1, res.round_index),
        totalRounds: sess.total_rounds,
        score: sess.score,
        combo: sess.combo,
        multiplier: sess.multiplier,
        shield: sess.shield,
        lives: sess.lives,
      });

      // Highlight correct / wrong options in UI
      if (state.currentRound.mode === 'detective' && res.detail) {
        els['lf-arena-stage'].querySelectorAll('.lf-opt-btn').forEach((b) => {
          const sid = Number(b.dataset.secId);
          if (sid === Number(res.detail.correct_id)) b.classList.add('is-correct');
          else if (b === clickedBtn && !res.is_correct) b.classList.add('is-wrong');
        });
      } else if (state.currentRound.mode === 'sniper' && res.detail) {
        els['lf-arena-stage'].querySelectorAll('.lf-sniper-card').forEach((b) => {
          const idx = Number(b.dataset.choiceIdx);
          if (idx === Number(res.detail.lie_index)) b.classList.add('is-correct');
          else if (b === clickedBtn && !res.is_correct) b.classList.add('is-wrong');
        });
      }

      if (res.is_correct) {
        SoundFX.playCorrect(sess.combo);
      } else if (res.shield_used) {
        SoundFX.playShield();
      } else {
        SoundFX.playWrong();
        els['lf-arena-stage'].classList.add('lf-shake');
      }

      renderFeedbackCard(res);
    } catch (err) {
      state.lockedSubmission = false;
      els['lf-feedback-card'].style.display = 'block';
      els['lf-feedback-card'].innerHTML = `<div class="study-box box-mistakes"><strong>Submission Error:</strong> ${esc(err.message)}</div>`;
    }
  }

  function renderFeedbackCard(res) {
    const sol = res.solution;
    const sess = res.session;
    const bannerClass = res.is_correct ? 'badge-high' : res.shield_used ? 'badge-amended' : 'badge';
    const headline = res.is_correct
      ? `LOCKED IN! +${res.points_earned} PTS${res.speed_bonus ? ` (+${res.speed_bonus} Speed Bonus)` : ''}`
      : res.shield_used
      ? `GAVEL SHIELD DEFLECTED! 0 Life Lost`
      : `CAUGHT BY STATUTORY TRAP — Queued to Weak Rescue`;

    const actionBtnLabel = sess.finished ? 'View Final Scoreboard →' : 'Next Challenge →';

    const quoteHtml =
      sol.quote && sol.quote.text
        ? `<div class="lf-quote-callout"><div style="font-size:0.86rem;font-style:italic;line-height:1.42;">“${esc(sol.quote.text)}”</div><div style="font-size:0.74rem;font-weight:700;color:var(--p-violet);margin-top:4px;">— ${esc(sol.quote.source || 'Jurisprudence Maxim')}</div></div>`
        : '';

    els['lf-feedback-card'].style.display = 'block';
    els['lf-feedback-card'].innerHTML = `
      <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:8px;margin-bottom:10px;">
        <span class="${res.is_correct ? 'lf-float-pop' : bannerClass}">${esc(headline)}</span>
        <span class="chip">${esc(sol.applicable_act)} · Ch ${sol.chapter_number}</span>
      </div>
      <h3 style="margin:0 0 8px;font-size:1.05rem;">${esc(sol.section_code)} — ${esc(sol.title)}</h3>
      <p style="margin:0 0 10px;line-height:1.5;color:var(--text-muted);">${esc(sol.explanation)}</p>
      ${quoteHtml}
      ${sol.mnemonic ? `<div class="study-box box-mnemonic" style="margin:8px 0;padding:10px 14px;"><strong>Memory Hook:</strong> ${esc(sol.mnemonic)}</div>` : ''}
      ${sol.exam_trap ? `<div class="study-box box-mistakes" style="margin:8px 0;padding:10px 14px;"><strong>ICAI Watch-Out:</strong> ${esc(sol.exam_trap)}</div>` : ''}
      <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:10px;margin-top:14px;">
        <div style="display:flex;gap:8px;flex-wrap:wrap;">
          <button class="btn btn-sm" type="button" id="lf-fb-audio">Listen Neerja Audio</button>
          <a class="btn btn-sm" href="${esc(sol.url)}" target="_blank" rel="noopener">Open Full Section ↗</a>
          <button class="btn btn-sm fb-report-btn" type="button" id="lf-fb-report">Report Trap / Question</button>
        </div>
        <button class="btn btn-paper" type="button" id="lf-next-btn">${actionBtnLabel}</button>
      </div>
    `;

    document.getElementById('lf-fb-audio').addEventListener('click', () => {
      if (window.ArthaApp && ArthaApp.playAudio) {
        ArthaApp.playAudio({ sectionId: sol.section_id, voice: 'neerja', title: `${sol.section_code} — ${sol.title}` });
      }
    });

    const fbReportBtn = document.getElementById('lf-fb-report');
    if (fbReportBtn && window.ArthaApp && ArthaApp.openFeedbackModal) {
      fbReportBtn.addEventListener('click', () => {
        ArthaApp.openFeedbackModal({
          surface: 'lexforge_round',
          kind: 'report',
          paperCode: 'PAPER_2',
          chapterNumber: sol.chapter_number || 0,
          sectionId: sol.section_id || 0,
          sectionCode: sol.section_code || '',
          meta: {
            mode: res.mode || state.currentRound?.mode || '',
            round_index: res.round_index
          },
          label: `LexForge (${res.mode || state.currentRound?.mode || 'round'}): ${sol.section_code}`
        });
      });
    }

    document.getElementById('lf-next-btn').addEventListener('click', () => {
      SoundFX.playTap();
      if (sess.finished) {
        renderEndScreen(res);
      } else if (state.pendingNextRound) {
        renderActiveRound(state.pendingNextRound);
      }
    });

    els['lf-feedback-card'].scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  }

  function renderEndScreen(res) {
    stopTimer();
    SoundFX.playVictory();
    const sess = res.session;
    const acc = sess.answered_count ? Math.round((sess.correct_count / sess.answered_count) * 100) : 0;
    const rankTitle = acc >= 90 ? 'Supreme Bare Act Grandmaster' : acc >= 70 ? 'Chartered Statutory Strategist' : acc >= 50 ? 'Junior Courtroom Counsel' : 'Probationary Trainee — Drill Weak Traps';

    const quotes = (state.overview && state.overview.quotes) || [];
    const endQuote = quotes.length ? quotes[(sess.score + sess.max_combo) % quotes.length] : null;
    const endQuoteHtml = endQuote
      ? `<div class="lf-quote-callout" style="text-align:left;max-width:560px;margin:0 auto 18px;"><div style="font-size:0.9rem;font-style:italic;">“${esc(endQuote.text)}”</div><div style="font-size:0.76rem;font-weight:700;color:var(--p-amber);margin-top:4px;">— ${esc(endQuote.source)}</div></div>`
      : '';

    els['lf-feedback-card'].style.display = 'none';
    els['lf-arena-stage'].classList.remove('mode-detective', 'mode-chain', 'mode-surgery', 'mode-sniper');
    els['lf-arena-stage'].innerHTML = `
      <div style="text-align:center;padding:10px 6px;">
        <span class="badge badge-amended">${sess.game_over ? 'OUT OF GAVEL LIVES' : 'SESSION COMPLETE · SAVED ON TRACKING SERVER'}</span>
        <h2 style="margin:10px 0 4px;font-size:1.55rem;">${esc(rankTitle)}</h2>
        <p style="margin:0 0 14px;color:var(--text-dim);">Chamber Rank: <strong>${esc(state.player.rank_title || 'Counsel')}</strong> · 218-section matrix &amp; XP saved.</p>
        ${endQuoteHtml}

        <div class="bento-grid" style="margin-bottom:18px;">
          <div class="stat-tile"><div class="stat-num">${sess.score}</div><div class="stat-label">Final Arcade Score</div></div>
          <div class="stat-tile"><div class="stat-num">${acc}%</div><div class="stat-label">Accuracy (${sess.correct_count}/${sess.answered_count})</div></div>
          <div class="stat-tile"><div class="stat-num">${sess.max_combo}x</div><div class="stat-label">Peak Combo Streak</div></div>
          <div class="stat-tile"><div class="stat-num">${state.player.xp}</div><div class="stat-label">Cumulative Server XP</div></div>
        </div>

        <div id="lf-postgame-pulse" class="lf-postgame-pulse">
          <div style="font-size:0.78rem;font-weight:800;color:var(--p-cyan);text-transform:uppercase;letter-spacing:0.05em;">Quick Improvement Pulse (Zero Personal Data)</div>
          <h3 style="margin:4px 0 8px;font-size:1.02rem;">How was this LexForge run? Help us build what you want next</h3>
          <div class="fb-stars-row" id="lf-end-stars" style="justify-content:center;margin-bottom:10px;">
            <button type="button" class="fb-star-btn" data-lf-star="1">★</button>
            <button type="button" class="fb-star-btn" data-lf-star="2">★</button>
            <button type="button" class="fb-star-btn" data-lf-star="3">★</button>
            <button type="button" class="fb-star-btn" data-lf-star="4">★</button>
            <button type="button" class="fb-star-btn" data-lf-star="5">★</button>
          </div>
          <div class="filter-strip" id="lf-end-tags" style="justify-content:center;margin:0 0 10px;">
            <button type="button" class="filter-pill" data-lf-tag="Loved the Flow">Loved the Flow</button>
            <button type="button" class="filter-pill" data-lf-tag="More Chapters / Papers">More Chapters / Papers</button>
            <button type="button" class="filter-pill" data-lf-tag="Timer Too Fast">Timer Too Fast</button>
            <button type="button" class="filter-pill" data-lf-tag="Need Better Clues">Need Better Clues</button>
            <button type="button" class="filter-pill" data-lf-tag="More Trap Sniper">More Trap Sniper</button>
          </div>
          <div style="display:flex;flex-wrap:wrap;gap:8px;max-width:560px;margin:0 auto;">
            <input id="lf-end-fb-note" type="text" maxlength="500" class="tutor-input" style="flex:1;min-width:210px;" placeholder="Optional: what should we add or fix in LexForge?">
            <button id="lf-end-fb-submit" type="button" class="btn btn-sm btn-primary">Send Feedback</button>
            <button id="lf-end-fb-report" type="button" class="btn btn-sm fb-report-btn">Report Bug in Run</button>
          </div>
          <div id="lf-end-fb-msg" style="margin-top:8px;font-size:0.82rem;font-weight:700;color:var(--p-emerald);"></div>
        </div>

        <div style="display:flex;flex-wrap:wrap;justify-content:center;gap:10px;">
          <button type="button" class="btn btn-paper" id="lf-end-replay">Play Same Setup Again →</button>
          ${(state.player.weak_ids || []).length ? `<button type="button" class="btn" id="lf-end-weak">Drill ${state.player.weak_ids.length} Weak Traps →</button>` : ''}
          <button type="button" class="btn" id="lf-end-wall">Inspect 218-Tile Mastery Wall</button>
          <button type="button" class="btn" id="lf-end-lobby">Back to Lobby</button>
        </div>
      </div>
    `;

    document.getElementById('lf-end-replay').addEventListener('click', () => {
      launchGame({
        scope: state.runMeta.scope,
        chapters: Array.from(state.selectedChapters),
        mode: state.runMeta.mode,
        style: state.runMeta.style,
      });
    });
    const weakBtn = document.getElementById('lf-end-weak');
    if (weakBtn) {
      weakBtn.addEventListener('click', () => launchGame({ scope: 'weak', mode: 'mix' }));
    }
    document.getElementById('lf-end-wall').addEventListener('click', () => switchView('wall'));
    document.getElementById('lf-end-lobby').addEventListener('click', () => switchView('lobby'));

    // Wire Post-Game Completion Pulse
    let endRating = 0;
    const endTags = new Set();
    const starBtns = document.querySelectorAll('#lf-end-stars [data-lf-star]');
    starBtns.forEach((b) => {
      b.addEventListener('click', () => {
        endRating = Number(b.dataset.lfStar || 0);
        starBtns.forEach((sb) => sb.classList.toggle('active', Number(sb.dataset.lfStar) <= endRating));
      });
    });
    document.querySelectorAll('#lf-end-tags [data-lf-tag]').forEach((tBtn) => {
      tBtn.addEventListener('click', () => {
        const tag = tBtn.dataset.lfTag;
        if (endTags.has(tag)) endTags.delete(tag);
        else endTags.add(tag);
        tBtn.classList.toggle('active', endTags.has(tag));
      });
    });
    const endFbSubmit = document.getElementById('lf-end-fb-submit');
    const endFbMsg = document.getElementById('lf-end-fb-msg');
    if (endFbSubmit) {
      endFbSubmit.addEventListener('click', async () => {
        const note = (document.getElementById('lf-end-fb-note')?.value || '').trim();
        if (!endRating && !endTags.size && !note) {
          if (endFbMsg) endFbMsg.textContent = 'Pick a star rating, tag, or note first.';
          return;
        }
        endFbSubmit.disabled = true;
        try {
          await apiJson('/api/feedback/submit', 'POST', {
            kind: 'game_feedback',
            surface: 'lexforge_complete',
            rating: endRating,
            sentiment: endRating >= 4 ? 'positive' : endRating === 3 ? 'neutral' : (endRating > 0 ? 'negative' : ''),
            category: 'post_game_pulse',
            tags: Array.from(endTags),
            message: note,
            page_path: '/law-arcade',
            paper_code: 'PAPER_2',
            meta: {
              scope: state.runMeta?.scope || '',
              mode: state.runMeta?.mode || '',
              style: state.runMeta?.style || '',
              score: sess.score,
              accuracy_pct: acc,
              max_combo: sess.max_combo
            }
          });
          if (endFbMsg) endFbMsg.textContent = 'Thank you! Feedback saved — helps us build a better LexForge.';
          endFbSubmit.textContent = 'Sent ✓';
        } catch (err) {
          if (endFbMsg) endFbMsg.textContent = err.message || 'Could not submit right now.';
          endFbSubmit.disabled = false;
        }
      });
    }
    const endReportBtn = document.getElementById('lf-end-fb-report');
    if (endReportBtn && window.ArthaApp && ArthaApp.openFeedbackModal) {
      endReportBtn.addEventListener('click', () => {
        ArthaApp.openFeedbackModal({
          surface: 'lexforge_complete',
          kind: 'report',
          paperCode: 'PAPER_2',
          meta: { scope: state.runMeta?.scope || '', mode: state.runMeta?.mode || '', accuracy_pct: acc },
          label: `LexForge End Screen (${state.runMeta?.mode || 'mix'})`
        });
      });
    }
  }

  // -------------------------------------------------------------------------
  // Event Wiring & Bootstrap
  // -------------------------------------------------------------------------
  function bindEvents() {
    els['lf-tab-lobby'].addEventListener('click', () => {
      SoundFX.playTap();
      switchView(state.sessionId && state.currentRound && !state.lastResult?.session?.finished ? 'arena' : 'lobby');
    });
    els['lf-tab-wall'].addEventListener('click', () => {
      SoundFX.playTap();
      switchView('wall');
    });

    els['lf-sound-btn'].textContent = SoundFX.enabled ? 'SFX: ON' : 'SFX: OFF';
    if (els['lf-next-quote-btn']) {
      els['lf-next-quote-btn'].addEventListener('click', () => {
        SoundFX.playTap();
        const quotes = (state.overview && state.overview.quotes) || [];
        if (!quotes.length) return;
        quoteIdx = (quoteIdx + 1) % quotes.length;
        const q = quotes[quoteIdx];
        if (els['lf-quote-text']) els['lf-quote-text'].textContent = `“${q.text}”`;
        if (els['lf-quote-source']) els['lf-quote-source'].textContent = `— ${q.source}`;
      });
    }
    els['lf-sound-btn'].addEventListener('click', () => {
      const on = SoundFX.toggle();
      els['lf-sound-btn'].textContent = on ? 'SFX: ON' : 'SFX: OFF';
    });

    els['lf-copy-code-btn'].addEventListener('click', async () => {
      const code = els['lf-recovery-code'].textContent.trim();
      try {
        await navigator.clipboard.writeText(code);
        els['lf-copy-code-btn'].textContent = 'Copied ✓';
        setTimeout(() => (els['lf-copy-code-btn'].textContent = 'Copy'), 1500);
      } catch (_) {}
    });

    els['lf-toggle-restore-btn'].addEventListener('click', () => {
      const open = els['lf-restore-drawer'].style.display !== 'none';
      els['lf-restore-drawer'].style.display = open ? 'none' : 'block';
    });

    els['lf-restore-submit-btn'].addEventListener('click', async () => {
      const code = els['lf-restore-input'].value.trim();
      if (!code) return;
      try {
        els['lf-restore-msg'].textContent = 'Checking server...';
        const data = await apiJson('/api/lexforge/progress/restore', 'POST', { recovery_code: code });
        applyPlayerUpdate(data.player);
        els['lf-restore-msg'].textContent = `Restored ${data.player.xp} XP & ${Object.keys(data.player.mastery || {}).length} sections!`;
        SoundFX.playVictory();
      } catch (err) {
        els['lf-restore-msg'].textContent = err.message;
        SoundFX.playWrong();
      }
    });

    els['lf-launch-daily'].addEventListener('click', () => launchGame({ scope: 'daily', mode: 'mix', style: 'arcade' }));
    els['lf-launch-all'].addEventListener('click', () => launchGame({ scope: 'all', mode: state.selectedMode }));
    els['lf-launch-weak'].addEventListener('click', () => launchGame({ scope: 'weak', mode: state.selectedMode }));

    [els['lf-style-arcade'], els['lf-style-zen']].forEach((btn) => {
      btn.addEventListener('click', () => {
        SoundFX.playTap();
        state.selectedStyle = btn.dataset.style;
        els['lf-style-arcade'].classList.toggle('active', state.selectedStyle === 'arcade');
        els['lf-style-zen'].classList.toggle('active', state.selectedStyle === 'zen');
      });
    });

    els['lf-mode-picker'].querySelectorAll('.lf-mode-btn').forEach((btn) => {
      btn.addEventListener('click', () => {
        SoundFX.playTap();
        state.selectedMode = btn.dataset.mode;
        els['lf-mode-picker'].querySelectorAll('.lf-mode-btn').forEach((b) => b.classList.remove('active'));
        btn.classList.add('active');
      });
    });

    els['lf-select-all-ch'].addEventListener('click', () => {
      SoundFX.playTap();
      (state.overview?.chapters || []).forEach((c) => state.selectedChapters.add(c.chapter_number));
      renderChapterGrid();
      updateLaunchSummary();
    });

    els['lf-clear-ch'].addEventListener('click', () => {
      SoundFX.playTap();
      state.selectedChapters.clear();
      renderActPills();
      renderChapterGrid();
      updateLaunchSummary();
    });

    els['lf-launch-custom'].addEventListener('click', () => {
      if (state.selectedChapters.size > 0) {
        launchGame({ scope: 'chapters', chapters: Array.from(state.selectedChapters).sort((a, b) => a - b) });
      } else {
        launchGame({ scope: 'act', actPack: state.selectedActPack });
      }
    });

    els['lf-quit-run-btn'].addEventListener('click', () => {
      stopTimer();
      state.sessionId = null;
      state.currentRound = null;
      switchView('lobby');
    });

    if (els['lf-round-report-btn']) {
      els['lf-round-report-btn'].addEventListener('click', () => {
        if (!window.ArthaApp || !ArthaApp.openFeedbackModal) return;
        const sol = state.lastResult?.solution;
        const rnd = state.currentRound;
        ArthaApp.openFeedbackModal({
          surface: 'lexforge_round',
          kind: 'report',
          paperCode: 'PAPER_2',
          chapterNumber: sol?.chapter_number || 0,
          sectionId: sol?.section_id || 0,
          sectionCode: sol?.section_code || rnd?.section_code || '',
          meta: {
            mode: rnd?.mode || state.runMeta?.mode || '',
            round_index: rnd ? rnd.round_index : ''
          },
          label: `LexForge Round (${rnd?.mode || 'active'}): ${sol?.section_code || rnd?.section_code || 'Question'}`
        });
      });
    }

    els['lf-wall-ch-filter'].addEventListener('change', renderWall);
    els['lf-wall-status-filter'].addEventListener('change', renderWall);

    // Keyboard shortcuts 1-6 for Detective / Trap Sniper + Enter for Next
    document.addEventListener('keydown', (e) => {
      if (state.activeView !== 'arena') return;
      if (e.target && ['INPUT', 'TEXTAREA', 'SELECT'].includes(e.target.tagName)) return;
      if (e.key >= '1' && e.key <= '6' && !state.lockedSubmission) {
        const opt = els['lf-arena-stage'].querySelector(`[data-key="${e.key}"]`);
        if (opt) opt.click();
      } else if (e.key === 'Enter' && els['lf-feedback-card'].style.display !== 'none') {
        const nextBtn = document.getElementById('lf-next-btn');
        if (nextBtn) nextBtn.click();
      }
    });
  }

  async function init() {
    SoundFX.init();
    cacheDom();
    bindEvents();

    const params = new URLSearchParams(window.location.search);
    const savedPid = getSavedPlayerId();
    const qs = savedPid ? `?player_id=${encodeURIComponent(savedPid)}` : '';
    try {
      const data = await apiJson(`/api/lexforge/overview${qs}`);
      state.overview = data;
      state.tiles = data.tiles || [];
      if (data.quotes && data.quotes.length) {
        quoteIdx = Math.floor(Math.random() * data.quotes.length);
        const q = data.quotes[quoteIdx];
        if (els['lf-quote-text']) els['lf-quote-text'].textContent = `“${q.text}”`;
        if (els['lf-quote-source']) els['lf-quote-source'].textContent = `— ${q.source}`;
      }
      applyPlayerUpdate(data.player);
      renderActPills();
      renderChapterGrid();
      updateLaunchSummary();

      // Optional deep-link auto-select chapter e.g. /law-arcade?chapter=9
      const qCh = Number(params.get('chapter'));
      if (qCh >= 1 && qCh <= 15) {
        state.selectedChapters.add(qCh);
        renderChapterGrid();
        updateLaunchSummary();
      }
    } catch (err) {
      els['lf-chapter-grid'].innerHTML = `<div class="study-box box-mistakes">Unable to load LexForge server overview: ${esc(err.message)}</div>`;
    }
  }

  document.addEventListener('DOMContentLoaded', init);
})();
