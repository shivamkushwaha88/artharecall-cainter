/* ==========================================================================
   ArthaRecall Minimal Admin Console (/admin)
   Monochrome Obsidian/Slate + Single Cobalt Accent · Zero Clutter · High Signal
   ========================================================================== */

(() => {
  'use strict';

  const TAB_META = {
    overview: { title: 'Overview', sub: 'Visitors, views, impressions & syllabus engagement' },
    pages: { title: 'Pages & Views', sub: 'Every route sorted by views, impressions & study time' },
    opportunities: { title: 'Improve Most', sub: 'High-impact sections, search gaps & low-pass friction' },
    tools: { title: 'Recall, Audio & AI', sub: 'Leitner grading, Neerja/Prabhat audio & tutor usage' },
    game: { title: 'LexForge IQ', sub: 'Paper 2 arcade funnel, 4-mode balance & player pulse' },
    feedback: { title: 'Feedback Inbox', sub: 'All student suggestions, reactions & error reports' },
  };

  function esc(str) {
    return String(str == null ? '' : str)
      .replace(/&/g, '&amp;')
      .replace(/</g, '&lt;')
      .replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;')
      .replace(/'/g, '&#39;');
  }

  function fmtNum(n) {
    return Number(n || 0).toLocaleString('en-IN');
  }

  function fmtSec(sec) {
    const s = Math.round(Number(sec || 0));
    if (s < 60) return `${s}s`;
    const m = Math.floor(s / 60);
    const r = s % 60;
    return r ? `${m}m ${r}s` : `${m}m`;
  }

  function fmtDelta(d) {
    if (d === null || d === undefined) return '';
    const v = Number(d);
    const cls = v > 0 ? 'is-pos' : v < 0 ? 'is-neg' : '';
    return `<span class="adm-delta ${cls}">${v > 0 ? '+' : ''}${v}%</span>`;
  }

  async function apiJson(url, method = 'GET', body = null) {
    const opts = { method, headers: { Accept: 'application/json' }, credentials: 'same-origin' };
    if (body !== null) {
      opts.headers['Content-Type'] = 'application/json';
      opts.body = JSON.stringify(body);
    }
    const resp = await fetch(url, opts);
    const data = await resp.json().catch(() => ({}));
    if (!resp.ok) throw new Error(data.detail || `HTTP ${resp.status}`);
    return data;
  }

  // -------------------------------------------------------------------------
  // Auth Gate
  // -------------------------------------------------------------------------
  function wireAuthGate() {
    const loginForm = document.getElementById('admin-login-form');
    const setupForm = document.getElementById('admin-local-setup-form');
    const msgEl = document.getElementById('admin-auth-msg');

    const submitAuth = async (url, pass) => {
      if (msgEl) {
        msgEl.style.color = 'var(--adm-accent)';
        msgEl.textContent = 'Verifying...';
      }
      try {
        await apiJson(url, 'POST', { passcode: pass });
        window.location.reload();
      } catch (err) {
        if (msgEl) {
          msgEl.style.color = '#fda4af';
          msgEl.textContent = err.message || 'Authentication failed';
        }
      }
    };

    if (loginForm) {
      loginForm.addEventListener('submit', (e) => {
        e.preventDefault();
        submitAuth('/api/admin/login', document.getElementById('admin-login-pass')?.value || '');
      });
    }
    if (setupForm) {
      setupForm.addEventListener('submit', (e) => {
        e.preventDefault();
        submitAuth('/api/admin/setup-local', document.getElementById('admin-setup-pass')?.value || '');
      });
    }
  }

  // -------------------------------------------------------------------------
  // Monochrome + Single Blue Accent SVG Visuals
  // -------------------------------------------------------------------------
  function svgSparkline(values) {
    const arr = (values || []).map((v) => Number(v || 0));
    if (arr.length < 2) return '';
    const w = 88;
    const h = 24;
    const max = Math.max(1, ...arr);
    const step = w / Math.max(1, arr.length - 1);
    const pts = arr.map((v, i) => `${(i * step).toFixed(1)},${(h - 3 - ((v / max) * (h - 6))).toFixed(1)}`).join(' ');
    return `<svg class="adm-spark" viewBox="0 0 ${w} ${h}" aria-hidden="true"><polyline fill="none" stroke="var(--adm-accent)" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" points="${pts}"/></svg>`;
  }

  function renderTrendChart(series, activeMetric) {
    if (!series || !series.length) {
      return '<p class="adm-empty">No time-series points recorded yet.</p>';
    }
    const metric = activeMetric || 'views';
    const w = 720;
    const h = 210;
    const padL = 40;
    const padR = 14;
    const padT = 16;
    const padB = 30;
    const plotW = w - padL - padR;
    const plotH = h - padT - padB;

    const maxVal = Math.max(4, ...series.map((d) => Number(d[metric] || 0)));
    const xAt = (i) => padL + (series.length === 1 ? plotW / 2 : (i / (series.length - 1)) * plotW);
    const yAt = (v) => padT + plotH - ((Number(v || 0) / maxVal) * plotH);

    const coords = series.map((d, i) => `${xAt(i).toFixed(1)},${yAt(d[metric]).toFixed(1)}`);
    const firstX = xAt(0).toFixed(1);
    const lastX = xAt(series.length - 1).toFixed(1);
    const base = (padT + plotH).toFixed(1);

    const yTicks = [0, 0.25, 0.5, 0.75, 1].map((t) => {
      const y = (padT + plotH - t * plotH).toFixed(1);
      const val = Math.round(maxVal * t);
      return `<line x1="${padL}" x2="${w - padR}" y1="${y}" y2="${y}" stroke="rgba(148,163,184,0.12)" stroke-dasharray="3 3"/><text x="${padL - 8}" y="${Number(y) + 3}" text-anchor="end" font-size="10" fill="#64748b">${val}</text>`;
    }).join('');

    const stepX = Math.max(1, Math.ceil(series.length / 7));
    const xLabels = series.map((d, i) => {
      if (i % stepX !== 0 && i !== series.length - 1) return '';
      return `<text x="${xAt(i).toFixed(1)}" y="${h - 8}" text-anchor="middle" font-size="10" fill="#64748b">${esc(d.label)}</text>`;
    }).join('');

    const hitCols = series.map((d, i) => {
      const cx = xAt(i);
      const colW = Math.max(12, plotW / Math.max(1, series.length));
      return `<rect class="adm-chart-hit" x="${(cx - colW / 2).toFixed(1)}" y="${padT}" width="${colW.toFixed(1)}" height="${plotH}" fill="transparent" data-pt-idx="${i}"/>`;
    }).join('');

    const tabs = [
      ['views', 'Views'],
      ['impressions', 'Impressions'],
      ['visitors', 'Learners'],
      ['actions', 'Actions'],
    ].map(([k, lbl]) =>
      `<button type="button" class="adm-seg-btn ${metric === k ? 'active' : ''}" data-chart-metric="${k}">${esc(lbl)}</button>`
    ).join('');

    return `
      <div class="adm-card-head">
        <div>
          <h3>Daily Activity Trend</h3>
          <span id="adm-chart-hover-readout" class="adm-muted-mono">Hover chart to inspect day</span>
        </div>
        <div class="adm-seg">${tabs}</div>
      </div>
      <svg class="adm-svg-chart" viewBox="0 0 ${w} ${h}" role="img" aria-label="Daily activity trend chart">
        <defs>
          <linearGradient id="admMonoGrad" x1="0" y1="0" x2="0" y2="1">
            <stop offset="0%" stop-color="#38bdf8" stop-opacity="0.22"/>
            <stop offset="100%" stop-color="#38bdf8" stop-opacity="0.0"/>
          </linearGradient>
        </defs>
        ${yTicks}
        <polygon fill="url(#admMonoGrad)" points="${firstX},${base} ${coords.join(' ')} ${lastX},${base}"/>
        <polyline fill="none" stroke="var(--adm-accent)" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round" points="${coords.join(' ')}"/>
        ${xLabels}
        ${hitCols}
      </svg>
    `;
  }

  function renderHourlyCard(hourly) {
    const arr = Array.isArray(hourly) && hourly.length === 24 ? hourly : new Array(24).fill(0);
    const maxVal = Math.max(...arr);
    const scale = Math.max(1, maxVal);
    const peakHour = arr.indexOf(maxVal);
    const bars = arr.map((val, h) => {
      const pct = Math.round((val / scale) * 100);
      const isPeak = val > 0 && h === peakHour;
      return `
        <div class="adm-hour-col" title="${String(h).padStart(2, '0')}:00 IST — ${val} actions">
          <div class="adm-hour-bar-wrap">
            <div class="adm-hour-bar ${isPeak ? 'is-peak' : ''}" style="height:${Math.max(val > 0 ? 8 : 2, pct)}%;"></div>
          </div>
          <span class="adm-hour-lbl">${h % 6 === 0 ? String(h).padStart(2, '0') : ''}</span>
        </div>
      `;
    }).join('');
    return `
      <div class="adm-card">
        <div class="adm-card-head">
          <h3>Study Hours (IST)</h3>
          <span class="adm-muted-mono">${maxVal > 0 ? `Peak ${String(peakHour).padStart(2, '0')}:00` : 'No data'}</span>
        </div>
        <div class="adm-hour-grid">${bars}</div>
      </div>
    `;
  }

  // -------------------------------------------------------------------------
  // State & Controllers
  // -------------------------------------------------------------------------
  const state = {
    days: 30,
    paper: 'ALL',
    activeTab: 'overview',
    overview: null,
    chartMetric: 'views',
    pagesSort: 'views',
    pagesGroup: 'ALL',
    pagesQuery: '',
    liveTimer: null,
    fbFilters: { status: 'ALL', kind: 'ALL', surface: 'ALL', paper: 'ALL', q: '' },
  };

  function updateHeaderText() {
    const h = document.getElementById('adm-page-heading');
    const sub = document.getElementById('adm-page-sub');
    const meta = TAB_META[state.activeTab] || TAB_META.overview;
    if (h) h.textContent = meta.title;
    if (sub && state.overview && state.activeTab === 'overview') {
      const vt = state.overview.vault_totals || {};
      sub.textContent = `${vt.days_to_exam || 0} days to May 2027 · ${fmtNum(vt.sections)} sections · ${fmtNum(vt.cards)} recall cards`;
    } else if (sub) {
      sub.textContent = meta.sub;
    }
  }

  function updateExportLinks() {
    const jEl = document.getElementById('adm-export-json');
    const cEl = document.getElementById('adm-export-csv');
    if (jEl) jEl.href = `/api/admin/export?days=${state.days}&fmt=json`;
    if (cEl) cEl.href = `/api/admin/export?days=${state.days}&fmt=csv`;
  }

  function updateNavBadges(ov) {
    if (!ov) return;
    const k = ov.kpis || {};
    const badgeFb = document.getElementById('adm-badge-fb');
    const badgeOpp = document.getElementById('adm-badge-opp');
    if (badgeFb) {
      badgeFb.textContent = String(k.open_reports || 0);
      badgeFb.style.display = k.open_reports > 0 ? 'inline-flex' : 'none';
    }
    if (badgeOpp) {
      badgeOpp.textContent = String(k.open_reports || 0);
      badgeOpp.style.display = k.open_reports > 0 ? 'inline-flex' : 'none';
    }
    updateHeaderText();
  }

  function renderOverviewPanel(ov) {
    const el = document.getElementById('adm-panel-overview');
    if (!el || !ov) return;
    const k = ov.kpis || {};
    const s = ov.series || [];

    const kpis = [
      {
        label: 'Learners',
        val: fmtNum(k.unique_visitors),
        sub: `${k.returning_pct || 0}% returning · ${fmtNum(k.sessions)} sessions`,
        delta: k.unique_visitors_delta,
        spark: svgSparkline(s.map((x) => x.visitors)),
      },
      {
        label: 'Page Views',
        val: fmtNum(k.page_views),
        sub: `${k.pages_per_session || 0} pages/session`,
        delta: k.page_views_delta,
        spark: svgSparkline(s.map((x) => x.views)),
      },
      {
        label: 'Impressions',
        val: fmtNum(k.impressions),
        sub: `${k.ctr_pct || 0}% view ratio`,
        delta: k.impressions_delta,
        spark: svgSparkline(s.map((x) => x.impressions)),
      },
      {
        label: 'Engaged Reads',
        val: `${k.engaged_rate_pct || 0}%`,
        sub: `Avg dwell ${fmtSec(k.avg_dwell_sec)}`,
        delta: k.avg_dwell_delta,
        spark: svgSparkline(s.map((x) => x.engaged)),
      },
      {
        label: 'Learning Actions',
        val: fmtNum(k.active_actions),
        sub: 'Audio · Recall · Tutor · LexForge',
        delta: k.active_actions_delta,
        spark: svgSparkline(s.map((x) => x.actions)),
      },
      {
        label: 'Feedback & Reports',
        val: k.avg_rating > 0 ? `${k.avg_rating} ★` : fmtNum(k.total_feedback),
        sub: `${fmtNum(k.open_reports)} open · ${fmtNum(k.fixed_reports)} resolved`,
        delta: null,
        spark: '',
      },
    ];

    const kpiHtml = kpis.map((c) => `
      <div class="adm-kpi-card">
        <div class="adm-kpi-top">
          <span class="adm-kpi-lbl">${esc(c.label)}</span>
          ${fmtDelta(c.delta)}
        </div>
        <div class="adm-kpi-mid">
          <strong class="adm-kpi-val">${esc(c.val)}</strong>
          ${c.spark}
        </div>
        <div class="adm-kpi-sub">${esc(c.sub)}</div>
      </div>
    `).join('');

    // Syllabus compact table
    const papersRows = (ov.papers || []).map((p) => `
      <tr>
        <td><a href="${esc(p.url)}" target="_blank" class="adm-link">${esc(p.short)}</a></td>
        <td class="mono">${p.visited_sections}/${p.total_sections} <span class="adm-muted">(${p.discovery_pct}%)</span></td>
        <td class="mono"><strong>${fmtNum(p.views)}</strong></td>
        <td class="mono">${fmtNum(p.audio_plays)}</td>
        <td class="mono">${fmtNum(p.recall_attempts)}</td>
        <td class="mono">${p.reports > 0 ? `<span class="adm-neg">${p.reports}</span>` : '0'}</td>
      </tr>
    `).join('');

    // Funnel + Referrers + Devices in one clean unified card
    const funnelMax = Math.max(1, ...(ov.funnel || []).map((f) => f.value));
    const funnelRows = (ov.funnel || []).map((f) => {
      const pct = Math.round((f.value / funnelMax) * 100);
      return `<div class="adm-bar-row"><div class="adm-bar-lbl"><span>${esc(f.label)}</span><strong>${fmtNum(f.value)}</strong></div><div class="adm-bar-track"><div class="adm-bar-fill" style="width:${pct}%;"></div></div></div>`;
    }).join('');

    const dev = ov.devices || {};
    const ref = ov.referrers || {};
    const topSecRows = (ov.top_sections || []).slice(0, 6).map((sec) => `
      <tr>
        <td><a href="${esc(sec.url)}" target="_blank" class="adm-link">${esc(sec.section_code)}</a> <span class="adm-muted">${esc(sec.title)}</span></td>
        <td class="mono"><strong>${fmtNum(sec.views)}</strong></td>
        <td class="mono">${fmtNum(sec.actions)}</td>
      </tr>
    `).join('') || '<tr><td colspan="3" class="adm-muted">No section views recorded yet.</td></tr>';

    const insightsHtml = (ov.insights || []).length
      ? `<div class="adm-insights-line">${ov.insights.map((i) => `<span><strong>${esc(i.title)}:</strong> ${esc(i.detail)}</span>`).join('')}</div>`
      : '';

    el.innerHTML = `
      <div class="adm-kpi-grid">${kpiHtml}</div>

      <div class="adm-grid-2-wide">
        <div class="adm-card" id="adm-trend-chart-host">${renderTrendChart(s, state.chartMetric)}</div>
        ${renderHourlyCard(ov.hourly_ist)}
      </div>

      <div class="adm-grid-2">
        <div class="adm-card">
          <div class="adm-card-head">
            <h3>8-Module Syllabus Demand</h3>
            <span class="adm-muted-mono">Views · Audio · Recall</span>
          </div>
          <div class="adm-table-wrap">
            <table class="adm-table">
              <thead><tr><th>Paper</th><th>Explored</th><th>Views</th><th>Audio</th><th>Recall</th><th>Reports</th></tr></thead>
              <tbody>${papersRows}</tbody>
            </table>
          </div>
        </div>

        <div class="adm-card">
          <div class="adm-card-head">
            <h3>Funnel, Sources &amp; Devices</h3>
            <span class="adm-muted-mono">Zero User Tracking</span>
          </div>
          ${funnelRows}
          <div class="adm-kv-strip">
            <span>Sources: <strong>Google ${fmtNum(ref.google)}</strong> · Direct ${fmtNum(ref.direct)} · HeyArtha ${fmtNum(ref.heyartha)} · Social ${fmtNum(ref.social)}</span>
            <span>Devices: <strong>Mobile ${fmtNum(dev.mobile)}</strong> · Desktop ${fmtNum(dev.desktop)} · PWA ${fmtNum(dev.pwa)}</span>
          </div>
        </div>
      </div>

      <div class="adm-grid-2">
        <div class="adm-card">
          <div class="adm-card-head">
            <h3>Top Viewed Sections</h3>
            <span class="adm-muted-mono">Direct Links</span>
          </div>
          <div class="adm-table-wrap">
            <table class="adm-table">
              <thead><tr><th>Section</th><th>Views</th><th>Actions</th></tr></thead>
              <tbody>${topSecRows}</tbody>
            </table>
          </div>
        </div>

        <div class="adm-card">
          <div class="adm-card-head">
            <h3>Summary &amp; External Consoles</h3>
            <span class="adm-muted-mono">GA4 · Clarity · Search Console</span>
          </div>
          ${insightsHtml || '<p class="adm-empty">Browse sections or collect feedback to surface highlights here.</p>'}
          <div class="adm-ext-links">
            <a class="adm-btn-ghost" href="https://analytics.google.com/" target="_blank" rel="noopener">Google Analytics (G-52X7NYDZ9C) ↗</a>
            <a class="adm-btn-ghost" href="https://clarity.microsoft.com/" target="_blank" rel="noopener">Microsoft Clarity ↗</a>
            <a class="adm-btn-ghost" href="https://search.google.com/search-console" target="_blank" rel="noopener">Search Console ↗</a>
          </div>
        </div>
      </div>
    `;

    bindChartInteractions(s);
  }

  function bindChartInteractions(series) {
    const host = document.getElementById('adm-trend-chart-host');
    if (!host) return;
    const readout = document.getElementById('adm-chart-hover-readout');
    host.querySelectorAll('.adm-chart-hit').forEach((rect) => {
      rect.addEventListener('mouseenter', () => {
        const d = series[Number(rect.dataset.ptIdx)];
        if (d && readout) {
          readout.textContent = `${d.date} · ${d.views} views · ${d.impressions} impr · ${d.visitors} learners · ${d.actions} actions`;
        }
      });
    });
    host.querySelectorAll('[data-chart-metric]').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.chartMetric = btn.dataset.chartMetric;
        host.innerHTML = renderTrendChart(series, state.chartMetric);
        bindChartInteractions(series);
      });
    });
  }

  async function loadPagesTab() {
    const el = document.getElementById('adm-panel-pages');
    if (!el) return;
    el.innerHTML = '<div class="adm-card"><p class="adm-empty">Loading pages...</p></div>';
    try {
      const data = await apiJson(`/api/admin/pages?days=${state.days}&group=${encodeURIComponent(state.pagesGroup)}&sort=${encodeURIComponent(state.pagesSort)}`);
      const groups = Object.entries(data.route_groups || {});
      const qLow = (state.pagesQuery || '').toLowerCase();
      const filtered = (data.items || []).filter((r) => !qLow || `${r.path} ${r.title} ${r.paper_code}`.toLowerCase().includes(qLow));

      const rowsHtml = filtered.length
        ? filtered.map((r) => `
            <tr>
              <td><a href="${esc(r.path)}" target="_blank" class="adm-link">${esc(r.path)}</a><div class="adm-subcell">${esc(r.title)}</div></td>
              <td><span class="adm-tag">${esc(r.route_group)}</span></td>
              <td class="mono"><strong>${fmtNum(r.views)}</strong></td>
              <td class="mono">${fmtNum(r.impressions)}</td>
              <td class="mono">${r.ctr_pct}%</td>
              <td class="mono">${r.engaged_pct}%</td>
              <td class="mono">${fmtSec(r.avg_dwell_sec)}</td>
              <td class="mono">${r.scroll_50_pct}% / ${r.scroll_90_pct}%</td>
              <td class="mono">${fmtNum(r.actions)}</td>
            </tr>
          `).join('')
        : '<tr><td colspan="9" class="adm-empty">No pages recorded for this filter yet.</td></tr>';

      const grpOptions = `<option value="ALL">All Routes</option>` +
        groups.map(([g, cnt]) => `<option value="${esc(g)}" ${state.pagesGroup === g ? 'selected' : ''}>${esc(g)} (${fmtNum(cnt)})</option>`).join('');

      el.innerHTML = `
        <div class="adm-card">
          <div class="adm-card-head">
            <h3>All Pages (${filtered.length})</h3>
            <div class="adm-filter-row">
              <input id="adm-pages-q" type="search" class="adm-input adm-input-sm" value="${esc(state.pagesQuery)}" placeholder="Search path or title...">
              <select id="adm-pages-grp" class="adm-select">${grpOptions}</select>
              <select id="adm-pages-sort" class="adm-select">
                <option value="views" ${state.pagesSort === 'views' ? 'selected' : ''}>Sort: Views</option>
                <option value="impressions" ${state.pagesSort === 'impressions' ? 'selected' : ''}>Sort: Impressions</option>
                <option value="avg_dwell_sec" ${state.pagesSort === 'avg_dwell_sec' ? 'selected' : ''}>Sort: Study Time</option>
                <option value="engaged_views" ${state.pagesSort === 'engaged_views' ? 'selected' : ''}>Sort: Engaged</option>
                <option value="actions" ${state.pagesSort === 'actions' ? 'selected' : ''}>Sort: Actions</option>
              </select>
            </div>
          </div>
          <div class="adm-table-wrap">
            <table class="adm-table">
              <thead><tr><th>Path &amp; Title</th><th>Type</th><th>Views</th><th>Impr</th><th>CTR</th><th>Engaged</th><th>Avg Time</th><th>Scroll 50/90</th><th>Actions</th></tr></thead>
              <tbody>${rowsHtml}</tbody>
            </table>
          </div>
        </div>
      `;

      document.getElementById('adm-pages-grp')?.addEventListener('change', (e) => {
        state.pagesGroup = e.target.value;
        loadPagesTab();
      });
      document.getElementById('adm-pages-sort')?.addEventListener('change', (e) => {
        state.pagesSort = e.target.value;
        loadPagesTab();
      });
      const qEl = document.getElementById('adm-pages-q');
      if (qEl) {
        let t = null;
        qEl.addEventListener('input', () => {
          state.pagesQuery = qEl.value;
          clearTimeout(t);
          t = setTimeout(loadPagesTab, 220);
        });
      }
    } catch (err) {
      el.innerHTML = `<div class="adm-card"><p class="adm-neg">${esc(err.message)}</p></div>`;
    }
  }

  async function loadOpportunitiesTab() {
    const el = document.getElementById('adm-panel-opportunities');
    if (!el) return;
    el.innerHTML = '<div class="adm-card"><p class="adm-empty">Analyzing content gaps...</p></div>';
    try {
      const data = await apiJson(`/api/admin/opportunities?days=${state.days}&paper=${encodeURIComponent(state.paper)}`);
      const oppRows = (data.opportunities || []).length
        ? data.opportunities.map((o) => `
            <tr>
              <td><a href="${esc(o.url)}" target="_blank" class="adm-link">${esc(o.section_code)}</a><div class="adm-subcell">${esc(o.paper_code)} · ${esc(o.title)}</div></td>
              <td class="mono"><strong>${o.priority_score}</strong></td>
              <td class="mono">${fmtNum(o.views)}</td>
              <td class="mono">${o.recall_pass_pct !== null ? `${o.recall_pass_pct}% (${o.recall_attempts})` : '—'}</td>
              <td class="mono">${o.open_reports > 0 ? `<span class="adm-neg">${o.open_reports}</span>` : '0'}</td>
              <td class="mono">${o.reactions_up} / ${o.reactions_down}</td>
              <td>${o.reasons.map((r) => `<span class="adm-tag">${esc(r)}</span>`).join(' ')}</td>
            </tr>
          `).join('')
        : '<tr><td colspan="7" class="adm-empty">No high-friction sections flagged yet.</td></tr>';

      const zeroRows = (data.zero_result_searches || []).length
        ? data.zero_result_searches.map((s) => `<tr><td><strong>“${esc(s.query)}”</strong></td><td class="mono adm-neg">${fmtNum(s.zero_hits)}</td></tr>`).join('')
        : '<tr><td colspan="2" class="adm-empty">No zero-result searches yet.</td></tr>';

      const topRows = (data.top_searches || []).length
        ? data.top_searches.map((s) => `<tr><td>${esc(s.query)}</td><td class="mono">${fmtNum(s.searches)} (${s.last_result_count} hits)</td></tr>`).join('')
        : '<tr><td colspan="2" class="adm-empty">No searches recorded yet.</td></tr>';

      el.innerHTML = `
        <div class="adm-card" style="margin-bottom:16px;">
          <div class="adm-card-head">
            <h3>Improvement Priority Matrix</h3>
            <span class="adm-muted-mono">Ranked by Traffic + Low Recall + Open Reports</span>
          </div>
          <div class="adm-table-wrap">
            <table class="adm-table">
              <thead><tr><th>Section</th><th>Score</th><th>Views</th><th>Recall Pass</th><th>Reports</th><th>👍 / 👎</th><th>Signals</th></tr></thead>
              <tbody>${oppRows}</tbody>
            </table>
          </div>
        </div>

        <div class="adm-grid-2">
          <div class="adm-card">
            <div class="adm-card-head"><h3>Zero-Result Searches</h3><span class="adm-muted-mono">Build Next</span></div>
            <div class="adm-table-wrap"><table class="adm-table"><thead><tr><th>Query</th><th>Misses</th></tr></thead><tbody>${zeroRows}</tbody></table></div>
          </div>
          <div class="adm-card">
            <div class="adm-card-head"><h3>Top Search Queries</h3><span class="adm-muted-mono">Student Intent</span></div>
            <div class="adm-table-wrap"><table class="adm-table"><thead><tr><th>Query</th><th>Volume</th></tr></thead><tbody>${topRows}</tbody></table></div>
          </div>
        </div>
      `;
    } catch (err) {
      el.innerHTML = `<div class="adm-card"><p class="adm-neg">${esc(err.message)}</p></div>`;
    }
  }

  async function loadToolsTab() {
    const el = document.getElementById('adm-panel-tools');
    if (!el) return;
    el.innerHTML = '<div class="adm-card"><p class="adm-empty">Loading tool metrics...</p></div>';
    try {
      const data = await apiJson(`/api/admin/tools-and-game?days=${state.days}`);
      const r = data.recall || {};
      const a = data.audio || {};
      const t = data.tutor_and_tools || {};

      const audioRows = (a.top_sections || []).length
        ? a.top_sections.map((s) => `<tr><td><a href="${esc(s.url)}" target="_blank" class="adm-link">${esc(s.section_code)}</a> <span class="adm-muted">${esc(s.title)}</span></td><td class="mono">${fmtNum(s.plays)}</td><td class="mono">${fmtNum(s.downloads)}</td></tr>`).join('')
        : '<tr><td colspan="3" class="adm-empty">No audio plays yet.</td></tr>';

      const tutorRows = Object.entries(t.tutor_by_paper || {}).length
        ? Object.entries(t.tutor_by_paper).map(([p, cnt]) => `<tr><td><strong>${esc(p)}</strong></td><td class="mono">${fmtNum(cnt)}</td></tr>`).join('')
        : '<tr><td colspan="2" class="adm-empty">No AI Tutor questions yet.</td></tr>';

      el.innerHTML = `
        <div class="adm-grid-3">
          <div class="adm-card">
            <div class="adm-card-head"><h3>Recall Arena</h3><span class="adm-muted-mono">Leitner</span></div>
            <div class="adm-stat-stack">
              <div><span>Graded Attempts</span><strong>${fmtNum(r.exam_attempts)}</strong></div>
              <div><span>Pass Rate (≥ 3/5)</span><strong>${r.exam_pass_pct}% (${r.exam_avg_score}/5)</strong></div>
              <div><span>Gemini / Offline</span><strong>${fmtNum(r.exam_gemini_count)} / ${fmtNum(Math.max(0, (r.exam_attempts || 0) - (r.exam_gemini_count || 0)))}</strong></div>
              <div><span>Rapid Flip Reveals</span><strong>${fmtNum(r.flip_reveals)} (${fmtNum(r.flip_mastered)}✓ / ${fmtNum(r.flip_missed)}✗)</strong></div>
              <div><span>Voice Viva Mic</span><strong>${fmtNum(r.voice_mic_uses)}</strong></div>
            </div>
          </div>

          <div class="adm-card">
            <div class="adm-card-head"><h3>Audio Lectures</h3><span class="adm-muted-mono">en-IN</span></div>
            <div class="adm-stat-stack">
              <div><span>Stream Plays</span><strong>${fmtNum(a.plays)}</strong></div>
              <div><span>Completions</span><strong>${fmtNum(a.completions)} (${a.completion_pct}%)</strong></div>
              <div><span>MP3 Downloads</span><strong>${fmtNum(a.downloads)}</strong></div>
              <div><span>Neerja / Prabhat</span><strong>${fmtNum(a.neerja_plays)} / ${fmtNum(a.prabhat_plays)}</strong></div>
            </div>
          </div>

          <div class="adm-card">
            <div class="adm-card-head"><h3>Tutor &amp; Utilities</h3><span class="adm-muted-mono">Tools</span></div>
            <div class="adm-stat-stack">
              <div><span>AI Tutor Questions</span><strong>${fmtNum(t.tutor_asks)} (${fmtNum(t.tutor_gemini)} AI)</strong></div>
              <div><span>1-Min Simulators</span><strong>${fmtNum(t.simulator_runs)}</strong></div>
              <div><span>Cram Sheet Exports</span><strong>${fmtNum(t.cram_exports)}</strong></div>
              <div><span>Voice Notes Extracts</span><strong>${fmtNum(t.voice_notes_extracts)} (${fmtNum(t.voice_notes_gemini)} AI)</strong></div>
            </div>
          </div>
        </div>

        <div class="adm-grid-2">
          <div class="adm-card">
            <div class="adm-card-head"><h3>Top Listened Audio Sections</h3></div>
            <div class="adm-table-wrap"><table class="adm-table"><thead><tr><th>Section</th><th>Plays</th><th>MP3</th></tr></thead><tbody>${audioRows}</tbody></table></div>
          </div>
          <div class="adm-card">
            <div class="adm-card-head"><h3>AI Tutor Doubts by Paper</h3></div>
            <div class="adm-table-wrap"><table class="adm-table"><thead><tr><th>Paper</th><th>Questions</th></tr></thead><tbody>${tutorRows}</tbody></table></div>
          </div>
        </div>
      `;
    } catch (err) {
      el.innerHTML = `<div class="adm-card"><p class="adm-neg">${esc(err.message)}</p></div>`;
    }
  }

  async function loadGameTab() {
    const el = document.getElementById('adm-panel-game');
    if (!el) return;
    el.innerHTML = '<div class="adm-card"><p class="adm-empty">Loading LexForge metrics...</p></div>';
    try {
      const data = await apiJson(`/api/admin/tools-and-game?days=${state.days}`);
      const g = data.lexforge || {};
      const modesRows = (g.modes || []).map((m) => `
        <tr>
          <td style="text-transform:capitalize;"><strong>${esc(m.mode)}</strong></td>
          <td class="mono">${fmtNum(m.rounds_played)}</td>
          <td class="mono">${m.accuracy_pct}%</td>
          <td class="mono">${m.avg_elapsed_sec}s</td>
          <td class="mono">${fmtNum(m.clues_revealed)}</td>
          <td class="mono">${fmtNum(m.shield_saves)}</td>
        </tr>
      `).join('');

      const hardRows = (g.hardest_sections || []).length
        ? g.hardest_sections.map((s) => `<tr><td><a href="${esc(s.url)}" target="_blank" class="adm-link">${esc(s.section_code)}</a> <span class="adm-muted">${esc(s.title)}</span></td><td class="mono adm-neg">${s.misses}</td><td class="mono">${s.accuracy_pct}%</td></tr>`).join('')
        : '<tr><td colspan="3" class="adm-empty">No rounds recorded yet.</td></tr>';

      const tagsHtml = (g.top_tags || []).length
        ? g.top_tags.map((t) => `<span class="adm-tag">${esc(t.tag)} (${t.count})</span>`).join(' ')
        : '<span class="adm-muted">No post-game tags yet.</span>';

      const notesHtml = (g.recent_comments || []).length
        ? g.recent_comments.map((c) => `
            <div class="adm-note-row">
              <div class="adm-note-meta"><strong>${c.rating ? `${c.rating} ★` : esc(c.kind)}</strong> · ${esc(c.ist_date)}</div>
              ${c.message ? `<div class="adm-note-body">${esc(c.message)}</div>` : ''}
            </div>
          `).join('')
        : '<p class="adm-empty">No post-game comments yet.</p>';

      el.innerHTML = `
        <div class="adm-kpi-grid" style="grid-template-columns:repeat(auto-fit,minmax(190px,1fr));">
          <div class="adm-kpi-card"><span class="adm-kpi-lbl">Runs Started</span><strong class="adm-kpi-val">${fmtNum(g.runs_started)}</strong><span class="adm-kpi-sub">${fmtNum(g.daily_blitz_runs)} Daily · ${fmtNum(g.zen_runs)} Zen</span></div>
          <div class="adm-kpi-card"><span class="adm-kpi-lbl">Completion Rate</span><strong class="adm-kpi-val">${g.completion_rate_pct}%</strong><span class="adm-kpi-sub">${fmtNum(g.runs_completed)} won · ${fmtNum(g.runs_game_over)} out · ${fmtNum(g.runs_abandoned)} left</span></div>
          <div class="adm-kpi-card"><span class="adm-kpi-lbl">Round Accuracy</span><strong class="adm-kpi-val">${g.overall_accuracy_pct}%</strong><span class="adm-kpi-sub">${fmtNum(g.rounds_played)} rounds · ${g.avg_round_sec}s avg</span></div>
          <div class="adm-kpi-card"><span class="adm-kpi-lbl">Post-Game Pulse</span><strong class="adm-kpi-val">${g.avg_rating > 0 ? `${g.avg_rating} ★` : fmtNum(g.feedback_count)}</strong><span class="adm-kpi-sub">${fmtNum(g.feedback_count)} submissions</span></div>
        </div>

        <div class="adm-card" style="margin-bottom:16px;">
          <div class="adm-card-head"><h3>4 Brain Modes Balance</h3><span class="adm-muted-mono">Paper 2 · 218 Sections</span></div>
          <div class="adm-table-wrap">
            <table class="adm-table">
              <thead><tr><th>Mode</th><th>Rounds</th><th>Accuracy</th><th>Avg Speed</th><th>Clues</th><th>Shields</th></tr></thead>
              <tbody>${modesRows}</tbody>
            </table>
          </div>
        </div>

        <div class="adm-grid-2">
          <div class="adm-card">
            <div class="adm-card-head"><h3>Hardest Paper 2 Sections</h3></div>
            <div class="adm-table-wrap"><table class="adm-table"><thead><tr><th>Section</th><th>Misses</th><th>Accuracy</th></tr></thead><tbody>${hardRows}</tbody></table></div>
          </div>
          <div class="adm-card">
            <div class="adm-card-head"><h3>Post-Game Feedback</h3></div>
            <div style="margin-bottom:10px;">${tagsHtml}</div>
            <div style="display:flex;flex-direction:column;gap:8px;">${notesHtml}</div>
          </div>
        </div>
      `;
    } catch (err) {
      el.innerHTML = `<div class="adm-card"><p class="adm-neg">${esc(err.message)}</p></div>`;
    }
  }

  async function loadFeedbackTab() {
    const el = document.getElementById('adm-panel-feedback');
    if (!el) return;
    const f = state.fbFilters;
    el.innerHTML = '<div class="adm-card"><p class="adm-empty">Loading inbox...</p></div>';
    try {
      const qs = new URLSearchParams({ status: f.status, kind: f.kind, surface: f.surface, paper: f.paper, q: f.q, limit: '100' });
      const data = await apiJson(`/api/admin/feedback?${qs.toString()}`);
      const c = data.counts || {};

      const cardsHtml = (data.items || []).length
        ? data.items.map((item) => {
            const kindLbl = item.kind === 'report' ? 'Report' : item.kind === 'game_feedback' ? 'Post-Game' : item.kind === 'reaction' ? 'Reaction' : 'Feedback';
            return `
              <article class="adm-fb-card" data-fb-id="${esc(item.id)}">
                <div class="adm-fb-top">
                  <div class="adm-fb-tags">
                    <span class="adm-status-tag st-${esc(item.status)}">${esc(item.status.toUpperCase())}</span>
                    <span class="adm-tag">${esc(kindLbl)}</span>
                    <span class="adm-tag">${esc(item.surface)}</span>
                    ${item.paper_code ? `<span class="adm-tag">${esc(item.paper_code)}</span>` : ''}
                    ${item.section_code ? `<a class="adm-link" href="${esc(item.section_url)}" target="_blank">${esc(item.section_code)} ↗</a>` : ''}
                    ${item.rating ? `<span class="adm-tag">${item.rating} ★</span>` : ''}
                    ${item.sentiment ? `<span class="adm-tag">${item.sentiment}</span>` : ''}
                  </div>
                  <span class="adm-muted-mono">${esc(item.ist_date)}</span>
                </div>
                ${item.tags.length ? `<div class="adm-fb-tags" style="margin-top:6px;">${item.tags.map((t) => `<span class="adm-tag">${esc(t)}</span>`).join('')}</div>` : ''}
                ${item.message ? `<p class="adm-fb-msg">${esc(item.message)}</p>` : `<p class="adm-fb-msg adm-muted">(${esc(item.category || item.sentiment || 'quick rating')})</p>`}
                <div class="adm-fb-path">Page: <a class="adm-link" href="${esc(item.page_path)}" target="_blank">${esc(item.page_path)}</a></div>
                <div class="adm-fb-triage">
                  <select class="adm-select" data-triage-status="${esc(item.id)}" aria-label="Status">
                    <option value="new" ${item.status === 'new' ? 'selected' : ''}>New</option>
                    <option value="triaged" ${item.status === 'triaged' ? 'selected' : ''}>Triaged</option>
                    <option value="fixed" ${item.status === 'fixed' ? 'selected' : ''}>Fixed ✓</option>
                    <option value="wontfix" ${item.status === 'wontfix' ? 'selected' : ''}>Won't Fix</option>
                  </select>
                  <input type="text" class="adm-input adm-input-sm" data-triage-note="${esc(item.id)}" value="${esc(item.admin_note)}" placeholder="Resolution note...">
                  <button type="button" class="adm-btn-primary adm-btn-sm" data-triage-save="${esc(item.id)}">Save</button>
                  <button type="button" class="adm-btn-ghost" data-triage-del="${esc(item.id)}">Delete</button>
                </div>
              </article>
            `;
          }).join('')
        : '<div class="adm-card"><p class="adm-empty">No feedback or error reports match these filters.</p></div>';

      el.innerHTML = `
        <div class="adm-card" style="margin-bottom:14px;">
          <div class="adm-card-head">
            <h3>Feedback &amp; Error Reports</h3>
            <span class="adm-muted-mono">Total ${fmtNum(c.total)} · New ${fmtNum(c.new)} · Fixed ${fmtNum(c.fixed)}${c.avg_rating > 0 ? ` · ${c.avg_rating} ★` : ''}</span>
          </div>
          <div class="adm-filter-row">
            <select id="fb-flt-status" class="adm-select">
              <option value="ALL" ${f.status === 'ALL' ? 'selected' : ''}>All Statuses</option>
              <option value="new" ${f.status === 'new' ? 'selected' : ''}>New Only</option>
              <option value="triaged" ${f.status === 'triaged' ? 'selected' : ''}>Triaged</option>
              <option value="fixed" ${f.status === 'fixed' ? 'selected' : ''}>Fixed</option>
              <option value="wontfix" ${f.status === 'wontfix' ? 'selected' : ''}>Won't Fix</option>
            </select>
            <select id="fb-flt-kind" class="adm-select">
              <option value="ALL" ${f.kind === 'ALL' ? 'selected' : ''}>All Types</option>
              <option value="report" ${f.kind === 'report' ? 'selected' : ''}>Error Reports</option>
              <option value="feedback" ${f.kind === 'feedback' ? 'selected' : ''}>Product Feedback</option>
              <option value="game_feedback" ${f.kind === 'game_feedback' ? 'selected' : ''}>Post-Game Pulse</option>
              <option value="reaction" ${f.kind === 'reaction' ? 'selected' : ''}>Quick Reactions</option>
            </select>
            <select id="fb-flt-surface" class="adm-select">
              <option value="ALL" ${f.surface === 'ALL' ? 'selected' : ''}>All Surfaces</option>
              <option value="section" ${f.surface === 'section' ? 'selected' : ''}>Section Page</option>
              <option value="chapter" ${f.surface === 'chapter' ? 'selected' : ''}>Chapter Page</option>
              <option value="recall_exam" ${f.surface === 'recall_exam' ? 'selected' : ''}>Recall Examiner</option>
              <option value="recall_flip" ${f.surface === 'recall_flip' ? 'selected' : ''}>Recall Rapid Flip</option>
              <option value="lexforge_round" ${f.surface === 'lexforge_round' ? 'selected' : ''}>LexForge Round</option>
              <option value="lexforge_complete" ${f.surface === 'lexforge_complete' ? 'selected' : ''}>LexForge End Screen</option>
              <option value="audio" ${f.surface === 'audio' ? 'selected' : ''}>Audio Player</option>
              <option value="ai_tutor" ${f.surface === 'ai_tutor' ? 'selected' : ''}>AI Tutor</option>
              <option value="simulator" ${f.surface === 'simulator' ? 'selected' : ''}>Simulators</option>
              <option value="cram_sheet" ${f.surface === 'cram_sheet' ? 'selected' : ''}>Cram Sheets</option>
              <option value="amendments" ${f.surface === 'amendments' ? 'selected' : ''}>May 27 Amendments</option>
              <option value="search" ${f.surface === 'search' ? 'selected' : ''}>Search</option>
              <option value="voice_notes" ${f.surface === 'voice_notes' ? 'selected' : ''}>Voice Notes</option>
            </select>
            <input id="fb-flt-q" type="search" class="adm-input adm-input-sm" style="flex:1;min-width:170px;" value="${esc(f.q)}" placeholder="Filter by section or keyword...">
            <button id="fb-flt-apply" type="button" class="adm-btn-ghost">Apply</button>
          </div>
        </div>
        <div style="display:flex;flex-direction:column;gap:10px;">${cardsHtml}</div>
      `;

      ['status', 'kind', 'surface'].forEach((key) => {
        document.getElementById(`fb-flt-${key}`)?.addEventListener('change', (e) => {
          state.fbFilters[key] = e.target.value;
          loadFeedbackTab();
        });
      });
      const qInp = document.getElementById('fb-flt-q');
      const applyFilter = () => {
        state.fbFilters.q = qInp ? qInp.value.trim() : '';
        loadFeedbackTab();
      };
      document.getElementById('fb-flt-apply')?.addEventListener('click', applyFilter);
      qInp?.addEventListener('keydown', (e) => { if (e.key === 'Enter') applyFilter(); });

      el.querySelectorAll('[data-triage-save]').forEach((btn) => {
        btn.addEventListener('click', async () => {
          const id = btn.dataset.triageSave;
          const stSel = el.querySelector(`[data-triage-status="${id}"]`);
          const noteInp = el.querySelector(`[data-triage-note="${id}"]`);
          btn.disabled = true;
          try {
            await apiJson(`/api/admin/feedback/${encodeURIComponent(id)}/status`, 'POST', {
              status: stSel ? stSel.value : 'triaged',
              admin_note: noteInp ? noteInp.value : '',
            });
            await refreshOverviewOnly();
            await loadFeedbackTab();
          } catch (err) {
            alert(err.message);
            btn.disabled = false;
          }
        });
      });

      el.querySelectorAll('[data-triage-del]').forEach((btn) => {
        btn.addEventListener('click', async () => {
          const id = btn.dataset.triageDel;
          if (!confirm('Delete this feedback entry?')) return;
          btn.disabled = true;
          try {
            await apiJson(`/api/admin/feedback/${encodeURIComponent(id)}`, 'DELETE');
            await refreshOverviewOnly();
            await loadFeedbackTab();
          } catch (err) {
            alert(err.message);
            btn.disabled = false;
          }
        });
      });
    } catch (err) {
      el.innerHTML = `<div class="adm-card"><p class="adm-neg">${esc(err.message)}</p></div>`;
    }
  }

  async function refreshOverviewOnly() {
    try {
      const ov = await apiJson(`/api/admin/overview?days=${state.days}&paper=${encodeURIComponent(state.paper)}`);
      state.overview = ov;
      updateNavBadges(ov);
      renderOverviewPanel(ov);
    } catch (err) {
      const el = document.getElementById('adm-panel-overview');
      if (el) el.innerHTML = `<div class="adm-card"><p class="adm-neg">${esc(err.message)}</p></div>`;
    }
  }

  async function loadActiveTab() {
    updateHeaderText();
    if (state.activeTab === 'overview') await refreshOverviewOnly();
    else if (state.activeTab === 'pages') await loadPagesTab();
    else if (state.activeTab === 'opportunities') await loadOpportunitiesTab();
    else if (state.activeTab === 'tools') await loadToolsTab();
    else if (state.activeTab === 'game') await loadGameTab();
    else if (state.activeTab === 'feedback') await loadFeedbackTab();
  }

  function wireDashboard() {
    const root = document.getElementById('adm-tab-strip');
    if (!root) return;

    root.querySelectorAll('[data-adm-tab]').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.activeTab = btn.dataset.admTab;
        root.querySelectorAll('[data-adm-tab]').forEach((b) => b.classList.remove('active'));
        btn.classList.add('active');
        document.querySelectorAll('.adm-panel').forEach((p) => {
          p.style.display = p.id === `adm-panel-${state.activeTab}` ? 'block' : 'none';
        });
        loadActiveTab();
      });
    });

    document.querySelectorAll('#adm-window-pills [data-days]').forEach((btn) => {
      btn.addEventListener('click', () => {
        state.days = Number(btn.dataset.days);
        document.querySelectorAll('#adm-window-pills [data-days]').forEach((b) => b.classList.remove('active'));
        btn.classList.add('active');
        updateExportLinks();
        refreshOverviewOnly();
        if (state.activeTab !== 'overview') loadActiveTab();
      });
    });

    document.getElementById('adm-paper-filter')?.addEventListener('change', (e) => {
      state.paper = e.target.value;
      refreshOverviewOnly();
      if (state.activeTab !== 'overview') loadActiveTab();
    });

    const liveBtn = document.getElementById('adm-live-toggle');
    liveBtn?.addEventListener('click', () => {
      if (state.liveTimer) {
        clearInterval(state.liveTimer);
        state.liveTimer = null;
        liveBtn.textContent = 'Live: OFF';
        liveBtn.classList.remove('is-active');
      } else {
        liveBtn.textContent = 'Live: ON';
        liveBtn.classList.add('is-active');
        state.liveTimer = setInterval(() => {
          refreshOverviewOnly();
          if (state.activeTab !== 'overview') loadActiveTab();
        }, 30000);
      }
    });

    document.getElementById('adm-refresh-btn')?.addEventListener('click', () => {
      refreshOverviewOnly();
      if (state.activeTab !== 'overview') loadActiveTab();
    });

    function applyTheme(theme) {
      const isLight = theme === 'light';
      document.body.classList.toggle('theme-light', isLight);
      const btn = document.getElementById('adm-theme-btn');
      if (btn) btn.textContent = isLight ? 'Dark' : 'Light';
    }

    applyTheme(localStorage.getItem('artha_theme_v1') === 'light' ? 'light' : 'dark');

    document.getElementById('adm-theme-btn')?.addEventListener('click', () => {
      const next = document.body.classList.contains('theme-light') ? 'dark' : 'light';
      localStorage.setItem('artha_theme_v1', next);
      applyTheme(next);
    });

    document.getElementById('adm-logout-btn')?.addEventListener('click', async () => {
      await apiJson('/api/admin/logout', 'POST', {});
      window.location.reload();
    });

    updateExportLinks();
    refreshOverviewOnly();
  }

  document.addEventListener('DOMContentLoaded', () => {
    if (localStorage.getItem('artha_theme_v1') === 'light') {
      document.body.classList.add('theme-light');
    }
    wireAuthGate();
    wireDashboard();
  });
})();
