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

# Check user display name for ID 1
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/users/1", headers=headers)
try:
    with urllib.request.urlopen(req) as resp:
        u = json.loads(resp.read().decode())
        print("User 1 details:", {"name": u.get("name"), "nickname": u.get("nickname"), "first_name": u.get("first_name")})
except Exception as e:
    print("User fetch error:", e)
