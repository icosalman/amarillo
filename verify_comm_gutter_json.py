import json, re

def verify_json(fname, title):
    print(f"\n==================== VERIFYING {title} ====================")
    with open(fname, 'r', encoding='utf-8') as f:
        data_str = f.read()
    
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

verify_json('comm_elementor_data_updated.json', 'COMMERCIAL ROOFING')
verify_json('gutter_elementor_data_updated.json', 'GUTTER INSTALLATION')
