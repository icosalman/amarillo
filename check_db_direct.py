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

req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

check_hook = '''
add_action('init', function() {
    if (isset($_GET['check_db_direct'])) {
        global $wpdb;
        $row136 = $wpdb->get_row("SELECT meta_value FROM {$wpdb->postmeta} WHERE post_id = 136 AND meta_key = '_elementor_data'");
        $row220 = $wpdb->get_row("SELECT meta_value FROM {$wpdb->postmeta} WHERE post_id = 220 AND meta_key = '_elementor_data'");
        
        $m136 = $row136 ? $row136->meta_value : '';
        $m220 = $row220 ? $row220->meta_value : '';
        
        header('Content-Type: text/plain');
        echo "DB 136 LEN: " . strlen($m136) . "\\n";
        echo "DB 136 HAS DONT WAIT: " . var_export(strpos($m136, "Don't Wait") !== false, true) . "\\n";
        echo "DB 136 HAS DONT WAIL: " . var_export(strpos($m136, "Don't Wail") !== false, true) . "\\n";
        echo "DB 220 LEN: " . strlen($m220) . "\\n";
        echo "DB 220 HAS DONT WAIT: " . var_export(strpos($m220, "Don't Wait") !== false, true) . "\\n";
        echo "DB 220 HAS DONT WAIL: " . var_export(strpos($m220, "Don't Wail") !== false, true) . "\\n";
        exit;
    }
}, 1);
'''

req_update = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": check_hook + s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_update) as resp:
    pass

req_test = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?check_db_direct=1",
    data=b"check_db_direct=1",
    headers={"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {b64_auth}", "Content-Type": "application/x-www-form-urlencoded"},
    method="POST"
)
try:
    with urllib.request.urlopen(req_test) as resp:
        print("DIRECT DB CHECK OUTPUT:\n" + resp.read().decode('utf-8', errors='ignore'))
except Exception as e:
    print("Error:", e)

# Restore s6
req_restore = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_restore) as resp:
    pass
