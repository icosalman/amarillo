import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

u = creds["username"]
p = creds["app_pass"]
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers_json = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/json"
}

req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

purge_hook = '''
add_action('init', function() {
    if (isset($_GET['purge_all_caches_now'])) {
        if (class_exists('Elementor\\Plugin')) {
            Elementor\\Plugin::$instance->files_manager->clear_cache();
        }
        if (class_exists('LiteSpeed\\Purge')) {
            LiteSpeed\\Purge::purge_all();
        }
        header('Content-Type: text/plain');
        echo "CACHES PURGED SUCCESSFULLY!";
        exit;
    }
}, 1);
'''

full_code = purge_hook + s6_orig

req_update = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": full_code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)

with urllib.request.urlopen(req_update) as resp:
    ret = json.loads(resp.read().decode())
    print("Purge snippet active:", ret.get("active"))
    print("Purge snippet error:", ret.get("code_error"))

if ret.get("active") and not ret.get("code_error"):
    print("Triggering purge...")
    req_trigger = urllib.request.Request(
        "https://amarilloroofingcontractor.com/?purge_all_caches_now=1",
        data=b"purge_all_caches_now=1",
        headers={"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {b64_auth}", "Content-Type": "application/x-www-form-urlencoded"},
        method="POST"
    )
    with urllib.request.urlopen(req_trigger) as t_resp:
        t_body = t_resp.read().decode('utf-8', errors='ignore')
        print("Trigger response:\n" + t_body[:300])

# Restore
req_restore = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_restore) as resp:
    print("Restored snippet 6.")
