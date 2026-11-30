import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

username = creds["username"]
app_pass = creds["app_pass"]
auth_str = f"{username}:{app_pass}"
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}",
    "Content-Type": "application/json"
}

# 1. Read updated Elementor data for Storm Damage (Page 136)
with open("storm_elementor_data_updated.json", "r", encoding="utf-8") as f:
    storm_json = f.read()

# 2. Read updated Elementor data for Residential Roofing (Page 220)
with open("res_elementor_data_updated.json", "r", encoding="utf-8") as f:
    res_json = f.read()

print(f"Read Storm JSON ({len(storm_json)} chars) and Res JSON ({len(res_json)} chars).")

storm_b64 = base64.b64encode(storm_json.encode("utf-8")).decode("ascii")
res_b64 = base64.b64encode(res_json.encode("utf-8")).decode("ascii")

php_deploy_code = f'''
$storm_b64 = '{storm_b64}';
$res_b64 = '{res_b64}';

$storm_json = base64_decode($storm_b64);
$res_json = base64_decode($res_b64);

if (!empty($storm_json)) {{
    update_metadata('post', 136, '_elementor_data', wp_slash($storm_json));
}}

if (!empty($res_json)) {{
    update_metadata('post', 220, '_elementor_data', wp_slash($res_json));
}}

// Clear Elementor CSS cache
if (class_exists('\\\\Elementor\\\\Plugin')) {{
    \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
}}

// Clear LiteSpeed cache
if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
    \\\\LiteSpeed\\\\Purge::purge_all();
}}
'''

print("Step 1: Uploading page data updater to Snippet #16...")
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": php_deploy_code.strip(), "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)

with urllib.request.urlopen(req) as resp:
    res = json.loads(resp.read().decode())
    print("Snippet #16 activated.")

# Trigger execution by requesting the homepage
print("Step 2: Triggering execution via HTTP request...")
req_visit = urllib.request.Request("https://amarilloroofingcontractor.com/?deploy_trigger=service_pages", headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req_visit) as v:
        print("Deploy trigger executed successfully:", v.getcode())
except Exception as e:
    print("Deploy trigger response:", e)

# Deactivate snippet #16 immediately
print("Step 3: Deactivating Snippet #16...")
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_deact) as resp:
    print("Snippet #16 deactivated safely.")

# Step 4: Update Snippet #5 with the new schema & SEO fixer code
print("Step 4: Updating Snippet #5 with new Schema & CRO rules...")
with open("amarillo-seo-fixer.php", "r", encoding="utf-8") as f:
    snippet_5_code = f.read()

# Remove opening <?php tag if Code Snippets requires pure body, or keep it depending on snippet 5 requirement
# Let's check how Snippet 5 is formatted in snippet_5_backup.json
with open("snippet_5_backup.json", "r", encoding="utf-8") as f:
    s5_orig = json.load(f)

# If orig starts with add_action or <?php:
# In snippet_5_backup.json: "add_action( 'wp_head', function () {..." (no <?php tag)
s5_clean_code = snippet_5_code
if s5_clean_code.startswith("<?php"):
    s5_clean_code = s5_clean_code[len("<?php"):].strip()

req_s5 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
    data=json.dumps({
        "code": s5_clean_code,
        "name": "Master Technical SEO, Schema, Redirects & CRO Fixer",
        "active": True
    }).encode("utf-8"),
    headers=headers,
    method="PUT"
)

with urllib.request.urlopen(req_s5) as resp:
    s5_resp = json.loads(resp.read().decode())
    print(f"Snippet #5 updated successfully! Active: {s5_resp.get('active')}")

# Step 5: Force purge LiteSpeed cache again
print("Step 5: Purging all cache via Snippet #16...")
purge_php = '''
if (class_exists('\\\\LiteSpeed\\\\Purge')) {
    \\\\LiteSpeed\\\\Purge::purge_all();
}
'''
req_purge = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": purge_php.strip(), "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_purge) as resp:
    pass

urllib.request.urlopen(urllib.request.Request("https://amarilloroofingcontractor.com/?purge_all=1", headers={"User-Agent": "Mozilla/5.0"}))

# Deactivate Snippet #16
req_deact2 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_deact2) as resp:
    print("Snippet #16 deactivated. Deployment complete!")
