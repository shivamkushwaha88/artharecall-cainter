import pymupdf
import os
import json

files = [
    "94282bos-aps5940-p2-amendment-jan2027 law.pdf",
    "94602bos-int-course-p3-corrigendum tax dt.pdf",
    "94512bos-aps6021-p3b-corrigendum gst.pdf",
    "95080bos-aps3737-jan2027 gst.pdf",
    "92919bos-aps2378-int-p3a-statutory-sep2026 dt.pdf"
]

out = {}
for fname in files:
    path = os.path.join(r"c:\Users\shiva\OneDrive\Documents 1\Project 88", fname)
    if not os.path.exists(path):
        out[fname] = "FILE_NOT_FOUND"
        continue
    doc = pymupdf.open(path)
    text = ""
    for page_idx in range(len(doc)):
        text += f"\n--- Page {page_idx+1} ---\n" + doc[page_idx].get_text()
    out[fname] = {
        "page_count": len(doc),
        "text": text
    }

# Save summaries and details
with open("extracted_corrigenda_updates.json", "w", encoding="utf-8") as f:
    json.dump(out, f, ensure_ascii=False, indent=2)

print("Extracted successfully!")
for fname, data in out.items():
    if isinstance(data, dict):
        print(f"File: {fname} | Pages: {data['page_count']} | Length: {len(data['text'])} chars")
