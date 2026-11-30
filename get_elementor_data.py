import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

b64_auth = base64.b64encode(f"{creds['username']}:{creds['app_pass']}".encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/json"
}

php_code = '''
add_action('init', function() {
    if (isset($_GET['get_meta_104'])) {
        $meta = get_post_meta(104, '_elementor_data', true);
        header('Content-Type: application/json; charset=utf-8');
        echo $meta;
        exit;
    }
});
'''

# Update snippet 16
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

# Fetch meta
req_test = urllib.request.Request("https://amarilloroofingcontractor.com/?get_meta_104=1", headers={"User-Agent": "Mozilla/5.0"})
try:
    with urllib.request.urlopen(req_test) as resp:
        meta_json = resp.read().decode('utf-8')
        with open('page_104_meta.json', 'w', encoding='utf-8') as f:
            f.write(meta_json)
        print("Fetched and saved to page_104_meta.json. Length:", len(meta_json))
except Exception as e:
    print("Failed to fetch meta:", e)

# Deactivate snippet
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
try:
    with urllib.request.urlopen(req_deact) as resp:
        pass
except:
    pass
