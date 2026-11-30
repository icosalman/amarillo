with open("snippet_8.txt", "r", encoding="utf-8") as f:
    code = f.read()

print("Snippet 8 start (1500 chars):")
print(code[:1500])

import re
css_matches = re.findall(r'<style[^>]*>(.*?)</style>', code, re.S | re.I)
print(f"\nTotal <style> blocks in snippet 8: {len(css_matches)}")
for i, css in enumerate(css_matches):
    print(f"Style block #{i+1} length: {len(css)}")
    # look for hero or background
    lines = [line.strip() for line in css.split('\n') if any(k in line.lower() for k in ['hero', 'background', 'video', 'font', '@media', 'image'])]
    print(" Sample rules:", lines[:10])
