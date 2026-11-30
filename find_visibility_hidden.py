import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

username = creds["username"]
app_pass = creds["app_pass"]
auth_str = f"{username}:{app_pass}"
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}",
    "Content-Type": "application/json"
}

# 1. Check all plugins
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/plugins", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        plugins = json.loads(resp.read().decode())
        print(f"Total plugins: {len(plugins)}")
        for p in plugins:
            print(f"  {p.get('plugin')}: '{p.get('name')}', Status: {p.get('status')}")
except Exception as e:
    print("Plugins error:", e)

# 2. Check all snippets for 'visibility:hidden' or 'wpspeed'
req2 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets", headers=headers)
try:
    with urllib.request.urlopen(req2) as resp:
        snippets = json.loads(resp.read().decode())
        for s in snippets:
            code = s.get("code", "")
            if "visibility" in code or "wpspeed" in code:
                print(f"  Found in Snippet #{s.get('id')}: '{s.get('name')}'")
except Exception as e:
    print("Snippets error:", e)
