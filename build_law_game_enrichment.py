"""
Build and validate the `law_game_enrichment` table in `artharecall.db` for
Paper 2 (Corporate & Other Laws — 218 sections across 15 chapters).

Each Paper 2 section receives:
- clauses_json: 3-4 clean {"label": ..., "text": ...} pairs for Clause Surgery
- clues_json: 3 progressive non-leaking clues for Section Detective
- trap_json: {"statements": [4], "lie_index": 0..3, "why_fake": "..."} for Trap Sniper
- neighbors_json: {"prev_code": ..., "next_code": ...}

Run idempotently:
    python build_law_game_enrichment.py
"""

from __future__ import annotations

import hashlib
import json
import os
import re
import sqlite3
from datetime import datetime, timezone
from typing import Any, Dict, List, Optional, Tuple

DB_PATH = os.path.join(os.path.dirname(__file__), "artharecall.db")


def clean_legal_text(text: Optional[str]) -> str:
    """Normalize LaTeX, broken tab escapes, markdown bold, and excess whitespace."""
    if not text:
        return ""
    s = str(text)
    # Fix known LaTeX/tab escape artifacts stored in DB provisions
    s = s.replace("\t", " ").replace("\\text{", " ").replace("ext{", " ")
    s = re.sub(r"\\ge\b|>=|\\geq\b", ">=", s)
    s = re.sub(r"\\le\b|<=|\\leq\b", "<=", s)
    s = s.replace("$", "")
    s = s.replace("}", " ").replace("{", " ")
    s = re.sub(r"\*\*([^*]+)\*\*", r"\1", s)
    s = re.sub(r"\*([^*]+)\*", r"\1", s)
    s = re.sub(r"`([^`]+)`", r"\1", s)
    s = re.sub(r"\s+", " ", s).strip()
    return s


def clip_text(text: str, max_len: int = 135) -> str:
    """Shorten text cleanly on a word boundary without cutting mid-token."""
    s = clean_legal_text(text)
    if len(s) <= max_len:
        return s
    cut = s[: max_len - 1]
    sp = cut.rfind(" ")
    if sp > max_len * 0.55:
        cut = cut[:sp]
    return cut.rstrip(" ,;:-") + "…"


def scrub_section_identity(text: str, section_code: str, title: str) -> str:
    """Scrub section code/number and full title from Clues 1 & 2 to avoid spoilers."""
    s = clean_legal_text(text)
    if not s:
        return s
    code_norm = section_code.strip()
    # Extract numeric/rule core e.g. '135', '2(85)', '3A', '76A'
    num_match = re.search(r"(?:Sec(?:tion)?|Rule|Aid)\.?\s*([0-9]+[A-Za-z]*(?:\([^)]+\))*)", code_norm, re.I)
    if num_match:
        token = num_match.group(1)
        s = re.sub(
            rf"\b(?:Section|Sections|Sec\.?|Rule|Aid)\s+{re.escape(token)}\b",
            "[This Provision]",
            s,
            flags=re.I,
        )
    s = re.sub(re.escape(code_norm), "[This Provision]", s, flags=re.I)
    # Remove leading header if text opens with title
    clean_title = re.sub(r"\s*\[.*?\]", "", title).strip()
    short_title = clean_title.split("(")[0].strip()
    # Strip boilerplate prefixes like "Definition of" so core concept (e.g. "Small Company") is also scrubbed in Clues 1 & 2
    core_concept = re.sub(
        r"^(?:Definition\s+and\s+Criteria\s+of|Definition\s+of|Meaning\s+of|Punishment\s+for|Power\s+of|Duty\s+of)\s+",
        "",
        short_title,
        flags=re.I,
    ).strip().strip('"').strip("'")
    for phrase in (short_title, core_concept):
        if len(phrase) >= 6:
            s = re.sub(rf"\b(?:A|An|The)\s+{re.escape(phrase)}\b", "This statutory provision", s, flags=re.I)
            s = re.sub(re.escape(phrase), "this entity/provision", s, flags=re.I)
    return re.sub(r"\s+", " ", s).strip()


