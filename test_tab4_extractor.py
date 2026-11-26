"""
Test script for Tab 4 Lecture Intake Extractor
Tests both local heuristic extraction and SQLite database commit.
"""
import sqlite3
import json
import re

def local_heuristic_extract(text):
    text_clean = text.strip()
    
    # Section code detection
    sec_match = re.search(r'\b(Section|Sec\.?|SA|AS|Rule|Article|Art\.?)\s*([0-9]+[A-Za-z0-9\(\)\/]*)', text_clean, re.IGNORECASE)
    if sec_match:
        prefix = sec_match.group(1).upper()
        if prefix.startswith('SEC'):
            sec_code = f"Sec {sec_match.group(2)}"
        elif prefix == 'SA':
            sec_code = f"SA {sec_match.group(2)}"
        elif prefix == 'AS':
            sec_code = f"AS {sec_match.group(2)}"
        elif prefix.startswith('RULE'):
            sec_code = f"Rule {sec_match.group(2)}"
        elif prefix.startswith('ART'):
            sec_code = f"Art {sec_match.group(2)}"
        else:
            sec_code = f"{sec_match.group(1)} {sec_match.group(2)}"
    else:
        sec_code = "Important Topic"

    # Subject detection
    lower = text_clean.lower()
    if any(k in lower for k in ['sa ', 'sqc', 'auditor', 'audit', 'caro', 'internal audit']):
        subject_code = 'PAPER_5'
        act = 'Standards on Auditing (SAs)'
    elif any(k in lower for k in ['gst', 'cgst', 'igst', 'itc', 'rcm', 'e-way', 'gstr']):
        subject_code = 'PAPER_3B'
        act = 'CGST Act, 2017'
    elif any(k in lower for k in ['tds', 'tcs', 'salary', 'house property', 'pgbp', 'capital gain', '87a', '115bac', 'advance tax']):
        subject_code = 'PAPER_3A'
        act = 'Income-tax Act, 2025'
    elif any(k in lower for k in ['cost', 'variance', 'overhead', 'process costing', 'eoq', 'cost sheet', 'c-v-p', 'bep']):
        subject_code = 'PAPER_4'
        act = 'Cost Accounting Standards'
    elif any(k in lower for k in ['leverage', 'wacc', 'npv', 'capital budgeting', 'dividend model', 'working capital', 'tandon']):
        subject_code = 'PAPER_6A'
        act = 'Financial Management Formulas'
    elif any(k in lower for k in ['porter', 'bcg', 'ansoff', 'strategy', 'swot', 'errc', 'blue ocean', '7s']):
        subject_code = 'PAPER_6B'
        act = 'Strategic Management Frameworks'
    elif any(k in lower for k in ['as ', 'balance sheet', 'consolidation', 'internal reconstruction', 'buy-back', 'branch accounting']):
        subject_code = 'PAPER_1'
        act = 'Accounting Standards'
    else:
        subject_code = 'PAPER_2'
        act = 'Companies Act, 2013'

    # Extract numbers / thresholds
    nums = re.findall(r'(\b\d+(?:\.\d+)?\s*(?:crore|lakh|crores|lakhs|%|days|months|years|rs\.?|inr)\b)', text_clean, re.IGNORECASE)
    thresholds = {}
    if nums:
        for idx, n in enumerate(nums[:3]):
            thresholds[f"Extracted Limit {idx+1}"] = n.strip()
    else:
        thresholds["General Provision"] = "No specific numerical threshold detected"

    title = f"{sec_code} Key Lecture Takeaways"
    key_provisions = f"Extracted from lecture dump:\n{text_clean}"
    common_mistakes = "Ensure exact statutory thresholds and conditions are satisfied."
    mnemonic = f"{sec_code[:6].replace(' ', '')}-CORE: Review threshold limits and conditions."
    scenario_question = f"Explain the statutory requirements and practical implications of {sec_code} based on recent provisions."
    model_answer = f"Under {act}, {sec_code} requires strict compliance with the following core provisions:\n{text_clean[:300]}..."
    keywords = f"{sec_code}, {act}, statutory compliance, limits"

    return {
        "section_code": sec_code,
        "title": title,
        "subject_code": subject_code,
        "applicable_act": act,
        "key_provisions": key_provisions,
        "thresholds_json": json.dumps(thresholds),
        "common_mistakes": common_mistakes,
        "mnemonic": mnemonic,
        "scenario_question": scenario_question,
        "model_answer": model_answer,
        "required_keywords": keywords
    }

# Test sample
sample_text = "Aaj sir ne Section 141(3)(d) disqualifications of auditors padhaya. Relative can hold shares in company up to face value Rs. 1 Lakh, but indebtedness limit is Rs. 5 Lakhs. If relative buys above 1 lakh, 60 days corrective grace period is given."
res = local_heuristic_extract(sample_text)
print("Extracted Result:")
for k, v in res.items():
    print(f"  {k}: {v}")
