import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {'User-Agent': 'Mozilla/5.0', 'Authorization': f'Basic {b64_auth}'}

for pid in [4856, 4860]:
    req = urllib.request.Request(f'https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/{pid}?context=edit', headers=headers)
    with urllib.request.urlopen(req) as resp:
        page = json.loads(resp.read().decode())
        meta = page.get('meta', {})
        el_data = meta.get('_elementor_data')
        print(f"Page {pid}: _elementor_data type={type(el_data)}, val={repr(el_data)[:100]}")
