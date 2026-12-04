# Decoder writing guide (ArthaRecall / SutraVault — CA Intermediate, May 2027)

Every provision in the vault gets a **decoder**: the provision decoded into plain
English so a student can learn it without re-reading the bare Act. The decoder
sits *after* the statutory text, never instead of it.

## Hard rules

1. **Stay inside the supplied provision.** Use only the `bare_act_text` and
   `key_provisions` given in the brief, plus sections those texts explicitly
   reference. No outside law, no case law, no commentary, no "in practice" claims
   you cannot source from the brief.
2. **Never invent a number.** Every rupee figure, percentage, day count, form
   number and deadline must be traceable to the brief. If the brief does not give
   the number, describe the mechanism without a number rather than guessing.
3. **Do not copy the ICAI module text.** Write your own explanation. The brief
   gives you the bare Act; the module is only the scope reference.
4. **No banned words.** Avoid: `100%`, `guaranteed`, `verified`, `audited`,
   `CA-reviewed`, `zero`, `free`, `Big Four`, `best`, `easiest`, `amazing`.
   House idiom is "at no charge", "no paid tier", "as per the Act".
5. **No hype, no marketing voice.** Write the way a good senior tutor explains
   the provision to a student on a call — direct, calm, precise.
6. **One decoder per provision.** If the provision has several limbs, decode each
   limb in its own line rather than writing an essay.

## `decoder_text` — 90 to 200 words

Decode the provision like this, one point per line:

- **What it does** — the legal effect in one sentence, in the student's words.
- **Who it binds** — the person the provision hits (company / director /
  registrar / LLP / assessee / etc.).
- **When it bites** — the trigger: the event, the threshold, the condition.
- **What happens** — the consequence, including the remedy or penalty if the
  provision creates one.
- **The exception / carve-out** — if the provision has one, and when it does not
  apply. If there is none, say so in one short line so the student knows it is
  not hiding anywhere.

Prefer short lines. A decoder should be readable at a glance in a voice note.

## `examples_text` — 1 to 3 worked examples

Each example on its own line, prefixed `Example 1 — `, `Example 2 — `, etc.

- For a **numeric** provision: show the computation with the figures. Put the
  final number in bold-free plain text (no markdown asterisks), e.g.
  `Example 1 — Paid-up capital is Rs. 40 lakh and the company proposes to
  increase it by Rs. 12 lakh. Paid-up capital becomes Rs. 52 lakh, so the
  company has crossed the Rs. 50 lakh ceiling and Section 62 no longer permits
  the issue; the excess must first be brought down or the issue needs the
  Central Government's approval.`
- For a **conceptual** provision: give a concrete scenario and the conclusion
  the student must write in the exam.
- The example must be arithmetically correct and consistent with the bare Act.
  Check every number twice.

## `exam_angle` — one line (25 to 60 words)

How ICAI frames this in a question, and the trap the student walks into.

## `key_provisions` — only when the brief asks for it

Some provisions are new to the vault and have no analyst summary yet. When the
brief marks a provision with `"needs_key_provisions": true`, you must also write
a `key_provisions` field: the structured, exam-facing summary of the provision.

Format: numbered points, one per line, no bullet characters, no markdown:

```
1. Point one.
2. Point two.
3. Point three.
```

Write it the way the existing vault rows read: the provision's elements,
conditions, thresholds and consequences, in the order the Act states them.
Between 3 and 8 points. Every figure must again come from the brief.

## `links` — optional array

Cross-references worth surfacing on the section page:

```json
"links": [
  {"section_code": "Sec 62", "relation": "READ_WITH", "note": "The paid-up capital ceiling this provision interacts with."}
]
```

`relation` must be one of `CROSS_REFERENCE`, `SUB_PROVISION`, `OVERRULES`,
`READ_WITH`, `AMENDS`. Use the section code exactly as it appears in the vault
(e.g. `Sec 2(6)`, `Sec 62`, `AS 15`). Only link sections you are confident
exist in the same paper.

## Output format

Write ONE JSON file per brief, at the path given in the task, shaped exactly:

```json
{
  "brief": "<brief file name>",
  "sections": [
    {
      "section_code": "Sec 2(6)",
      "decoder_text": "…",
      "examples_text": "Example 1 — …\nExample 2 — …",
      "exam_angle": "…",
      "links": [{"section_code": "Sec 2(20)", "relation": "READ_WITH", "note": "…"}]
    }
  ]
}
```

Keep every `section_code` exactly as it appears in the brief. One entry per
provision in the brief — no omissions, no extras.
