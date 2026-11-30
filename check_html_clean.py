import urllib.request, re

req = urllib.request.Request("https://amarilloroofingcontractor.com/?check_new=1", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

print("Length of fresh HTML:", len(html))
print("Contains visibility:hidden:", "visibility:hidden" in html or "visibility: hidden" in html)
print("Contains wpspeed:", "wpspeed" in html)

links = re.findall(r'<link\b[^>]*>', html, re.I)
css_links = [l for l in links if 'stylesheet' in l or '.css' in l]
print(f"Total CSS/Link tags found ({len(css_links)}):")
for c in css_links[:10]:
    print(" ", c[:120])
