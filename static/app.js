/* ==========================================================================
   ArthaRecall CA Inter (May 2027) — Zero-Retention PWA Client & Layer-1 Vault
   ========================================================================== */

(() => {
  'use strict';

  const STORAGE_KEYS = {
    progress: 'artha_progress_v1',
    revised: 'artha_revised_v1',
    bookmarks: 'artha_bookmarks_v1',
    meta: 'artha_meta_v1',
    voice: 'artha_voice_v1',
    speed: 'artha_audio_speed_v1',
    theme: 'artha_theme_v1',
    legacyPlainApiKey: 'artha_gemini_key',
    deviceVaultCipher: 'artha_vault_enc_v2',
    deviceVaultHint: 'artha_vault_hint_v2',
    sessVaultCipher: 'artha_vault_sess_v2',
    sessVaultHint: 'artha_vault_sess_hint_v2',
    pinVaultLocal: 'artha_vault_pin_v2',
    customCards: 'artha_custom_cards_v1',
    bundle: 'artha_bundle_cache_v1'
  };

  const GEMINI_KEY_REGEX = /^(?:AIza[0-9A-Za-z_\-]{25,140}|AQ\.[0-9A-Za-z_\-\.]{20,160})$/;

  function normalizeApiKeyInput(raw) {
    let s = String(raw || '').trim();
    if (s.startsWith('GEMINI_API_KEY=')) s = s.slice(15).trim();
    s = s.replace(/^["']+|["']+$/g, '').trim();
    return s;
  }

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

  function b64Encode(bytes) {
    let bin = '';
    const arr = new Uint8Array(bytes);
    for (let i = 0; i < arr.length; i++) bin += String.fromCharCode(arr[i]);
    return btoa(bin);
  }

  function b64Decode(b64) {
    const bin = atob(b64);
    const out = new Uint8Array(bin.length);
    for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
    return out;
  }

  // --------------------------------------------------------------------------
  // Layer 1 Protection: Zero-Knowledge AES-256-GCM Client Key Vault
  // --------------------------------------------------------------------------
  // - Never stores plaintext Gemini keys in localStorage or DOM inputs.
  // - Default mode ('device'): non-extractable AES-256-GCM CryptoKey in IndexedDB +
  //   encrypted ciphertext in localStorage (persists across restarts without plaintext).
  // - Optional mode ('session'): encrypted ciphertext in sessionStorage (auto-wipes on tab close).
  // --------------------------------------------------------------------------
  const VaultCrypto = (() => {
    const IDB_NAME = 'artha_sec_vault';
    const IDB_STORE = 'keys';
    const IDB_KEY_ID = 'sess_aes_gcm';
    let memFallbackKey = '';

    function hasWebCrypto() {
      return !!(window.crypto && window.crypto.subtle && window.TextEncoder && window.TextDecoder);
    }

    function openKeyDB() {
      return new Promise((resolve, reject) => {
        if (!window.indexedDB) return reject(new Error('no-idb'));
        const req = window.indexedDB.open(IDB_NAME, 1);
        req.onupgradeneeded = () => {
          const db = req.result;
          if (!db.objectStoreNames.contains(IDB_STORE)) {
            db.createObjectStore(IDB_STORE);
          }
        };
        req.onsuccess = () => resolve(req.result);
        req.onerror = () => reject(req.error);
      });
    }

    async function getOrCreateSessionAesKey() {
      const db = await openKeyDB();
      const existing = await new Promise((resolve, reject) => {
        const tx = db.transaction(IDB_STORE, 'readonly');
        const req = tx.objectStore(IDB_STORE).get(IDB_KEY_ID);
        req.onsuccess = () => resolve(req.result || null);
        req.onerror = () => reject(req.error);
      });
      if (existing) {
        db.close();
        return existing;
      }
      // Non-extractable key: JS cannot export raw key bytes via subtle.exportKey
      const created = await window.crypto.subtle.generateKey(
        { name: 'AES-GCM', length: 256 },
        false,
        ['encrypt', 'decrypt']
      );
      await new Promise((resolve, reject) => {
        const tx = db.transaction(IDB_STORE, 'readwrite');
        const req = tx.objectStore(IDB_STORE).put(created, IDB_KEY_ID);
        req.onsuccess = () => resolve();
        req.onerror = () => reject(req.error);
      });
      db.close();
      return created;
    }

    async function derivePinKey(passcode, saltBytes) {
      const enc = new TextEncoder();
      const baseKey = await window.crypto.subtle.importKey(
        'raw',
        enc.encode(passcode),
        'PBKDF2',
        false,
        ['deriveKey']
      );
      return window.crypto.subtle.deriveKey(
        { name: 'PBKDF2', salt: saltBytes, iterations: 150000, hash: 'SHA-256' },
        baseKey,
        { name: 'AES-GCM', length: 256 },
        false,
        ['encrypt', 'decrypt']
      );
    }

    async function encryptWithAesKey(aesKey, plaintext) {
      const iv = window.crypto.getRandomValues(new Uint8Array(12));
      const encoded = new TextEncoder().encode(plaintext);
      const cipherBuf = await window.crypto.subtle.encrypt({ name: 'AES-GCM', iv }, aesKey, encoded);
      return { iv: b64Encode(iv), ct: b64Encode(cipherBuf) };
    }

    async function decryptWithAesKey(aesKey, ivB64, ctB64) {
      const iv = b64Decode(ivB64);
      const ct = b64Decode(ctB64);
      const plainBuf = await window.crypto.subtle.decrypt({ name: 'AES-GCM', iv }, aesKey, ct);
      return new TextDecoder().decode(plainBuf);
    }

    function maskHint(raw) {
      return raw && raw.length >= 4 ? '••••' + raw.slice(-4) : '••••';
    }

    return {
      isValidFormat(raw) {
        return GEMINI_KEY_REGEX.test(normalizeApiKeyInput(raw));
      },

      async purgeLegacyPlaintext() {
        try {
          localStorage.removeItem(STORAGE_KEYS.pinVaultLocal);
          const legacy = localStorage.getItem(STORAGE_KEYS.legacyPlainApiKey);
          if (legacy) {
            const clean = normalizeApiKeyInput(legacy);
            localStorage.removeItem(STORAGE_KEYS.legacyPlainApiKey);
            if (this.isValidFormat(clean) && !this.hasSavedKey()) {
              await this.saveDeviceKey(clean);
            }
          }
        } catch {
          // Ignore storage issues
        }
      },

      hasSessionKey() {
        try {
          return !!sessionStorage.getItem(STORAGE_KEYS.sessVaultCipher);
        } catch {
          return false;
        }
      },

      hasDeviceKey() {
        try {
          return !!localStorage.getItem(STORAGE_KEYS.deviceVaultCipher);
        } catch {
          return false;
        }
      },

      hasSavedKey() {
        return this.hasDeviceKey() || this.hasSessionKey() || !!memFallbackKey;
      },

      getStatus() {
        if (this.hasDeviceKey()) {
          const hint = localStorage.getItem(STORAGE_KEYS.deviceVaultHint) || '••••';
          return {
            state: 'unlocked',
            mode: 'device',
            hint,
            label: `Encrypted & Saved (${hint}) · AES-256 Browser Vault`
          };
        }
        if (this.hasSessionKey() || memFallbackKey) {
          let hint = '••••';
          try {
            hint = sessionStorage.getItem(STORAGE_KEYS.sessVaultHint) || '••••';
          } catch {}
          return {
            state: 'unlocked',
            mode: 'session',
            hint,
            label: `Session Encrypted (${hint}) · Wipes on Tab Close`
          };
        }
        return {
          state: 'empty',
          mode: 'none',
          hint: '',
          label: 'No API Key Stored · Free Deterministic Mode Active'
        };
      },

      async saveDeviceKey(rawKey) {
        const clean = normalizeApiKeyInput(rawKey);
        if (!this.isValidFormat(clean)) {
          throw new Error('Key must be a valid Google Gemini key (AIza... or AQ....) without spaces.');
        }
        if (hasWebCrypto()) {
          try {
            const aesKey = await getOrCreateSessionAesKey();
            const env = await encryptWithAesKey(aesKey, clean);
            localStorage.setItem(STORAGE_KEYS.deviceVaultCipher, JSON.stringify(env));
            localStorage.setItem(STORAGE_KEYS.deviceVaultHint, maskHint(clean));
            sessionStorage.removeItem(STORAGE_KEYS.sessVaultCipher);
            sessionStorage.removeItem(STORAGE_KEYS.sessVaultHint);
            memFallbackKey = '';
            return;
          } catch {
            // Fall through to session/memory fallback if IndexedDB disabled
          }
        }
        await this.saveSessionKey(clean);
      },

      async saveSessionKey(rawKey) {
        const clean = normalizeApiKeyInput(rawKey);
        if (!this.isValidFormat(clean)) {
          throw new Error('Key must be a valid Google Gemini key (AIza... or AQ....) without spaces.');
        }
        try {
          localStorage.removeItem(STORAGE_KEYS.deviceVaultCipher);
          localStorage.removeItem(STORAGE_KEYS.deviceVaultHint);
        } catch {}
        if (hasWebCrypto()) {
          try {
            const aesKey = await getOrCreateSessionAesKey();
            const env = await encryptWithAesKey(aesKey, clean);
            sessionStorage.setItem(STORAGE_KEYS.sessVaultCipher, JSON.stringify(env));
            sessionStorage.setItem(STORAGE_KEYS.sessVaultHint, maskHint(clean));
            memFallbackKey = '';
            return;
          } catch {
            // Fall through to memory-only fallback if IndexedDB disabled
          }
        }
        memFallbackKey = clean;
        try {
          sessionStorage.setItem(STORAGE_KEYS.sessVaultHint, maskHint(clean));
        } catch {}
      },

      async getEphemeralKey() {
        if (memFallbackKey) return memFallbackKey;
        let rawEnv = null;
        try {
          const d = localStorage.getItem(STORAGE_KEYS.deviceVaultCipher);
          const s = sessionStorage.getItem(STORAGE_KEYS.sessVaultCipher);
          const raw = s || d;
          rawEnv = raw ? JSON.parse(raw) : null;
        } catch {
          rawEnv = null;
        }
        if (!rawEnv || !rawEnv.iv || !rawEnv.ct || !hasWebCrypto()) return '';
        try {
          const aesKey = await getOrCreateSessionAesKey();
          const plain = await decryptWithAesKey(aesKey, rawEnv.iv, rawEnv.ct);
          return this.isValidFormat(plain) ? plain : '';
        } catch {
          return '';
        }
      },

      async wipeAll() {
        memFallbackKey = '';
        try {
          sessionStorage.removeItem(STORAGE_KEYS.sessVaultCipher);
          sessionStorage.removeItem(STORAGE_KEYS.sessVaultHint);
        } catch {}
        try {
          localStorage.removeItem(STORAGE_KEYS.deviceVaultCipher);
          localStorage.removeItem(STORAGE_KEYS.deviceVaultHint);
          localStorage.removeItem(STORAGE_KEYS.pinVaultLocal);
          localStorage.removeItem(STORAGE_KEYS.legacyPlainApiKey);
        } catch {}
        try {
          if (window.indexedDB) {
            const db = await openKeyDB();
            await new Promise((resolve) => {
              const tx = db.transaction(IDB_STORE, 'readwrite');
              tx.objectStore(IDB_STORE).clear();
              tx.oncomplete = () => resolve();
              tx.onerror = () => resolve();
            });
            db.close();
          }
        } catch {}
      }
    };
  })();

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

    getRevised() {
      return readJSON(STORAGE_KEYS.revised, []);
    },

    isRevised(secId) {
      return this.getRevised().includes(Number(secId));
    },

    markRevised(secId, forceState) {
      const id = Number(secId);
      let list = this.getRevised();
      const exists = list.includes(id);
      const nextState = typeof forceState === 'boolean' ? forceState : !exists;
      if (nextState && !exists) list.push(id);
      else if (!nextState && exists) list = list.filter((x) => x !== id);
      writeJSON(STORAGE_KEYS.revised, list);
      this.refreshRevisedUI();
      return nextState;
    },

    refreshRevisedUI() {
      const rev = this.getRevised();
      document.querySelectorAll('[data-revise-sec]').forEach((btn) => {
        const id = Number(btn.dataset.reviseSec);
        const done = rev.includes(id);
        btn.classList.toggle('btn-revised', done);
        setButtonLabel(btn, done ? 'Revised ✓' : 'Mark Revised');
      });
      document.querySelectorAll('[data-sec-pill]').forEach((pill) => {
        const id = Number(pill.dataset.secPill);
        pill.classList.toggle('revised', rev.includes(id));
      });
      const revCountEl = document.getElementById('ch-revised-counter');
      if (revCountEl) {
        const pills = Array.from(document.querySelectorAll('[data-sec-pill]'));
        const doneCount = pills.filter((p) => rev.includes(Number(p.dataset.secPill))).length;
        revCountEl.textContent = `${doneCount} / ${pills.length} Revised`;
      }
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

    async getApiKey() {
      return VaultCrypto.getEphemeralKey();
    },

    getVaultStatus() {
      return VaultCrypto.getStatus();
    },

    async wipeApiKey() {
      await VaultCrypto.wipeAll();
      const keyInput = document.getElementById('settings-gemini-key');
      const pinInput = document.getElementById('settings-vault-pin');
      if (keyInput) keyInput.value = '';
      if (pinInput) pinInput.value = '';
      this.refreshVaultStatusUI();
      const msg = document.getElementById('settings-toast');
      if (msg) {
        msg.textContent = 'API key wiped from browser';
        setTimeout(() => { msg.textContent = ''; }, 2500);
      }
    },

    async unlockPinVault() {
      const pinInput = document.getElementById('settings-unlock-pin');
      const toast = document.getElementById('settings-toast');
      if (!pinInput) return;
      try {
        await VaultCrypto.unlockWithPin(pinInput.value);
        pinInput.value = '';
        this.refreshVaultStatusUI();
        if (toast) {
          toast.textContent = 'Vault unlocked for this session';
          setTimeout(() => { toast.textContent = ''; }, 2500);
        }
      } catch (err) {
        if (toast) toast.textContent = err.message || 'Unlock failed';
      }
    },

    refreshVaultStatusUI() {
      const st = VaultCrypto.getStatus();
      const badge = document.getElementById('vault-status-badge');
      const unlockRow = document.getElementById('vault-unlock-row');
      const wipeBtn = document.getElementById('vault-wipe-btn');
      if (badge) {
        badge.textContent = st.label;
        badge.className = 'vault-pill ' + (st.state === 'unlocked' ? 'vault-ok' : st.state === 'locked' ? 'vault-locked' : 'vault-off');
      }
      if (unlockRow) unlockRow.style.display = st.state === 'locked' ? 'flex' : 'none';
      if (wipeBtn) wipeBtn.style.display = st.state === 'empty' ? 'none' : 'inline-flex';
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
      const modeSel = document.getElementById('settings-vault-mode');
      const voiceSel = document.getElementById('settings-voice');
      const speedSel = document.getElementById('settings-speed');
      // Security Rule: NEVER repopulate decrypted API key back into DOM input.
      if (keyInput) keyInput.value = '';
      if (modeSel) {
        const st = VaultCrypto.getStatus();
        modeSel.value = st.mode === 'session' ? 'session' : 'device';
      }
      if (voiceSel) voiceSel.value = this.getVoice();
      if (speedSel) speedSel.value = String(this.getSpeed());
      this.refreshVaultStatusUI();
      this.refreshCloudSyncStatus();
      modal.classList.add('open');
    },

    closeSettingsModal() {
      const modal = document.getElementById('settings-modal');
      const keyInput = document.getElementById('settings-gemini-key');
      if (keyInput) keyInput.value = '';
      if (modal) modal.classList.remove('open');
    },

    async saveSettings() {
      const keyInput = document.getElementById('settings-gemini-key');
      const modeSel = document.getElementById('settings-vault-mode');
      const voiceSel = document.getElementById('settings-voice');
      const speedSel = document.getElementById('settings-speed');
      const msg = document.getElementById('settings-toast');

      if (voiceSel) this.setVoice(voiceSel.value);
      if (speedSel) this.setSpeed(parseFloat(speedSel.value || '1.0'));

      const rawKey = keyInput ? keyInput.value.trim() : '';
      const mode = modeSel ? modeSel.value : 'device';

      if (rawKey) {
        try {
          if (mode === 'session') {
            await VaultCrypto.saveSessionKey(rawKey);
          } else {
            await VaultCrypto.saveDeviceKey(rawKey);
          }
          if (keyInput) keyInput.value = '';
        } catch (err) {
          if (msg) msg.textContent = err.message || 'Invalid key format';
          return;
        }
      }

      this.refreshVaultStatusUI();
      if (msg) {
        msg.textContent = rawKey ? 'Encrypted & saved in browser' : 'Preferences saved';
      }
      setTimeout(() => {
        if (msg) msg.textContent = '';
        this.closeSettingsModal();
      }, 650);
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
    // Local JSON Study Backup, Portable Code & Zero-Knowledge Cloud Sync
    // (Strictly excludes API keys!)
    // ------------------------------------------------------------------------
    _buildBackupPayload() {
      return {
        app: 'ArthaRecall CA Inter (May 2027)',
        v: 2,
        exportedAt: new Date().toISOString(),
        progress: this.getProgressMap(),
        revised: this.getRevised(),
        bookmarks: this.getBookmarks(),
        meta: readJSON(STORAGE_KEYS.meta, { streak: 0, xp: 0 }),
        customCards: this.getCustomCards(),
        voice: this.getVoice(),
        speed: this.getSpeed()
      };
    },

    _applyBackupPayload(data) {
      if (!data || typeof data !== 'object') throw new Error('Invalid study payload');
      if (data.progress && typeof data.progress === 'object') writeJSON(STORAGE_KEYS.progress, data.progress);
      if (Array.isArray(data.revised)) writeJSON(STORAGE_KEYS.revised, data.revised);
      if (Array.isArray(data.bookmarks)) writeJSON(STORAGE_KEYS.bookmarks, data.bookmarks);
      if (data.meta && typeof data.meta === 'object') writeJSON(STORAGE_KEYS.meta, data.meta);
      if (Array.isArray(data.customCards)) writeJSON(STORAGE_KEYS.customCards, data.customCards);
      if (data.voice) this.setVoice(data.voice);
      if (data.speed) this.setSpeed(Number(data.speed) || 1.0);
      this.refreshHeaderStats();
      this.refreshMasteryUI();
      this.refreshRevisedUI();
    },

    exportBackup() {
      const payload = this._buildBackupPayload();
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
      if (st) st.textContent = 'Study progress exported (no keys included)';
    },

    importBackup(inputEl) {
      const file = inputEl && inputEl.files && inputEl.files[0];
      const st = document.getElementById('backup-status');
      if (!file) return;
      const reader = new FileReader();
      reader.onload = () => {
        try {
          const data = JSON.parse(String(reader.result || '{}'));
          this._applyBackupPayload(data);
          if (st) st.textContent = 'Progress restored';
        } catch {
          if (st) st.textContent = 'Invalid JSON backup file';
        }
        inputEl.value = '';
      };
      reader.readAsText(file);
    },

    async copyPortableCode() {
      const st = document.getElementById('backup-status');
      try {
        const jsonStr = JSON.stringify(this._buildBackupPayload());
        const bytes = new TextEncoder().encode(jsonStr);
        const token = 'ARTHA1:' + b64Encode(bytes);
        if (navigator.clipboard && navigator.clipboard.writeText) {
          await navigator.clipboard.writeText(token);
          if (st) st.textContent = 'Portable Recovery Code copied! Save it anywhere.';
        } else {
          const box = document.getElementById('portable-code-input');
          if (box) {
            box.value = token;
            box.select();
          }
          if (st) st.textContent = 'Portable Code generated in box below — copy & save it.';
        }
      } catch {
        if (st) st.textContent = 'Could not copy recovery code';
      }
    },

    restorePortableCode() {
      const box = document.getElementById('portable-code-input');
      const st = document.getElementById('backup-status');
      if (!box) return;
      const raw = box.value.trim();
      if (!raw.startsWith('ARTHA1:')) {
        if (st) st.textContent = 'Recovery code must start with ARTHA1:';
        return;
      }
      try {
        const bytes = b64Decode(raw.slice(7));
        const jsonStr = new TextDecoder().decode(bytes);
        this._applyBackupPayload(JSON.parse(jsonStr));
        box.value = '';
        if (st) st.textContent = 'All study progress restored from Portable Code!';
      } catch {
        if (st) st.textContent = 'Invalid Portable Recovery Code.';
      }
    },

    async _deriveSyncMaterial(syncCode) {
      const clean = String(syncCode || '').trim();
      if (clean.length < 6) throw new Error('Sync Code must be at least 6 characters.');
      if (!window.crypto || !window.crypto.subtle) throw new Error('Web Crypto required for encrypted cloud sync.');
      const enc = new TextEncoder();
      const hashBuf = await window.crypto.subtle.digest('SHA-256', enc.encode('artha-sync-id:' + clean));
      const hashArr = Array.from(new Uint8Array(hashBuf));
      const codeHash = hashArr.map((b) => b.toString(16).padStart(2, '0')).join('');
      return { clean, codeHash };
    },

    async cloudSyncSave() {
      const codeEl = document.getElementById('cloud-sync-code');
      const st = document.getElementById('cloud-sync-status');
      if (!codeEl) return;
      try {
        const { clean, codeHash } = await this._deriveSyncMaterial(codeEl.value);
        const enc = new TextEncoder();
        const salt = window.crypto.getRandomValues(new Uint8Array(16));
        const baseKey = await window.crypto.subtle.importKey('raw', enc.encode(clean), 'PBKDF2', false, ['deriveKey']);
        const aesKey = await window.crypto.subtle.deriveKey(
          { name: 'PBKDF2', salt, iterations: 150000, hash: 'SHA-256' },
          baseKey,
          { name: 'AES-GCM', length: 256 },
          false,
          ['encrypt']
        );
        const iv = window.crypto.getRandomValues(new Uint8Array(12));
        const plainBytes = enc.encode(JSON.stringify(this._buildBackupPayload()));
        const ctBuf = await window.crypto.subtle.encrypt({ name: 'AES-GCM', iv }, aesKey, plainBytes);
        if (st) st.textContent = 'Encrypting & syncing...';
        const res = await fetch('/api/sync/save', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json', 'X-Artha-Guard': '1' },
          body: JSON.stringify({
            code_hash: codeHash,
            salt: b64Encode(salt),
            iv: b64Encode(iv),
            ct: b64Encode(ctBuf)
          })
        });
        const data = await res.json();
        if (!res.ok) throw new Error(data.detail || 'Sync failed');
        if (st) st.textContent = 'Encrypted progress synced to Cloud Vault!';
      } catch (err) {
        if (st) st.textContent = err.message || 'Cloud sync unavailable';
      }
    },

    async cloudSyncRestore() {
      const codeEl = document.getElementById('cloud-sync-code');
      const st = document.getElementById('cloud-sync-status');
      if (!codeEl) return;
      try {
        const { clean, codeHash } = await this._deriveSyncMaterial(codeEl.value);
        if (st) st.textContent = 'Fetching & decrypting...';
        const res = await fetch('/api/sync/restore', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json', 'X-Artha-Guard': '1' },
          body: JSON.stringify({ code_hash: codeHash })
        });
        const data = await res.json();
        if (!res.ok) throw new Error(data.detail || 'Restore failed');
        const enc = new TextEncoder();
        const salt = b64Decode(data.salt);
        const iv = b64Decode(data.iv);
        const ct = b64Decode(data.ct);
        const baseKey = await window.crypto.subtle.importKey('raw', enc.encode(clean), 'PBKDF2', false, ['deriveKey']);
        const aesKey = await window.crypto.subtle.deriveKey(
          { name: 'PBKDF2', salt, iterations: 150000, hash: 'SHA-256' },
          baseKey,
          { name: 'AES-GCM', length: 256 },
          false,
          ['decrypt']
        );
        const plainBuf = await window.crypto.subtle.decrypt({ name: 'AES-GCM', iv }, aesKey, ct);
        const payload = JSON.parse(new TextDecoder().decode(plainBuf));
        this._applyBackupPayload(payload);
        if (st) st.textContent = 'Restored all study progress from Cloud Vault!';
      } catch (err) {
        if (st) st.textContent = err.message || 'Restore failed';
      }
    },

    async refreshCloudSyncStatus() {
      const noteEl = document.getElementById('cloud-sync-availability');
      const rowEl = document.getElementById('cloud-sync-row');
      if (!noteEl) return;
      try {
        const res = await fetch('/api/sync/status');
        const data = await res.json();
        if (data.cloud_sync_enabled) {
          noteEl.textContent = 'MongoDB Zero-Knowledge Cloud Sync: Ready (stores encrypted progress only, never API keys).';
          if (rowEl) rowEl.style.display = 'flex';
        } else {
          noteEl.textContent = 'Use Copy Portable Code or Export JSON below to recover progress after wiping browser data (Cloud Sync activates automatically when MONGODB_URI is set).';
          if (rowEl) rowEl.style.display = 'none';
        }
      } catch {
        // Offline
      }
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
        'ArthaRecall CA Inter May 2027 — Mastery Snapshot',
        `Mastered: ${mastered}/${total} cards (${pct}%)`,
        `Streak: ${meta.streak || 0} days · XP: ${meta.xp || 0} · Bookmarks: ${bookmarks}`,
        'https://cainter.heyartha.com'
      ].join('\n');

      const toast = document.getElementById('mastery-share-toast');
      try {
        if (navigator.share) {
          await navigator.share({ title: 'ArthaRecall CA Inter Mastery', text: summary, url: 'https://cainter.heyartha.com' });
          if (toast) toast.textContent = 'Shared!';
        } else if (navigator.clipboard && navigator.clipboard.writeText) {
          await navigator.clipboard.writeText(summary);
          if (toast) toast.textContent = 'Snapshot copied';
        }
      } catch {
        // Dismissed
      }
      if (toast && toast.textContent) {
        setTimeout(() => { toast.textContent = ''; }, 2800);
      }
    },

    // ------------------------------------------------------------------------
    // Sticky Audio Dock (Neerja & Prabhat Indian Neural Voices)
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
    // Speech Recognition helper (Voice Viva)
    // ------------------------------------------------------------------------
    startSpeechToInput(targetTextareaId, statusBtn) {
      const SR = window.SpeechRecognition || window.webkitSpeechRecognition;
      const box = document.getElementById(targetTextareaId);
      if (!box) return;
      if (!SR) {
        alert('Voice microphone input works in Chrome/Edge on Android or Desktop. Type your answer below!');
        return;
      }
      if (this._activeRec) {
        try { this._activeRec.stop(); } catch {}
        return;
      }
      const rec = new SR();
      rec.lang = 'en-IN';
      rec.continuous = true;
      rec.interimResults = true;
      rec.maxAlternatives = 1;
      this._activeRec = rec;

      const baseText = box.value.trim();
      const span = statusBtn ? statusBtn.querySelector('span') : null;
      const origText = span ? span.textContent : (statusBtn ? statusBtn.textContent : '');
      setButtonLabel(statusBtn, 'Listening... (Stop)');

      rec.onresult = (e) => {
        const finalParts = [];
        const interimParts = [];
        let lastFinal = '';
        for (let i = 0; i < e.results.length; i++) {
          const res = e.results[i];
          const text = (res && res[0] && res[0].transcript) ? res[0].transcript.trim() : '';
          if (!text) continue;
          if (res.isFinal) {
            if (text.toLowerCase() !== lastFinal.toLowerCase()) {
              finalParts.push(text);
              lastFinal = text;
            }
          } else {
            interimParts.push(text);
          }
        }
        box.value = [baseText, ...finalParts, ...interimParts].filter(Boolean).join(' ');
      };

      const cleanup = () => {
        if (this._activeRec === rec) this._activeRec = null;
        setButtonLabel(statusBtn, origText);
      };
      rec.onerror = cleanup;
      rec.onend = cleanup;
      rec.start();
    },

    // ------------------------------------------------------------------------
    // Ephemeral Header-Only Legal AI Tutor (Voice + Typed, Grounded in Section)
    // ------------------------------------------------------------------------
    async askTutor({ sectionId, cardId, question, outputEl, submitBtn }) {
      const q = String(question || '').trim();
      if (q.length < 3 || !outputEl) return;
      if (submitBtn) submitBtn.disabled = true;
      outputEl.innerHTML = '<p style="margin:8px 0 0;font-size:0.86rem;color:var(--text-dim);">Interpreting statutory provisions...</p>';

      const apiKey = await this.getApiKey();
      const headers = {
        'Content-Type': 'application/json',
        'X-Artha-Guard': '1'
      };
      if (apiKey) headers['X-Gemini-Key'] = apiKey;

      try {
        const res = await fetch('/api/tutor/ask', {
          method: 'POST',
          headers,
          body: JSON.stringify({
            section_id: sectionId ? Number(sectionId) : null,
            card_id: cardId ? Number(cardId) : null,
            question: q
          })
        });
        const data = await res.json();
        if (!res.ok) throw new Error(data.detail || ('Error ' + res.status));
        const engineLabel = data.engine === 'gemini-3.8-flash'
          ? 'Gemini 3.8 Flash · ICAI Exam Format'
          : 'Vault Statutory Reference (Connect Gemini Key for Custom Scenarios)';
        const b = data.blocks || {};
        const hasBlocks = !!(b.provision || b.analysis || b.conclusion);
        const bodyHTML = hasBlocks ? `
          <div style="display:flex;flex-direction:column;gap:8px;">
            ${b.provision ? `<div class="study-box box-bare" style="padding:10px 12px;"><div class="box-label" style="margin-bottom:4px;">Provision of Law</div><div style="white-space:pre-line;font-size:0.88rem;color:var(--text);">${escapeHTML(b.provision)}</div></div>` : ''}
            ${b.analysis ? `<div class="study-box box-analysis" style="padding:10px 12px;"><div class="box-label" style="margin-bottom:4px;">Legal Analysis &amp; Application</div><div style="white-space:pre-line;font-size:0.88rem;color:var(--text-muted);">${escapeHTML(b.analysis)}</div></div>` : ''}
            ${b.conclusion ? `<div class="study-box box-limits" style="padding:10px 12px;"><div class="box-label" style="margin-bottom:4px;">ICAI Conclusion</div><div style="white-space:pre-line;font-size:0.89rem;font-weight:700;color:var(--text);">${escapeHTML(b.conclusion)}</div></div>` : ''}
            ${b.memory_hook ? `<div class="study-box box-hook" style="padding:10px 12px;"><div class="box-label" style="margin-bottom:4px;">How to Remember (Memory Hook)</div><div style="white-space:pre-line;font-size:0.87rem;color:var(--text);">${escapeHTML(b.memory_hook)}</div></div>` : ''}
            ${b.exam_trap ? `<div class="study-box box-trap" style="padding:10px 12px;"><div class="box-label" style="margin-bottom:4px;">ICAI Exam Trap</div><div style="white-space:pre-line;font-size:0.87rem;color:var(--text-muted);">${escapeHTML(b.exam_trap)}</div></div>` : ''}
          </div>
        ` : `<div style="white-space:pre-line;font-size:0.9rem;color:var(--text);line-height:1.58;">${escapeHTML(data.answer)}</div>`;
        outputEl.innerHTML = `
          <div class="tutor-answer-box">
            <div style="display:flex;flex-wrap:wrap;justify-content:space-between;align-items:center;gap:6px;margin-bottom:8px;">
              <span class="badge badge-paper">${escapeHTML(data.section_code || 'CA Inter')}</span>
              <span style="font-size:0.74rem;color:var(--text-dim);font-weight:700;">${escapeHTML(engineLabel)}</span>
            </div>
            ${bodyHTML}
          </div>
        `;
      } catch (err) {
        outputEl.innerHTML = `<p style="margin:8px 0 0;font-size:0.86rem;color:#fda4af;">${escapeHTML(err.message || 'Unable to reach AI Tutor right now.')}</p>`;
      }
      if (submitBtn) submitBtn.disabled = false;
    },

    // ------------------------------------------------------------------------
    // Ephemeral Header-Only Evaluation (Layer 2 + Layer 3)
    // ------------------------------------------------------------------------
    async evaluateAnswer({ cardId, answer, modelAnswer, requiredKeywords }) {
      const apiKey = await this.getApiKey();
      const headers = {
        'Content-Type': 'application/json',
        'X-Artha-Guard': '1'
      };
      if (apiKey) headers['X-Gemini-Key'] = apiKey;

      try {
        const res = await fetch('/api/recall/evaluate', {
          method: 'POST',
          headers,
          body: JSON.stringify({
            card_id: Number(cardId),
            student_answer: answer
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
          examiner_feedback: 'Offline self-check score (' + hits.length + '/' + (kws.length || 1) + ' key terms matched). Reconnect for full statutory check.',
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
          ${modelAnswer ? `<details style="margin-top:8px;"><summary style="cursor:pointer;font-weight:700;color:var(--p-cyan);">View ICAI Model Answer</summary><p style="margin:8px 0 0;white-space:pre-line;font-size:0.9rem;color:var(--text-muted);">${escapeHTML(modelAnswer)}</p></details>` : ''}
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
          <div>3. Sec 156(2) Rebate / Marginal Relief: <strong>-${formatINR(rebate + marginalRelief)}</strong> ${marginalRelief > 0 ? '<span class="badge badge-amended">Marginal Relief Active</span>' : ''}</div>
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

  document.addEventListener('DOMContentLoaded', async () => {
    await VaultCrypto.purgeLegacyPlaintext();

    const savedTheme = localStorage.getItem(STORAGE_KEYS.theme);
    if (savedTheme === 'light') {
      document.body.classList.add('theme-light');
    }

    ArthaApp.refreshHeaderStats();
    ArthaApp.refreshMasteryUI();
    ArthaApp.refreshRevisedUI();
    syncDesktopFooterAccordions();
    initSimulators();

    const modeSel = document.getElementById('settings-vault-mode');
    const pinWrap = document.getElementById('settings-pin-wrap');
    if (modeSel && pinWrap) {
      modeSel.addEventListener('change', () => {
        pinWrap.style.display = modeSel.value === 'pin' ? 'flex' : 'none';
      });
    }

    window.addEventListener('resize', () => {
      if (window.innerWidth >= 768) syncDesktopFooterAccordions();
    });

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

    document.querySelectorAll('[data-revise-sec]').forEach((btn) => {
      btn.addEventListener('click', () => {
        const id = Number(btn.dataset.reviseSec);
        const done = ArthaApp.markRevised(id);
        if (done) {
          const nextHint = document.getElementById('revise-next-hint');
          if (nextHint) nextHint.style.display = 'inline-flex';
        }
      });
    });

    // Zero-Scroll Section View Tabs on section.html
    const secTabStrip = document.getElementById('sec-view-tabs');
    if (secTabStrip) {
      const panels = document.querySelectorAll('[data-sec-panel]');
      secTabStrip.querySelectorAll('[data-tab-target]').forEach((tabBtn) => {
        tabBtn.addEventListener('click', () => {
          const target = tabBtn.dataset.tabTarget;
          secTabStrip.querySelectorAll('[data-tab-target]').forEach((b) => b.classList.remove('active'));
          tabBtn.classList.add('active');
          panels.forEach((p) => {
            const cat = p.dataset.secPanel;
            p.style.display = (target === 'all' || cat === target) ? '' : 'none';
          });
        });
      });
    }

    // Inline Legal AI Tutor on section.html
    const secTutorForm = document.getElementById('section-tutor-form');
    if (secTutorForm) {
      const qInput = document.getElementById('section-tutor-input');
      const outEl = document.getElementById('section-tutor-output');
      const subBtn = secTutorForm.querySelector('button[type="submit"]');
      const secId = secTutorForm.dataset.sectionId;
      secTutorForm.addEventListener('submit', (e) => {
        e.preventDefault();
        if (!qInput || !qInput.value.trim()) return;
        ArthaApp.askTutor({ sectionId: secId, question: qInput.value, outputEl: outEl, submitBtn: subBtn });
      });
      secTutorForm.querySelectorAll('[data-tutor-chip]').forEach((chip) => {
        chip.addEventListener('click', () => {
          if (!qInput) return;
          qInput.value = chip.dataset.tutorChip;
          ArthaApp.askTutor({ sectionId: secId, question: qInput.value, outputEl: outEl, submitBtn: subBtn });
        });
      });
    }

    // Zero-Scroll Focus Chapter Reader on chapter.html
    const chapterRoot = document.getElementById('chapter-focus-root');
    if (chapterRoot) {
      const secCards = Array.from(chapterRoot.querySelectorAll('[data-ch-sec-id]'));
      const pills = Array.from(document.querySelectorAll('#ch-sec-pills [data-sec-pill]'));
      const modeFocusBtn = document.getElementById('ch-mode-focus');
      const modeAllBtn = document.getElementById('ch-mode-all');
      let focusIdx = 0;

      function setFocusSection(idx) {
        if (!secCards.length) return;
        focusIdx = Math.max(0, Math.min(secCards.length - 1, idx));
        secCards.forEach((el, i) => el.classList.toggle('focus-current', i === focusIdx));
        const activeId = secCards[focusIdx].dataset.chSecId;
        pills.forEach((p) => p.classList.toggle('active', p.dataset.secPill === activeId));
      }

      if (secCards.length) {
        chapterRoot.classList.add('focus-mode-active');
        setFocusSection(0);
      }

      pills.forEach((p, idx) => {
        p.addEventListener('click', (e) => {
          e.preventDefault();
          chapterRoot.classList.add('focus-mode-active');
          if (modeFocusBtn) modeFocusBtn.classList.add('btn-paper');
          if (modeAllBtn) modeAllBtn.classList.remove('btn-paper');
          setFocusSection(idx);
        });
      });

      if (modeFocusBtn && modeAllBtn) {
        modeFocusBtn.addEventListener('click', () => {
          chapterRoot.classList.add('focus-mode-active');
          modeFocusBtn.classList.add('btn-paper');
          modeAllBtn.classList.remove('btn-paper');
          setFocusSection(focusIdx);
        });
        modeAllBtn.addEventListener('click', () => {
          chapterRoot.classList.remove('focus-mode-active');
          modeAllBtn.classList.add('btn-paper');
          modeFocusBtn.classList.remove('btn-paper');
        });
      }

      chapterRoot.querySelectorAll('[data-ch-prev]').forEach((b) => {
        b.addEventListener('click', () => setFocusSection(focusIdx - 1));
      });
      chapterRoot.querySelectorAll('[data-ch-next]').forEach((b) => {
        b.addEventListener('click', () => setFocusSection(focusIdx + 1));
      });
      chapterRoot.querySelectorAll('[data-ch-revise-next]').forEach((b) => {
        b.addEventListener('click', () => {
          const sid = Number(b.dataset.chReviseNext);
          ArthaApp.markRevised(sid, true);
          if (focusIdx < secCards.length - 1) setFocusSection(focusIdx + 1);
        });
      });
      chapterRoot.querySelectorAll('[data-ch-tutor-form]').forEach((form) => {
        form.addEventListener('submit', (e) => {
          e.preventDefault();
          const sid = form.dataset.chTutorForm;
          const inp = form.querySelector('input[type="text"], textarea');
          const out = form.parentElement.querySelector('[data-ch-tutor-out]');
          const btn = form.querySelector('button[type="submit"]');
          if (inp && out && inp.value.trim()) {
            ArthaApp.askTutor({ sectionId: sid, question: inp.value, outputEl: out, submitBtn: btn });
          }
        });
      });
    }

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
