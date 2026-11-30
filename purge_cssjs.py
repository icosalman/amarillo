import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

auth_str = f"{creds['username']}:{creds['app_pass']}"
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}",
    "Content-Type": "application/json"
}

purge_code = r'''
if (class_exists('\LiteSpeed\Purge')) {
    \LiteSpeed\Purge::purge_all();
    if (method_exists('\LiteSpeed\Purge', 'purge_cssjs')) {
        \LiteSpeed\Purge::purge_cssjs();
    }
}
if (class_exists('\LiteSpeed\Optimizer')) {
    // clear combined css/js
}
'''

req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": purge_code.strip(), "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req) as resp:
    print("Purge snippet active.")

# trigger purge by hitting site
try:
    with urllib.request.urlopen(urllib.request.Request("https://amarilloroofingcontractor.com/?LSCWP_CTRL=purge_all", headers=headers)) as v:
        print("Purge trigger status:", v.getcode())
except Exception as e:
    print("Purge err:", e)

# deactivate
req_d = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_d) as resp:
    print("Purge snippet deactivated.")
