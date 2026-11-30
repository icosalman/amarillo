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
$storm_b64 = '{storm_b64}';
$storm_json = base64_decode($storm_b64);
if (!empty($storm_json)) {{
    update_post_meta(136, '_elementor_data', wp_slash($storm_json));
    if (class_exists('\\\\Elementor\\\\Plugin')) {{
        \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
    }}
    if (class_exists('\\\\LiteSpeed\\\\Purge')) {{
        \\\\LiteSpeed\\\\Purge::purge_all();
    }}
}}
'''

print("Updating snippet 16 with scope: global...")
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": php_code.strip(), "active": True, "scope": "global"}).encode("utf-8"),
    headers=headers,
    method="PUT"
)

with urllib.request.urlopen(req) as resp:
    print("Snippet #16 updated:", resp.getcode())

# Trigger execution via authenticated request to wp-admin/admin-ajax.php
print("Triggering via wp-admin/admin-ajax.php...")
req_trigger = urllib.request.Request("https://amarilloroofingcontractor.com/wp-admin/admin-ajax.php?action=ping", headers={
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}"
})
try:
    with urllib.request.urlopen(req_trigger) as resp:
        print("Trigger resp:", resp.getcode())
except Exception as e:
    print("Trigger error:", e)

# Deactivate Snippet 16
req_deact = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=headers,
    method="PUT"
)
with urllib.request.urlopen(req_deact) as resp:
    print("Deactivated snippet 16.")

# Check Page 136 live meta now
req_check = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/136?context=edit", headers=headers)
with urllib.request.urlopen(req_check) as resp:
    d = json.loads(resp.read().decode())
    meta_str = d.get("meta", {}).get("_elementor_data", "")
    print("Page 136 length:", len(meta_str))
    print("Page 136 has Don't Wait:", "Don't Wait" in meta_str)
    print("Page 136 has Don't Wail:", "Don't Wail" in meta_str)
    print("Page 136 has #lead-form:", "#lead-form" in meta_str)
