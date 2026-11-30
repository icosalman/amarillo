import re

with open("homepage_raw.html", "r", encoding="utf-8") as f:
    html = f.read()

# Search for eef2e01 in all styles
styles = re.findall(r'<style[^>]*>(.*?)</style>', html, re.I | re.S)
print(f"Total style blocks in raw HTML: {len(styles)}")
for i, s in enumerate(styles):
    if "eef2e01" in s:
        print(f"\nFound eef2e01 in style block #{i+1}:")
        lines = [l.strip() for l in s.split(';') if "eef2e01" in l or "background" in l]
        for l in lines[:10]:
            print(" ", l)

# Also check snippet 8 CSS for eef2e01
with open("snippet_8.txt", "r", encoding="utf-8") as f:
    s8 = f.read()

if "eef2e01" in s8:
    print("\nFound eef2e01 in snippet 8:")
    for l in s8.split('\n'):
        if "eef2e01" in l:
            print(" ", l.strip())
