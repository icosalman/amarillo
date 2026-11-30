import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
headers = {'Authorization': 'Basic ' + base64.b64encode(f"{u}:{p}".encode()).decode()}

req = urllib.request.Request('https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16', headers=headers)
with urllib.request.urlopen(req) as resp:
    s16 = json.loads(resp.read().decode())
    print('Snippet 16 details:')
    for k in ['id', 'name', 'scope', 'active', 'priority', 'code_error']:
        print(f'  {k}: {s16.get(k)}')
    print('Code preview:', s16.get('code')[:200])
