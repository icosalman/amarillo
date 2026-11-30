import urllib.request, json, re

print("=== VERIFYING LIVE BORGER TX PAGE ===")
url = "https://amarilloroofingcontractor.com/borger-tx-roofing/"

req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req) as resp:
    status = resp.status
    html = resp.read().decode('utf-8', errors='ignore')
    print(f"Status: {status} OK (HTML size: {len(html):,} bytes)")

    # 1. H1 Check
    h1_match = re.findall(r'<h1[^>]*>(.*?)</h1>', html, re.DOTALL | re.IGNORECASE)
    print("H1 tag:", h1_match)

    # 2. Dead link check
    has_dead_area = "/service-area/" in html
    print("Dead /service-area/ link present?:", has_dead_area)

    # 3. Contextual links check
    links = {
        "Homepage": "https://amarilloroofingcontractor.com/",
        "Residential": "residential-roofing",
        "Commercial": "commercial-roofing",
        "Storm Damage": "storm-damage-roofing",
        "Gutters": "gutter-installation",
        "Siding": "siding",
        "Hail Guide": "hail-damage-roof-repair-amarillo-guide",
        "Canyon": "canyon-tx-roofing",
        "Hereford": "hereford-tx",
        "Bushland": "bushland-tx-roofing",
        "Contact": "/contact/",
        "Phone tel": "tel:8066998464"
    }

    for name, pattern in links.items():
        found = pattern in html
        print(f"  -> Link to {name}: {'PASSED' if found else 'FAILED'}")

    # 4. JSON-LD Schemas check
    schemas = re.findall(r'<script type="application/ld\+json">(.*?)</script>', html, re.DOTALL)
    print(f"\nJSON-LD Schemas found: {len(schemas)}")
    for s in schemas:
        try:
            d = json.loads(s.strip())
            graph = d.get('@graph', [d])
            for item in graph:
                itype = item.get('@type')
                iname = item.get('name')
                print(f"  -> Type: {itype} | Name: {iname}")
                if itype == 'FAQPage':
                    faqs = item.get('mainEntity', [])
                    print(f"     [FAQPage validated with {len(faqs)} questions!]")
                    for q in faqs:
                        print(f"      - {q.get('name')}")
        except Exception as e:
            print("Schema error:", e)

# Also check Bushland page for link to Borger
print("\n=== CHECKING BUSHLAND CROSS-LINK TO BORGER ===")
req_bush = urllib.request.Request("https://amarilloroofingcontractor.com/bushland-tx-roofing/", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req_bush) as resp:
    b_html = resp.read().decode('utf-8', errors='ignore')
    has_borger_link = "borger-tx-roofing" in b_html
    print("Bushland links to Borger?:", "PASSED" if has_borger_link else "FAILED")
