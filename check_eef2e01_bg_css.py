import urllib.request, re
from html.parser import HTMLParser

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

# Find elements above the fold
# 1. Top Urgency Banner
# 2. Header / Logo / Phone button
# 3. Hero H1 and Checklist
# 4. Background images
# 5. Form

# Let's inspect the exact CSS background images on .elementor-element-eef2e01
# Does .elementor-element-eef2e01 still have a background image defined in Elementor CSS?
css_matches = re.findall(r'href=[\'"]?(https://amarilloroofingcontractor\.com/wp-content/cache/wpspeed/css/[^\'"><\s]+)', html)
for c in css_matches:
    with urllib.request.urlopen(urllib.request.Request(c, headers={"User-Agent": "Mozilla/5.0"})) as r:
        css = r.read().decode("utf-8", errors="ignore")
        # search for eef2e01 background
        for m in re.finditer(r'(\.elementor-element-eef2e01[^{]*\{[^}]+\})', css):
            print("CSS rule:", m.group(1)[:200])
