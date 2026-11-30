import urllib.request, json, base64

creds = json.load(open("auth_credentials.json"))
auth = base64.b64encode(f'{creds["username"]}:{creds["app_pass"]}'.encode()).decode()
h = {"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {auth}", "Content-Type": "application/json"}

# PHP code to purge just robots.txt
purge_code = r'''
if (class_exists('\LiteSpeed\Purge')) {
    \LiteSpeed\Purge::purge_url('https://amarilloroofingcontractor.com/robots.txt');
    // Also try adding a direct header to force purge
    header('X-LiteSpeed-Purge: /robots.txt');
}
'''

# Update snippet #16 to run this code
req = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"code": purge_code, "active": True}).encode("utf-8"),
    headers=h, method="PUT"
)
try:
    urllib.request.urlopen(req)
    print("Purge snippet activated.")
except Exception as e:
    print(f"Error activating snippet: {e}")
    exit(1)

# Visit homepage to trigger snippet
import time
time.sleep(1)
try:
    urllib.request.urlopen(urllib.request.Request(
        "https://amarilloroofingcontractor.com/?trigger_purge=robots",
        headers={"User-Agent": "Mozilla/5.0"}
    ))
    print("Site visited (purge triggered).")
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

# Wait a moment, then check robots.txt again
time.sleep(2)
try:
    r = urllib.request.urlopen(urllib.request.Request(
        "https://amarilloroofingcontractor.com/robots.txt",
        headers={"User-Agent": "Mozilla/5.0"}
    ))
    print("\n=== ROBOTS.TXT AFTER TARGETED PURGE ===")
    print(r.read().decode())
    print("Headers:")
    print(r.info())
except Exception as e:
    print(f"Verify error: {e}")