# ---------------------------------------------------------------------------
# Curated overrides for marquee, amended, and doctrinal Paper 2 sections
# Keyed strictly by `section_code` + chapter_number fallback via section_code.
# ---------------------------------------------------------------------------
CURATED_OVERRIDES: Dict[Tuple[int, str], Dict[str, Any]] = {
    (1, "Sec 1"): {
        "clauses": [
            {"label": "Sec 1(2) — Extent", "text": "Extends to the whole of India"},
            {"label": "Sec 1(4) — Entities", "text": "Companies, Banking, Insurance, Electricity & Special Act bodies"},
            {"label": "Inconsistency Rule", "text": "Special sector Act prevails over Companies Act, 2013"},
            {"label": "Commencement Power", "text": "Different provisions may be appointed on different dates via Gazette"},
        ],
        "trap": {
            "lie": "In case of inconsistency with the Banking Regulation Act or Insurance Act, the Companies Act, 2013 always overrides the special Act.",
            "why_fake": "Sec 1(4) proviso states the exact opposite: where Companies Act conflicts with the Banking, Insurance, or Electricity special statutes, the SPECIAL ACT prevails.",
        },
    },
    (1, "Sec 2(68)"): {
        "clauses": [
            {"label": "Minimum Paid-up Capital", "text": "Such paid-up share capital as may be prescribed (no floor cap today)"},
            {"label": "Transfer Restriction", "text": "Articles restrict the right to transfer its shares"},
            {"label": "Member Ceiling", "text": "Maximum 200 members (excluding present & past employee-members)"},
            {"label": "Public Invitation Ban", "text": "Prohibits any invitation to public to subscribe for securities"},
        ],
        "trap": {
            "lie": "Past and present employees holding shares are counted inside the 200-member limit of a private company.",
            "why_fake": "Sec 2(68)(ii) explicitly EXCLUDES present employees and former employees who continued as members after employment ended from the 200-member cap.",
        },
    },
    (1, "Sec 2(85)"): {
        "clauses": [
            {"label": "Paid-up Capital Cap", "text": "Does NOT exceed Rs. 10 Crore (May 2027 enhanced cap)"},
            {"label": "Turnover Cap", "text": "Does NOT exceed Rs. 100 Crore (per P&L of preceding FY)"},
            {"label": "Public Company Status", "text": "Other than a public company (never applies to a Public Co)"},
            {"label": "Excluded Entities", "text": "Never applies to Holding/Subsidiary Co, Sec 8 Co, or Special Act body"},
        ],
        "trap": {
            "lie": "To qualify as a Small Company, paid-up share capital must not exceed Rs. 4 Crore and turnover must not exceed Rs. 40 Crore.",
            "why_fake": "Trap uses the OLD limit! Effective May 2027 syllabus (Notification), Small Company caps are Paid-up Capital <= Rs. 10 Crore AND Turnover <= Rs. 100 Crore.",
        },
    },
    (2, "Sec 3A"): {
        "clauses": [
            {"label": "Member Floor — Public", "text": "Minimum 7 members required"},
            {"label": "Member Floor — Private", "text": "Minimum 2 members required"},
            {"label": "Grace Period", "text": "6 months while business continues with reduced members"},
            {"label": "Liability Trigger", "text": "Cognizant members become severally liable for debts after 6 months"},
        ],
        "trap": {
            "lie": "When members drop below 7 (Public) or 2 (Private), existing members become personally liable from Day 1 for all company debts.",
            "why_fake": "Under Sec 3A, several personal liability attaches ONLY to cognizant members for debts contracted AFTER the 6-month grace period has expired.",
        },
    },
    (2, "Sec 10A"): {
        "clauses": [
            {"label": "Filing Form", "text": "Declaration filed in e-Form INC-20A before commencing business"},
            {"label": "Time Window", "text": "Within 180 days from the date of incorporation"},
            {"label": "Core Declaration", "text": "Every subscriber paid the value of shares agreed in MOA"},
            {"label": "Default Penalty", "text": "Company Rs. 50,000 + Officers Rs. 1,000/day (max Rs. 1,00,000)"},
        ],
        "trap": {
            "lie": "A company having share capital may commence business immediately after incorporation and file INC-20A within 365 days.",
            "why_fake": "Sec 10A bars commencing business or exercising borrowing powers until INC-20A is filed within 180 days of incorporation (plus Sec 12(2) verification).",
        },
    },
    (5, "Sec 73"): {
        "clauses": [
            {"label": "Member Deposit Conditions", "text": "Ordinary Resolution in GM + circular + credit rating + DRR"},
            {"label": "DRR Reserve Mandate", "text": "Deposit Repayment Reserve Account >= 20% maturing next FY by 30 April"},
            {"label": "Member Deposit Cap", "text": "Private/Non-eligible co: max 35% of paid-up capital + free reserves + sec premium"},
            {"label": "Public Deposit Rule", "text": "Strict prohibition on non-eligible companies accepting public deposits"},
        ],
        "trap": {
            "lie": "Every non-eligible company can freely invite deposits from the general public by passing a Board Resolution alone.",
            "why_fake": "Sec 73 prohibits inviting/accepting public deposits except as permitted under Chapter V (Sec 76 Eligible Companies); Sec 73(2) covers deposits from MEMBERS only via OR.",
        },
    },
    (6, "Sec 77"): {
        "clauses": [
            {"label": "Form for Creation/Mod", "text": "Form CHG-1 (or CHG-9 specifically for debentures)"},
            {"label": "Normal Registration Window", "text": "Within 30 days of creation of charge with RoC"},
            {"label": "Condonation Ceiling", "text": "Up to 60 days on additional fees; further +60 days on ad valorem fees"},
            {"label": "Liquidator Effect", "text": "Unregistered charge is void against Liquidator & any creditor"},
        ],
        "trap": {
            "lie": "If a charge is not registered under Sec 77, the underlying loan contract becomes void and the lender loses all right to recover the debt.",
            "why_fake": "Unregistered charge is void only as SECURITY against the Liquidator and creditors; the underlying debt remains valid as an unsecured obligation.",
        },
    },
    (6, "Sec 82"): {
        "clauses": [
            {"label": "Satisfaction Form", "text": "Company files Form CHG-4 with the Registrar"},
            {"label": "Standard Filing Window", "text": "Within 30 days from date of payment or satisfaction in full"},
            {"label": "Condonation Window", "text": "Up to 300 days from satisfaction on payment of additional fees"},
            {"label": "RoC Show-Cause Notice", "text": "14-day notice to charge-holder unless signed by charge-holder"},
        ],
        "trap": {
            "lie": "For satisfaction of charge under Sec 82, the RoC may condone delay only up to 120 days from the date of payment in full.",
            "why_fake": "Unlike Sec 77 (60+60 = 120 days), Sec 82 allows the Registrar to accept Form CHG-4 up to 300 days from satisfaction on application with additional fees.",
        },
    },
    (8, "Sec 123"): {
        "clauses": [
            {"label": "Permissible Sources", "text": "Current FY profits, undistributed prior profits, or Govt guarantee money"},
            {"label": "Bank Deposit Window", "text": "Deposit declared dividend in scheduled bank within 5 days of declaration"},
            {"label": "Reserve Withdrawal Cap", "text": "Rate <= 3-year avg; withdrawal <= 10% (Cap+FR); balance >= 15% paid-up cap"},
            {"label": "Interim Dividend Rule", "text": "If loss in preceding quarter, rate cannot exceed avg of preceding 3 FYs"},
        ],
        "trap": {
            "lie": "Once dividend is declared in AGM, the company has 30 days to deposit the total dividend amount into a separate scheduled bank account.",
            "why_fake": "Sec 123(4) gives ONLY 5 DAYS from declaration to deposit dividend in a separate scheduled bank account; 30 days (Sec 124/127) is for paying/distributing to shareholders.",
        },
    },
    (8, "Sec 124"): {
        "clauses": [
            {"label": "30+7 Day Unpaid Trigger", "text": "Transfer unpaid/unclaimed dividend within 7 days after 30 days expire -> UDA"},
            {"label": "Late Transfer Interest", "text": "12% p.a. interest for delayed transfer into Unpaid Dividend Account"},
            {"label": "90-Day Website Statement", "text": "Publish statement of unclaimed holders on website & IEPF site within 90 days"},
            {"label": "7-Year IEPF Transfer", "text": "Unclaimed money AND underlying shares transfer to IEPF after 7 consecutive years"},
        ],
        "trap": {
            "lie": "Once unclaimed dividend completes 7 years in the Unpaid Dividend Account, only the cash dividend moves to IEPF while the underlying shares remain permanently with the company.",
            "why_fake": "Under Sec 124(6), ALL shares in respect of which dividend has not been paid/claimed for 7 consecutive years MUST also be transferred to IEPF.",
        },
    },
    (8, "Sec 125"): {
        "clauses": [
            {"label": "IEPF Credits", "text": "Unpaid dividend/matured deposits/debentures >7y + Sec 38/90/124(6) amounts"},
            {"label": "Fund Utilisation", "text": "Investor education, refunds of unclaimed sums/shares, disgorgement distribution"},
            {"label": "Claimant Refund Right", "text": "Entitled person can apply to IEPF Authority for refund of money and shares"},
            {"label": "IEPF Authority Audit", "text": "Accounts audited by CAG; annual report laid before both Houses of Parliament"},
        ],
        "trap": {
            "lie": "Once unclaimed dividend or shares are transferred to IEPF after 7 years, the rightful shareholder permanently loses all right to claim a refund.",
            "why_fake": "Under Sec 125(3)(a) & 125(4), any person claiming entitlement may apply to the IEPF Authority for refund of unclaimed amounts and shares.",
        },
    },
    (8, "Sec 127"): {
        "clauses": [
            {"label": "Payment Window", "text": "Pay dividend or post warrant within 30 days from declaration"},
            {"label": "Default Interest", "text": "Simple interest at 18% p.a. payable by company during default period"},
            {"label": "Director Liability", "text": "Imprisonment up to 2 years + Rs. 1,000/day fine for every knowing director"},
            {"label": "Lawful Adjustment", "text": "No offence if adjusted lawfully against sum due from shareholder to company"},
        ],
        "trap": {
            "lie": "Failure to pay declared dividend within 30 days attracts simple interest at 12% per annum from the company.",
            "why_fake": "Sec 127 penalty interest for failure to distribute within 30 days is 18% p.a. (12% applies under Sec 124 for delay in moving funds to Unpaid Dividend A/c).",
        },
    },
    (9, "Sec 135"): {
        "clauses": [
            {"label": "CSR Trigger Thresholds", "text": "Net Worth >= Rs. 500 Cr OR Turnover >= Rs. 1,000 Cr OR Net Profit >= Rs. 5 Cr"},
            {"label": "Mandatory CSR Spend", "text": "At least 2% of average net profits of immediately preceding 3 FYs"},
            {"label": "Unspent CSR Rule", "text": "Non-ongoing -> Schedule VII fund within 6 months; Ongoing -> Unspent A/c 30 days"},
            {"label": "May 2027 ZCZP Cap", "text": "CSR contribution via ZCZP Social Stock Exchange instruments capped at 10%"},
        ],
        "trap": {
            "lie": "For May 2027, companies may spend up to 25% of their mandatory CSR obligation on Zero Coupon Zero Principal (ZCZP) instruments on Social Stock Exchange.",
            "why_fake": "Under updated ICAI CSR framework for May 2027, CSR allocation via ZCZP Social Stock Exchange instruments is capped at 10% (not 25%) of total CSR spend.",
        },
    },
    (10, "Sec 143"): {
        "clauses": [
            {"label": "Sec 143(12) Fraud Cutoff", "text": "Fraud >= Rs. 1 Crore -> report to Central Govt (Board 2 days + 45 days + CG 15 days)"},
            {"label": "Fraud < Rs. 1 Crore", "text": "Report to Audit Committee / Board within 2 days of knowledge"},
            {"label": "May 2027 Form ADT-4", "text": "Filed 100% electronically on MCA portal (no physical sealed registered post)"},
            {"label": "Right of Access", "text": "Auditor has right of access at all times to books/vouchers at HO or branch"},
        ],
        "trap": {
            "lie": "Under the updated ICAI rules, Form ADT-4 reporting fraud >= Rs. 1 Crore must be delivered in a physical sealed cover by Registered Post to MCA.",
            "why_fake": "MCA amended Companies (Audit & Auditors) Rules: Form ADT-4 is now filed 100% electronically online on the MCA portal — physical sealed-cover post was omitted.",
        },
    },
    (10, "Sec 148"): {
        "clauses": [
            {"label": "Cost Records (Rule 3)", "text": "Overall turnover >= Rs. 35 Crore in preceding FY (Form CRA-1)"},
            {"label": "Regulated Cost Audit", "text": "Overall turnover >= Rs. 50 Cr AND product turnover >= Rs. 25 Cr"},
            {"label": "Non-Regulated Audit", "text": "Overall turnover >= Rs. 100 Cr AND product turnover >= Rs. 35 Cr"},
            {"label": "Statutory Exemptions", "text": "SEZ units OR exports > 75% of revenue (even > Rs. 500 Cr turnover)"},
        ],
        "trap": {
            "lie": "The existing statutory financial auditor appointed under Sec 139 may also be appointed as the Cost Auditor under Sec 148 to save compliance cost.",
            "why_fake": "Sec 148(3) proviso strictly BARS the statutory auditor appointed under Sec 139 from acting as Cost Auditor; only an independent Cost Accountant in practice qualifies.",
        },
    },
    (12, "Rule 1"): {
        "clauses": [
            {"label": "Core Maxim", "text": "Verbis legis non est recedendum (Do not depart from words of law)"},
            {"label": "Trigger Condition", "text": "Statutory language is plain, clear, grammatical, and unambiguous"},
            {"label": "Judicial Limit", "text": "Courts cannot add words, supply casus omissus, or bend text for equity"},
            {"label": "Primary Status", "text": "First rule applied before Golden, Mischief, or Harmonious rules"},
        ],
        "trap": {
            "lie": "Under Literal Construction, if a plain statutory word creates minor commercial hardship, the court must rewrite the statute to reach a fairer result.",
            "why_fake": "Literal Rule forbids rewriting unambiguous statutory text for hardship ('Dura lex sed lex' — law is hard, but it is the law); modification requires absurdity under Golden Rule.",
        },
    },
    (12, "Rule 2"): {
        "clauses": [
            {"label": "Core Function", "text": "Departs from grammatical sense ONLY to avoid absurdity or repugnancy"},
            {"label": "Threshold Test", "text": "Literal reading leads to manifest injustice, inconvenience, or self-contradiction"},
            {"label": "Authority Scope", "text": "Modifies grammatical meaning no further than needed to remove absurdity"},
            {"label": "Famous Caution", "text": "Courts must not use Golden Rule to legislate personal policy preferences"},
        ],
        "trap": {
            "lie": "The Golden Rule applies first whenever a judge disagrees with Parliament's policy, even when the grammatical text yields a sensible meaning.",
            "why_fake": "Golden Rule is strictly a SECONDARY safety valve invoked ONLY when the Literal Rule creates manifest absurdity, inconsistency, or repugnancy.",
        },
    },
    (12, "Rule 3"): {
        "clauses": [
            {"label": "Classic Origin", "text": "Rule in Heydon's Case (1584) — Purposive Construction"},
            {"label": "Heydon's 4 Questions", "text": "Common law before Act; Mischief unaddressed; Remedy enacted; True reason"},
            {"label": "Judicial Mandate", "text": "Suppress the mischief and advance the statutory remedy"},
            {"label": "Application Gate", "text": "Applied only when statutory text admits ambiguity or multiple interpretations"},
        ],
        "trap": {
            "lie": "The Mischief Rule in Heydon's Case applies even when statutory wording is crystal clear and admits only one possible meaning.",
            "why_fake": "Heydon's Mischief Rule can be invoked ONLY where statutory language is ambiguous or capable of more than one construction; plain unambiguous text follows Literal Rule.",
        },
    },
    (12, "Rule 4"): {
        "clauses": [
            {"label": "Core Objective", "text": "Reconcile two conflicting provisions in the same Act so BOTH operate"},
            {"label": "Zero-Nullification Rule", "text": "Avoid reading one section so as to render another completely dead/otiose"},
            {"label": "General vs Special", "text": "Generalia specialibus non derogant (Special law prevails over general)"},
            {"label": "Presumption Basis", "text": "Parliament is presumed not to contradict itself within one statute"},
        ],
        "trap": {
            "lie": "When two sections in the same Act conflict, Harmonious Construction instructs courts to declare the earlier-numbered section void.",
            "why_fake": "Harmonious Construction requires construing BOTH provisions together as an integrated whole so neither is rendered a dead letter or void.",
        },
    },
    (12, "Rule 8"): {
        "clauses": [
            {"label": "Latin Meaning", "text": "Noscitur a sociis — A word is known by the company it keeps"},
            {"label": "Contextual Reading", "text": "Ambiguous words draw colour and scope from associated neighbouring words"},
            {"label": "Distinction vs Rule 9", "text": "Broader principle than Ejusdem Generis; no strict general-after-specific order needed"},
            {"label": "Usage Guardrail", "text": "Not invoked if the target word itself is completely unambiguous"},
        ],
        "trap": {
            "lie": "Noscitur a sociis applies ONLY when general words strictly follow specific words forming a single distinct genus.",
            "why_fake": "That strict formula describes EJUSDEM GENERIS (Rule 9). Noscitur a sociis is broader: any doubtful word takes colour from surrounding associated words.",
        },
    },
    (12, "Rule 9"): {
        "clauses": [
            {"label": "Latin Meaning", "text": "Ejusdem Generis — Of the same kind, class, or species"},
            {"label": "Structural Pattern", "text": "General words ('and others', 'etc.') follow enumerated specific words"},
            {"label": "Mandatory Prerequisite", "text": "Enumerated specific words must form a single distinct category/genus"},
            {"label": "Failure Outcome", "text": "If specific words belong to wholly unrelated classes, general words stay wide"},
        ],
        "trap": {
            "lie": "Ejusdem Generis restricts general words even if the preceding specific list lists only a single word or completely unrelated categories.",
            "why_fake": "Ejusdem Generis fails unless AT LEAST TWO specific words exist and establish a coherent common genus.",
        },
    },
    (12, "Aid 4"): {
        "clauses": [
            {"label": "'Means' Clause", "text": "Exhaustive & hard-edged — strictly confines meaning to listed items"},
            {"label": "'Includes' Clause", "text": "Extensive & enlarging — covers ordinary meaning PLUS listed extensions"},
            {"label": "'Means and Includes'", "text": "Exhaustive definition covering only the combined stated components"},
            {"label": "'Unless Context Requires'", "text": "Standard statutory proviso allowing contextual override if repugnant"},
        ],
        "trap": {
            "lie": "When a statutory definition uses the word 'includes', it becomes completely exhaustive and excludes the ordinary natural meaning of the term.",
            "why_fake": "'Means' makes a definition exhaustive; 'INCLUDES' enlarges the scope to cover the ordinary dictionary meaning PLUS the expressly enumerated additions.",
        },
    },
    (12, "Aid 5"): {
        "clauses": [
            {"label": "Proviso Function", "text": "Carves out an exception or qualification from the main enacting section"},
            {"label": "Explanation Purpose", "text": "Clarifies ambiguity or removes doubt; cannot widen main section improperly"},
            {"label": "Non-Obstante Clause", "text": "'Notwithstanding anything contained...' grants overriding supremacy"},
            {"label": "Conflict Priority", "text": "Proviso cannot normally swallow or destroy the main enactment itself"},
        ],
        "trap": {
            "lie": "A 'Subject to' clause gives a section overriding power over every other conflicting statute, identical to a 'Notwithstanding' clause.",
            "why_fake": "Exact opposite! 'Notwithstanding' (non-obstante) OVERRIDES other provisions; 'Subject to' YIELDS/SUBORDINATES to the referenced provision.",
        },
    },
    (13, "Sec 2(v)"): {
        "clauses": [
            {"label": "Day Threshold Test", "text": "Resided in India for MORE THAN 182 DAYS during the preceding FY"},
            {"label": "Purpose Exclusions", "text": "Out of India for employment, business/vocation, or uncertain stay -> becomes PRNOI immediately"},
            {"label": "Inbound Stay Rule", "text": "Coming to India for employment/business/uncertain stay -> becomes PRII even with <182 days"},
            {"label": "Educational Stay Rule", "text": "Student going abroad still stays PRNOI once intention to stay abroad is uncertain/long-term"},
        ],
        "trap": {
            "lie": "A person must reside in India for at least 182 days OR MORE (including exactly 182 days) in the preceding FY to qualify as PRII.",
            "why_fake": "FEMA Sec 2(v) strictly requires MORE THAN 182 days (minimum 183 days — Income Tax Act's '182 or more' is a classic cross-subject ICAI trap!).",
        },
    },
    (13, "Sec 5"): {
        "clauses": [
            {"label": "General Freedom", "text": "Current account transactions are permitted UNLESS restricted by Central Govt"},
            {"label": "Schedule I", "text": "8 strictly PROHIBITED drawals (e.g., lottery, banned magazines, Nepal/Bhutan)"},
            {"label": "Schedule II", "text": "Prior CENTRAL GOVT approval needed (cultural tours, P&I Club etc.)"},
            {"label": "Schedule III (LRS)", "text": "Prior RBI approval above USD 250,000 per FY (remittances/travel/medical)"},
        ],
        "trap": {
            "lie": "All Capital Account transactions under FEMA are freely permitted unless expressly banned, whereas Current Account transactions are banned unless permitted.",
            "why_fake": "Total reversal! Current Account (Sec 5) is FREE unless restricted (3 Schedules); Capital Account (Sec 6) is RESTRICTED unless expressly permitted by RBI/CG.",
        },
    },
    (14, "Sec 7"): {
        "clauses": [
            {"label": "Minimum DPs", "text": "At least 2 Designated Partners (individuals)"},
            {"label": "Resident DP Rule", "text": "At least 1 DP resident in India (>= 120 days in FY — reduced from 182 days)"},
            {"label": "Corporate Partner Case", "text": "If all partners are bodies corporate, nominees of at least 2 become DPs"},
            {"label": "DPIN Mandate", "text": "Every Designated Partner must hold valid DPIN from Central Government"},
        ],
        "trap": {
            "lie": "Under LLP Act Sec 7, the Resident Designated Partner must have stayed in India for not less than 182 days during the financial year.",
            "why_fake": "Amended LLP Act Sec 7 Explanation reduced the 'resident in India' stay threshold for Designated Partners from 182 days to NOT LESS THAN 120 DAYS during the FY.",
        },
        "quote": {
            "text": "LLP blends corporate limited liability with the internal flexibility of a traditional partnership.",
            "source": "LLP Governance Principle · Sec 7",
        },
    },
    (1, "Sec 2(62)"): {
        "clauses": [
            {"label": "Natural Person Gate", "text": "Only natural person (Indian citizen, resident >= 120 days) can form OPC"},
            {"label": "NRI Eligibility", "text": "Resident OR Non-Resident Indian citizens allowed to incorporate OPC"},
            {"label": "Single-OPC Limit", "text": "1 natural person cannot incorporate or be nominee in > 1 OPC"},
            {"label": "Mandatory Nominee", "text": "Named in MOA with prior written consent filed with RoC"},
        ],
        "trap": {
            "lie": "A Non-Resident Indian (NRI) is barred from incorporating a One Person Company in India under Rule 3.",
            "why_fake": "Rule 3 of Companies (Incorporation) Rules was amended: NRIs are ALLOWED and 'resident in India' requires >= 120 days stay.",
        },
        "quote": {
            "text": "The company is at law a different person altogether from the subscribers to the memorandum.",
            "source": "Lord Macnaghten · Salomon v. Salomon & Co. Ltd. (1897)",
        },
    },
    (2, "Sec 8"): {
        "clauses": [
            {"label": "Permitted Objects", "text": "Promotion of commerce, art, science, sports, education, charity, environment"},
            {"label": "Profit & Dividend Ban", "text": "Profits applied solely to objects; TOTAL ban on payment of dividend to members"},
            {"label": "Suffix Privilege", "text": "CG licence exempts from 'Limited' or 'Private Limited' suffix"},
            {"label": "Firm Membership", "text": "A partnership firm may become a member of a Sec 8 company"},
        ],
        "trap": {
            "lie": "A Section 8 charitable company may declare up to 10% dividend to its promoter-members out of surplus funds.",
            "why_fake": "Sec 8(1)(c) strictly PROHIBITS payment of ANY dividend to members; all surpluses must be reinvested in charitable objects.",
        },
        "quote": {
            "text": "Charity begins with purpose and endures through statutory discipline without private dividend.",
            "source": "Corporate Philanthropy Doctrine · Sec 8",
        },
    },
    (2, "Sec 12"): {
        "clauses": [
            {"label": "Establishment Timeline", "text": "Must have Registered Office within 30 days of incorporation (Form INC-22)"},
            {"label": "Nameplate Display", "text": "Paint/affix Name, Registered Office address & CIN outside every office"},
            {"label": "Within-State City Shift", "text": "Shifting outside local city/town limits within same State -> Special Resolution"},
            {"label": "RoC-to-RoC Shift (MH/TN)", "text": "Requires Regional Director confirmation + CG order in Form INC-23"},
        ],
        "trap": {
            "lie": "A company must establish its registered office within 60 days of incorporation and notify RoC in Form INC-22.",
            "why_fake": "Sec 12(1)/(2) mandates having a registered office within 30 days (not 60) of incorporation, verified via Form INC-22 within 30 days.",
        },
    },
    (2, "Sec 13"): {
        "clauses": [
            {"label": "Core MOA Alteration", "text": "Special Resolution required + compliance with Sec 13 procedure"},
            {"label": "Object Clause Shift Penalty", "text": "With unutilised IPO money -> SR via Postal Ballot + exit offer to dissenters"},
            {"label": "Inter-State Office Shift", "text": "Requires Special Resolution + Central Government (RD) approval in INC-23"},
            {"label": "Name Change Approval", "text": "Special Resolution + Central Government approval (unless just adding/deleting 'Private')"},
        ],
        "trap": {
            "lie": "To shift the registered office from one State to another, an Ordinary Resolution with mere RoC intimation suffices.",
            "why_fake": "Inter-State shifting under Sec 13(4) requires a SPECIAL RESOLUTION plus prior CENTRAL GOVERNMENT (Regional Director) approval.",
        },
        "quote": {
            "text": "The Memorandum defines the area beyond which the action of the company cannot go.",
            "source": "Lord Cairns · Ashbury Railway Carriage v. Riche (1875)",
        },
    },
    (3, "Sec 40"): {
        "clauses": [
            {"label": "Mandatory SE Permission", "text": "Every public offer must seek permission from >= 1 recognised stock exchange"},
            {"label": "Separate Bank Account", "text": "Application monies kept in Separate Bank A/c in a Scheduled Bank"},
            {"label": "Underwriting Commission", "text": "Shares max 5% (or AOA lower); Debentures max 2.5% (or AOA lower)"},
            {"label": "Allotment Void Rule", "text": "If SE refuses permission before closing, any allotment made is VOID"},
        ],
        "trap": {
            "lie": "A company may freely pay up to 10% underwriting commission on an issue of equity shares if Board approves.",
            "why_fake": "Rule 13 (Sec 40(6)) caps underwriting commission at MAX 5% on shares and MAX 2.5% on debentures (or AOA ceiling, whichever is lower).",
        },
    },
    (3, "Sec 42"): {
        "clauses": [
            {"label": "Maximum Offerees", "text": "Max 200 persons in aggregate in a FY (excluding QIBs & ESOP employees)"},
            {"label": "Approval & Offer Letter", "text": "Prior Special Resolution + Form PAS-4 offer cum application letter"},
            {"label": "No Cash & Return Timeline", "text": "Subscription via banking channel only (NEVER cash); file PAS-3 in 15 days"},
            {"label": "Allotment Deadline", "text": "Allot within 60 days -> else refund in 15 days -> else 12% p.a. interest"},
        ],
        "trap": {
            "lie": "Under Private Placement (Sec 42), application monies may be accepted in cash up to Rs. 2 Lakh and allotted within 90 days.",
            "why_fake": "Sec 42 strictly BARS cash payments (only cheque/DD/banking channel) and mandates allotment within 60 DAYS (not 90), failing which 12% interest triggers.",
        },
    },
    (4, "Sec 43"): {
        "clauses": [
            {"label": "Two Permitted Classes", "text": "Only Equity Share Capital (normal or DVR) & Preference Share Capital"},
            {"label": "DVR Voting Ceiling", "text": "Differential voting rights shares <= 74% of total post-issue voting power"},
            {"label": "No Track Record Bar Now", "text": "3-year distributable profit requirement OMITTED from Rule 4"},
            {"label": "Rule 4 Default Block", "text": "Cannot issue DVR if defaulted on deposits, pref dividend, or term loans"},
        ],
        "trap": {
            "lie": "To issue Equity Shares with Differential Voting Rights (DVR), a company must still prove consistent distributable profits for 3 preceding years.",
            "why_fake": "Companies (Share Capital & Debentures) Amendment omitted the 3-year profit track record condition and raised the DVR cap to 74% of total voting power.",
        },
    },
    (4, "Sec 53"): {
        "clauses": [
            {"label": "Discount Issue Void", "text": "Prohibition on issuing shares at discount — any such share is VOID"},
            {"label": "Sweat Equity Exception", "text": "Allowed at discount ONLY under Sec 54 Sweat Equity Shares"},
            {"label": "Creditor Debt Swap", "text": "Allowed at discount on debt-to-equity under RBI resolution/restructuring"},
            {"label": "Penalty & 12% Refund", "text": "Penalty <= lower(Raised, Rs 5L) + refund monies with 12% p.a. interest"},
        ],
        "trap": {
            "lie": "A company can issue equity shares at a 10% discount to public subscribers if authorised by a Special Resolution.",
            "why_fake": "Sec 53 strictly prohibits issuing shares at a discount (even with Special Resolution) except u/s 54 Sweat Equity or Sec 53(2A) RBI creditor debt conversion.",
        },
    },
    (4, "Sec 54"): {
        "clauses": [
            {"label": "Know-how / IPR Purpose", "text": "Issued to directors/employees at discount/non-cash for know-how or IPRs"},
            {"label": "No 1-Year Age Bar", "text": "Sec 54(1)(c) 1-year business age limit OMITTED by 2017 Amendment"},
            {"label": "Annual & Total Caps", "text": "Yearly <= higher(15% equity, Rs 5 Cr); Cumulative <= 25% (50% Startups 10y)"},
            {"label": "3-Year Lock-in", "text": "Mandatory 3-year non-transferable lock-in from allotment date (Rule 8(5))"},
        ],
        "trap": {
            "lie": "Sweat equity shares issued under Sec 54 carry no lock-in period and can be traded freely from the date of allotment.",
            "why_fake": "Rule 8(5) under Sec 54 imposes a mandatory 3-YEAR non-transferable LOCK-IN period on sweat equity shares from allotment date.",
        },
    },
    (4, "Sec 62"): {
        "clauses": [
            {"label": "Rights Offer Window", "text": "Open for minimum 7 days and maximum 30 days (Rule 12A 7-day floor)"},
            {"label": "Dispatch Lead Time", "text": "Offer notice sent at least 3 days before opening of the issue"},
            {"label": "Private Co Shorter Window", "text": "Allowed < 7 days / 3 days dispatch if 90% of members (headcount) consent"},
            {"label": "Renunciation Right", "text": "Shareholder holds statutory right to renounce offered shares unless AOA bars"},
        ],
        "trap": {
            "lie": "A Rights Issue offer under Sec 62(1)(a) must stay open for a minimum of 15 days in every public company.",
            "why_fake": "Under Rule 12A (Share Capital & Debentures Rules), minimum Rights Issue offer period was reduced from 15 days to 7 DAYS (max 30 days).",
        },
    },
    (4, "Sec 63"): {
        "clauses": [
            {"label": "Permissible Sources", "text": "Free Reserves, Securities Premium Account, or Capital Redemption Reserve (CRR)"},
            {"label": "Strict Revaluation Ban", "text": "NEVER capitalise Revaluation Reserves for issuing bonus shares"},
            {"label": "Pay-up Prerequisite", "text": "Existing partly paid-up shares MUST be made fully paid before bonus issue"},
            {"label": "Cash Lieu Prohibition", "text": "Bonus shares CANNOT be issued in lieu of dividend"},
        ],
        "trap": {
            "lie": "A company can validly issue fully paid-up bonus shares out of Capital Reserve arising from fixed-asset upward revaluation.",
            "why_fake": "Sec 63(1) proviso expressly PROHIBITS issuing bonus shares by capitalising reserves created by the revaluation of assets.",
        },
    },
    (4, "Sec 68"): {
        "clauses": [
            {"label": "Board vs Special Cap", "text": "Board Resolution <= 10% (Cap+FR); Special Resolution <= 25% of Paid-up Cap+FR"},
            {"label": "Annual Equity Limit", "text": "Max 25% of paid-up EQUITY capital may be bought back in one financial year"},
            {"label": "Post-Buyback Debt Ratio", "text": "Secured + unsecured debt <= TWICE (2:1) paid-up capital + free reserves"},
            {"label": "Completion & Extinguishment", "text": "Complete within 1 year of resolution; extinguish shares within 7 days"},
        ],
        "trap": {
            "lie": "Post buy-back under Sec 68, the ratio of aggregate secured and unsecured debts owed by the company must not exceed 1:1 of paid-up capital and free reserves.",
            "why_fake": "Sec 68(2)(d) requires post-buyback debt-equity ratio NOT to exceed 2:1 (twice the aggregate of paid-up capital and free reserves).",
        },
        "quote": {
            "text": "A company cannot purchase its own shares without strict statutory safeguards preserving creditor capital.",
            "source": "Capital Maintenance Rule · Trevor v. Whitworth (1887)",
        },
    },
    (7, "Sec 96"): {
        "clauses": [
            {"label": "First AGM Window", "text": "Within 9 months from closing of FIRST financial year (NO extension allowed)"},
            {"label": "Subsequent AGM Rules", "text": "Within 6 months from FY close AND max 15 months gap between 2 AGMs"},
            {"label": "RoC Extension Power", "text": "RoC can extend subsequent AGM (NOT first AGM) by up to 3 months"},
            {"label": "Timing & Venue Mandate", "text": "During business hours (9am–6pm) on non-National Holiday at/within city of RO"},
        ],
        "trap": {
            "lie": "On sufficient cause shown, the Registrar of Companies can extend the deadline for holding a company's FIRST AGM by up to 3 months.",
            "why_fake": "Sec 96(1) third proviso explicitly allows the RoC to grant up to 3 months extension ONLY for subsequent AGMs — NEVER for the FIRST AGM.",
        },
    },
    (7, "Sec 101"): {
        "clauses": [
            {"label": "Standard Clear Notice", "text": "At least 21 CLEAR days notice (excludes date of service + date of meeting)"},
            {"label": "Postal Deemed Service", "text": "Under Rule 35(6) / General Clauses Sec 27: add 48 hours for postal transit"},
            {"label": "Shorter AGM Consent", "text": "AGM on shorter notice requires consent of >= 95% of members entitled to vote"},
            {"label": "EGM Shorter Consent", "text": "Majority in number holding >= 95% paid-up voting capital (if share capital)"},
        ],
        "trap": {
            "lie": "When calculating 21 clear days' notice for an AGM sent by post, both the day of posting and the day of the meeting are included.",
            "why_fake": "'Clear days' under Sec 101 strictly EXCLUDES the day of deemed delivery (after 48 hours postal rule) AND the day of the general meeting itself.",
        },
    },
    (7, "Sec 103"): {
        "clauses": [
            {"label": "Public Co (<= 1,000 Members)", "text": "Minimum 5 members personally present"},
            {"label": "Public Co (1,001 to 5,000)", "text": "Minimum 15 members personally present"},
            {"label": "Public Co (> 5,000 Members)", "text": "Minimum 30 members personally present"},
            {"label": "Private Co & Adjourned", "text": "2 members personally present; adjourned lack of quorum -> present = quorum"},
        ],
        "trap": {
            "lie": "Proxies duly lodged 48 hours before a general meeting are counted towards fulfilling the statutory quorum under Sec 103.",
            "why_fake": "Sec 103 requires members 'PERSONALLY PRESENT'. Proxies CANNOT be counted to make up the statutory quorum.",
        },
    },
    (7, "Sec 105"): {
        "clauses": [
            {"label": "50 Members / 10% Cap", "text": "1 proxy can act for max 50 members AND max 10% of total voting share capital"},
            {"label": "> 10% Single Member Rule", "text": "Member holding > 10% may appoint single proxy, who CANNOT act for anyone else"},
            {"label": "Deposit Deadline", "text": "Proxy instrument (Form MGT-11) valid if deposited >= 48 hours before meeting"},
            {"label": "Inspection Right", "text": "24-hour advance notice required to inspect proxy forms during business hours"},
        ],
        "trap": {
            "lie": "A duly appointed proxy has full right to speak at a general meeting and vote on a show of hands.",
            "why_fake": "Under Sec 105(1), a proxy SHALL NOT have the right to speak at a general meeting and can vote ONLY on a POLL (not show of hands).",
        },
    },
    (10, "Sec 139"): {
        "clauses": [
            {"label": "First Auditor (Non-Govt)", "text": "Board appoints in 30 days -> else EGM Members in 90 days (till 1st AGM)"},
            {"label": "First Auditor (Govt Co)", "text": "CAG appoints in 60 days -> else Board 30 days -> else Members 60 days"},
            {"label": "Subsequent Rotation", "text": "Individual: 1 term of 5 years; Audit Firm: 2 terms of 5 years (Listed/Rule 5)"},
            {"label": "Cooling Period", "text": "Mandatory 5-year cooling period before re-appointment in same company"},
        ],
        "trap": {
            "lie": "For a Government Company, the first auditor is appointed by the Board of Directors within 30 days of registration.",
            "why_fake": "Under Sec 139(7), the Comptroller and Auditor-General (CAG) has the primary right within 60 DAYS of registration of a Government Company.",
        },
        "quote": {
            "text": "An auditor is a watchdog, but not a bloodhound — duty lies in reasonable skill, care, and statutory independence.",
            "source": "Lopes L.J. · Re Kingston Cotton Mill Co. (1896)",
        },
    },
    (10, "Sec 141"): {
        "clauses": [
            {"label": "Relative Security Holding", "text": "Disqualified if relative holds security > Rs. 1,00,000 Face Value (60-day cure)"},
            {"label": "Indebtedness Ceiling", "text": "Indebted to company/group > Rs. 5,00,000 (auditor, relative, or partner)"},
            {"label": "Guarantee Ceiling", "text": "Given guarantee or security for 3rd party > Rs. 1,00,000"},
            {"label": "20-Company Cap Rule", "text": "Max 20 company audits per CA (EXCLUDING OPC, Dormant, Small Co, Pvt < 100 Cr)"},
        ],
        "trap": {
            "lie": "Small Companies and Private Companies with paid-up capital below Rs. 100 Crore are counted inside the 20-company audit ceiling under Sec 141(3)(g).",
            "why_fake": "Notification under Sec 141(3)(g) EXCLUDES One Person Companies, Dormant Companies, Small Companies, and non-defaulting Private Companies with paid-up capital < Rs. 100 Crore.",
        },
    },
    (13, "Sec 6"): {
        "clauses": [
            {"label": "Core Restriction", "text": "Capital account transactions prohibited UNLESS permitted by RBI regulations"},
            {"label": "Permissible Non-Debt Cap", "text": "Central Govt (not RBI) regulates non-debt capital instruments (equity FDI)"},
            {"label": "Schedule I & II Classes", "text": "Classes permitted for Residents (Sch I) and Non-Residents (Sch II)"},
            {"label": "Exempt Realisations", "text": "Asset acquired outside India while NR or inherited from PRNOI stays exempt"},
        ],
        "trap": {
            "lie": "Under FEMA Sec 6(4), a person resident in India cannot hold or transfer foreign property inherited from a person who was resident outside India.",
            "why_fake": "Sec 6(4) expressly PERMITS a PRII to hold, own, transfer, or invest in foreign currency/security/immovable property acquired while NR OR inherited from a PRNOI.",
        },
    },
    (15, "Sec 380"): {
        "clauses": [
            {"label": "Filing Form & Window", "text": "Deliver documents to RoC in Form FC-1 within 30 days of Indian place of business"},
            {"label": "English Charter Mandate", "text": "Charter/memorandum + certified English translation if in foreign language"},
            {"label": "Indian Authorised Person", "text": "Name & address of >= 1 resident person in India authorised to accept notices"},
            {"label": "Alteration Form FC-2", "text": "Any alteration in delivered particulars filed in Form FC-2 within 30 days"},
        ],
        "trap": {
            "lie": "A Foreign Company establishing a place of business in India files initial registration documents with the RoC in Form FC-3 within 60 days.",
            "why_fake": "Form FC-1 (NOT FC-3, which is annual accounts!) must be delivered within 30 DAYS (not 60) of establishing a place of business in India.",
        },
    },
}

