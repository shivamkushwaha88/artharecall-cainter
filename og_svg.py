"""
og_svg.py — Dynamic 1200x630 Open Graph SVG card generators for ArthaRecall CA Inter.
Uses the original ArthaRecall Prism emblem (distinct from parent HeyArtha mark).
"""

from __future__ import annotations

import html
import textwrap
from typing import Any, Dict, List


def _esc(val: Any) -> str:
    return html.escape(str(val or ""), quote=True)


def _artharecall_mark(x: int = 72, y: int = 58, scale: float = 0.72) -> str:
    return (
        f'<g transform="translate({x} {y}) scale({scale})">'
        '<rect width="96" height="96" rx="22" fill="#0F172A" stroke="#38BDF8" stroke-opacity="0.35" stroke-width="2"/>'
        '<path d="M48 18L20 72H33.5L48 43V18Z" fill="#3B82F6"/>'
        '<path d="M48 18L76 72H62.5L48 43V18Z" fill="#38BDF8"/>'
        '<path d="M48 47L57.5 60.5L48 74L38.5 60.5L48 47Z" fill="#F59E0B"/>'
        '<circle cx="48" cy="31" r="3.5" fill="#F8FAFC"/>'
        "</g>"
    )


def render_paper_og_svg(paper: Dict[str, Any]) -> str:
    accent = _esc(paper.get("accent", "#38BDF8"))
    accent2 = _esc(paper.get("accent2", "#F59E0B"))
    title_lines = textwrap.wrap(str(paper.get("name", "CA Inter")), width=30)[:2]
    tagline_lines = textwrap.wrap(str(paper.get("tagline", "")), width=64)[:2]

    t_svg = "\n".join(
        f'<text x="72" y="{245 + i * 64}" fill="#F8FAFC" font-family="Space Grotesk, Segoe UI, sans-serif" font-size="54" font-weight="700">{_esc(line)}</text>'
        for i, line in enumerate(title_lines)
    )
    sub_y = 265 + len(title_lines) * 60
    sub_svg = "\n".join(
        f'<text x="72" y="{sub_y + i * 34}" fill="#CBD5E1" font-family="Plus Jakarta Sans, Segoe UI, sans-serif" font-size="24">{_esc(line)}</text>'
        for i, line in enumerate(tagline_lines)
    )
    stats = f"{paper.get('group', 'CA Inter')} · {paper.get('marks', 100)} Marks · {len(paper.get('chapters', []))} Chapters · {paper.get('total_sections', 0)} Sections"

    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 630" width="1200" height="630" fill="none">\n'
        '  <defs>\n'
        '    <linearGradient id="pbg" x1="0" y1="0" x2="1200" y2="630" gradientUnits="userSpaceOnUse">\n'
        '      <stop offset="0%" stop-color="#0B1120"/>\n'
        '      <stop offset="100%" stop-color="#111C33"/>\n'
        '    </linearGradient>\n'
        '    <linearGradient id="pbar" x1="0" y1="0" x2="1200" y2="0" gradientUnits="userSpaceOnUse">\n'
        f'      <stop offset="0%" stop-color="{accent}"/>\n'
        f'      <stop offset="60%" stop-color="{accent2}"/>\n'
        '      <stop offset="100%" stop-color="#F59E0B"/>\n'
        '    </linearGradient>\n'
        '  </defs>\n'
        '  <rect width="1200" height="630" fill="url(#pbg)"/>\n'
        '  <rect x="0" y="0" width="1200" height="7" fill="url(#pbar)"/>\n'
        f'  {_artharecall_mark()}\n'
        '  <text x="158" y="90" fill="#38BDF8" font-family="Plus Jakarta Sans, Segoe UI, sans-serif" font-size="22" font-weight="800" letter-spacing="1.4">ARTHARECALL · CA INTER</text>\n'
        f'  <text x="158" y="120" fill="#94A3B8" font-family="JetBrains Mono, monospace" font-size="18">{_esc(stats)}</text>\n'
        f'  {t_svg}\n'
        f'  {sub_svg}\n'
        '  <rect x="72" y="514" width="1056" height="58" rx="12" fill="rgba(255,255,255,0.04)" stroke="rgba(56,189,248,0.28)"/>\n'
        '  <text x="98" y="550" fill="#38BDF8" font-family="JetBrains Mono, monospace" font-size="20" font-weight="700">cainter.heyartha.com/paper/'
        f'{_esc(paper.get("slug", ""))}</text>\n'
        '  <text x="1100" y="550" text-anchor="end" fill="#FBBF24" font-family="Plus Jakarta Sans, Segoe UI, sans-serif" font-size="19" font-weight="700">May 2027 Active Recall Vault</text>\n'
        '</svg>\n'
    )


