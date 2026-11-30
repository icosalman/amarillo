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

# Read updated json
with open("homepage_elementor_data_updated.json", "r", encoding="utf-8") as f:
    updated_json = f.read()

print(f"Read updated elementor data ({len(updated_json)} chars).")

# We will put the update code into snippet #16 and activate it
# To pass the json safely, we can base64 encode the json string inside the PHP code
json_b64 = base64.b64encode(updated_json.encode("utf-8")).decode("ascii")

php_deploy_code = f'''
$b64 = '{json_b64}';
$json_str = base64_decode($b64);
if (!empty($json_str)) {{
    // 1. Update _elementor_data postmeta
    update_metadata('post', 104, '_elementor_data', wp_slash($json_str));
    
    // 2. Clear Elementor CSS cache
    if (class_exists('\\Elementor\\Plugin')) {{
        \\Elementor\\Plugin::$instance->files_manager->clear_cache();
    }}
    
    // 3. Clear LiteSpeed cache
    if (class_exists('\\LiteSpeed\\Purge')) {{
        \\LiteSpeed\\Purge::purge_all();
    }}
}}
'''

print("Uploading deploy code to Snippet #16...")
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
print("Triggering execution via HTTP request...")
req_visit = urllib.request.Request("https://amarilloroofingcontractor.com/?deploy_trigger=1", headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req_visit) as v:
        print("Deploy trigger executed successfully:", v.getcode())
except Exception as e:
    print("Deploy trigger response:", e)

# Deactivate snippet #16 immediately
print("Deactivating Snippet #16...")
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_deact) as resp:
    print("Snippet #16 deactivated safely.")
