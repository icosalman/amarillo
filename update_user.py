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

update_payload = {
    "name": "Amarillo Roofing Contractor",
    "nickname": "Amarillo Roofing Contractor"
}

req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/wp/v2/users/1",
    data=json.dumps(update_payload).encode("utf-8"),
    headers=headers,
    method="POST"
)

try:
    with urllib.request.urlopen(req) as resp:
        res = json.loads(resp.read().decode())
        print("Updated User 1 name to:", res.get("name"))
except Exception as e:
    print("Error updating user:", e)