DEFAULT_QUOTES_BY_ACT: Dict[str, List[Tuple[str, str]]] = {
    "Companies Act, 2013": [
        ("Separate corporate personality is the cornerstone of modern enterprise and creditor trust.", "Salomon Principle · Company Law"),
        ("Sunshine is said to be the best of disinfectants; statutory disclosure protects the market.", "Justice Louis D. Brandeis"),
        ("Statutory compliance is the price society asks for the shield of limited liability.", "Corporate Jurisprudence Maxim"),
        ("Those who direct a company hold its powers in fiduciary trust for members and stakeholders.", "Fiduciary Duty Principle"),
    ],
    "The General Clauses Act, 1897": [
        ("A statutory dictionary brings uniformity so Parliament need not define the same concept twice.", "General Clauses Principle"),
        ("Every hour counts in limitation law; the midnight rule turns dates into rights.", "Statutory Time Computation Rule"),
        ("Repeal does not erase accrued rights or pending remedies unless Parliament clearly says so.", "Effect of Repeal · Sec 6 Maxim"),
    ],
    "Interpretation of Statutes": [
        ("It is a strong thing to read into an Act of Parliament words which are not there.", "Lord Mersey · Thompson v. Goold"),
        ("We do not inquire what the legislature meant; we only ask what the statute means.", "Oliver Wendell Holmes Jr."),
        ("Words must be construed ut res magis valeat quam pereat — that the statute survives rather than fails.", "Harmonious Construction Maxim"),
    ],
    "Foreign Exchange Management Act, 1999": [
        ("FEMA treats cross-border trade with trust, shifting from foreign-exchange policing to management.", "Preamble to FEMA, 1999"),
        ("Current account flows sustain commerce; capital controls guard macroeconomic stability.", "RBI & Central Govt Framework"),
    ],
    "Limited Liability Partnership Act, 2008": [
        ("An LLP carries corporate continuity and limited liability without sacrificing partner agility.", "LLP Act Statement of Objects"),
        ("Good faith among partners ends where fraud against creditors begins.", "LLP Unlimited Liability Rule · Sec 30"),
    ],
}


