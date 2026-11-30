import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

username = creds["username"]
app_pass = creds["app_pass"]
auth_str = f"{username}:{app_pass}"
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}"
}

req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/8", headers=headers)
with urllib.request.urlopen(req) as resp:
    s = json.loads(resp.read().decode())
    print("Snippet 8 name:", s.get("name"))
    print("Snippet 8 active:", s.get("active"))
    print("Snippet 8 scope:", s.get("scope"))
    code = s.get("code", "")
    print("Contains isDesktop:", "isDesktop" in code)
    print("Contains Mobile Instant LCP:", "Mobile Instant LCP" in code)
