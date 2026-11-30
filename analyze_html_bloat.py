import urllib.request, re

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

print(f"Total HTML Length: {len(html)} chars")

# Check size of <style> blocks
styles = re.findall(r'<style[^>]*>(.*?)</style>', html, re.I | re.S)
style_len = sum(len(s) for s in styles)
print(f"Total <style> blocks: {len(styles)}, Total Style Size: {style_len} chars ({style_len/1024:.1f} KB)")

# Check size of <script> blocks
scripts = re.findall(r'<script[^>]*>(.*?)</script>', html, re.I | re.S)
script_len = sum(len(s) for s in scripts)
print(f"Total <script> blocks: {len(scripts)}, Total Script Size: {script_len} chars ({script_len/1024:.1f} KB)")

# Check if LiteSpeed HTML minification is inactive or if inline CSS was dumped
print("Inline CSS snippets (first 5 lengths):", [len(s) for s in sorted(styles, key=len, reverse=True)[:5]])

# Check if there is massive postmeta or elementor data dumped in HTML
for tag in ['elementor', 'wp-json', 'svg', 'textarea']:
    matches = len(re.findall(tag, html, re.I))
    print(f"Occurrences of '{tag}': {matches}")
