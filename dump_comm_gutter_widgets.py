import json

def dump_page_structure(filename, outname):
    with open(filename, 'r', encoding='utf-8') as f:
        d = json.load(f)
    el = json.loads(d['meta']['_elementor_data'])
    
    with open(outname, 'w', encoding='utf-8') as out:
        out.write(f"=== {filename} ===\n")
        def walk(e, depth=0):
            wt = e.get('widgetType')
            wid = e.get('id')
            setts = e.get('settings', {})
            t = setts.get('title') or setts.get('heading_title') or setts.get('title_text') or setts.get('text') or ''
            link = setts.get('link', {}).get('url', '')
            editor = setts.get('editor', '')
            desc = setts.get('description_text', '')
            prefix = "  " * depth
            if wt:
                out.write(f"{prefix}[{wid}] {wt} | Title: '{t[:40]}' | Link: '{link}'\n")
                if editor:
                    out.write(f"{prefix}  Editor: {editor[:120].replace(chr(10), ' ')}...\n")
                if desc:
                    out.write(f"{prefix}  Desc: {desc[:120].replace(chr(10), ' ')}...\n")
            for c in e.get('elements', []):
                walk(c, depth + 1)
        for s in el:
            walk(s, 0)

dump_page_structure('comm_page_raw.json', 'comm_widgets.txt')
dump_page_structure('gutter_page_raw.json', 'gutter_widgets.txt')
print("Dumped comm_widgets.txt and gutter_widgets.txt successfully.")
