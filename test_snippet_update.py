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

# Fetch snippet #5 full structure
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        snippet5 = json.loads(resp.read().decode())
        print("Snippet #5 Keys:", list(snippet5.keys()))
        print("Snippet #5 active:", snippet5.get("active"))
        print("Snippet #5 scope:", snippet5.get("scope"))
except Exception as e:
    print("Error fetching snippet 5:", e)
