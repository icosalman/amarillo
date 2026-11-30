import json

def check_forms_and_buttons(filename):
    print(f"\n==================== {filename} ====================")
    with open(filename, 'r', encoding='utf-8') as f:
        d = json.load(f)
    
    # check rendered content for form tags or shortcodes
    rendered = d.get('content', {}).get('rendered', '')
    if '<form' in rendered:
        print("Found <form> in rendered content!")
        # check form id/action
        import re
        forms = re.findall(r'<form[^>]*>', rendered)
        for f_tag in forms:
            print("  ", f_tag)
    else:
        print("No <form> tag in rendered content.")
        
    # check all button widgets
    el = json.loads(d['meta']['_elementor_data'])
    def walk(e):
        if e.get('widgetType') == 'button':
            s = e.get('settings', {})
            print(f"Button [{e.get('id')}]: Text='{s.get('text')}' | Link='{s.get('link', {}).get('url')}'")
        for c in e.get('elements', []):
            walk(c)
    for s in el:
        walk(s)

check_forms_and_buttons('storm_page_raw.json')
check_forms_and_buttons('res_page_raw.json')
