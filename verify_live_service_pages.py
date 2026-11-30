import urllib.request, re, json

def verify_live_url(url, expected_service_name):
    print(f"\n==================== CHECKING LIVE URL: {url} ====================")
    req = urllib.request.Request(url + f"?nocache={int(1000)}", headers={"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"})
    try:
        with urllib.request.urlopen(req) as resp:
            status = resp.getcode()
            html = resp.read().decode('utf-8', errors='ignore')
            print(f"HTTP Status: {status} (Length: {len(html)} chars)")
            
            # 1. Check Typo "Wail"
            wail_matches = re.findall(r'Don[\'’]t\s+Wail', html, re.I)
            wait_matches = re.findall(r'Don[\'’]t\s+Wait\s+Until\s+Damage\s+Gets\s+Worse', html, re.I)
            print(f"Typo 'Don\'t Wail': {len(wail_matches)} found (Should be 0)")
            print(f"Correct 'Don\'t Wait Until Damage Gets Worse': {len(wait_matches)} found")
            
            # 2. Check internal links
            links = re.findall(r'<a\s+[^>]*href=["\'](https://amarilloroofingcontractor\.com/[^"\'>\s]*)["\'][^>]*>(.*?)</a>', html, re.I | re.S)
            print(f"Total Internal Links to site found: {len(links)}")
            unique_targets = {}
            for h, a in links:
                clean_anchor = ' '.join(re.sub(r'<[^>]+>', ' ', a).split())
                if h not in unique_targets:
                    unique_targets[h] = []
                unique_targets[h].append(clean_anchor)
            print(f"Unique internal link destinations: {len(unique_targets)}")
            for dest, anchors in unique_targets.items():
                print(f"  Target: {dest} (Anchors: {anchors[:3]})")
                
            # 3. Check Schema Markup
            schemas = re.findall(r'<script type=["\']application/ld\+json["\']>(.*?)</script>', html, re.S)
            print(f"JSON-LD Schema blocks found: {len(schemas)}")
            has_service_schema = False
            has_faq_schema = False
            for s in schemas:
                try:
                    s_data = json.loads(s)
                    # Check graph or single object
                    items = s_data.get('@graph', [s_data]) if isinstance(s_data, dict) else []
                    for item in items:
                        t = item.get('@type')
                        if t == 'Service':
                            has_service_schema = True
                            print(f"  [FOUND Service Schema]: {item.get('name')}")
                        elif t == 'FAQPage':
                            has_faq_schema = True
                            main_entity = item.get('mainEntity', [])
                            print(f"  [FOUND FAQPage Schema]: {len(main_entity)} questions")
                            for q in main_entity[:3]:
                                print(f"    Q: {q.get('name')}")
                except Exception as e:
                    pass
            print(f"Service Schema Active: {has_service_schema}")
            print(f"FAQPage Schema Active: {has_faq_schema}")
            
            # 4. Check Phone Call Button
            call_links = re.findall(r'href=["\'](tel:[^"\'>]+)["\']', html)
            print(f"Direct 'tel:' links: {call_links}")
            
            # 5. Check Hash Buttons
            lead_form_buttons = re.findall(r'href=["\']#lead-form["\']', html)
            service_area_buttons = re.findall(r'href=["\']#service-areas["\']', html)
            print(f"Buttons linking to #lead-form: {len(lead_form_buttons)}")
            print(f"Buttons linking to #service-areas: {len(service_area_buttons)}")
            
    except Exception as e:
        print(f"Error checking {url}:", e)

verify_live_url("https://amarilloroofingcontractor.com/storm-damage-roofing/", "Storm Damage")
verify_live_url("https://amarilloroofingcontractor.com/residential-roofing/", "Residential")
