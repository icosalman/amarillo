import json, re

with open('amarillo-seo-fixer.php', 'r', encoding='utf-8') as f:
    php = f.read()

scripts = re.findall(r'<script type="application/ld\+json">(.*?)</script>', php, re.DOTALL)
print('Total JSON-LD schemas found in PHP:', len(scripts))

all_ok = True
for i, s in enumerate(scripts):
    try:
        parsed = json.loads(s.strip())
        types = [item.get('@type') for item in parsed.get('@graph', [])] if '@graph' in parsed else parsed.get('@type')
        print(f"Schema #{i+1}: Valid! Types: {types}")
    except Exception as e:
        print(f"Schema #{i+1}: ERROR! {e}")
        all_ok = False

if all_ok:
    print("\nALL SCHEMAS ARE 100% VALID JSON!")
