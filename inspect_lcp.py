import urllib.request, re, json

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={
    "User-Agent": "Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Mobile Safari/537.36"
})

with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

# Find the hero section
hero_match = re.search(r'(<section[^>]+elementor-element-[^>]+>.*?Roofing Contractor in Amarillo TX.*?)(?=<section|$)', html, re.I | re.S)
if not hero_match:
    # try container/div
    hero_match = re.search(r'(<div[^>]+elementor-element-[^>]+>.*?Roofing Contractor in Amarillo TX.*?)(?=<div class="elementor-element|$)', html, re.I | re.S)

print("Hero HTML found:", bool(hero_match))
if hero_match:
    hero_snippet = hero_match.group(1)[:3000]
    print("Hero snippet:\n", hero_snippet)

# Check all images / background images in hero
bg_images = re.findall(r'url\([\'"]?([^\'")]+)[\'"]?\)', html)
print(f"\nBackground image URLs in page ({len(bg_images)}):")
for b in set(bg_images):
    print(" ", b)

# Check preload links in <head>
preloads = re.findall(r'<link[^>]+rel=[\'"]?preload[\'"]?[^>]*>', html, re.I)
print(f"\nPreload links in head ({len(preloads)}):")
for p in preloads:
    print(" ", p)

# Check Google fonts
fonts = re.findall(r'<link[^>]+fonts\.googleapis\.com[^>]+>', html, re.I)
print(f"\nFonts loaded ({len(fonts)}):")
for f in fonts:
    print(" ", f)
