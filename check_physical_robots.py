import urllib.request, json, base64, time

creds = json.load(open("auth_credentials.json"))
auth = base64.b64encode(f'{creds["username"]}:{creds["app_pass"]}'.encode()).decode()
h = {"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {auth}", "Content-Type": "application/json"}

# PHP code to check and delete physical robots.txt
php_code = r'''
$robots_file = ABSPATH . 'robots.txt';
$result = array();

if (file_exists($robots_file)) {
    $result['exists'] = true;
    $result['content'] = file_get_contents($robots_file);
    if (unlink($robots_file)) {
        $result['deleted'] = true;
    } else {
        $result['deleted'] = false;
        $result['error'] = 'Could not delete file due to permissions.';
    }
} else {
    $result['exists'] = false;
}

// Write result to a temporary JSON file so we can read it
file_put_contents(ABSPATH . 'robots_check_result.json', json_encode($result));
'''

# We will use snippet 16 for this one-time execution
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": php_code, "active": True}).encode("utf-8"),
    headers=h, method="PUT"
)
try:
    urllib.request.urlopen(req)
    print("Execution snippet activated.")
except urllib.error.HTTPError as e:
    print(f"Error activating snippet: {e.code} {e.read().decode()}")
    exit(1)

# Visit homepage to trigger snippet execution
time.sleep(1)
try:
    urllib.request.urlopen(urllib.request.Request(
        "https://amarilloroofingcontractor.com/?trigger_check=1",
        headers={"User-Agent": "Mozilla/5.0"}
    ))
    print("Site visited (snippet triggered).")
except Exception as e:
    print(f"Trigger visit: {e}")

# Fetch result
time.sleep(2)
try:
    res_req = urllib.request.urlopen(urllib.request.Request(
        "https://amarilloroofingcontractor.com/robots_check_result.json",
        headers={"User-Agent": "Mozilla/5.0", "Cache-Control": "no-cache"}
    ))
    res_data = json.loads(res_req.read().decode())
    print("\n=== ROBOTS.TXT PHYSICAL FILE CHECK ===")
    print(json.dumps(res_data, indent=2))
except Exception as e:
    print(f"Error reading result JSON: {e}")

# Deactivate snippet 16
req_d = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=h, method="PUT"
)
urllib.request.urlopen(req_d)
print("\nSnippet deactivated.")
