import json, re

def get_answers(filename, widget_ids):
    with open(filename, 'r', encoding='utf-8') as f:
        d = json.load(f)
    el = json.loads(d['meta']['_elementor_data'])
    res = {}
    def walk(e):
        wid = e.get('id')
        if wid in widget_ids:
            ed = e.get('settings', {}).get('editor', '')
            clean = ' '.join(re.sub(r'<[^>]+>', ' ', ed).split())
            res[wid] = clean
        for c in e.get('elements', []):
            walk(c)
    for s in el:
        walk(s)
    return res

print("Commercial FAQ answers:")
comm_ans = get_answers('comm_page_raw.json', ['89532af', '9cf5a00', '990942a'])
for k, v in comm_ans.items():
    print(f"[{k}]: {v}\n")

print("\nGutter FAQ answers:")
gutter_ans = get_answers('gutter_page_raw.json', ['d164e87', '7ef4ce9', 'e99844c', '4e54ee6', '7e10136', 'e82f23f'])
for k, v in gutter_ans.items():
    print(f"[{k}]: {v}\n")
