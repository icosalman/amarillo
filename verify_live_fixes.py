import urllib.request, ssl, json, re

context = ssl.create_default_context()

print("=================== 1. VERIFYING ROBOTS.TXT ===================")
req = urllib.request.Request("https://amarilloroofingcontractor.com/robots.txt", headers={"User-Agent": "Mozilla/5.0", "Cache-Control": "no-cache"})
try:
    with urllib.request.urlopen(req, context=context, timeout=10) as r:
        txt = r.read().decode()
        print("Robots.txt Content:")
        print(txt.strip())
except Exception as e:
    print("Robots.txt error:", e)

print("\n=================== 2. VERIFYING 404 REDIRECT ===================")
# Note: urllib handles redirects automatically, let's see final URL and status
class NoRedirectHandler(urllib.request.HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, newurl):
        print(f"Redirect intercepted: HTTP {code} -> {newurl}")
        return None

opener = urllib.request.build_opener(NoRedirectHandler)
req = urllib.request.Request("https://amarilloroofingcontractor.com/gutter-downspout/", headers={"User-Agent": "Mozilla/5.0"})
try:
    with opener.open(req, timeout=10) as r:
        print("Response code:", r.getcode())
except urllib.error.HTTPError as e:
    print(f"Response status: {e.code}")
    print("Location header:", e.headers.get("Location"))
except Exception as e:
    print("Redirect error:", e)

print("\n=================== 3. VERIFYING HOMEPAGE LIVE FIXES ===================")
req = urllib.request.Request("https://amarilloroofingcontractor.com/?nocache=1", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req, context=context, timeout=10) as r:
    headers = dict(r.info())
    html = r.read().decode("utf-8", errors="ignore")

print("--- Security Headers on Live Response ---")
for h in ["x-content-type-options", "x-frame-options", "referrer-policy", "strict-transport-security"]:
    print(f"  {h}: {headers.get(h, 'MISSING')}")

print("\n--- Live Schema Extraction ---")
schemas = re.findall(r'<script\s+type=["\']?application/ld\+json["\']?[^>]*>(.*?)</script>', html, re.I | re.S)
for i, s in enumerate(schemas):
    try:
        data = json.loads(s.strip())
        types = []
        if isinstance(data, dict):
            if "@type" in data: types.append(data["@type"])
            if "@graph" in data:
                types.extend([item.get("@type") for item in data["@graph"] if isinstance(item, dict)])
        print(f"  Schema #{i+1} Types: {types}")
        if "FAQPage" in types:
            print("   -> FAQPage Schema CONFIRMED LIVE!")
        if "RoofingContractor" in types:
            # check address and hours
            for item in data.get("@graph", [data]):
                if item.get("@type") == "RoofingContractor":
                    print(f"   -> PostalCode: {item.get('address', {}).get('postalCode')}")
                    print(f"   -> Hours: {item.get('openingHoursSpecification', [{}])[0].get('opens')} - {item.get('openingHoursSpecification', [{}])[0].get('closes')}")
    except Exception as e:
        print(f"  Schema #{i+1} parse error: {e}")

print("\n--- Live JS Fixes in HTML ---")
if "Fix dead CTA buttons" in html:
    print("  CTA Smooth Scroll & Form Auto-focus JS: CONFIRMED LIVE!")
if "Fix phone number input type" in html:
    print("  Phone Input Type (tel) JS: CONFIRMED LIVE!")
if "gutter-downspout" in html and "gutter-installation" in html:
    print("  Footer 404 client-side link rewrite JS: CONFIRMED LIVE!")
