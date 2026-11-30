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

# Inspect wpspeed plugin details
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/plugins/wpspeed/wpspeed", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        p = json.loads(resp.read().decode())
        print("WPSpeed Plugin Info:", {
            "name": p.get("name"),
            "plugin_uri": p.get("plugin_uri"),
            "version": p.get("version"),
            "description": p.get("description", {}).get("raw", "")[:100]
        })
except Exception as e:
    print("Error:", e)
