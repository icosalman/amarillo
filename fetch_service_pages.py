import urllib.request, json, base64, re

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

# 1. Fetch Storm Damage Roofing (Page ID 136)
print("=== Fetching /storm-damage-roofing/ (ID 136) ===")
req_storm = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/136?context=edit", headers=headers)
with urllib.request.urlopen(req_storm) as resp:
    storm_data = json.loads(resp.read().decode())
    with open("storm_page_raw.json", "w", encoding="utf-8") as f:
        json.dump(storm_data, f, indent=2)
    print("Saved storm_page_raw.json. Title:", storm_data.get('title', {}).get('raw'))

# 2. Fetch Residential Roofing (Page ID 220)
print("\n=== Fetching /residential-roofing/ (ID 220) ===")
req_res = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/220?context=edit", headers=headers)
with urllib.request.urlopen(req_res) as resp:
    res_data = json.loads(resp.read().decode())
    with open("res_page_raw.json", "w", encoding="utf-8") as f:
        json.dump(res_data, f, indent=2)
    print("Saved res_page_raw.json. Title:", res_data.get('title', {}).get('raw'))
