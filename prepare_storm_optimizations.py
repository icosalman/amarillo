import json

with open('storm_page_raw.json', 'r', encoding='utf-8') as f:
    d = json.load(f)

el = json.loads(d['meta']['_elementor_data'])

print("Walking widgets in Storm page...")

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
    if wid in ['fed34cc', 'e02a5cb', '5b487a2', 'da2580f', '50984b9', '9a5af2b']:
        print(f"Target Text Editor [{wid}]:\n{setts.get('editor')}\n")
        
    # 5. Check icon boxes
    if wid in ['252397f', '80a52fd']:
        print(f"Target Icon Box [{wid}]: title='{setts.get('title_text')}' desc='{setts.get('description_text')}'\n")

    for c in e.get('elements', []):
        walk(c)

for s in el:
    walk(s)
