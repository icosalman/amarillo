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

# Snippet #16 is:
# if (class_exists('\LiteSpeed\Purge')) { \LiteSpeed\Purge::purge_all(); }
# Let's activate snippet 16 for a moment to trigger purge_all, then deactivate it!

print("Activating Snippet #16 to purge LiteSpeed cache...")
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
try:
    with urllib.request.urlopen(req) as resp:
        print("Snippet #16 activated (cache purged!).")
        # hit the site to trigger execution
        req_visit = urllib.request.Request("https://amarilloroofingcontractor.com/?purge_trigger=1", headers={"User-Agent": "Mozilla/5.0"})
        with urllib.request.urlopen(req_visit) as v:
            print("Purge trigger request completed:", v.getcode())
except Exception as e:
    print("Purge trigger error:", e)

# Now deactivate snippet #16 so it doesn't purge on every single request
print("Deactivating Snippet #16...")
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
try:
    with urllib.request.urlopen(req_deact) as resp:
        print("Snippet #16 deactivated.")
except Exception as e:
    print("Deactivate error:", e)