def render_section_og_svg(sec: Dict[str, Any]) -> str:
    p = sec.get("paper_meta", {}) or {}
    accent = _esc(p.get("accent", "#38BDF8"))
    accent2 = _esc(p.get("accent2", "#F59E0B"))
    code = _esc(sec.get("section_code", ""))
    short = _esc(p.get("short", "CA Inter"))
    leg = sec.get("legacy_1961_ref")
    badge_right = f"1961 Act: {leg}" if leg else str(sec.get("applicable_act", "May 2027"))

    title_lines = textwrap.wrap(str(sec.get("title", "")), width=36)[:2]
    t_svg = "\n".join(
        f'<text x="72" y="{278 + i * 58}" fill="#F8FAFC" font-family="Space Grotesk, Segoe UI, sans-serif" font-size="48" font-weight="700">{_esc(line)}</text>'
        for i, line in enumerate(title_lines)
    )

    chips: List[str] = [f"{short} · Ch {sec.get('chapter_number', 1)}"]
    for th in (sec.get("thresholds") or [])[:2]:
        chips.append(f"{th.get('label', '')}: {th.get('value', '')}"[:34])
    chip_x = 72
    chips_svg = []
    for ch in chips:
        w = min(420, max(160, len(ch) * 11 + 32))
        chips_svg.append(
            f'<rect x="{chip_x}" y="424" width="{w}" height="42" rx="10" fill="rgba(255,255,255,0.05)" stroke="{accent}"/>'
            f'<text x="{chip_x + 16}" y="451" fill="#CBD5E1" font-family="JetBrains Mono, monospace" font-size="16" font-weight="700">{_esc(ch)}</text>'
        )
        chip_x += w + 14
        if chip_x > 1050:
            break

    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 630" width="1200" height="630" fill="none">\n'
        '  <defs>\n'
        '    <linearGradient id="sbg" x1="0" y1="0" x2="1200" y2="630" gradientUnits="userSpaceOnUse">\n'
        '      <stop offset="0%" stop-color="#0B1120"/>\n'
        '      <stop offset="100%" stop-color="#111C33"/>\n'
        '    </linearGradient>\n'
        '    <linearGradient id="sbar" x1="0" y1="0" x2="1200" y2="0" gradientUnits="userSpaceOnUse">\n'
        f'      <stop offset="0%" stop-color="{accent}"/>\n'
        f'      <stop offset="55%" stop-color="{accent2}"/>\n'
        '      <stop offset="100%" stop-color="#F59E0B"/>\n'
        '    </linearGradient>\n'
        '  </defs>\n'
        '  <rect width="1200" height="630" fill="url(#sbg)"/>\n'
        '  <rect x="0" y="0" width="1200" height="7" fill="url(#sbar)"/>\n'
        f'  {_artharecall_mark()}\n'
        '  <text x="158" y="90" fill="#38BDF8" font-family="Plus Jakarta Sans, Segoe UI, sans-serif" font-size="22" font-weight="800" letter-spacing="1.4">ARTHARECALL · CA INTER</text>\n'
        f'  <text x="158" y="120" fill="#FBBF24" font-family="JetBrains Mono, monospace" font-size="18">{_esc(badge_right)}</text>\n'
        f'  <text x="72" y="210" fill="{accent}" font-family="JetBrains Mono, monospace" font-size="34" font-weight="700">{code}</text>\n'
        f'  {t_svg}\n'
        f'  {"".join(chips_svg)}\n'
        '  <rect x="72" y="514" width="1056" height="58" rx="12" fill="rgba(255,255,255,0.04)" stroke="rgba(56,189,248,0.28)"/>\n'
        '  <text x="98" y="550" fill="#38BDF8" font-family="JetBrains Mono, monospace" font-size="20" font-weight="700">Bare Act · Exam Trap · Audio · Active Recall</text>\n'
        '  <text x="1100" y="550" text-anchor="end" fill="#94A3B8" font-family="Plus Jakarta Sans, Segoe UI, sans-serif" font-size="19" font-weight="700">cainter.heyartha.com</text>\n'
        '</svg>\n'
    )
