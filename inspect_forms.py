import re

with open('homepage_raw.html', 'r', encoding='utf-8') as f:
    html = f.read()

forms = re.findall(r'<form\b([^>]*)>(.*?)</form>', html, re.I | re.S)
print(f"Total forms found: {len(forms)}")
for i, (attrs, f) in enumerate(forms):
    print(f"\n--- FORM #{i+1} ---")
    print("Form Attrs:", attrs)
    inputs = re.findall(r'<input\b[^>]*>', f, re.I)
    textareas = re.findall(r'<textarea\b[^>]*>', f, re.I)
    print("Inputs count:", len(inputs))
    for inp in inputs:
        print("  Input:", inp[:100])
    for txt in textareas:
        print("  Textarea:", txt[:100])