def build_quote_for_row(row: Dict[str, Any]) -> Dict[str, str]:
    key = (int(row["chapter_number"]), str(row["section_code"]).strip())
    if key in CURATED_OVERRIDES and "quote" in CURATED_OVERRIDES[key]:
        return CURATED_OVERRIDES[key]["quote"]
    act = clean_legal_text(row.get("applicable_act") or "Companies Act, 2013")
    pool = DEFAULT_QUOTES_BY_ACT.get(act) or DEFAULT_QUOTES_BY_ACT["Companies Act, 2013"]
    picked = pool[int(row["id"]) % len(pool)]
    return {"text": picked[0], "source": picked[1]}

# Reversible parameter swaps for generating deterministic ICAI-style statutory lies
MUTATION_RULES: List[Tuple[str, str, str]] = [
    (r"\b180\s+days\b", "90 days", "time limit is 180 days, not 90 days"),
    (r"\b182\s+days\b", "120 days", "statutory stay threshold is 182 days, not 120 days"),
    (r"\b120\s+days\b", "182 days", "amended statutory period is 120 days, not 182 days"),
    (r"\b300\s+days\b", "120 days", "statutory condonation limit is 300 days, not 120 days"),
    (r"\b90\s+days\b", "30 days", "statutory period is 90 days, not 30 days"),
    (r"\b60\s+days\b", "30 days", "statutory period is 60 days, not 30 days"),
    (r"\b45\s+days\b", "15 days", "statutory deadline is 45 days, not 15 days"),
    (r"\b30\s+days\b", "60 days", "statutory timeline is 30 days, not 60 days"),
    (r"\b21\s+clear\s+days\b", "14 clear days", "notice period is 21 clear days, not 14 clear days"),
    (r"\b21\s+days\b", "15 days", "statutory timeline is 21 days, not 15 days"),
    (r"\b15\s+days\b", "30 days", "statutory timeline is 15 days, not 30 days"),
    (r"\b14\s+days\b", "30 days", "statutory timeline is 14 days, not 30 days"),
    (r"\b7\s+days\b", "30 days", "statutory timeline is 7 days, not 30 days"),
    (r"\b5\s+days\b", "30 days", "statutory timeline is 5 days, not 30 days"),
    (r"\b6\s+months\b", "12 months", "grace/compliance window is 6 months, not 12 months"),
    (r"\b9\s+months\b", "12 months", "repatriation window is 9 months, not 12 months"),
    (r"\b12\s+months\b", "6 months", "statutory period is 12 months, not 6 months"),
    (r"\b3\s+months\b", "6 months", "statutory period is 3 months, not 6 months"),
    (r"\b7\s+(?:consecutive\s+)?years\b", "5 years", "statutory period is 7 years, not 5 years"),
    (r"\b8\s+years\b", "5 years", "preservation period is 8 years, not 5 years"),
    (r"\b5\s+years\b", "10 years", "statutory tenure is 5 years, not 10 years"),
    (r"\b3\s+years\b", "5 years", "statutory limit is 3 years, not 5 years"),
    (r"\b2\s+years\b", "5 years", "statutory period is 2 years, not 5 years"),
    (r"\b1\s+year\b", "3 years", "statutory period is 1 year, not 3 years"),
    (r"(?<!\d)18%(?=\W|$)", "12%", "statutory penal interest rate is 18%, not 12%"),
    (r"(?<!\d)12%(?=\W|$)", "18%", "statutory interest rate is 12%, not 18%"),
    (r"(?<!\d)15%(?=\W|$)", "10%", "statutory threshold is 15%, not 10%"),
    (r"(?<!\d)10%(?=\W|$)", "25%", "statutory percentage threshold is 10%, not 25%"),
    (r"(?<!\d)20%(?=\W|$)", "10%", "statutory percentage threshold is 20%, not 10%"),
    (r"(?<!\d)25%(?=\W|$)", "10%", "statutory threshold is 25%, not 10%"),
    (r"(?<!\d)51%(?=\W|$)", "75%", "statutory control threshold is 51%, not 75%"),
    (r"(?<!\d)75%(?=\W|$)", "51%", "statutory majority threshold is 75%, not 51%"),
    (r"(?<!\d)50%(?=\W|$)", "25%", "threshold is 50%, not 25%"),
    (r"\b200\b", "50", "statutory cap is 200, not 50"),
    (r"\bTotal Voting Power\b", "Paid-up Equity Share Capital alone", "statute tests Total Voting Power, not Paid-up Equity Capital alone"),
    (r"\bSpecial Resolution\b", "Ordinary Resolution", "requires a Special Resolution, NOT an Ordinary Resolution"),
    (r"\bOrdinary Resolution\b", "Special Resolution", "requires an Ordinary Resolution, not a Special Resolution"),
    (r"\bCentral Government\b", "Registrar of Companies", "authority is vested in the Central Government, not merely the RoC"),
    (r"\bTribunal\b", "Registrar of Companies", "jurisdiction belongs to the Tribunal (NCLT), not the RoC"),
    (r"\bBoard of Directors\b", "single Executive Director in individual capacity", "Board acts as a collective body of directors"),
    (r"\bAudit Committee\b", "Nomination Committee", "statutory oversight rests with the Audit Committee"),
    (r"\bListed Company\b", "unlisted One Person Company", "statutory trigger specifically targets Listed Companies"),
    (r"\bPublic Company\b", "Private Company", "rule applies to Public Company thresholds, not Private Company"),
    (r"\bPrivate Company\b", "Listed Public Company", "rule specifically governs Private Companies"),
    (r"\bwhole of India\b", "India excluding Jammu & Kashmir", "extends to the WHOLE of India"),
    (r"\b(?:Rs\.|₹)\s*500\s*Crore\b", "Rs. 100 Crore", "threshold is Rs. 500 Crore, not Rs. 100 Crore"),
    (r"\b(?:Rs\.|₹)\s*100\s*Crore\b", "Rs. 40 Crore", "statutory threshold is Rs. 100 Crore"),
    (r"\b(?:Rs\.|₹)\s*50\s*Crore\b", "Rs. 10 Crore", "statutory threshold is Rs. 50 Crore"),
    (r"\b(?:Rs\.|₹)\s*10\s*Crore\b", "Rs. 4 Crore", "statutory threshold is Rs. 10 Crore"),
    (r"\b(?:Rs\.|₹)\s*5\s*Crore\b", "Rs. 1 Crore", "statutory threshold is Rs. 5 Crore"),
    (r"\b(?:Rs\.|₹)\s*1\s*Crore\b", "Rs. 50 Lakh", "threshold is Rs. 1 Crore, not Rs. 50 Lakh"),
    (r"\bmore than 50%\b", "less than 20%", "threshold requires > 50%"),
    (r"\bexceeding\b", "less than", "statutory condition is 'exceeding', not 'less than'"),
    (r"\bmust not\b", "may freely", "provision imposes a strict prohibition ('must not')"),
    (r"\bshall not\b", "may at its discretion", "provision imposes a mandatory restriction ('shall not')"),
    (r"\bprohibited\b", "freely permitted without sanction", "statutory text prohibits rather than permits this"),
    (r"\bvoid\b", "valid at the option of the promoter", "statute renders it void, not optionally valid"),
    (r"\b7 members\b", "2 members", "public company requires minimum 7 members"),
    (r"\b3 directors\b", "1 director", "public company requires minimum 3 directors"),
    (r"\b2 members\b", "7 members", "minimum count here is 2, not 7"),
]


