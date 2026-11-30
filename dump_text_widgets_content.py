import json

def dump_texts(fpath, outname):
    with open(fpath, 'r', encoding='utf-8') as f:
        d = json.load(f)
    el = json.loads(d['meta']['_elementor_data'])
    
    with open(outname, 'w', encoding='utf-8') as out:
        out.write(f"=== {fpath} ===\n")
        def walk(e):
            wt = e.get('widgetType')
            setts = e.get('settings', {})
            wid = e.get('id')
            if wt in ['text-editor', 'heading', 'icon-box']:
                title = setts.get('title') or setts.get('heading_title') or setts.get('title_text') or ''
                editor = setts.get('editor', '')
                desc = setts.get('description_text', '')
                out.write(f"\n[{wid}] ({wt})\n")
                if title:
                    out.write(f"Title: {title}\n")
                if editor:
                    out.write(f"Editor:\n{editor}\n")
                if desc:
                    out.write(f"Description:\n{desc}\n")
            for c in e.get('elements', []):
                walk(c)
        for s in el:
            walk(s)

dump_texts('storm_page_raw.json', 'storm_texts.txt')
dump_texts('res_page_raw.json', 'res_texts.txt')
print("Successfully dumped texts.")
