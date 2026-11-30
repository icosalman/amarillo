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

req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5", headers=headers)
with urllib.request.urlopen(req) as resp:
    s5 = json.loads(resp.read().decode())
    code5 = s5.get("code", "")

critical_head_code = r'''
// 0. Mobile LCP Sub-1s Speed Accelerator: Preconnects & Instant Critical CSS
add_action('wp_head', function () {
    if (is_front_page()) {
        ?>
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <style id="instant-mobile-lcp-critical">
        @media (max-width: 768px) {
            .hero-drone-video-wrap { display: none !important; }
            .elementor-element-eef2e01 {
                background: radial-gradient(circle at 50% 25%, #182e4e 0%, #0b1320 85%) !important;
                background-image: none !important;
            }
            .elementor-element-eef2e01 h1,
            .elementor-heading-title {
                font-family: 'Poppins', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif !important;
                text-rendering: optimizeSpeed !important;
                font-display: swap !important;
            }
        }
        </style>
        <?php
    }
}, 0);
'''

if "instant-mobile-lcp-critical" not in code5:
    code5 = critical_head_code.strip() + "\n\n" + code5
    req_update = urllib.request.Request(
        "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
        data=json.dumps({"code": code5}).encode("utf-8"),
        headers=headers,
        method="PUT"
    )
    with urllib.request.urlopen(req_update) as resp:
        print("Updated snippet #5 with instant mobile LCP critical CSS & preconnects!")
else:
    print("Already in snippet #5.")
