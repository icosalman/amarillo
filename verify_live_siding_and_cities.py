import urllib.request, json, re

pages = [
    {"url": "https://amarilloroofingcontractor.com/siding/", "name": "Siding", "expected_slug": "siding", "schema_type": "Service"},
    {"url": "https://amarilloroofingcontractor.com/canyon-tx-roofing/", "name": "Canyon TX", "expected_slug": "canyon-tx-roofing", "schema_type": "RoofingContractor"},
    {"url": "https://amarilloroofingcontractor.com/hereford-tx/", "name": "Hereford TX", "expected_slug": "hereford-tx", "schema_type": "RoofingContractor"},
    {"url": "https://amarilloroofingcontractor.com/bushland-tx-roofing/", "name": "Bushland TX", "expected_slug": "bushland-tx-roofing", "schema_type": "RoofingContractor"}
]

print("=== VERIFYING LIVE PAGES & SCHEMAS ===")

headers = {
    "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
}

for p in pages:
    print(f"\n--- Checking {p['name']} ({p['url']}) ---")
    try:
        req = urllib.request.Request(p['url'], headers=headers)
        with urllib.request.urlopen(req) as resp:
            status = resp.status
            html = resp.read().decode('utf-8', errors='ignore')
            print(f"Status: {status} OK (HTML size: {len(html):,} bytes)")

            # Check JSON-LD Schemas
            schemas = re.findall(r'<script type="application/ld\+json">(.*?)</script>', html, re.DOTALL)
            print(f"Found {len(schemas)} JSON-LD blocks:")
            matched_target_schema = False
            found_faq = False
            for s in schemas:
                try:
                    data = json.loads(s.strip())
                    graph = data.get('@graph', [data])
                    for item in graph:
                        itype = item.get('@type')
                        iname = item.get('name')
                        print(f"  -> Type: {itype} | Name: {iname}")
                        if itype == p['schema_type']:
                            matched_target_schema = True
                        if itype == 'FAQPage':
                            found_faq = True
                            q_count = len(item.get('mainEntity', []))
                            print(f"     [FAQPage validated with {q_count} questions!]")
                except Exception as ex:
                    print("  -> Invalid JSON in schema:", ex)

            # Check contextual internal links
            has_home = 'href="https://amarilloroofingcontractor.com/"' in html or "href='https://amarilloroofingcontractor.com/'" in html
            has_res = 'residential-roofing' in html
            has_comm = 'commercial-roofing' in html
            has_storm = 'storm-damage-roofing' in html
            has_gutter = 'gutter-installation' in html
            has_siding = 'siding' in html
            has_tel = 'tel:8066998464' in html
            has_lead_form = 'lead-form' in html

            print(f"Links check: Home={has_home} | Res={has_res} | Comm={has_comm} | Storm={has_storm} | Gutter={has_gutter} | Siding={has_siding}")
            print(f"CRO check: tel:8066998464={has_tel} | lead-form ID={has_lead_form}")

            # Specific checks
            if p['name'] == 'Siding':
                has_typo = "Don't Wail" in html
                print(f"Siding Typo check ('Don't Wail'): {'FAILED (Typo still present)' if has_typo else 'PASSED (Typo fixed!)'}")

            if p['name'] == 'Bushland TX':
                has_h1 = '<h1' in html
                has_dead_area = '/service-area/' in html
                print(f"Bushland H1 check: {'PASSED' if has_h1 else 'FAILED'} | Dead /service-area/ link: {'FAILED' if has_dead_area else 'PASSED'}")

            if p['name'] == 'Hereford TX':
                # Check that Hereford commercial heading does NOT point to residential
                has_comm_heading_to_res = 'Commercial Roofing Solutions for Hereford' in html and 'href="https://amarilloroofingcontractor.com/residential-roofing/"' in html
                print(f"Hereford misdirected heading link: {'FAILED' if has_comm_heading_to_res else 'PASSED'}")

    except Exception as e:
        print(f"ERROR checking {p['name']}: {e}")
