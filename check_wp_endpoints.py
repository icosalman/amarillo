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

# 1. Test Code Snippets API
print("=== Testing Code Snippets API ===")
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        snippets = json.loads(resp.read().decode())
        print(f"Code Snippets accessible! Total snippets: {len(snippets)}")
        for s in snippets:
            print(f"  ID: {s.get('id')}, Name: '{s.get('name')}', Active: {s.get('active')}")
except Exception as e:
    print("Code Snippets API error:", e)

# 2. Test Plugins API
print("\n=== Testing Plugins API ===")
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/plugins", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        plugins = json.loads(resp.read().decode())
        print(f"Plugins API accessible! Total plugins: {len(plugins)}")
except Exception as e:
    print("Plugins API error:", e)

# 3. Check Homepage details
print("\n=== Checking Homepage in WP API ===")
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?slug=home", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        pages = json.loads(resp.read().decode())
        if not pages:
            # find frontpage ID
            req2 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/settings", headers=headers)
            with urllib.request.urlopen(req2) as resp2:
                settings = json.loads(resp2.read().decode())
                print("Settings frontpage ID:", settings.get("page_on_front"))
                page_id = settings.get("page_on_front")
                req3 = urllib.request.Request(f"https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/{page_id}", headers=headers)
                with urllib.request.urlopen(req3) as resp3:
                    p = json.loads(resp3.read().decode())
                    print(f"Frontpage found: ID={p.get('id')}, Title='{p.get('title', {}).get('rendered')}'")
        else:
            print(f"Found page by slug: ID={pages[0].get('id')}")
except Exception as e:
    print("Settings/Pages error:", e)
