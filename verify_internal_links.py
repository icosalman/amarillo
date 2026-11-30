import urllib.request, ssl, re

context = ssl.create_default_context()

req = urllib.request.Request("https://amarilloroofingcontractor.com/?check_links=" + str(100), headers={"User-Agent": "Mozilla/5.0", "Cache-Control": "no-cache"})
with urllib.request.urlopen(req, context=context) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

# Find all internal links in the body
links = re.findall(r'<a\s+[^>]*href=["\']?(https://amarilloroofingcontractor\.com/[^"\'>\s]*)["\']?[^>]*>(.*?)</a>', html, re.I | re.S)

print(f"Total Internal Links on Live Homepage: {len(links)}")

target_slugs = [
    "residential-roofing",
    "commercial-roofing",
    "storm-damage-roofing",
    "gutter-installation",
    "siding",
    "canyon-tx-roofing",
    "hereford-tx",
    "bushland-tx-roofing",
    "borger-tx-roofing",
    "about-us",
    "contact",
    "hail-damage-roof-repair-amarillo-guide"
]

print("\n--- Verified Target Page Links in Homepage Body ---")
for slug in target_slugs:
    found = [l for l in links if slug in l[0]]
    anchors = [' '.join(re.sub(r'<[^>]+>', ' ', a[1]).split()).strip() for a in found]
    # filter out empty or icon anchors
    meaningful = [a for a in anchors if a]
    print(f"  [{slug}]: {len(found)} link(s) found -> Anchors: {meaningful}")
