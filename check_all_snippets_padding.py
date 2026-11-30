import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {'User-Agent': 'Mozilla/5.0', 'Authorization': f'Basic {b64_auth}'}

req = urllib.request.Request('https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets', headers=headers)
with urllib.request.urlopen(req) as resp:
    snippets = json.loads(resp.read().decode())
    for s in snippets:
        if s['active']:
            code = s['code']
            for line in code.split('\n'):
                if 'padding' in line.lower() and ('!important' in line or '70' in line or 'section' in line.lower()):
                    print(f"Snippet #{s['id']} ({s['name'][:30]}): {line.strip()[:100]}")
