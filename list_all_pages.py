import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {'User-Agent': 'Mozilla/5.0', 'Authorization': f'Basic {b64_auth}'}

req = urllib.request.Request('https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?per_page=100', headers=headers)
with urllib.request.urlopen(req) as resp:
    pages = json.loads(resp.read().decode())
    print('Total pages:', len(pages))
    for p in pages:
        print(f"ID: {p['id']} | Slug: {p['slug']} | Title: {p['title']['rendered']}")
