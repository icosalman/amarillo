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

# In Snippet #5, let's inject at priority 0:
# <style id="kill-anti-fouc-blocker">html { visibility: visible !important; opacity: 1 !important; }</style>
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5", headers=headers)
with urllib.request.urlopen(req) as resp:
    s5 = json.loads(resp.read().decode())
    code5 = s5.get("code", "")

print("Current Snippet 5 length:", len(code5))

# Check where <style id="instant-mobile-lcp-critical"> is
if "kill-anti-fouc-blocker" not in code5:
    code5 = """// Force HTML Visibility Immediate Paint (Bypasses WPSpeed anti-FOUC delay)
add_action('wp_head', function () {
    ?>
    <style id="kill-anti-fouc-blocker">
    html { visibility: visible !important; opacity: 1 !important; }
    </style>
    <?php
}, -9999);
""" + code5

    req_update = urllib.request.Request(
        "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
        data=json.dumps({"code": code5}).encode("utf-8"),
        headers=headers,
        method="PUT"
    )
    with urllib.request.urlopen(req_update) as resp:
        print("Updated snippet 5 with kill-anti-fouc-blocker!")
else:
    print("Already in snippet 5.")
