import json

with open("extracted_corrigenda_updates.json", "r", encoding="utf-8") as f:
    data = json.load(f)

print("=== 1. TAX DT CORRIGENDUM (94602) ===")
print(data["94602bos-int-course-p3-corrigendum tax dt.pdf"]["text"][:2000])

print("\n=== 2. GST CORRIGENDUM (94512) ===")
print(data["94512bos-aps6021-p3b-corrigendum gst.pdf"]["text"][:2000])

print("\n=== 3. TAX DT STATUTORY UPDATE (92919) ===")
print(data["92919bos-aps2378-int-p3a-statutory-sep2026 dt.pdf"]["text"][:3000])
