import json

def dump_page_structure(filename, outname):
    with open(filename, 'r', encoding='utf-8') as f:
        d = json.load(f)
    el = json.loads(d['meta']['_elementor_data'])
    
    with open(outname, 'w', encoding='utf-8') as out:
        out.write(f"=== {filename} ===\n")
        for s_idx, s in enumerate(el):
            out.write(f"\n--- Section {s_idx} [id: {s.get('id')}] ---\n")
            for c_idx, col in enumerate(s.get('elements', [])):
                out.write(f"  Column {c_idx} [id: {col.get('id')}]\n")
                for w in col.get('elements', []):
                    wt = w.get('widgetType')
                    wid = w.get('id')
                    setts = w.get('settings', {})
                    t = setts.get('title') or setts.get('heading_title') or setts.get('text') or ''
                    link = setts.get('link', {}).get('url', '')
                    editor = setts.get('editor', '')
                    out.write(f"    [{wid}] {wt} | Title: '{t}' | Link: '{link}'\n")
                    if editor:
                        out.write(f"      Editor text: {editor[:150]}...\n")

dump_page_structure('storm_page_raw.json', 'storm_widgets.txt')
dump_page_structure('res_page_raw.json', 'res_widgets.txt')
print("Successfully dumped storm_widgets.txt and res_widgets.txt")
