"""
speech_cleaner.py — Legal Speech Synthesis Cleansing & Phonetic Normalizer
Shared by the FastAPI web app and legacy Streamlit app so legal citations
("Sec 2(85)", "Sec 141(3)(d)(i)", "Rs. 10 Crore", "SA 700") sound crisp
when spoken by Neerja / Prabhat studio voices.
"""

import re


def advanced_legal_speech_cleaner(text: str, is_definition_section: bool = False) -> str:
    if not text:
        return ""

    text = text.replace("\r\n", "\n").replace("\r", "\n")

    if re.search(r"\b(?:Sec\.?|Section)\s*2\b|\bSec 2\(", text, flags=re.I) or "Definitions" in text:
        is_definition_section = True

    # Mathematical and relational operators
    text = re.sub(r"<=|≤", " less than or equal to ", text)
    text = re.sub(r">=|≥", " at least ", text)
    text = re.sub(r"<", " less than ", text)
    text = re.sub(r">", " more than ", text)
    text = re.sub(r"=", " equals ", text)
    text = re.sub(r"%", " percent ", text)

    # Spoken statutory cross-references
    text = re.sub(r"\bsub-?sections?\s*\(([0-9]{1,3})\)", r"Subsection \1", text, flags=re.I)
    text = re.sub(r"\bsub-?sections?\s*([0-9]{1,3})\b", r"Subsection \1", text, flags=re.I)
    text = re.sub(r"\bthis\s+sub-?section\b", "this Subsection", text, flags=re.I)
    text = re.sub(r"\bclauses?\s*\(([a-zA-Z0-9]+)\)", r"Clause \1", text, flags=re.I)
    text = re.sub(r"\bthis\s+clause\b", "this Clause", text, flags=re.I)
    text = re.sub(r"\bsub-?clauses?\s*\(([a-zA-Z0-9ivxIVX]+)\)", r"Sub-clause \1", text, flags=re.I)

    # Section 2 clauses
    text = re.sub(r"\b(?:Sec\.?|Section)\s*2\((\d+[A-Za-z]?)\)", r"Section 2, Clause \1. ", text, flags=re.I)

    roman_map = {"i": "1", "ii": "2", "iii": "3", "iv": "4", "v": "5", "vi": "6", "vii": "7", "viii": "8", "ix": "9", "x": "10"}

    def format_quad_sec(m):
        sec, sub, cl, sub_cl = m.group(1), m.group(2), m.group(3), m.group(4)
        sub_cl_clean = roman_map.get(sub_cl.lower(), sub_cl)
        return f"Section {sec}, Subsection {sub}, Clause {cl}, Sub-clause {sub_cl_clean}. "

    text = re.sub(
        r"\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+)\)\(([ivxIVX]+|\d+)\)",
        format_quad_sec,
        text,
        flags=re.I,
    )
    text = re.sub(
        r"\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+|[ivxIVX]+)\)",
        r"Section \1, Subsection \2, Clause \3. ",
        text,
        flags=re.I,
    )
    text = re.sub(r"\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Za-z]*)\)", r"Section \1, Subsection \2. ", text, flags=re.I)
    text = re.sub(r"\b(?:Sec\.?|Section)\s*(\d+[A-Za-z]*)\b", r"Section \1, ", text, flags=re.I)

    def format_rule(m):
        rule, subrule, cl = m.group(1), m.group(2), m.group(3)
        cl_clean = roman_map.get(cl.lower(), cl)
        return f"Rule {rule}, Subrule {subrule}, Clause {cl_clean}. "

    text = re.sub(r"\bRule\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+|[ivxIVX]+)\)", format_rule, text, flags=re.I)
    text = re.sub(r"\bRule\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)", r"Rule \1, Subrule \2. ", text, flags=re.I)

    # Provisos & Explanations
    text = re.sub(r"\bProvided\s+further\s+that\b", ". Provided further that, ", text, flags=re.I)
    text = re.sub(r"\bProvided\s+also\s+that\b", ". Provided also that, ", text, flags=re.I)
    text = re.sub(r"\bProvided\s+that\b", ". Provided that, ", text, flags=re.I)

    def clean_expl(m):
        num = m.group(1).strip()
        return f". Explanation {num}: " if num else ". Explanation: "

    text = re.sub(r"\bExplanation\s*([0-9]*)\s*[:.—–-]+\s*", clean_expl, text, flags=re.I)

    if is_definition_section:
        text = re.sub(r"(?:^|\n|;\s*|\.\s*)\(([0-9]{1,3})\)\s*", r". Clause \1. ", text)
        text = re.sub(r"(?:^|\n|;\s*|\.\s*)([0-9]{1,3})\.\s+", r". Clause \1. ", text)
    else:
        text = re.sub(r"(?:^|\n|;\s*|\.\s*)\(([0-9]{1,2})\)\s*", r". Subsection \1. ", text)
        text = re.sub(r"(?:^|\n|;\s*|\.\s*)([0-9]{1,2})\.\s+", r". Subsection \1. ", text)

    def format_roman(m):
        rom = m.group(1).lower()
        return f". Sub-clause {roman_map.get(rom, rom)}. "

    text = re.sub(r"(?:^|\n|;\s*|\.\s*)\(([ivxIVX]+)\)\s*", format_roman, text)
    text = re.sub(r"(?:^|\n|;\s*|\.\s*)\(([a-zA-Z])\)\s*", r". Clause (\1). ", text)

    def number_to_indian_spoken(num_str):
        raw = float(num_str.replace(",", ""))
        if raw >= 10000000:
            cr = raw / 10000000
            return f"{int(cr) if cr.is_integer() else round(cr, 2)} Crore"
        if raw >= 100000:
            lakh = raw / 100000
            return f"{int(lakh) if lakh.is_integer() else round(lakh, 2)} Lakh"
        if raw >= 1000:
            th = raw / 1000
            return f"{int(th) if th.is_integer() else round(th, 2)} Thousand"
        return num_str

    text = re.sub(r"(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:cr(?:ore)?s?)\b", r"Rupees \1 Crore, ", text, flags=re.I)
    text = re.sub(r"(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:lakh?s?|lacs?)\b", r"Rupees \1 Lakh, ", text, flags=re.I)
    text = re.sub(r"(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:k|thousands?)\b", r"Rupees \1 Thousand, ", text, flags=re.I)
    text = re.sub(r"(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*l\b", r"Rupees \1 Lakh, ", text, flags=re.I)
    text = re.sub(r"(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*cr\b", r"Rupees \1 Crore, ", text, flags=re.I)

    def clean_currency_num(m):
        num_str = m.group(1)
        try:
            return f"Rupees {number_to_indian_spoken(num_str)}, "
        except Exception:
            return f"Rupees {num_str}, "

    text = re.sub(
        r"(?:Rs\.?|₹|INR)\s*([0-9]{1,3}(?:,[0-9]{2,3})*(?:\.[0-9]+)?|[0-9]{4,})(?:\s*(?:rupees?))?",
        clean_currency_num,
        text,
        flags=re.I,
    )
    text = re.sub(r"₹\s*", "Rupees ", text)
    text = re.sub(r"\bRs\.?\s*", "Rupees ", text, flags=re.I)

    def format_bare_unit(m):
        prefix = m.group(1) or ""
        num = m.group(2)
        unit = "Crore" if "cr" in m.group(3).lower() else "Lakh"
        return f"{prefix}{num} {unit}"

    text = re.sub(r"(\bRupees\s+)?\b(\d+(?:\.\d+)?)\s*(cr(?:ore)?s?|lakh?s?|lacs?)\b", format_bare_unit, text, flags=re.I)
    text = re.sub(r"\b(Rupees\s+)+", "Rupees ", text, flags=re.I)
    text = re.sub(r"\b(Rupees\s+)([\w\s.,]+?)\s+rupees\b", r"\1\2", text, flags=re.I)

    abbr_map = {
        r"\b(?:under\s+)?u/s\.?\s*": "under Section ",
        r"\br/w\.?\s*": "read with ",
        r"\bw\.e\.f\.?\s*": "with effect from ",
        r"\bCh\.\s*": "Chapter ",
        r"\bCh\s+": "Chapter ",
        r"\bLtd\.\s*": "Limited, ",
        r"\bPvt\.\s*": "Private, ",
        r"\bCo\.\s*": "Company, ",
        r"\bFY\b": "Financial Year",
        r"\bP&L\b": "Profit and Loss account",
        r"\bBS\b": "Balance Sheet",
        r"\bAGM\b": "A G M",
        r"\bEGM\b": "E G M",
        r"\bROC\b": "R O C",
        r"\bMOA\b": "M O A",
        r"\bAOA\b": "A O A",
        r"\bCSR\b": "C S R",
        r"\bPGBP\b": "P-G-B-P",
        r"\bTDS\b": "T D S",
        r"\bTCS\b": "T C S",
        r"\bITC\b": "I-T-C",
        r"\bGTA\b": "G-T-A",
        r"\bGST\b": "G S T",
        r"\bCGST\b": "C G S T",
        r"\bSGST\b": "S G S T",
        r"\bIGST\b": "I G S T",
        r"\bECO\b": "E C O",
        r"\bUPS\b": "U P S",
        r"\bNPS\b": "N P S",
        r"\bSEBI\b": "S E B I",
        r"\bWACC\b": "W A C C",
        r"\bNPV\b": "N P V",
        r"\bIRR\b": "I R R",
        r"\bBCG\b": "B C G",
        r"\bADL\b": "A D L",
        r"\bCARO\b": "C A R O",
        r"\bNCDs?\b": "N C D s",
        r"\bOPC\b": "O P C",
        r"\bCAG\b": "C A G",
        r"\bNCLT\b": "N C L T",
        r"\bMCA\b": "M C A",
        r"\bRD\b": "Regional Director",
        r"\bJV\b": "Joint Venture",
        r"\bLLP\b": "L L P",
        r"\bFEMA\b": "F E M A",
        r"\bRule\s*(\d+)([A-Za-z]+)\b": r"Rule \1 \2",
        r"\bSA\s*(\d+)\b": r"Standard on Auditing \1, ",
        r"\bAS\s*(\d+)\b": r"Accounting Standard \1, ",
    }
    for pat, rep in abbr_map.items():
        text = re.sub(pat, rep, text, flags=re.I)

    text = re.sub(r":", ", ", text)
    text = re.sub(r";", ". ", text)
    text = re.sub(r"\s+[—–-]+\s+", ", ", text)
    text = re.sub(r"[*_#~`\"'\[\]{}]", " ", text)
    text = re.sub(r"\((?![a-zA-Z]\))", " ", text)
    text = re.sub(r"(?<!\([a-zA-Z])\)", " ", text)
    text = re.sub(r",\s*,+", ", ", text)
    text = re.sub(r",\s*\.", ". ", text)
    text = re.sub(r"\.\s*,", ". ", text)
    text = re.sub(r"\.\s*\.+", ". ", text)
    text = re.sub(r"\s+", " ", text).strip()
    return text


def split_into_speech_chunks(cleaned_text: str, max_len: int = 140) -> list[str]:
    if not cleaned_text:
        return []
    raw_sentences = re.split(r"(?<=[.!?])\s+", cleaned_text)
    chunks: list[str] = []
    for s in raw_sentences:
        s = s.strip()
        if not s:
            continue
        if len(s) <= max_len:
            chunks.append(s)
        else:
            sub_parts = re.split(r"(?<=,)\s+", s)
            curr = ""
            for sp in sub_parts:
                sp = sp.strip()
                if not sp:
                    continue
                if len(curr) + len(sp) + 1 <= max_len:
                    curr = f"{curr} {sp}".strip()
                else:
                    if curr:
                        chunks.append(curr)
                    curr = sp
            if curr:
                chunks.append(curr)
    return chunks
