"""
og_svg.py — Dynamic 1200x630 Open Graph SVG card generators for ArthaRecall CA Inter.
"""

from __future__ import annotations

import html
import textwrap
from typing import Any, Dict, List


def _esc(val: Any) -> str:
    return html.escape(str(val or ""), quote=True)


def _rosette_group(x: int = 72, y: int = 58, scale: float = 0.72) -> str:
    return (
        f'<g transform="translate({x} {y}) scale({scale})">'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(0 48 48)" fill="#0E7C72" fill-opacity="0.92"/>'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(45 48 48)" fill="#62E0CF" fill-opacity="0.82"/>'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(90 48 48)" fill="#0E7C72" fill-opacity="0.92"/>'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(135 48 48)" fill="#62E0CF" fill-opacity="0.82"/>'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(180 48 48)" fill="#0E7C72" fill-opacity="0.92"/>'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(225 48 48)" fill="#62E0CF" fill-opacity="0.82"/>'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(270 48 48)" fill="#0E7C72" fill-opacity="0.92"/>'
        '<ellipse cx="48" cy="25" rx="13.5" ry="23.5" transform="rotate(315 48 48)" fill="#62E0CF" fill-opacity="0.82"/>'
        '<circle cx="48" cy="48" r="19.5" fill="#060C0D" stroke="#F2B33D" stroke-width="1.2"/>'
        '<path d="M 40.5 37.5 H 42.2 A 1.3 1.3 0 0 1 43.5 38.8 V 45.2 A 0.8 0.8 0 0 0 44.3 46 H 51.7 A 0.8 0.8 0 0 0 52.5 45.2 V 38.8 A 1.3 1.3 0 0 1 53.8 37.5 H 55.5 A 1.3 1.3 0 0 1 56.8 38.8 V 57.2 A 1.3 1.3 0 0 1 55.5 58.5 H 53.8 A 1.3 1.3 0 0 1 52.5 57.2 V 50.8 A 0.8 0.8 0 0 0 51.7 50 H 44.3 A 0.8 0.8 0 0 0 43.5 50.8 V 57.2 A 1.3 1.3 0 0 1 42.2 58.5 H 40.5 A 1.3 1.3 0 0 1 39.2 57.2 V 38.8 A 1.3 1.3 0 0 1 40.5 37.5 Z" fill="#EDF3F0"/>'
        "</g>"
    )


def render_paper_og_svg(paper: Dict[str, Any]) -> str:
    accent = _esc(paper.get("accent", "#62E0CF"))
    accent2 = _esc(paper.get("accent2", "#F2B33D"))
    title_lines = textwrap.wrap(str(paper.get("name", "CA Inter")), width=30)[:2]
    tagline_lines = textwrap.wrap(str(paper.get("tagline", "")), width=64)[:2]

    t_svg = "\n".join(
        f'<text x="72" y="{245 + i * 64}" fill="#EDF3F0" font-family="Georgia, serif" font-size="54" font-weight="700">{_esc(line)}</text>'
        for i, line in enumerate(title_lines)
    )
    sub_y = 265 + len(title_lines) * 60
    sub_svg = "\n".join(
        f'<text x="72" y="{sub_y + i * 34}" fill="#CBD5E1" font-family="Inter, Segoe UI, sans-serif" font-size="24">{_esc(line)}</text>'
        for i, line in enumerate(tagline_lines)
    )
    stats = f"{paper.get('group', 'CA Inter')} · {paper.get('marks', 100)} Marks · {len(paper.get('chapters', []))} Chapters · {paper.get('total_sections', 0)} Sections"

    return (
        '<?xml version="1.0" encoding="UTF-8"?>\n'
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1200 630" width="1200" height="630" fill="none">\n'
        '  <defs>\n'
        '    <radialGradient id="pg" cx="18%" cy="18%" r="58%">\n'
        f'      <stop offset="0%" stop-color="{accent}" stop-opacity="0.28"/>\n'
        '      <stop offset="100%" stop-color="#060C0D" stop-opacity="0"/>\n'
        '    </radialGradient>\n'
        '    <linearGradient id="pbar" x1="0" y1="0" x2="1200" y2="0" gradientUnits="userSpaceOnUse">\n'
        f'      <stop offset="0%" stop-color="{accent}"/>\n'
        f'      <stop offset="60%" stop-color="{accent2}"/>\n'
        '      <stop offset="100%" stop-color="#F2B33D"/>\n'
        '    </linearGradient>\n'
        '  </defs>\n'
        '  <rect width="1200" height="630" fill="#060C0D"/>\n'
        '  <rect width="1200" height="630" fill="url(#pg)"/>\n'
        '  <rect x="0" y="0" width="1200" height="7" fill="url(#pbar)"/>\n'
        f'  {_rosette_group()}\n'
        '  <text x="158" y="90" fill="#62E0CF" font-family="Inter, Segoe UI, sans-serif" font-size="22" font-weight="700" letter-spacing="1.6">HEYARTHA × ARTHARECALL</text>\n'
        f'  <text x="158" y="120" fill="#94A3B8" font-family="JetBrains Mono, monospace" font-size="18">{_esc(stats)}</text>\n'
        f'  {t_svg}\n'
        f'  {sub_svg}\n'
        '  <rect x="72" y="514" width="1056" height="58" rx="12" fill="rgba(255,255,255,0.04)" stroke="rgba(98,224,207,0.28)"/>\n'
        '  <text x="98" y="550" fill="#62E0CF" font-family="JetBrains Mono, monospace" font-size="20" font-weight="700">cainter.heyartha.com/paper/'
        f'{_esc(paper.get("slug", ""))}</text>\n'
        '  <text x="1100" y="550" text-anchor="end" fill="#F2B33D" font-family="Inter, Segoe UI, sans-serif" font-size="19" font-weight="700">May 2027 Active Recall Vault</text>\n'
        '</svg>\n'
    )


