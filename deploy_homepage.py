import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

b64_auth = base64.b64encode(f"{creds['username']}:{creds['app_pass']}".encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/json"
}

with open("page_104_meta_updated.json", "r", encoding="utf-8") as f:
    meta_json = f.read()

# Make sure it's valid JSON
# The trick requires it to be base64 encoded so we don't have quote escaping issues in PHP
meta_b64 = base64.b64encode(meta_json.encode("utf-8")).decode("ascii")

php_code = f'''
add_action('init', function() {{
    if (isset($_GET['do_update_104'])) {{
        $b64 = '{meta_b64}';
        $json_str = base64_decode($b64);
        
        $res = update_post_meta(104, '_elementor_data', wp_slash($json_str));
        
        if (class_exists('\\\\Elementor\\\\Plugin')) {{
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
            \\\\LiteSpeed\\\\Purge::purge_all();
        }}
        
        header('Content-Type: text/plain; charset=utf-8');
        echo "UPDATE RES for 104: " . var_export($res, true) . "\\n";
        exit;
    }}
}});
'''

req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": php_code.strip(), "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
try:
    with urllib.request.urlopen(req) as resp:
        print("Snippet updated:", resp.getcode())
except Exception as e:
    print("Failed to update snippet:", e)

# Execute the update
req_test = urllib.request.Request("https://amarilloroofingcontractor.com/?do_update_104=1", headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req_test) as resp:
        print("Update response:\n", resp.read().decode('utf-8'))
except Exception as e:
    print("Failed to run update:", e)

# Deactivate snippet
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
try:
    with urllib.request.urlopen(req_deact) as resp:
        print("Snippet deactivated.")
except:
    pass
