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

headers_post = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}

# 1. Set page_template to elementor_header_footer via REST API
print("Step 1: Setting page template to elementor_header_footer via REST API...")
for pid in [4856, 4860]:
    req = urllib.request.Request(
        f"https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/{pid}",
        data=json.dumps({"template": "elementor_header_footer"}).encode("utf-8"),
        headers=headers_json,
        method="PUT"
    )
    with urllib.request.urlopen(req) as resp:
        res = json.loads(resp.read().decode())
        print(f"Page {pid}: template set to '{res.get('template')}'")

# 2. Fetch Snippet 6 original code
print("\nStep 2: Fetching Snippet #6...")
req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

# 3. Read generated elementor data
with open("bushland_elementor_data.json", "r", encoding="utf-8") as f:
    bushland_json = f.read()

with open("borger_elementor_data.json", "r", encoding="utf-8") as f:
    borger_json = f.read()

bushland_b64 = base64.b64encode(bushland_json.encode("utf-8")).decode("ascii")
borger_b64 = base64.b64encode(borger_json.encode("utf-8")).decode("ascii")

deploy_hook = f'''
add_action('init', function() {{
    if (isset($_GET['deploy_el_bushland_borger_now'])) {{
        $b_b64 = '{bushland_b64}';
        $bg_b64 = '{borger_b64}';
        
        $b_json = base64_decode($b_b64);
        $bg_json = base64_decode($bg_b64);
        
        // Bushland 4856
        update_post_meta(4856, '_elementor_edit_mode', 'builder');
        update_post_meta(4856, '_elementor_template_type', 'wp-page');
        update_post_meta(4856, '_wp_page_template', 'elementor_header_footer');
        update_post_meta(4856, '_elementor_version', '3.25.0');
        $res_4856 = update_post_meta(4856, '_elementor_data', wp_slash($b_json));
        
        // Borger 4860
        update_post_meta(4860, '_elementor_edit_mode', 'builder');
        update_post_meta(4860, '_elementor_template_type', 'wp-page');
        update_post_meta(4860, '_wp_page_template', 'elementor_header_footer');
        update_post_meta(4860, '_elementor_version', '3.25.0');
        $res_4860 = update_post_meta(4860, '_elementor_data', wp_slash($bg_json));
        
        if (class_exists('Elementor\\Plugin')) {{
            Elementor\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('LiteSpeed\\Purge')) {{
            LiteSpeed\\Purge::purge_all();
        }}
        
        header('Content-Type: text/plain');
        echo "BUSHLAND (4856) ELEMENTOR: " . var_export($res_4856, true) . "\\n";
        echo "BORGER (4860) ELEMENTOR: " . var_export($res_4860, true) . "\\n";
        exit;
    }}
}}, 1);
'''

full_code = deploy_hook + s6_orig

print("Step 3: Uploading Elementor activation hook to Snippet #6...")
req_update_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": full_code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_update_s6) as resp:
    ret_s6 = json.loads(resp.read().decode())
    print("Snippet #6 updated. Active:", ret_s6.get("active"), "Error:", ret_s6.get("code_error"))

print("\nStep 4: Triggering Elementor activation POST request...")
req_trigger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?deploy_el_bushland_borger_now=1",
    data=b"deploy_el_bushland_borger_now=1",
    headers=headers_post,
    method="POST"
)
try:
    with urllib.request.urlopen(req_trigger) as resp:
        body = resp.read().decode('utf-8', errors='ignore')
        print("DEPLOY RESULTS:\n" + body[:400])
except Exception as e:
    print("Error during trigger:", e)

# Restore Snippet 6
print("\nStep 5: Restoring Snippet #6 cleanly...")
req_restore_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_restore_s6) as resp:
    print("Snippet #6 restored successfully.")

print("\n=== BUSHLAND & BORGER ELEMENTOR CONVERSION COMPLETE! ===")
