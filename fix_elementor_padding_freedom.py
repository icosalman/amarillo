import json, urllib.request, base64

# 1. READ SNIPPET 8
with open("snippet_8_live.txt", "r", encoding="utf-8") as f:
    text = f.read()

start_marker = '    /* ==========================================================================\n       5. GLOBAL SECTION PADDING: 70px TOP & BOTTOM'
end_marker = '    /* Single Post Clean Typography */'

if start_marker not in text or end_marker not in text:
    print("ERROR: markers not found in snippet_8_live.txt!")
    exit(1)

s_idx = text.find(start_marker)
e_idx = text.find(end_marker)

# Replace the forced global section padding with clean single-post formatting only
clean_replacement = '''    /* ==========================================================================
       5. SINGLE POST CONTAINER STYLING (Elementor sections left to native editor)
       ========================================================================== */
    @media (min-width: 1025px) {
        body.single-post main#content,
        body.single main#content {
            padding-top: 50px;
            padding-bottom: 50px;
            max-width: 920px;
            margin: 0 auto;
        }
    }
    @media (max-width: 1024px) {
        body.single-post main#content,
        body.single main#content {
            padding: 30px 20px;
            max-width: 100%;
            margin: 0 auto;
        }
    }

'''

updated_text = text[:s_idx] + clean_replacement + text[e_idx:]

with open("snippet_8_fixed.txt", "w", encoding="utf-8") as f:
    f.write(updated_text)

print("Saved snippet_8_fixed.txt. Now deploying to WordPress Snippet #8...")

# 2. DEPLOY TO SNIPPET #8 VIA REST API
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

req_s8 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/8",
    data=json.dumps({
        "code": updated_text,
        "name": "Header Refined Width, Drone Video Hero & Section Styling",
        "active": True
    }).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)

with urllib.request.urlopen(req_s8) as resp:
    ret_s8 = json.loads(resp.read().decode())
    print("Snippet #8 updated successfully. Active:", ret_s8.get("active"), "Error:", ret_s8.get("code_error"))

# 3. PURGE ALL CACHES VIA SNIPPET #6
print("\nPurging LiteSpeed and Elementor caches...")
req_get_s6 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6", headers=headers_json)
with urllib.request.urlopen(req_get_s6) as resp:
    s6_orig = json.loads(resp.read().decode())["code"]

purge_hook = '''
add_action('init', function() {
    if (isset($_GET['purge_padding_cache_now'])) {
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
    "https://amarilloroofingcontractor.com/?purge_padding_cache_now=1",
    data=b"purge_padding_cache_now=1",
    headers=headers_post,
    method="POST"
)
try:
    with urllib.request.urlopen(req_trigger) as resp:
        print("Purge trigger output:", resp.read().decode("utf-8", errors="ignore")[:100])
except Exception as e:
    print("Purge error:", e)

# Restore Snippet 6 cleanly
req_clean_s6 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/6",
    data=json.dumps({"code": s6_orig, "active": True}).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_clean_s6) as resp:
    print("Snippet #6 cleanly restored to original code.")

print("\n=== SUCCESS: FORCED GLOBAL SECTION PADDING REMOVED! ===")
