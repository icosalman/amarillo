import urllib.request, json, base64

app_pass = "RKWO 2NfX YHHM VZw2 FBMc G36i".replace(" ", "")

# First check public users endpoint
users_url = "https://amarilloroofingcontractor.com/wp-json/wp/v2/users"
req = urllib.request.Request(users_url, headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req) as resp:
        users = json.loads(resp.read().decode())
        print("Found public users:", [(u.get("id"), u.get("name"), u.get("slug")) for u in users])
except Exception as e:
    print("Public users endpoint error:", e)
    users = []

candidates = [u.get("slug") for u in users] + [u.get("name") for u in users] + ["admin", "amarilo", "amarillo", "Amarillo", "Amarilo"]
candidates = list(dict.fromkeys(candidates))

print("Testing authentication with candidate usernames...")
for username in candidates:
    if not username: continue
    auth_str = f"{username}:{app_pass}"
    auth_b64 = base64.b64encode(auth_str.encode()).decode()
    test_url = "https://amarilloroofingcontractor.com/wp-json/wp/v2/users/me"
    test_req = urllib.request.Request(test_url, headers={
        "User-Agent": "Mozilla/5.0",
        "Authorization": f"Basic {auth_b64}"
    })
    try:
        with urllib.request.urlopen(test_req) as resp:
            data = json.loads(resp.read().decode())
            print(f"SUCCESS! Logged in as: {data.get('name')} (Username: {username}, ID: {data.get('id')}, Roles: {data.get('roles')})")
            with open("auth_credentials.json", "w") as f:
                json.dump({"username": username, "app_pass": app_pass, "roles": data.get("roles")}, f)
            break
    except urllib.error.HTTPError as e:
        print(f"Failed for username '{username}': HTTP {e.code}")
    except Exception as e:
        print(f"Error for '{username}': {e}")
