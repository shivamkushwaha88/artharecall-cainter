import json
import re

with open("extracted_corrigenda_updates.json", "r", encoding="utf-8") as f:
    data = json.load(f)

gst_text = data["95080bos-aps3737-jan2027 gst.pdf"]["text"]
chapters = re.findall(r"(CHAPTER\s+\d+[\s\S]*?)(?=CHAPTER\s+\d+|$)", gst_text)

for i, ch in enumerate(chapters):
    print(f"\n==================== ITEM {i+1} ====================")
    lines = [l.strip() for l in ch.strip().split("\n") if l.strip()]
    # Print the first 15 lines of each chapter
    print("\n".join(lines[:12]))
