import urllib.request, json, base64

creds = json.load(open("auth_credentials.json"))
auth = base64.b64encode(f'{creds["username"]}:{creds["app_pass"]}'.encode()).decode()
h = {"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {auth}", "Content-Type": "application/json"}

# PHP code to generate a static robots.txt file in the root
php_code = r'''
$robots_file = ABSPATH . 'robots.txt';

$robots_content = "# Robots.txt for https://amarilloroofingcontractor.com\n";
$robots_content .= "# Managed by Antigravity SEO Specialist (Static File)\n\n";
$robots_content .= "User-agent: *\n";
$robots_content .= "Disallow: /wp-admin/\n";
$robots_content .= "Allow: /wp-admin/admin-ajax.php\n";
$robots_content .= "Disallow: /wp-includes/\n";
$robots_content .= "Disallow: /xmlrpc.php\n";
$robots_content .= "Disallow: /wp-json/wp/v2/users\n";
$robots_content .= "Disallow: /?s=\n";
$robots_content .= "Disallow: /search/\n";
$robots_content .= "Disallow: /cart/\n";
$robots_content .= "Disallow: /checkout/\n";
$robots_content .= "Disallow: /*?replytocom\n";
$robots_content .= "Disallow: /wp-login.php\n\n";
$robots_content .= "# Sitemaps\n";
$robots_content .= "Sitemap: https://amarilloroofingcontractor.com/sitemap_index.xml\n";
$robots_content .= "Sitemap: https://amarilloroofingcontractor.com/post-sitemap.xml\n";
$robots_content .= "Sitemap: https://amarilloroofingcontractor.com/page-sitemap.xml\n";

$result = file_put_contents($robots_file, $robots_content);

if ($result !== false) {
    echo "Successfully created static robots.txt file ($result bytes).";
} else {
    echo "Failed to create robots.txt. Check directory permissions.";
}
'''

# Update snippet #16 to run this code
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": php_code, "active": True}).encode("utf-8"),
    headers=h, method="PUT"
)
try:
    urllib.request.urlopen(req)
    print("Static file snippet activated.")
except Exception as e:
    print(f"Error activating snippet: {e}")
    exit(1)

# Visit homepage to trigger snippet execution
import time
time.sleep(1)
try:
    urllib.request.urlopen(urllib.request.Request(
        "https://amarilloroofingcontractor.com/?trigger_static_robots=1",
        headers={"User-Agent": "Mozilla/5.0"}
    ))
    print("Site visited (snippet triggered).")
except Exception as e:
    print(f"Trigger visit: {e}")

# Deactivate snippet 16
time.sleep(1)
req_d = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": False}).encode("utf-8"),
    headers=h, method="PUT"
)
urllib.request.urlopen(req_d)

# Verify robots.txt again
time.sleep(2)
try:
    r = urllib.request.urlopen(urllib.request.Request(
        "https://amarilloroofingcontractor.com/robots.txt",
        headers={"User-Agent": "Mozilla/5.0", "Cache-Control": "no-cache"}
    ))
    print("\n=== ROBOTS.TXT (STATIC FILE) ===")
    print(r.read().decode())
    print("Headers:")
    print(r.info())
except Exception as e:
    print(f"Verify error: {e}")
