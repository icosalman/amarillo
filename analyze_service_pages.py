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

inspect_page("storm_page_raw.json", "STORM DAMAGE ROOFING (/storm-damage-roofing/)")
inspect_page("res_page_raw.json", "RESIDENTIAL ROOFING (/residential-roofing/)")
