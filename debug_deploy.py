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
    s6_data = json.loads(resp.read().decode())
    s6_original_code = s6_data["code"]

with open("storm_elementor_data_updated.json", "r", encoding="utf-8") as f:
    storm_json = f.read()

storm_b64 = base64.b64encode(storm_json.encode("utf-8")).decode("ascii")

# Let's test just with Page 136 first to see exact error or output
deploy_hook = f'''
add_action('init', function() {{
    if (isset($_REQUEST['test_deploy_debug'])) {{
        $b64 = '{storm_b64}';
        $json_str = base64_decode($b64);
        
        global $wpdb;
        $prev = get_post_meta(136, '_elementor_data', true);
        $res = update_post_meta(136, '_elementor_data', wp_slash($json_str));
        $after = get_post_meta(136, '_elementor_data', true);
        
        header('Content-Type: text/plain; charset=utf-8');
        echo "PREV_LEN=" . strlen($prev) . "\\n";
        echo "NEW_LEN=" . strlen($json_str) . "\\n";
        echo "UPDATE_RET=" . var_export($res, true) . "\\n";
        echo "AFTER_LEN=" . strlen($after) . "\\n";
        echo "HAS_WAIT=" . var_export(strpos($after, "Don't Wait") !== false, true) . "\\n";
        echo "LAST_DB_ERROR=" . $wpdb->last_error . "\\n";
        exit;
    }}
}}, 1);
'''

req_update_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": deploy_hook + s6_original_code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_update_s6) as resp:
    pass

headers_post = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}
req_trigger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?test_deploy_debug=1",
    data=b"test_deploy_debug=1",
    headers=headers_post,
    method="POST"
)

try:
    with urllib.request.urlopen(req_trigger) as resp:
        res_body = resp.read().decode('utf-8', errors='replace')
        with open("debug_result.txt", "w", encoding="utf-8") as out:
            out.write(res_body)
except Exception as e:
    with open("debug_result.txt", "w", encoding="utf-8") as out:
        out.write("ERROR: " + str(e))

# Restore s6
req_restore_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_original_code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_restore_s6) as resp:
    print("Restored snippet 6.")
