import json

def extract_widgets(data_str, page_name):
    elements = json.loads(data_str)
    widgets = []
    def walk(el):
        if el.get('elType') == 'widget':
            widgets.append({
                'id': el.get('id'),
                'widgetType': el.get('widgetType'),
                'settings': el.get('settings', {})
            })
        for child in el.get('elements', []):
            walk(child)
    for section in elements:
        walk(section)
    print(f"\n==================== {page_name}: {len(widgets)} widgets ====================")
    for w in widgets:
        w_type = w['widgetType']
        s = w['settings']
        title = s.get('title') or s.get('heading_title') or s.get('text') or ''
        editor = s.get('editor', '')[:80].replace('\n', ' ')
        link = s.get('link', {}).get('url', '')
        if w_type in ['heading', 'text-editor', 'button', 'icon-box', 'accordion', 'toggle']:
            print(f"[{w['id']}] {w_type} | title: '{title}' | link: '{link}' | editor: '{editor}'")

with open('storm_page_raw.json', 'r', encoding='utf-8') as f:
    d = json.load(f)
    extract_widgets(d['meta']['_elementor_data'], 'STORM PAGE (ID 136)')

with open('res_page_raw.json', 'r', encoding='utf-8') as f:
    d = json.load(f)
    extract_widgets(d['meta']['_elementor_data'], 'RESIDENTIAL PAGE (ID 220)')
