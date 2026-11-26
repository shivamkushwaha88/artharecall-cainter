import re

def clean_for_speech(text):
    # 1. Expand currency abbreviations and prevent sentence-ending dots
    text = re.sub(r'Rs\.\s*(\d+)\s*(crore|lakh|thousand)?', r'\1 \2 rupees', text, flags=re.I)
    text = re.sub(r'₹\s*(\d+)\s*(crore|lakh|thousand)?', r'\1 \2 rupees', text, flags=re.I)
    text = re.sub(r'\bRs\.\s*', 'rupees ', text, flags=re.I)
    text = re.sub(r'₹', 'rupees ', text)
    
    # 2. Expand common statutory abbreviations
    abbr_map = {
        r'\bSec\.\s*': 'Section ',
        r'\bSec\s+': 'Section ',
        r'\bCh\.\s*': 'Chapter ',
        r'\bCh\s+': 'Chapter ',
        r'\bLtd\.\s*': 'Limited ',
        r'\bPvt\.\s*': 'Private ',
        r'\bCo\.\s*': 'Company ',
        r'\bFY\b': 'Financial Year',
        r'\bP&L\b': 'Profit and Loss',
        r'\bBS\b': 'Balance Sheet',
        r'\bAGM\b': 'A G M',
        r'\bEGM\b': 'E G M',
        r'\bROC\b': 'R O C',
        r'\bMOA\b': 'M O A',
        r'\bAOA\b': 'A O A',
        r'\bCSR\b': 'C S R',
        r'\bTDS\b': 'T D S',
        r'\bTCS\b': 'T C S',
        r'\bITC\b': 'I T C',
        r'\bGST\b': 'G S T',
        r'\bSA\s*(\d+)\b': r'Standard on Auditing \1',
        r'\bAS\s*(\d+)\b': r'Accounting Standard \1'
    }
    for pat, rep in abbr_map.items():
        text = re.sub(pat, rep, text, flags=re.I)
        
    # 3. Clean out symbols, quotes, brackets, and extra spaces
    text = re.sub(r'[{}()[\]"\'`*#_~;:]', ' ', text)
    text = re.sub(r'\s+', ' ', text).strip()
    return text

sample = 'Sec 2(85) - Small Company. Paid-up share capital: Rs. 10 crore; Turnover: Rs. 100 crore. Filed with ROC after AGM.'
print('Original:', sample)
print('Cleaned for Speech:', clean_for_speech(sample))
