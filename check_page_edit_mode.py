import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {'User-Agent': 'Mozilla/5.0', 'Authorization': f'Basic {b64_auth}'}

for pid in [4856, 4860, 142]: # 142 is Canyon which is already Elementor
    req = urllib.request.Request(f'https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/{pid}?context=edit', headers=headers)
    with urllib.request.urlopen(req) as resp:
        page = json.loads(resp.read().decode())
        slug = page.get('slug')
        template = page.get('template')
        meta = page.get('meta')
        print(f"Page {pid} ({slug}): template='{template}', meta_keys={list(meta.keys()) if meta else 'None'}")
        if meta and '_elementor_edit_mode' in meta:
            print(f"   _elementor_edit_mode: {meta.get('_elementor_edit_mode')}")
