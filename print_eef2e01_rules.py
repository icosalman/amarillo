with open("snippet_8.txt", "r", encoding="utf-8") as f:
    s8 = f.read()

import re
matches = re.findall(r'(\.elementor-element-eef2e01[^{]*\{[^}]*\})', s8)
for m in matches:
    print(m)
