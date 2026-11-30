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

# Run a snippet to check wpspeed options in WordPress
check_code = r'''
global $wpdb;
$options = $wpdb->get_results("SELECT option_name, option_value FROM {$wpdb->options} WHERE option_name LIKE '%wpspeed%' OR option_name LIKE '%autoptimize%' LIMIT 20");
echo json_encode($options);
'''

req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": check_code.strip(), "active": True}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req) as resp:
    print("Check snippet 16 active.")

try:
    with urllib.request.urlopen(urllib.request.Request("https://amarilloroofingcontractor.com/?check_opts=1", headers=headers)) as v:
        content = v.read().decode('utf-8', errors='ignore')
        # find json
        idx = content.find('[{"option_name"')
        if idx != -1:
            end_idx = content.find(']', idx)
            print("Options found:\n", content[idx:end_idx+1])
        else:
            print("Output sample:", content[:300])
except Exception as e:
    print("Check err:", e)

# deactivate
req_d = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_d) as resp:
    print("Snippet 16 deactivated.")
