import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

u, p = creds["username"], creds["app_pass"]
auth_b64 = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}",
    "Content-Type": "application/json"
}

# 1. Fetch Snippet 5
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5", headers=headers)
with urllib.request.urlopen(req) as resp:
    s5 = json.loads(resp.read().decode())

code = s5["code"]

# 2. Add redirects for 404 URLs
target_str = "if ($request_uri === 'service-area') {\n        wp_safe_redirect(home_url('/canyon-tx-roofing/'), 301);\n        exit;\n    }"

new_redirects = """if ($request_uri === 'service-area') {
        wp_safe_redirect(home_url('/canyon-tx-roofing/'), 301);
        exit;
    }
    if ($request_uri === 'roof-ventilation' || strpos($request_uri, 'roof-ventilation') !== false) {
        wp_safe_redirect(home_url('/residential-roofing/'), 301);
        exit;
    }
    if (strpos($_SERVER['REQUEST_URI'], 'wp-content/uploads/*') !== false || strpos($_SERVER['REQUEST_URI'], 'wp-content/uploads/%2A') !== false) {
        wp_safe_redirect(home_url('/'), 301);
        exit;
    }"""

if target_str in code:
    print("Found exact target string in snippet 5!")
    code = code.replace(target_str, new_redirects)
else:
    print("Target string not found directly, searching for gutter-downspout...")
    g_target = "if ($request_uri === 'gutter-downspout' || strpos($request_uri, 'gutter-downspout') !== false) {\n        wp_safe_redirect(home_url('/gutter-installation/'), 301);\n        exit;\n    }"
    code = code.replace(g_target, g_target + """
    if ($request_uri === 'roof-ventilation' || strpos($request_uri, 'roof-ventilation') !== false) {
        wp_safe_redirect(home_url('/residential-roofing/'), 301);
        exit;
    }
    if (strpos($_SERVER['REQUEST_URI'], 'wp-content/uploads/*') !== false || strpos($_SERVER['REQUEST_URI'], 'wp-content/uploads/%2A') !== false) {
        wp_safe_redirect(home_url('/'), 301);
        exit;
    }""")

# 3. Update Snippet 5
update_req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
    data=json.dumps({"code": code, "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)

with urllib.request.urlopen(update_req) as resp:
    res = json.loads(resp.read().decode())
    print("Snippet 5 updated successfully! Active:", res.get("active"))

