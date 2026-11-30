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

# 1. Update Snippet #5 with the master SEO fixer code
print("Step 1: Updating Snippet #5 with all Service Schemas...")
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
    print("Snippet #5 updated. Active:", ret_s5.get("active"), "Error:", ret_s5.get("code_error"))

# 2. Fetch Snippet 6 original code
req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

# 3. Read updated elementor data
with open("comm_elementor_data_updated.json", "r", encoding="utf-8") as f:
    comm_json = f.read()

with open("gutter_elementor_data_updated.json", "r", encoding="utf-8") as f:
    gutter_json = f.read()

comm_b64 = base64.b64encode(comm_json.encode("utf-8")).decode("ascii")
gutter_b64 = base64.b64encode(gutter_json.encode("utf-8")).decode("ascii")

deploy_hook = f'''
add_action('init', function() {{
    if (isset($_GET['deploy_comm_gutter_now'])) {{
        $comm_b64 = '{comm_b64}';
        $gutter_b64 = '{gutter_b64}';
        
        $c_json = base64_decode($comm_b64);
        $g_json = base64_decode($gutter_b64);
        
        $res_222 = update_post_meta(222, '_elementor_data', wp_slash($c_json));
        $res_122 = update_post_meta(122, '_elementor_data', wp_slash($g_json));
        
        if (class_exists('Elementor\\Plugin')) {{
            Elementor\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('LiteSpeed\\Purge')) {{
            LiteSpeed\\Purge::purge_all();
        }}
        
        header('Content-Type: text/plain');
        echo "COMMERCIAL (222): " . var_export($res_222, true) . "\\n";
        echo "GUTTER (122): " . var_export($res_122, true) . "\\n";
        exit;
    }}
}}, 1);
'''

full_code = deploy_hook + s6_orig

print("Step 2: Uploading deploy hook to Snippet #6...")
req_update_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": full_code, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_update_s6) as resp:
    ret_s6 = json.loads(resp.read().decode())
    print("Snippet #6 active:", ret_s6.get("active"), "Error:", ret_s6.get("code_error"))

# Step 3: Trigger deployment
print("Step 3: Triggering deployment via POST request...")
headers_post = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}
req_trigger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?deploy_comm_gutter_now=1",
    data=b"deploy_comm_gutter_now=1",
    headers=headers_post,
    method="POST"
)
try:
    with urllib.request.urlopen(req_trigger) as resp:
        body = resp.read().decode('utf-8', errors='ignore')
        print("DEPLOY RESULTS:\n" + body[:400])
except Exception as e:
    print("Error during trigger:", e)

# Step 4: Restore Snippet 6
print("Step 4: Restoring Snippet #6...")
req_restore_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_restore_s6) as resp:
    print("Snippet #6 restored successfully.")
