import json, re

def inspect_page(json_file, name):
    print(f"\n=================== {name} ===================")
    with open(json_file, "r", encoding="utf-8") as f:
        data = json.load(f)
        
    pid = data.get("id")
    slug = data.get("slug")
    title = data.get("title", {}).get("raw")
    yoast_title = data.get("yoast_head_json", {}).get("title")
    yoast_desc = data.get("yoast_head_json", {}).get("description")
    canonical = data.get("yoast_head_json", {}).get("canonical")
    
    print(f"Page ID: {pid} | Slug: {slug}")
    print(f"Title: {title}")
    print(f"Yoast Title: {yoast_title}")
    print(f"Yoast Desc: {yoast_desc}")
    print(f"Canonical: {canonical}")
    
    content = data.get("content", {}).get("rendered", "")
    print(f"Rendered Content Length: {len(content)} chars")
    
    # Headings
    headings = re.findall(r'<(h[1-6])[^>]*>(.*?)</\1>', content, re.I | re.S)
    print(f"Headings ({len(headings)}):")
    for tag, text in headings[:8]:
        clean = ' '.join(re.sub(r'<[^>]+>', ' ', text).split())
        print(f"  [{tag.upper()}] {clean}")
    if len(headings) > 8:
        print(f"  ... and {len(headings)-8} more headings")
        
    # Elementor check
    el_raw = data.get("meta", {}).get("_elementor_data", "")
    print(f"_elementor_data present: {bool(el_raw)} (length: {len(el_raw)})")
    
    # Check internal links in content
    links = re.findall(r'<a\s+[^>]*href=["\']?(https://amarilloroofingcontractor\.com/[^"\'>\s]*)["\']?[^>]*>(.*?)</a>', content, re.I | re.S)
    print(f"Internal links in content: {len(links)}")
    for h, a in links[:5]:
        clean_a = ' '.join(re.sub(r'<[^>]+>', ' ', a).split())
        print(f"  '{clean_a}' -> {h}")
        
    # Check word count
    clean_text = ' '.join(re.sub(r'<[^>]+>', ' ', content).split())
    words = re.findall(r'\b[a-zA-Z0-9_\'-]+\b', clean_text.lower())
    print(f"Word count: {len(words)}")

    # Check buttons and forms in elementor data
    if el_raw:
        el = json.loads(el_raw)
        buttons = []
        forms = []
        typos = []
        def walk(e):
            wt = e.get('widgetType')
            wid = e.get('id')
            setts = e.get('settings', {})
            if wt == 'button':
                buttons.append((wid, setts.get('text'), setts.get('link', {}).get('url')))
            if wt == 'form':
                phone_type = None
                for fld in setts.get('form_fields', []):
                    if fld.get('field_label') == 'Phone' or fld.get('field_type') == 'number':
                        phone_type = fld.get('field_type')
                forms.append((wid, setts.get('_element_id'), phone_type))
            title_text = setts.get('title') or setts.get('text') or ''
            if 'wail' in title_text.lower():
                typos.append((wid, title_text))
            for c in e.get('elements', []):
                walk(c)
        for s in el:
            walk(s)
            
        print(f"Buttons found ({len(buttons)}):")
        for b in buttons:
            print(f"  [{b[0]}]: text='{b[1]}' link='{b[2]}'")
        print(f"Forms found ({len(forms)}):")
        for f in forms:
            print(f"  [{f[0]}]: CSS ID='{f[1]}' Phone type='{f[2]}'")
        if typos:
            print(f"TYPOS found ({len(typos)}):", typos)
        else:
            print("No 'wail' typos found.")

inspect_page("siding_page_raw.json", "SIDING (/siding/)")
inspect_page("canyon_page_raw.json", "CANYON TX (/canyon-tx-roofing/)")
inspect_page("hereford_page_raw.json", "HEREFORD TX (/hereford-tx/)")
inspect_page("bushland_page_raw.json", "BUSHLAND TX (/bushland-tx-roofing/)")
