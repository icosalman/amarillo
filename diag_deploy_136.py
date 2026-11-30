import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

u = creds["username"]
p = creds["app_pass"]
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/json"
}

with open("storm_elementor_data_updated.json", "r", encoding="utf-8") as f:
    storm_json = f.read()

storm_b64 = base64.b64encode(storm_json.encode("utf-8")).decode("ascii")

php_code = f'''
add_action('init', function() {{
    if (isset($_GET['do_update_136'])) {{
        $b64 = '{storm_b64}';
        $json_str = base64_decode($b64);
        $len = strlen($json_str);
        
        $res = update_post_meta(136, '_elementor_data', wp_slash($json_str));
        
        $p = get_post(136);
        $title = $p ? $p->post_title : 'NOT FOUND';
        
        $new_meta = get_post_meta(136, '_elementor_data', true);
        $has_wait = strpos($new_meta, "Don't Wait") !== false;
        
        if (class_exists('\\\\Elementor\\\\Plugin')) {{
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }}
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
            \\\\LiteSpeed\\\\Purge::purge_all();
        }}
        
        header('Content-Type: text/plain; charset=utf-8');
        echo "PAGE: $title (ID: 136)\\n";
        echo "JSON LEN: $len\\n";
        echo "UPDATE RES: " . var_export($res, true) . "\\n";
        echo "HAS DONT WAIT: " . var_export($has_wait, true) . "\\n";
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
with urllib.request.urlopen(req) as resp:
    print("Snippet 16 updated & activated:", resp.getcode())

req_test = urllib.request.Request("https://amarilloroofingcontractor.com/?do_update_136=1", headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req_test) as resp:
        raw = resp.read()
        print("Response body:\n", raw.decode('utf-8', errors='replace').encode('ascii', errors='replace').decode('ascii'))
except Exception as e:
    print("Error during request:", e)

req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_deact) as resp:
    print("Snippet 16 deactivated.")
