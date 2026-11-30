import re, json

with open('homepage_raw.html', 'r', encoding='utf-8') as f:
    html = f.read()

schemas = re.findall(r'<script\s+type=["\']?application/ld\+json["\']?[^>]*>(.*?)</script>', html, re.I | re.S)
for i, s in enumerate(schemas):
    print(f"=== SCHEMA #{i+1} ===")
    try:
        data = json.loads(s.strip())
        print(json.dumps(data, indent=2))
    except Exception as e:
        print(s)
