import urllib.request, re

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

styles = re.findall(r'<style[^>]*>(.*?)</style>', html, re.I | re.S)
print(f"Total style tags: {len(styles)}, Total Style Size: {sum(len(s) for s in styles)} bytes")
for idx, s in enumerate(sorted(styles, key=len, reverse=True)[:5]):
    print(f"  Style #{idx+1}: {len(s)} bytes -> snippet: {s[:100]}...")

scripts = re.findall(r'<script[^>]*>(.*?)</script>', html, re.I | re.S)
print(f"\nTotal script tags: {len(scripts)}, Total Script Size: {sum(len(s) for s in scripts)} bytes")
for idx, s in enumerate(sorted(scripts, key=len, reverse=True)[:5]):
    print(f"  Script #{idx+1}: {len(s)} bytes -> snippet: {s[:100]}...")
