import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

auth_str = creds["username"] + ":" + creds["app_pass"]
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": "Basic " + auth_b64
}

req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/plugins?status=active", headers=headers)
with urllib.request.urlopen(req) as resp:
    plugins = json.loads(resp.read().decode())
    print("Active plugins list:")
    for p in plugins:
        print(" ", p.get("plugin"), "->", p.get("name"))
