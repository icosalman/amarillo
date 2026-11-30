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

with open("storm_elementor_data_updated.json", "r", encoding="utf-8") as f:
    storm_json = f.read()

with open("res_elementor_data_updated.json", "r", encoding="utf-8") as f:
    res_json = f.read()

storm_b64 = base64.b64encode(storm_json.encode("utf-8")).decode("ascii")
res_b64 = base64.b64encode(res_json.encode("utf-8")).decode("ascii")

php_code = f'''
add_action('init', function() {{
    if (isset($_REQUEST['do_deploy_both_pages'])) {{
        $storm_b64 = '{storm_b64}';
        $res_b64 = '{res_b64}';
        
        $storm_json = base64_decode($storm_b64);
        $res_json = base64_decode($res_b64);
        
        $res_136 = update_post_meta(136, '_elementor_data', wp_slash($storm_json));
        $res_220 = update_post_meta(220, '_elementor_data', wp_slash($res_json));
        
        $meta_136 = get_post_meta(136, '_elementor_data', true);
        $has_wait_136 = strpos($meta_136, "Don't Wait") !== false;
        
        $meta_220 = get_post_meta(220, '_elementor_data', true);
        $has_wait_220 = strpos($meta_220, "Don't Wait") !== false;
        
        if (class_exists('\\\\Elementor\\\\Plugin')) {{
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
            \\\\LiteSpeed\\\\Purge::purge_all();
        }}
        
        header('Content-Type: text/plain; charset=utf-8');
        echo "=== DEPLOY SUMMARY ===\\n";
        echo "PAGE 136 (Storm): UPDATE=" . var_export($res_136, true) . " | HAS_DONT_WAIT=" . var_export($has_wait_136, true) . "\\n";
        echo "PAGE 220 (Residential): UPDATE=" . var_export($res_220, true) . " | HAS_DONT_WAIT=" . var_export($has_wait_220, true) . "\\n";
        exit;
    }}
}});
'''

print("Step 1: Uploading and activating Snippet #16...")
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": php_code.strip(), "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req) as resp:
    print("Snippet 16 update code:", resp.getcode())

# Step 2: Trigger execution via POST request
print("Step 2: Triggering execution via POST request...")
headers_post = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}
req_post = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?do_deploy_both_pages=1",
    data=b"do_deploy_both_pages=1",
    headers=headers_post,
    method="POST"
)

try:
    with urllib.request.urlopen(req_post) as resp:
        body = resp.read().decode('utf-8', errors='replace').encode('ascii', errors='replace').decode('ascii')
        print("POST RESPONSE:\n" + body)
except Exception as e:
    print("Trigger error:", e)

# Step 3: Deactivate Snippet 16
print("Step 3: Deactivating Snippet #16...")
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_deact) as resp:
    print("Snippet 16 deactivated.")
