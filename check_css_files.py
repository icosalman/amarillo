import urllib.request, re

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

css_files = re.findall(r'href=[\'"]?(https://amarilloroofingcontractor\.com/wp-content/[^\'"><\s]+\.css[^\'"><\s]*)', html)
print("CSS files referenced:", css_files)

for c in css_files:
    try:
        with urllib.request.urlopen(urllib.request.Request(c, headers={"User-Agent": "Mozilla/5.0"})) as resp:
            css_content = resp.read().decode("utf-8", errors="ignore")
            print(f"File: {c} (Length: {len(css_content)})")
            if "radial-gradient" in css_content:
                print("  FOUND radial-gradient!")
            if "hero-drone-video" in css_content:
                print("  FOUND hero-drone-video!")
            if "eef2e01" in css_content:
                print("  FOUND eef2e01!")
    except Exception as e:
        print("Error reading CSS:", e)
