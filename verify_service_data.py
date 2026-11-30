import json, re

def verify_json(fname, title):
    print(f"\n==================== VERIFYING {title} ====================")
    with open(fname, 'r', encoding='utf-8') as f:
        data_str = f.read()
    
    # 1. Check Typo "Wail"
    wail_count = data_str.count("Wail")
    wait_count = data_str.count("Wait Until Damage Gets Worse")
    print(f"Typo 'Wail' occurrences: {wail_count}")
    print(f"Fixed 'Wait Until Damage Gets Worse' occurrences: {wait_count}")
    
    # 2. Check internal links in all text and editor settings
    el = json.loads(data_str)
    all_links = []
    def walk(e):
        s = e.get('settings', {})
        for k, v in s.items():
            if isinstance(v, str):
                found = re.findall(r'href=[\"\'](https://amarilloroofingcontractor\.com/[^\"\'\s]*)[\"\']', v)
                all_links.extend(found)
        if e.get('widgetType') == 'button':
            print(f"Button [{e.get('id')}]: '{s.get('text')}' -> '{s.get('link', {}).get('url')}'")
        if e.get('widgetType') == 'form':
            print(f"Form [{e.get('id')}]: CSS ID='{s.get('_element_id')}'")
            for fld in s.get('form_fields', []):
                if fld.get('field_label') == 'Phone':
                    print(f"  Phone input type='{fld.get('field_type')}', placeholder='{fld.get('placeholder')}'")
        for c in e.get('elements', []):
            walk(c)
    for s in el:
        walk(s)
        
    print(f"Total contextual internal links found: {len(all_links)}")
    for l in set(all_links):
        print(f"  -> {l}")

verify_json('storm_elementor_data_updated.json', 'STORM DAMAGE ROOFING')
verify_json('res_elementor_data_updated.json', 'RESIDENTIAL ROOFING')
