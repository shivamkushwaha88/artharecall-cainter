import re

def advanced_legal_speech_cleaner(text):
    if not text:
        return ""
    
    # 0. Mathematical and relational operators
    text = re.sub(r'<=|≤', ' less than or equal to ', text)
    text = re.sub(r'>=|≥', ' at least ', text)
    text = re.sub(r'<', ' less than ', text)
    text = re.sub(r'>', ' more than ', text)
    text = re.sub(r'=', ' equals ', text)
    text = re.sub(r'(\d+(?:\.\d+)?)\s*%', r'\1 percent', text)

    # 1. Legal Citations: Section 2 Clauses (Definitions in Companies Act)
    text = re.sub(r'\b(?:Sec\.?|Section)\s*2\((\d+[A-Za-z]?)\)', r'Section 2, Clause \1, ', text, flags=re.I)

    # 2. Quad/Triple nested sections: Sec 141(3)(d)(i)
    def format_quad_sec(m):
        sec, sub, cl, sub_cl = m.group(1), m.group(2), m.group(3), m.group(4)
        roman_map = {'i':'1', 'ii':'2', 'iii':'3', 'iv':'4', 'v':'5', 'vi':'6', 'vii':'7', 'viii':'8', 'ix':'9', 'x':'10'}
        sub_cl_clean = roman_map.get(sub_cl.lower(), sub_cl)
        return f"Section {sec}, Subsection {sub}, Clause {cl}, Subclause {sub_cl_clean}, "

    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+)\)\(([ivxIVX]+|\d+)\)',
                  format_quad_sec, text, flags=re.I)

    # 3. Double nested sections: Sec 62(1)(a)
    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)\(([a-zA-Z]+|\d+|[ivxIVX]+)\)',
                  r'Section \1, Subsection \2, Clause \3, ', text, flags=re.I)

    # 4. Single nested sections: Sec 135(5)
    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Z]*)\((\d+[A-Za-z]*)\)',
                  r'Section \1, Subsection \2, ', text, flags=re.I)

    # 5. Standalone sections: Sec 54EC
    text = re.sub(r'\b(?:Sec\.?|Section)\s*(\d+[A-Za-z]*)\b', r'Section \1', text, flags=re.I)

    # 6. Rules
    text = re.sub(r'\bRule\s*(\d+[A-Z]*)\((\d+[A-Z]*)\)', r'Rule \1, Subrule \2, ', text, flags=re.I)

    # 8. Currency with clean Indian pronunciation:
    def number_to_indian_spoken(num_str):
        raw = float(num_str.replace(',', ''))
        if raw >= 10000000:
            cr = raw / 10000000
            clean_cr = int(cr) if cr.is_integer() else round(cr, 2)
            return f"{clean_cr} Crore"
        if raw >= 100000:
            lakh = raw / 100000
            clean_lakh = int(lakh) if lakh.is_integer() else round(lakh, 2)
            return f"{clean_lakh} Lakh"
        if raw >= 1000:
            th = raw / 1000
            clean_th = int(th) if th.is_integer() else round(th, 2)
            return f"{clean_th} Thousand"
        return num_str

    # Explicit units: ₹50 Lakh, Rs. 10 Cr -> Rupees 50 Lakh, Rupees 10 Crore
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:cr(?:ore)?s?)\b', r'Rupees \1 Crore, ', text, flags=re.I)
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:lakh?s?|lacs?)\b', r'Rupees \1 Lakh, ', text, flags=re.I)
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*(?:k|thousands?)\b', r'Rupees \1 Thousand, ', text, flags=re.I)

    # Shorthand 50L, 10Cr
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*l\b', r'Rupees \1 Lakh, ', text, flags=re.I)
    text = re.sub(r'(?:Rs\.?|₹|INR)\s*(\d+(?:\.\d+)?)\s*cr\b', r'Rupees \1 Crore, ', text, flags=re.I)

    # Bare numbers: ₹50,00,000 -> Rupees 50 Lakh
    def clean_currency_num(m):
        num_str = m.group(1)
        try:
            return f"Rupees {number_to_indian_spoken(num_str)}, "
        except Exception:
            return f"Rupees {num_str}, "

    text = re.sub(r'(?:Rs\.?|₹|INR)\s*([0-9]{1,3}(?:,[0-9]{2,3})*(?:\.[0-9]+)?|[0-9]{4,})(?:\s*(?:rupees?))?', clean_currency_num, text, flags=re.I)
    text = re.sub(r'₹\s*', 'Rupees ', text)
    text = re.sub(r'\bRs\.?\s*', 'Rupees ', text, flags=re.I)

    def format_bare_unit(m):
        prefix = m.group(1) or ""
        num = m.group(2)
        unit = "Crore" if "cr" in m.group(3).lower() else "Lakh"
        return f"{prefix}{num} {unit}"

    text = re.sub(r'(\bRupees\s+)?\b(\d+(?:\.\d+)?)\s*(cr(?:ore)?s?|lakh?s?|lacs?)\b', format_bare_unit, text, flags=re.I)

    text = re.sub(r'\b(Rupees\s+)+', 'Rupees ', text, flags=re.I)
    text = re.sub(r'\b(Rupees\s+)([\w\s.,]+?)\s+rupees\b', r'\1\2', text, flags=re.I)

    # 9. Statutory abbreviations with phonetic spacing:
    abbr_map = {
        r'\bu/s\.?\s*': 'under Section ',
        r'\br/w\.?\s*': 'read with ',
        r'\bw\.e\.f\.?\s*': 'with effect from ',
        r'\bCh\.\s*': 'Chapter ',
        r'\bCh\s+': 'Chapter ',
        r'\bLtd\.\s*': 'Limited, ',
        r'\bPvt\.\s*': 'Private, ',
        r'\bCo\.\s*': 'Company, ',
        r'\bFY\b': 'Financial Year',
        r'\bP&L\b': 'Profit and Loss account',
        r'\bBS\b': 'Balance Sheet',
        r'\bAGM\b': 'A G M',
        r'\bEGM\b': 'E G M',
        r'\bROC\b': 'R O C',
        r'\bMOA\b': 'M O A',
        r'\bAOA\b': 'A O A',
        r'\bCSR\b': 'C S R',
        r'\bPGBP\b': 'P-G-B-P',
        r'\bTDS\b': 'T D S',
        r'\bTCS\b': 'T C S',
        r'\bITC\b': 'I-T-C',
        r'\bGTA\b': 'G-T-A',
        r'\bGST\b': 'G S T',
        r'\bCGST\b': 'C G S T',
        r'\bSGST\b': 'S G S T',
        r'\bIGST\b': 'I G S T',
        r'\bECO\b': 'E C O',
        r'\bUPS\b': 'U P S',
        r'\bNPS\b': 'N P S',
        r'\bSEBI\b': 'S E B I',
        r'\bWACC\b': 'W A C C',
        r'\bNPV\b': 'N P V',
        r'\bIRR\b': 'I R R',
        r'\bBCG\b': 'B C G',
        r'\bADL\b': 'A D L',
        r'\bCARO\b': 'C A R O',
        r'\bNCDs?\b': 'N C D s',
        r'\bOPC\b': 'O P C',
        r'\bCAG\b': 'C A G',
        r'\bNCLT\b': 'N C L T',
        r'\bMCA\b': 'M C A',
        r'\bRD\b': 'Regional Director',
        r'\bJV\b': 'Joint Venture',
        r'\bRule\s*(\d+)([A-Za-z]+)\b': r'Rule \1 \2',
        r'\bSA\s*(\d+)\b': r'Standard on Auditing \1, ',
        r'\bAS\s*(\d+)\b': r'Accounting Standard \1, '
    }
    for pat, rep in abbr_map.items():
        text = re.sub(pat, rep, text, flags=re.I)

    # 10. Natural punctuation breath pacing:
    text = re.sub(r':', ', ', text)
    text = re.sub(r';', '. ', text)
    text = re.sub(r'\s+[—–-]+\s+', ', ', text)
    text = re.sub(r'[*_#~`"\'\[\]{}()]', ' ', text)
    text = re.sub(r',\s*,+', ', ', text)
    text = re.sub(r',\s*\.', '. ', text)
    text = re.sub(r'\.\s*\.+', '. ', text)
    text = re.sub(r'\s+', ' ', text).strip()
    return text

samples = [
    "Under Sec 2(85), Small Company means a private company where Paid-up capital does not exceed Rs. 10 crore and turnover does not exceed Rs. 100 crore.",
    "As per Sec 62(1)(a), shares are offered to existing equity holders. Time limit: minimum 15 days, maximum 30 days.",
    "Section 141(3)(d)(i) disqualifies any person holding securities in the company; relative may hold face value of Rs. 1,00,000.",
    "Rule 86B restricts ITC utilisation to 99% of output tax liability.",
    "Limit of ₹50 Lakh under u/s 54EC for PGBP and capital gains. Total ₹50,00,000.",
]

for s in samples:
    print(f"ORIGINAL:\n{s}")
    print(f"CLEANED FOR SPEECH:\n{advanced_legal_speech_cleaner(s)}")
    print("-" * 50)
