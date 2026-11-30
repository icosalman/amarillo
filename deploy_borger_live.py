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

headers_post = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}

# 1. UPDATE SNIPPET #5
print("=== Step 1: Deploying Updated Snippet #5 (Master SEO Fixer with 10 Schemas) ===")
with open("amarillo-seo-fixer.php", "r", encoding="utf-8") as f:
    s5_code = f.read()

if s5_code.startswith("<?php"):
    s5_code = s5_code[len("<?php"):].strip()

req_s5 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
    data=json.dumps({
        "code": s5_code,
        "name": "Master Technical SEO, Schema, Redirects & CRO Fixer",
        "active": True
    }).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_s5) as resp:
    ret_s5 = json.loads(resp.read().decode())
    print("Snippet #5 updated. Active:", ret_s5.get("active"), "Error:", ret_s5.get("code_error"))

# 2. UPDATE BORGER PAGE (ID 4860)
print("\n=== Step 2: Deploying Borger Page (ID 4860) Content ===")
with open("borger_content_updated.html", "r", encoding="utf-8") as f:
    borger_content = f.read()

req_borger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/4860",
    data=json.dumps({"content": borger_content}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_borger) as resp:
    ret_borger = json.loads(resp.read().decode())
    print("Borger Page (4860) updated. Status:", ret_borger.get("status"), "Title:", ret_borger.get("title", {}).get("rendered"))

# 3. UPDATE BUSHLAND PAGE (ID 4856) WITH BORGER CROSS-LINK
print("\n=== Step 3: Deploying Bushland Page (ID 4856) with Borger Cross-link ===")
with open("bushland_content_updated.html", "r", encoding="utf-8") as f:
    bushland_content = f.read()

req_bushland = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/4856",
    data=json.dumps({"content": bushland_content}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_bushland) as resp:
    ret_bushland = json.loads(resp.read().decode())
    print("Bushland Page (4856) updated. Status:", ret_bushland.get("status"))

# 4. PURGE LITESPEED CACHE VIA SNIPPET 6
print("\n=== Step 4: Purging All Caches ===")
req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

purge_hook = '''
add_action('init', function() {
    if (isset($_GET['purge_borger_cache_now'])) {
        if (class_exists('Elementor\\Plugin')) {
            Elementor\\Plugin::$instance->files_manager->clear_cache();
        }
        if (class_exists('LiteSpeed\\Purge')) {
            LiteSpeed\\Purge::purge_all();
        }
        header('Content-Type: text/plain');
        echo "ALL CACHES CLEARED\\n";
        exit;
    }
}, 1);
'''

req_update_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": purge_hook + s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_update_s6) as resp:
    pass

req_trigger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?purge_borger_cache_now=1",
    data=b"purge_borger_cache_now=1",
    headers=headers_post,
    method="POST"
)
try:
    with urllib.request.urlopen(req_trigger) as resp:
        print("Purge trigger output:", resp.read().decode("utf-8", errors="ignore")[:100])
except Exception as e:
    print("Purge error:", e)

# Clean restore Snippet 6
req_clean_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_clean_s6) as resp:
    print("Snippet #6 restored cleanly.")

print("\n=== BORGER DEPLOYMENT COMPLETE! ===")
