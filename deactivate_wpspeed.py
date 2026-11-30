import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

auth_str = creds["username"] + ":" + creds["app_pass"]
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": "Basic " + auth_b64,
    "Content-Type": "application/json"
}

# Deactivate wpspeed
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/wp/v2/plugins/wpspeed/wpspeed",
    data=json.dumps({"status": "inactive"}).encode("utf-8"),
    headers=headers,
    method="POST"
)

try:
    with urllib.request.urlopen(req) as resp:
        res = json.loads(resp.read().decode())
        print(f"Plugin wpspeed status changed to: {res.get('status')}")
except Exception as e:
    print("Error deactivating wpspeed:", e)
