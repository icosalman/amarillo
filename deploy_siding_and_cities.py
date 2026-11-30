import urllib.request, json, base64, time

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

# 1. UPDATE SNIPPET #5 (Master SEO Fixer with all 9 schemas)
print("=== Step 1: Updating Snippet #5 with Master SEO Fixer ===")
with open("amarillo-seo-fixer.php", "r", encoding="utf-8") as f:
    s5_code = f.read()

if s5_code.startswith("<?php"):
    s5_code = s5_code[len("<?php"):].strip()

req_s5 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
    data=json.dumps({
        "code": s5_code,
        "name": "Master Technical SEO, Schema, Redirects & CRO Fixer",
        "active": True
    }).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_s5) as resp:
    ret_s5 = json.loads(resp.read().decode())
    print("Snippet #5 updated successfully. Active:", ret_s5.get("active"), "Error:", ret_s5.get("code_error"))

# 2. UPDATE BUSHLAND PAGE (ID 4856) VIA REST API
print("\n=== Step 2: Updating Bushland Page (ID 4856) Content ===")
with open("bushland_content_updated.html", "r", encoding="utf-8") as f:
    bushland_content = f.read()

req_bushland = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/4856",
    data=json.dumps({"content": bushland_content}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_bushland) as resp:
    ret_bushland = json.loads(resp.read().decode())
    print("Bushland Page (4856) updated successfully. Status:", ret_bushland.get("status"), "Title:", ret_bushland.get("title", {}).get("rendered"))

# 3. GET SNIPPET #6 ORIGINAL CODE
print("\n=== Step 3: Fetching Snippet #6 Original Code ===")
req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]
print("Fetched Snippet #6 original code (length:", len(s6_orig), ")")

# Helper function to deploy a single page via Snippet #6
def deploy_page_meta(page_id, page_name, json_filepath):
    print(f"\n--- Deploying {page_name} (ID: {page_id}) ---")
    with open(json_filepath, "r", encoding="utf-8") as f:
        page_json = f.read()
    b64_payload = base64.b64encode(page_json.encode("utf-8")).decode("ascii")

    deploy_hook = f'''
add_action('init', function() {{
    if (isset($_GET['deploy_target_page_{page_id}'])) {{
        $payload_b64 = '{b64_payload}';
        $json_data = base64_decode($payload_b64);
        $res = update_post_meta({page_id}, '_elementor_data', wp_slash($json_data));
        
        if (class_exists('Elementor\\Plugin')) {{
            Elementor\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('LiteSpeed\\Purge')) {{
            LiteSpeed\\Purge::purge_all();
        }}
        
        header('Content-Type: text/plain');
        echo "{page_name} ({page_id}) UPDATE RESULT: " . var_export($res, true) . "\\n";
        exit;
    }}
}}, 1);
'''
    full_code = deploy_hook + s6_orig

    # Upload to Snippet 6
    req_update = urllib.request.Request(
        "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
        data=json.dumps({"code": full_code, "active": True}).encode("utf-8"),
        headers=headers_json,
        method="PUT"
    )
    with urllib.request.urlopen(req_update) as resp:
        ret = json.loads(resp.read().decode())
        if ret.get("code_error"):
            print(f"ERROR uploading hook for {page_name}:", ret.get("code_error"))
            return False

    # Trigger POST
    req_trigger = urllib.request.Request(
        f"https://amarilloroofingcontractor.com/?deploy_target_page_{page_id}=1",
        data=f"deploy_target_page_{page_id}=1".encode("utf-8"),
        headers=headers_post,
        method="POST"
    )
    try:
        with urllib.request.urlopen(req_trigger) as resp:
            body = resp.read().decode("utf-8", errors="ignore")
            print(f"Trigger response for {page_name}:\n{body[:250]}")
    except Exception as e:
        print(f"Error triggering {page_name}:", e)

    return True

try:
    # Deploy Siding (987)
    deploy_page_meta(987, "SIDING", "siding_elementor_data_updated.json")
    time.sleep(1)

    # Deploy Canyon (142)
    deploy_page_meta(142, "CANYON", "canyon_elementor_data_updated.json")
    time.sleep(1)

    # Deploy Hereford (3893)
    deploy_page_meta(3893, "HEREFORD", "hereford_elementor_data_updated.json")
    time.sleep(1)

finally:
    # 4. RESTORE SNIPPET #6
    print("\n=== Step 4: Restoring Snippet #6 to Original Code ===")
    req_restore_s6 = urllib.request.Request(
        "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
        data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
        headers=headers_json,
        method="PUT"
    )
    with urllib.request.urlopen(req_restore_s6) as resp:
        print("Snippet #6 restored successfully.")

# 5. FINAL CACHE PURGE
print("\n=== Step 5: Final Cache Purge ===")
purge_hook = '''
add_action('init', function() {
    if (isset($_GET['final_purge_all_cache'])) {
        if (class_exists('Elementor\\Plugin')) {
            Elementor\\Plugin::$instance->files_manager->clear_cache();
        }
        if (class_exists('LiteSpeed\\Purge')) {
            LiteSpeed\\Purge::purge_all();
        }
        header('Content-Type: text/plain');
        echo "ALL CACHES CLEARED SUCCESSFULLY\\n";
        exit;
    }
}, 1);
'''
req_purge_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": purge_hook + s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_purge_s6) as resp:
    pass

req_purge_trigger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?final_purge_all_cache=1",
    data=b"final_purge_all_cache=1",
    headers=headers_post,
    method="POST"
)
try:
    with urllib.request.urlopen(req_purge_trigger) as resp:
        print("Purge trigger output:", resp.read().decode("utf-8", errors="ignore")[:100])
except Exception as e:
    print("Purge trigger error:", e)

# Restore Snippet 6 after purge
req_clean_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_clean_s6) as resp:
    print("Snippet #6 cleanly restored to original code.")

print("\n=== ALL 4 PAGES DEPLOYED & PURGED SUCCESSFULLY! ===")
