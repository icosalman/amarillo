import re

with open('homepage_raw.html', 'r', encoding='utf-8') as f:
    html = f.read()

# CSS links
css_links = re.findall(r'<link[^>]+href=["\']?([^"\'>]+\.css[^"\'>]*)["\']?', html, re.I)
print(f"Total CSS links: {len(css_links)}")
for c in css_links:
    print(" ", c)

# Find CSS variables or elementor color settings
root_vars = re.findall(r'(--e-global-color-[^:;]+):\s*([^;]+);', html)
print(f"\nElementor Global Color Variables ({len(root_vars)}):")
for var, val in root_vars:
    print(f"  {var}: {val}")

# Find typography variables
font_vars = re.findall(r'(--e-global-typography-[^:;]+):\s*([^;]+);', html)
print(f"\nElementor Global Typography Variables ({len(font_vars)}):")
for var, val in font_vars:
    print(f"  {var}: {val}")

# Extract all background colors and text colors in inline styles
colors = set(re.findall(r'#(?:[0-9a-fA-F]{3}){1,2}\b', html))
print(f"\nUnique Hex Colors in HTML/inline CSS ({len(colors)}):")
for col in sorted(colors):
    print(f"  {col}")

# Check all buttons and CTA links
buttons = re.findall(r'<(?:a|button)\s+([^>]*class=["\']?[^"\'>]*elementor-button[^"\'>]*["\']?[^>]*)>(.*?)</(?:a|button)>', html, re.I | re.S)
print(f"\nElementor Buttons found ({len(buttons)}):")
for b_attrs, b_text in buttons:
    href_m = re.search(r'href=["\']?([^"\'>\s]+)', b_attrs)
    href = href_m.group(1) if href_m else 'NO_HREF'
    clean_btn = ' '.join(re.sub(r'<[^>]+>', ' ', b_text).split())
    print(f"  Button: '{clean_btn}' -> Link: '{href}'")

# Look at sections breakdown
# Each main section has headings and texts
h2_matches = re.finditer(r'<h2\b[^>]*>(.*?)</h2>', html, re.I | re.S)
print("\n=== SECTIONS BREAKDOWN ===")
for m in h2_matches:
    clean_title = ' '.join(re.sub(r'<[^>]+>', ' ', m.group(1)).split())
    print(f"Section [H2]: {clean_title}")
