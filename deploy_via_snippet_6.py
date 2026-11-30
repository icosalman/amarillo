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

# 1. Fetch current Snippet 6 code to restore later
req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_data = json.loads(resp.read().decode())
    s6_original_code = s6_data["code"]

print(f"Fetched original Snippet #6 ({len(s6_original_code)} chars).")

# 2. Read updated JSON data for both pages
with open("storm_elementor_data_updated.json", "r", encoding="utf-8") as f:
    storm_json = f.read()

with open("res_elementor_data_updated.json", "r", encoding="utf-8") as f:
    res_json = f.read()

storm_b64 = base64.b64encode(storm_json.encode("utf-8")).decode("ascii")
res_b64 = base64.b64encode(res_json.encode("utf-8")).decode("ascii")

# 3. Build deploy code
deploy_hook = f'''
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
        echo "=== DEPLOY SUCCESS ===\\n";
        echo "PAGE 136 (Storm): UPDATE=" . var_export($res_136, true) . " | HAS_DONT_WAIT=" . var_export($has_wait_136, true) . "\\n";
        echo "PAGE 220 (Residential): UPDATE=" . var_export($res_220, true) . " | HAS_DONT_WAIT=" . var_export($has_wait_220, true) . "\\n";
        exit;
    }}
}}, 1);

'''

new_s6_code = deploy_hook + s6_original_code

print("Uploading deploy hook to Snippet #6...")
req_update_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": new_s6_code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_update_s6) as resp:
    print("Snippet #6 updated:", resp.getcode())

# 4. Trigger deployment via POST
print("Triggering deployment via POST request...")
headers_post = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}
req_trigger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?do_deploy_both_pages=1",
    data=b"do_deploy_both_pages=1",
    headers=headers_post,
    method="POST"
)

try:
    with urllib.request.urlopen(req_trigger) as resp:
        result_text = resp.read().decode('utf-8', errors='replace').encode('ascii', errors='replace').decode('ascii')
        print("DEPLOYMENT RESULT FROM WORDPRESS:\n" + result_text)
except Exception as e:
    print("Error during trigger:", e)

# 5. Restore Snippet 6 back to original code
print("Restoring Snippet #6 to original state...")
req_restore_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_original_code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_restore_s6) as resp:
    print("Snippet #6 restored successfully:", resp.getcode())
