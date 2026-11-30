import urllib.request, json, base64

with open('auth_credentials.json', 'r') as f:
    creds = json.load(f)

u = creds['username']
p = creds['app_pass']
headers = {'Authorization': 'Basic ' + base64.b64encode(f"{u}:{p}".encode()).decode()}

req = urllib.request.Request('https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6', headers=headers)
with urllib.request.urlopen(req) as resp:
    s6 = json.loads(resp.read().decode())
    print('Snippet 6 name:', s6.get('name'))
    print('Snippet 6 scope:', s6.get('scope'))
    print('Snippet 6 code:\n', s6.get('code'))
