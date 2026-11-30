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

with open("snippet_8_optimized.txt", "r", encoding="utf-8") as f:
    optimized_code = f.read()

# Update snippet #8 via PUT
payload = {
    "code": optimized_code.strip()
}

req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/8",
    data=json.dumps(payload).encode("utf-8"),
    headers=headers,
    method="PUT"
)

try:
    with urllib.request.urlopen(req) as resp:
        res = json.loads(resp.read().decode())
        print(f"Snippet #8 updated successfully! Active: {res.get('active')}")
except Exception as e:
    print("Error updating snippet #8:", e)

# Purge cache via Snippet #16
print("Triggering LiteSpeed cache purge...")
purge_code = r'''
if (class_exists('\LiteSpeed\Purge')) {
    \LiteSpeed\Purge::purge_all();
}
'''
req_p = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": purge_code.strip(), "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_p) as resp:
    print("Snippet #16 activated.")

# hit site to execute purge
try:
    with urllib.request.urlopen(urllib.request.Request("https://amarilloroofingcontractor.com/?purge=lcp", headers={"User-Agent": "Mozilla/5.0"})) as v:
        print("Purge executed:", v.getcode())
except Exception as e:
    print("Purge visit:", e)

# deactivate snippet #16
req_d = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_d) as resp:
    print("Snippet #16 deactivated.")
