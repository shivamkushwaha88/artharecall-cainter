import json

with open("extracted_corrigenda_updates.json", "r", encoding="utf-8") as f:
    data = json.load(f)

print("=== DT STATUTORY UPDATE PAGES 2 to 4 ===")
print(data["92919bos-aps2378-int-p3a-statutory-sep2026 dt.pdf"]["text"][2000:])

print("\n=== GST STATUTORY UPDATE (95080) TABLE OF CONTENTS / SUMMARY ===")
lines = data["95080bos-aps3737-jan2027 gst.pdf"]["text"].split("\n")
for l in lines[:100]:
    print(l)