def render_section_og_svg(sec: Dict[str, Any]) -> str:
    p = sec.get("paper_meta", {}) or {}
    accent = _esc(p.get("accent", "#62E0CF"))
    accent2 = _esc(p.get("accent2", "#F2B33D"))
    code = _esc(sec.get("section_code", ""))
    short = _esc(p.get("short", "CA Inter"))
    leg = sec.get("legacy_1961_ref")
    badge_right = f"1961 Act: {leg}" if leg else str(sec.get("applicable_act", "May 2027"))

    title_lines = textwrap.wrap(str(sec.get("title", "")), width=36)[:2]
    t_svg = "\n".join(
        f'<text x="72" y="{278 + i * 58}" fill="#EDF3F0" font-family="Georgia, serif" font-size="48" font-weight="700">{_esc(line)}</text>'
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
        '    <radialGradient id="sg" cx="82%" cy="18%" r="58%">\n'
        f'      <stop offset="0%" stop-color="{accent}" stop-opacity="0.26"/>\n'
        '      <stop offset="100%" stop-color="#060C0D" stop-opacity="0"/>\n'
        '    </radialGradient>\n'
        '    <linearGradient id="sbar" x1="0" y1="0" x2="1200" y2="0" gradientUnits="userSpaceOnUse">\n'
        f'      <stop offset="0%" stop-color="{accent}"/>\n'
        f'      <stop offset="55%" stop-color="{accent2}"/>\n'
        '      <stop offset="100%" stop-color="#F2B33D"/>\n'
        '    </linearGradient>\n'
        '  </defs>\n'
        '  <rect width="1200" height="630" fill="#060C0D"/>\n'
        '  <rect width="1200" height="630" fill="url(#sg)"/>\n'
        '  <rect x="0" y="0" width="1200" height="7" fill="url(#sbar)"/>\n'
        f'  {_rosette_group()}\n'
        '  <text x="158" y="90" fill="#62E0CF" font-family="Inter, Segoe UI, sans-serif" font-size="22" font-weight="700" letter-spacing="1.6">HEYARTHA × ARTHARECALL</text>\n'
        f'  <text x="158" y="120" fill="#F2B33D" font-family="JetBrains Mono, monospace" font-size="18">{_esc(badge_right)}</text>\n'
        f'  <text x="72" y="210" fill="{accent}" font-family="JetBrains Mono, monospace" font-size="34" font-weight="700">{code}</text>\n'
        f'  {t_svg}\n'
        f'  {"".join(chips_svg)}\n'
        '  <rect x="72" y="514" width="1056" height="58" rx="12" fill="rgba(255,255,255,0.04)" stroke="rgba(98,224,207,0.28)"/>\n'
        '  <text x="98" y="550" fill="#62E0CF" font-family="JetBrains Mono, monospace" font-size="20" font-weight="700">Bare Act · Exam Trap · Audio · Active Recall</text>\n'
        '  <text x="1100" y="550" text-anchor="end" fill="#94A3B8" font-family="Inter, Segoe UI, sans-serif" font-size="19" font-weight="700">cainter.heyartha.com</text>\n'
        '</svg>\n'
    )
