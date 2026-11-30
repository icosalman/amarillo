import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
headers = {'Authorization': 'Basic ' + base64.b64encode(f"{u}:{p}".encode()).decode()}

req = urllib.request.Request('https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets', headers=headers)
with urllib.request.urlopen(req) as resp:
    snippets = json.loads(resp.read().decode())
    print(f"Total snippets: {len(snippets)}")
    for s in snippets:
        print(f"[{s.get('id')}] {s.get('name')} | scope: {s.get('scope')} | active: {s.get('active')}")
