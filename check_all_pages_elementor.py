import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {'User-Agent': 'Mozilla/5.0', 'Authorization': f'Basic {b64_auth}'}

req = urllib.request.Request('https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?per_page=50&context=edit', headers=headers)
with urllib.request.urlopen(req) as resp:
    pages = json.loads(resp.read().decode())
    for p in pages:
        meta = p.get('meta', {})
        pid = p['id']
        slug = p['slug']
        tmpl = p.get('template')
        mode = meta.get('_elementor_edit_mode')
        el_len = len(str(meta.get('_elementor_data', '')))
        print(f"ID: {pid:4d} | Slug: {slug:25s} | Template: {tmpl:25s} | Mode: {str(mode):10s} | ElData: {el_len} chars")