def _parse_thresholds(raw_json: Optional[str]) -> List[Tuple[str, str]]:
    if not raw_json:
        return []
    try:
        data = json.loads(raw_json)
        if isinstance(data, dict):
            pairs = []
            for k, v in data.items():
                ks = clean_legal_text(str(k)).replace("_", " ").title()
                if isinstance(v, list):
                    vs = "; ".join(clean_legal_text(str(x)) for x in v[:3])
                elif isinstance(v, dict):
                    vs = "; ".join(f"{clean_legal_text(str(dk))}: {clean_legal_text(str(dv))}" for dk, dv in list(v.items())[:2])
                else:
                    vs = clean_legal_text(str(v))
                if ks and vs and ks.lower() != vs.lower():
                    pairs.append((ks[:44], vs))
            return pairs
    except Exception:
        pass
    return []


def _extract_bare_subsections(bare_text: str, title: str) -> List[Tuple[str, str]]:
    """Extract clean (label, rule) pairs from numbered bare-act sub-sections or clauses."""
    s = clean_legal_text(bare_text)
    if not s:
        return []
    # Strip title prefix if present
    clean_title = re.sub(r"\s*\[.*?\]", "", title).strip()
    if clean_title:
        idx = s.lower().find(clean_title.lower()[:20])
        if 0 <= idx < 80:
            s = s[idx + len(clean_title[:20]) :].lstrip(" .:—-")

    # Find numbered sub-sections like (1) ... (2) ..., skipping inline cross-refs ("sub-section (1)")
    raw_matches = list(re.finditer(r"(?:^|\s)\((\d+[A-Za-z]?)\)\s+(?=[A-Z\"'(\[])", s))
    matches = []
    for m in raw_matches:
        prefix = s[max(0, m.start() - 16) : m.start()].lower()
        if prefix.endswith(("sub-section", "subsection", "clause", "section", "item", "schedule")):
            continue
        matches.append(m)
    out: List[Tuple[str, str]] = []
    if len(matches) >= 2:
        for i, m in enumerate(matches[:4]):
            start = m.end()
            end = matches[i + 1].start() if i + 1 < len(matches) else len(s)
            chunk = s[start:end].strip(" ;.")
            chunk = re.sub(r"^(?:-|—|:)\s*", "", chunk)
            if len(chunk) >= 32 and not chunk.lower().endswith(("sub-section", "section", "clause")):
                out.append((f"Sub-section ({m.group(1)})", clip_text(chunk, 108)))
    return out


