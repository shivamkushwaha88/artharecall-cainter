import json
import re

with open("extracted_corrigenda_updates.json", "r", encoding="utf-8") as f:
    data = json.load(f)

gst_text = data["95080bos-aps3737-jan2027 gst.pdf"]["text"]

# Find chapters and major headings
chapters = re.findall(r"(CHAPTER\s+\d+[\s\S]*?)(?=CHAPTER\s+\d+|$)", gst_text)
print(f"Total Chapters updated in GST: {len(chapters)}")

for i, ch in enumerate(chapters):
    first_lines = "\n".join([line.strip() for line in ch.strip().split("\n") if line.strip()][:6])
    print(f"\n--- GST UPDATE CH {i+1} ---")
    print(first_lines)
