import json

with open('res_page_raw.json', 'r', encoding='utf-8') as f:
    d = json.load(f)

el = json.loads(d['meta']['_elementor_data'])

print("Walking widgets in Residential page...")

def walk(e):
    wid = e.get('id')
    wt = e.get('widgetType')
    setts = e.get('settings', {})
    
    # 1. Fix H2 typo
    title = setts.get('title', '')
    if "Don't Wail" in title:
        print(f"Found H2 typo in widget [{wid}]: '{title}'")
        
    # 2. Fix Form widget
    if wt == 'form':
        print(f"Found Form widget [{wid}]")
        for fld in setts.get('form_fields', []):
            if fld.get('field_type') == 'number' or fld.get('field_label') == 'Phone':
                print(f"  Phone field in form: {fld}")
                
    # 3. Fix Buttons
    if wt == 'button':
        print(f"Found Button [{wid}]: text='{setts.get('text')}' link='{setts.get('link', {}).get('url')}'")
        
    # 4. Check target text editors
    if wid in ['1c03ac7', 'cae3c3c', 'd717a1f', 'ce938d6', '0d9b8e4']:
        print(f"Target Text Editor [{wid}]:\n{setts.get('editor')}\n")
        
    # 5. Check icon boxes
    if wid in ['74d9fbd', '8d77b7a', '09e9509', '3e5f7d7']:
        print(f"Target Icon Box [{wid}]: title='{setts.get('title_text')}' desc='{setts.get('description_text')}'\n")

    for c in e.get('elements', []):
        walk(c)

for s in el:
    walk(s)