def _extract_provision_points(prov_text: str) -> List[Tuple[str, str]]:
    """Extract numbered or bulleted points from key_provisions."""
    if not prov_text:
        return []
    raw_lines = [ln.strip() for ln in str(prov_text).splitlines() if ln.strip()]
    points: List[Tuple[str, str]] = []
    for ln in raw_lines:
        clean_ln = clean_legal_text(ln)
        m = re.match(r"^(?:(\d+)\.|[-•])\s*(.+)$", clean_ln)
        body = m.group(2) if m else clean_ln
        # Skip empty section headers ending in ':'
        if body.endswith(":") and len(body) < 75:
            continue
        if ":" in body[:45]:
            head, tail = body.split(":", 1)
            head = head.strip()
            tail = tail.strip()
            if 4 <= len(head) <= 42 and len(tail) >= 22:
                points.append((head, clip_text(tail, 108)))
                continue
        if len(body) >= 32:
            idx = len(points) + 1
            points.append((f"Statutory Rule {idx}", clip_text(body, 108)))
    # Fallback split on sentences if key_provisions was single paragraph
    if len(points) < 2:
        whole = clean_legal_text(prov_text)
        sents = [x.strip() for x in re.split(r"(?<=[.!?])\s+(?=[A-Z0-9])", whole) if len(x.strip()) >= 25]
        for i, st in enumerate(sents[:4]):
            lbl = f"Key Mandate {i+1}"
            if ":" in st[:45]:
                h, t = st.split(":", 1)
                if 4 <= len(h.strip()) <= 42 and len(t.strip()) >= 15:
                    lbl, st = h.strip(), t.strip()
            points.append((lbl, clip_text(st, 108)))
    return points


