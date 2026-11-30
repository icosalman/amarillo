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

# Let's inspect the LiteSpeed purge endpoint first
# In WordPress with LiteSpeed cache, purge can be triggered via wp-admin or a small code snippet
purge_snippet_id = 16 # we saw snippet 16, 17, 18 named 'Purge Cache'
req = urllib.request.Request(f"https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/{purge_snippet_id}", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        purge_s = json.loads(resp.read().decode())
        print("Purge snippet code:", purge_s.get("code"))
except Exception as e:
    print("Purge snippet error:", e)
