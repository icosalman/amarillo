import json, re

def inspect_page(json_file, name):
    print(f"\n=================== {name} ===================")
    with open(json_file, "r", encoding="utf-8") as f:
        data = json.load(f)
        
    print("Page ID:", data.get("id"))
    print("Slug:", data.get("slug"))
    print("Title (raw):", data.get("title", {}).get("raw"))
    print("Yoast Head JSON Title:", data.get("yoast_head_json", {}).get("title"))
    print("Yoast Meta Description:", data.get("yoast_head_json", {}).get("description"))
    print("Canonical:", data.get("yoast_head_json", {}).get("canonical"))
    
    content = data.get("content", {}).get("rendered", "")
    print(f"Rendered Content Length: {len(content)} chars")
    
    # Headings
    headings = re.findall(r'<(h[1-6])[^>]*>(.*?)</\1>', content, re.I | re.S)
    print(f"Headings ({len(headings)}):")
    for tag, text in headings:
        clean = ' '.join(re.sub(r'<[^>]+>', ' ', text).split())
        print(f"  [{tag.upper()}] {clean}")
        
    # Elementor check
    el_raw = data.get("meta", {}).get("_elementor_data", "")
    print(f"_elementor_data present: {bool(el_raw)} (length: {len(el_raw)})")
    
    # Check internal links in content
    links = re.findall(r'<a\s+[^>]*href=["\']?(https://amarilloroofingcontractor\.com/[^"\'>\s]*)["\']?[^>]*>(.*?)</a>', content, re.I | re.S)
    print(f"Internal links in content: {len(links)}")
    for h, a in links[:10]:
        clean_a = ' '.join(re.sub(r'<[^>]+>', ' ', a).split())
        print(f"  '{clean_a}' -> {h}")
        
    # Check word count
    clean_text = ' '.join(re.sub(r'<[^>]+>', ' ', content).split())
    words = re.findall(r'\b[a-zA-Z0-9_\'-]+\b', clean_text.lower())
    print(f"Word count: {len(words)}")

    # Check buttons and forms in elementor data
    if el_raw:
        el = json.loads(el_raw)
        def walk(e):
            wt = e.get('widgetType')
            wid = e.get('id')
            setts = e.get('settings', {})
            if wt == 'button':
                print(f"  [BUTTON {wid}]: text='{setts.get('text')}' link='{setts.get('link', {}).get('url')}'")
            if wt == 'form':
                print(f"  [FORM {wid}]: CSS ID='{setts.get('_element_id')}'")
                for fld in setts.get('form_fields', []):
                    if fld.get('field_label') == 'Phone' or fld.get('field_type') == 'number':
                        print(f"    Field: {fld.get('field_label')} type='{fld.get('field_type')}'")
            if 'wail' in setts.get('title', '').lower() or 'wail' in setts.get('text', '').lower():
                print(f"  [TYPO WAIL FOUND in {wid}]: {setts.get('title') or setts.get('text')}")
            for c in e.get('elements', []):
                walk(c)
        for s in el:
            walk(s)

inspect_page("comm_page_raw.json", "COMMERCIAL ROOFING (/commercial-roofing/)")
inspect_page("gutter_page_raw.json", "GUTTER INSTALLATION (/gutter-installation/)")