def build_clauses_for_row(row: Dict[str, Any]) -> List[Dict[str, str]]:
    """Return 3 or 4 crisp, non-overlapping {"label", "text"} pairs for Clause Surgery."""
    key = (int(row["chapter_number"]), str(row["section_code"]).strip())
    if key in CURATED_OVERRIDES and "clauses" in CURATED_OVERRIDES[key]:
        return CURATED_OVERRIDES[key]["clauses"][:4]

    pairs: List[Dict[str, str]] = []
    seen_labels = set()
    seen_texts = set()

    def try_add(label: str, text: str) -> None:
        lbl = clip_text(label, 42).rstrip("…")
        txt = clip_text(text, 105)
        if len(lbl) < 3 or len(txt) < 8:
            return
        if lbl.lower() == txt.lower():
            return
        if lbl.lower() in seen_labels or txt.lower() in seen_texts:
            return
        # Ensure label doesn't literally give away whole right-hand value
        if len(txt) > 10 and txt[:12].lower() in lbl.lower():
            return
        seen_labels.add(lbl.lower())
        seen_texts.add(txt.lower())
        pairs.append({"label": lbl, "text": txt})

    # 1. Clean thresholds (highest precision!)
    for k, v in _parse_thresholds(row.get("thresholds_json")):
        try_add(k, v)
        if len(pairs) >= 4:
            return pairs

    # 2. Sub-sections from bare_act_text
    for k, v in _extract_bare_subsections(row.get("bare_act_text") or "", row.get("title") or ""):
        try_add(k, v)
        if len(pairs) >= 4:
            return pairs

    # 3. Provision bullet rules
    for k, v in _extract_provision_points(row.get("key_provisions") or ""):
        try_add(k, v)
        if len(pairs) >= 4:
            return pairs

    # 4. Watch-out & Mnemonic / Governing Act fallbacks (guarantees >= 3 pairs)
    if len(pairs) < 3 and row.get("common_mistakes"):
        mist = clean_legal_text(row["common_mistakes"]).replace("ICAI Exam Trap:", "").replace("ICAI Trap:", "").strip()
        try_add("ICAI Exam Watch-Out", mist)
    if len(pairs) < 3 and row.get("mnemonic"):
        try_add("Memory Hook", clean_legal_text(row["mnemonic"]))
    if len(pairs) < 3:
        try_add("Governing Statute", clean_legal_text(row.get("applicable_act") or "Companies Act, 2013"))

    return pairs[:4]


def build_clues_for_row(row: Dict[str, Any], prev_row: Optional[Dict[str, Any]], next_row: Optional[Dict[str, Any]]) -> List[str]:
    """Return 3 progressive clues [hard, medium, easy] with identity scrubbed from clues 1 & 2."""
    code = str(row["section_code"]).strip()
    title = str(row["title"]).strip()
    act = clean_legal_text(row.get("applicable_act") or "Companies Act, 2013")

    # Clue 1: Pure statutory rule (scrubbed of section number & exact title)
    prov_pts = _extract_provision_points(row.get("key_provisions") or "")
    bare_pts = _extract_bare_subsections(row.get("bare_act_text") or "", title)
    raw_c1 = ""
    if prov_pts:
        raw_c1 = f"{prov_pts[0][0]}: {prov_pts[0][1]}" if not prov_pts[0][0].startswith("Statutory Rule") else prov_pts[0][1]
        if raw_c1.rstrip().endswith(":") and len(prov_pts) > 1:
            raw_c1 = f"{raw_c1.rstrip()} {prov_pts[1][1]}"
    elif bare_pts:
        raw_c1 = bare_pts[0][1]
    else:
        raw_c1 = clean_legal_text(row.get("bare_act_text") or row.get("key_provisions") or title)
    clue_1 = clip_text(scrub_section_identity(raw_c1, code, title).rstrip(":"), 165)

    # Clue 2: Quantitative thresholds + ICAI Watch-out (scrubbed)
    th_pairs = _parse_thresholds(row.get("thresholds_json"))
    th_str = " | ".join(f"{k}: {v}" for k, v in th_pairs[:2])
    mist = scrub_section_identity(row.get("common_mistakes") or "", code, title)
    if th_str and mist:
        raw_c2 = f"Key Limits -> {clip_text(th_str, 95)}. Trap: {clip_text(mist, 85)}"
    elif th_str:
        raw_c2 = f"Statutory Benchmarks -> {th_str}"
    elif mist:
        raw_c2 = mist
    else:
        raw_c2 = prov_pts[1][1] if len(prov_pts) > 1 else clue_1
    clue_2 = clip_text(scrub_section_identity(raw_c2, code, title), 175)

    # Clue 3: Chapter/Act anchor + Mnemonic + statutory neighbor hint
    ch_short = clean_legal_text(row.get("chapter_name") or "").split("(")[0].strip()
    mnem = scrub_section_identity(row.get("mnemonic") or "", code, title)
    neigh = []
    if prev_row:
        neigh.append(f"just after {prev_row['section_code']}")
    if next_row:
        neigh.append(f"just before {next_row['section_code']}")
    neigh_txt = f" ({', '.join(neigh)})" if neigh else ""
    raw_c3 = f"Statute: {act} [{ch_short}]{neigh_txt}."
    if mnem:
        raw_c3 += f" Memory Hook: {clip_text(mnem, 95)}"
    clue_3 = clip_text(raw_c3, 185)

    return [clue_1, clue_2, clue_3]


def _mutate_to_lie(candidate: str, code: str, mist: str) -> Optional[Tuple[str, str]]:
    """Apply an explicit statutory parameter flip across all matches; returns (false_stmt, why_fake)."""
    for pattern, repl, reason in MUTATION_RULES:
        mutated, count = re.subn(pattern, repl, candidate)
        if count > 0 and mutated.lower() != candidate.lower():
            tip = f" Note: {clip_text(mist, 90)}" if mist else ""
            why = f"Fake! True {code} mandate is \"{clip_text(candidate, 100)}\" ({reason}).{tip}"
            return mutated, why
    return None


