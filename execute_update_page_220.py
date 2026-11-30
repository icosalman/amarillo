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

# 1. Fetch Snippet 6 original code
req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

# 2. Read res_elementor_data_updated.json
with open("res_elementor_data_updated.json", "r", encoding="utf-8") as f:
    res_json = f.read()

res_b64 = base64.b64encode(res_json.encode("utf-8")).decode("ascii")

# 3. Build hook for 220
update_hook = f'''
add_action('init', function() {{
    if (isset($_GET['update_page_220_now'])) {{
        $b64 = '{res_b64}';
        $json_str = base64_decode($b64);
        
        $res = update_post_meta(220, '_elementor_data', wp_slash($json_str));
        
        global $wpdb;
        $row220 = $wpdb->get_row("SELECT meta_value FROM {{$wpdb->postmeta}} WHERE post_id = 220 AND meta_key = '_elementor_data'");
        $m220 = $row220 ? $row220->meta_value : '';
        
        if (class_exists('\\\\Elementor\\\\Plugin')) {{
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
            \\\\LiteSpeed\\\\Purge::purge_all();
        }}
        
        header('Content-Type: text/plain');
        echo "UPDATE 220 RET: " . var_export($res, true) . "\\n";
        echo "DB 220 LEN: " . strlen($m220) . "\\n";
        echo "DB 220 HAS DONT WAIT: " . var_export(strpos($m220, "Don't Wait") !== false, true) . "\\n";
        echo "DB 220 HAS DONT WAIL: " . var_export(strpos($m220, "Don't Wail") !== false, true) . "\\n";
        exit;
    }}
}}, 1);
'''

req_update = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": update_hook + s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_update) as resp:
    print("Snippet 6 updated with Page 220 hook...")

req_test = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?update_page_220_now=1",
    data=b"update_page_220_now=1",
    headers={"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {b64_auth}", "Content-Type": "application/x-www-form-urlencoded"},
    method="POST"
)
try:
    with urllib.request.urlopen(req_test) as resp:
        print("PAGE 220 UPDATE OUTPUT:\n" + resp.read().decode('utf-8', errors='ignore'))
except Exception as e:
    print("Error:", e)

# Restore s6
req_restore = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_restore) as resp:
    print("Restored snippet 6.")
