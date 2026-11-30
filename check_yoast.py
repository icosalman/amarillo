import urllib.request, json, base64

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

# Check Yoast settings or robots.txt
# Check if there is a physical robots.txt file in WordPress root, or if it is generated dynamically by WordPress
# In WordPress, robots_txt filter hook can completely override robots.txt!
print("Testing robots.txt filter via code snippet...")
