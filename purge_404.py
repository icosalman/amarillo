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

# In snippet #16, update code to purge all including 404s
purge_code = r'''
if (class_exists('\LiteSpeed\Purge')) {
    \LiteSpeed\Purge::purge_all();
    \LiteSpeed\Purge::purge_url(home_url('/gutter-downspout/'));
}
'''
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": purge_code.strip(), "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req) as resp:
    print("Snippet 16 updated and activated.")

# hit the site with a purge header
req_visit = urllib.request.Request("https://amarilloroofingcontractor.com/gutter-downspout/?purge=1", headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req_visit) as v:
        print("Visited with purge:", v.getcode(), v.geturl())
except Exception as e:
    print("Purge visit:", e)

# deactivate snippet 16
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_deact) as resp:
    print("Snippet 16 deactivated.")
