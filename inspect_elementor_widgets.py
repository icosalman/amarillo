import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

username = creds["username"]
app_pass = creds["app_pass"]
auth_str = f"{username}:{app_pass}"
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}"
}

req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/104?context=edit", headers=headers)
with urllib.request.urlopen(req) as resp:
    page_data = json.loads(resp.read().decode())

elementor_data_raw = page_data.get('meta', {}).get('_elementor_data', '')
if elementor_data_raw:
    with open("homepage_elementor_data.json", "w", encoding="utf-8") as f:
        f.write(elementor_data_raw)
    print("Saved homepage_elementor_data.json, length:", len(elementor_data_raw))
    
    # parse json structure
    data = json.loads(elementor_data_raw)
    
    # recursive helper to find text/editor/heading widgets
    text_widgets = []
    def find_widgets(elements):
        for el in elements:
            widget_type = el.get('widgetType')
            el_type = el.get('elType')
            settings = el.get('settings', {})
            if widget_type in ['text-editor', 'heading', 'icon-box', 'image-box']:
                text_widgets.append({
                    'id': el.get('id'),
                    'type': widget_type,
                    'title': settings.get('title', ''),
                    'editor': settings.get('editor', '')[:100] if 'editor' in settings else ''
                })
            if 'elements' in el:
                find_widgets(el['elements'])
                
    find_widgets(data)
    print(f"Total Text/Heading Widgets found: {len(text_widgets)}")
    for tw in text_widgets[:20]:
        print(f"  [{tw['type']}] id={tw['id']}: title='{tw['title']}', editor='{tw['editor'][:50]}'")
else:
    print("No _elementor_data in meta")
