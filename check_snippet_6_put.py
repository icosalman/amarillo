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

with open("res_elementor_data_updated.json", "r", encoding="utf-8") as f:
    res_json = f.read()

res_b64 = base64.b64encode(res_json.encode("utf-8")).decode("ascii")

req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

code = f'''
add_action('init', function() {{
    if (isset($_GET['update_page_220_now'])) {{
        $b64 = '{res_b64}';
        $json_str = base64_decode($b64);
        update_post_meta(220, '_elementor_data', wp_slash($json_str));
        if (class_exists('\\\\Elementor\\\\Plugin')) {{
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
            \\\\LiteSpeed\\\\Purge::purge_all();
        }}
        header('Content-Type: text/plain');
        echo "PAGE 220 UPDATED SUCCESSFULLY!";
        exit;
    }}
}}, 1);
''' + s6_orig

req_update = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)

with urllib.request.urlopen(req_update) as resp:
    ret = json.loads(resp.read().decode())
    print("Code Snippets response:")
    print("  Active:", ret.get("active"))
    print("  Code Error:", ret.get("code_error"))
    print("  Code Error Trace:", ret.get("code_error_trace"))

if ret.get("active") and not ret.get("code_error"):
    print("Triggering update for 220...")
    req_trigger = urllib.request.Request(
        "https://amarilloroofingcontractor.com/?update_page_220_now=1",
        data=b"update_page_220_now=1",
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
