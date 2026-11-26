"""
app_helpers.py - Small helpers shared by app.py (Streamlit) and api.py (FastAPI).

Kept in one place so the two surfaces cannot drift apart, which is exactly
what happened to the answer grader before `grading.py` was extracted.
"""

from __future__ import annotations

import re
from typing import List

#: Words that carry no meaning in an FTS query and would only widen it.
_STOPWORDS = {
    "a", "an", "and", "or", "the", "of", "in", "on", "at", "to", "for",
    "is", "are", "was", "were", "be", "by", "with", "from", "as", "that",
    "this", "it", "under", "about",
}


def tokenize(text: str, drop_stopwords: bool = False) -> List[str]:
    """Split a query into alphanumeric tokens."""
    tokens = re.findall(r"[A-Za-z0-9]+", text or "")
    if drop_stopwords:
        kept = [t for t in tokens if t.lower() not in _STOPWORDS]
        # Never drop every token — "the" alone should still search for "the".
        return kept or tokens
    return tokens


def build_fts_query(text: str, drop_stopwords: bool = False) -> str:
    """Build an FTS5 MATCH expression that preserves token boundaries.

    The original code did ``re.sub(r'[^a-zA-Z0-9]', '', q) + '*'``, which
    stripped the spaces out of a multi-word query and turned it into a single
    token the unicode61 tokenizer could never match. Measured against the live
    vault: 'capital gains' returned 0 hits (should be 5), and 'SA 210',
    'blocked credit' and 'good faith' all returned 0 — three of the seven
    examples in the search widget's own placeholder.

    Every token becomes a quoted prefix term and the terms are ANDed, so
    'capital gains' means "contains both words". Quoting also means a stray
    quote or hyphen cannot produce an FTS syntax error.
    """
    tokens = tokenize(text, drop_stopwords=drop_stopwords)
    if not tokens:
        return '""'
    return " AND ".join('"' + t + '"*' for t in tokens)


if __name__ == "__main__":
    for q in ["capital gains", "SA 210", "Rule 86B", "blocked credit",
              "section 78", "Sec 62(1)(a)", 'weird "quote', ""]:
        print(f"{q!r:20s} -> {build_fts_query(q)!r}")