def build_trap_for_row(
    row: Dict[str, Any],
    prev_row: Optional[Dict[str, Any]] = None,
    next_row: Optional[Dict[str, Any]] = None,
) -> Dict[str, Any]:
    """Return {"statements": [4], "lie_index": 0..3, "why_fake": "..."} for Trap Sniper."""
    code = str(row["section_code"]).strip()
    act = clean_legal_text(row.get("applicable_act") or "Companies Act, 2013")
    mist = clean_legal_text(row.get("common_mistakes") or "")
    clean_title = re.sub(r"\s*\[.*?\]", "", clean_legal_text(row.get("title") or "")).strip()

    # Collect distinct TRUE statements for this section
    true_pool: List[str] = []
    seen = set()

    def push_true(stmt: str) -> None:
        s = clip_text(stmt, 150)
        if len(s) < 22:
            return
        low = s.lower()
        if low in seen:
            return
        seen.add(low)
        true_pool.append(s)

    for k, v in _parse_thresholds(row.get("thresholds_json")):
        push_true(f"{k}: {v}.")
    for k, v in _extract_provision_points(row.get("key_provisions") or ""):
        if k.startswith("Statutory Rule") or k.startswith("Key Mandate"):
            push_true(v)
        else:
            push_true(f"{k}: {v}")
    for _, v in _extract_bare_subsections(row.get("bare_act_text") or "", row.get("title") or ""):
        push_true(v)
    if len(true_pool) < 4:
        push_true(f"{code} operates under {act} ({clean_legal_text(row.get('chapter_name') or '')}).")
    if len(true_pool) < 4 and row.get("mnemonic"):
        push_true(f"Statutory takeaway: {clean_legal_text(row['mnemonic'])}")

    key = (int(row["chapter_number"]), code)
    lie_stmt: Optional[str] = None
    why_fake: Optional[str] = None
    mutated_from_idx: Optional[int] = None

    if key in CURATED_OVERRIDES and "trap" in CURATED_OVERRIDES[key]:
        lie_stmt = CURATED_OVERRIDES[key]["trap"]["lie"]
        why_fake = CURATED_OVERRIDES[key]["trap"]["why_fake"]
    else:
        for idx, cand in enumerate(true_pool):
            res = _mutate_to_lie(cand, code, mist)
            if res is not None:
                lie_stmt, why_fake = res
                mutated_from_idx = idx
                break

    if not lie_stmt:
        neighbor = next_row or prev_row
        if neighbor is not None:
            nb_code = str(neighbor["section_code"]).strip()
            nb_title = re.sub(r"\s*\[.*?\]", "", clean_legal_text(neighbor.get("title") or "")).strip()
            templates = [
                f"Primary Subject: {code} establishes the legal framework governing '{nb_title}'.",
                f"Statutory Classification: {code} is the express provision dealing with '{nb_title}'.",
                f"Operative Scope: Under {act}, {code} specifically regulates '{nb_title}'.",
            ]
            lie_stmt = clip_text(templates[int(row["id"]) % len(templates)], 155)
            why_fake = clip_text(
                f"Fake! '{nb_title}' is governed by {nb_code}, whereas {code} governs '{clean_title}'."
                + (f" Exam note: {clip_text(mist, 95)}" if mist else ""),
                240,
            )
        else:
            wrong_act = "FEMA, 1999" if "Companies" in act else "Companies Act, 2013"
            lie_stmt = f"Under {code}, compliance with '{clean_title}' is optional and falls outside {act} (governed instead by {wrong_act})."
            why_fake = f"Fake! {code} is a mandatory statutory provision under {act}."

    # Pick 3 TRUE statements (excluding the mutated source sentence if possible so they don't awkwardly echo)
    chosen_true = [s for i, s in enumerate(true_pool) if i != mutated_from_idx and s.lower() != lie_stmt.lower()][:3]
    if len(chosen_true) < 3:
        for s in true_pool:
            if s not in chosen_true and s.lower() != lie_stmt.lower():
                chosen_true.append(s)
            if len(chosen_true) == 3:
                break
    # Final pad just in case an ultra-terse section only had 2 unique bullets
    pad_idx = 0
    pad_fallbacks = [
        f"{code} forms part of CA Intermediate Paper 2 under {act}.",
        f"Chapter coverage: {clean_legal_text(row.get('chapter_name') or 'Paper 2 Corporate & Other Laws')}.",
        f"Title of {code}: {clean_title}.",
    ]
    while len(chosen_true) < 3 and pad_idx < len(pad_fallbacks):
        cand_p = clip_text(pad_fallbacks[pad_idx], 150)
        if cand_p not in chosen_true:
            chosen_true.append(cand_p)
        pad_idx += 1

    # Deterministic per-section slot placement (0..3) so UI order isn't predictable
    h = int(hashlib.sha256(f"trap:{row['id']}:{code}".encode("utf-8")).hexdigest()[:8], 16)
    lie_index = h % 4
    statements = list(chosen_true)
    statements.insert(lie_index, lie_stmt)

    return {
        "statements": statements[:4],
        "lie_index": lie_index,
        "why_fake": clip_text(why_fake or "Verified statutory contradiction under ICAI May 2027 Law.", 240),
    }


def enrich_paper2(db_path: str = DB_PATH) -> Dict[str, Any]:
    conn = sqlite3.connect(db_path)
    conn.row_factory = sqlite3.Row
    cur = conn.cursor()

    cur.execute(
        """
        CREATE TABLE IF NOT EXISTS law_game_enrichment (
            section_id INTEGER PRIMARY KEY,
            clauses_json TEXT NOT NULL,
            clues_json TEXT NOT NULL,
            trap_json TEXT NOT NULL,
            neighbors_json TEXT NOT NULL,
            quote_json TEXT NOT NULL DEFAULT '{}',
            updated_at TEXT NOT NULL
        )
        """
    )
    existing_cols = {r[1] for r in cur.execute("PRAGMA table_info(law_game_enrichment)")}
    if "quote_json" not in existing_cols:
        cur.execute("ALTER TABLE law_game_enrichment ADD COLUMN quote_json TEXT NOT NULL DEFAULT '{}'")

    rows = [
        dict(r)
        for r in cur.execute(
            """
            SELECT s.*, c.chapter_number, c.title AS chapter_name
            FROM sections s
            JOIN chapters c ON s.chapter_id = c.id
            JOIN subjects sub ON c.subject_id = sub.id
            WHERE sub.paper_code = 'PAPER_2'
            ORDER BY c.chapter_number, s.sort_order, s.id
            """
        )
    ]

    by_chapter: Dict[int, List[Dict[str, Any]]] = {}
    for r in rows:
        by_chapter.setdefault(int(r["chapter_number"]), []).append(r)

    now = datetime.now(timezone.utc).isoformat()
    stats = {"total": len(rows), "curated": 0, "mutated_traps": 0, "fallback_traps": 0}

    for ch_num, ch_rows in by_chapter.items():
        for idx, row in enumerate(ch_rows):
            prev_row = ch_rows[idx - 1] if idx > 0 else None
            next_row = ch_rows[idx + 1] if idx + 1 < len(ch_rows) else None

            clauses = build_clauses_for_row(row)
            clues = build_clues_for_row(row, prev_row, next_row)
            trap = build_trap_for_row(row, prev_row, next_row)
            quote = build_quote_for_row(row)
            neighbors = {
                "prev_id": prev_row["id"] if prev_row else None,
                "prev_code": prev_row["section_code"] if prev_row else None,
                "prev_title": prev_row["title"] if prev_row else None,
                "next_id": next_row["id"] if next_row else None,
                "next_code": next_row["section_code"] if next_row else None,
                "next_title": next_row["title"] if next_row else None,
            }

            key = (ch_num, str(row["section_code"]).strip())
            if key in CURATED_OVERRIDES:
                stats["curated"] += 1
            elif "is governed by" in trap["why_fake"]:
                stats["neighbor_swap_traps"] = stats.get("neighbor_swap_traps", 0) + 1
            elif "falls outside" in trap["statements"][trap["lie_index"]]:
                stats["fallback_traps"] += 1
            else:
                stats["mutated_traps"] += 1

            # Strict validation assertions before insert
            assert 3 <= len(clauses) <= 4, f"Section {row['id']} clauses len={len(clauses)}"
            assert len(clues) == 3 and all(len(c) >= 12 for c in clues), f"Section {row['id']} bad clues"
            assert len(trap["statements"]) == 4 and 0 <= trap["lie_index"] <= 3, f"Section {row['id']} bad trap"
            assert len(set(s.lower() for s in trap["statements"])) == 4, f"Section {row['id']} duplicate trap stmts"

            cur.execute(
                """
                INSERT INTO law_game_enrichment
                    (section_id, clauses_json, clues_json, trap_json, neighbors_json, quote_json, updated_at)
                VALUES (?, ?, ?, ?, ?, ?, ?)
                ON CONFLICT(section_id) DO UPDATE SET
                    clauses_json = excluded.clauses_json,
                    clues_json = excluded.clues_json,
                    trap_json = excluded.trap_json,
                    neighbors_json = excluded.neighbors_json,
                    quote_json = excluded.quote_json,
                    updated_at = excluded.updated_at
                """,
                (
                    row["id"],
                    json.dumps(clauses, ensure_ascii=False),
                    json.dumps(clues, ensure_ascii=False),
                    json.dumps(trap, ensure_ascii=False),
                    json.dumps(neighbors, ensure_ascii=False),
                    json.dumps(quote, ensure_ascii=False),
                    now,
                ),
            )

    conn.commit()
    conn.execute("PRAGMA wal_checkpoint(TRUNCATE);")
    conn.close()
    return stats


if __name__ == "__main__":
    summary = enrich_paper2()
    print("Enrichment complete:", json.dumps(summary, indent=2))
