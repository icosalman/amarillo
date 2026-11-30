import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

# Read the raw JSON downloaded originally
with open('page_104_meta.json', 'r', encoding='utf-8') as f:
    raw_json = f.read()

# 1. Update H1
raw_json = raw_json.replace(
    'Roofing Contractor in Amarillo TX \u2013 Free Estimates &amp; 24/7 Emergency Response', 
    'Roofing Contractor in Amarillo, TX'
)
raw_json = raw_json.replace(
    'Roofing Contractor in Amarillo TX \\u2013 Free Estimates &amp; 24/7 Emergency Response', 
    'Roofing Contractor in Amarillo, TX'
)

# 2. Add Trust Strip Cells
# Note: we need to match exactly what is in the raw string.
# In the raw JSON, it's probably escaped. Let's try both forms.
trust1 = '<p>\\u2705 Licensed &amp; insured contractors serving Amarillo since day one<\\/p><p>\\u2705 Hail, wind &amp; storm damage specialists<\\/p><p>\\u2705 Most homeowners pay only their deductible<\\/p>'
trust1_new = trust1 + '<p>\\u2705 Workmanship Warranty on all projects<\\/p><p>\\u2705 Flexible Financing options available<\\/p>'

trust2 = '<p>\u2705 Licensed &amp; insured contractors serving Amarillo since day one</p><p>\u2705 Hail, wind &amp; storm damage specialists</p><p>\u2705 Most homeowners pay only their deductible</p>'
trust2_new = trust2 + '<p>\u2705 Workmanship Warranty on all projects</p><p>\u2705 Flexible Financing options available</p>'

raw_json = raw_json.replace(trust1, trust1_new).replace(trust2, trust2_new)

# Save the updated raw json
with open('page_104_meta_updated.json', 'w', encoding='utf-8') as f:
    f.write(raw_json)

# Now deploy
b64_auth = base64.b64encode(f"{creds['username']}:{creds['app_pass']}".encode()).decode()
headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/json"
}

meta_b64 = base64.b64encode(raw_json.encode("utf-8")).decode("ascii")

php_code = f'''
add_action('init', function() {{
    if (isset($_GET['do_update_104_v2'])) {{
        $b64 = '{meta_b64}';
        $json_str = base64_decode($b64);
        
        $res = update_post_meta(104, '_elementor_data', wp_slash($json_str));
        
        if (class_exists('\\\\Elementor\\\\Plugin')) {{
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
            \\\\LiteSpeed\\\\Purge::purge_all();
        }}
        
        echo "OK";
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
urllib.request.urlopen(req)

req_test = urllib.request.Request("https://amarilloroofingcontractor.com/?do_update_104_v2=1", headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req_test) as resp:
        print("Update response:", resp.read().decode('utf-8'))
except Exception as e:
    print("Failed to run update:", e)

req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
try:
    urllib.request.urlopen(req_deact)
except:
    pass

print("Done v2 deploy")
