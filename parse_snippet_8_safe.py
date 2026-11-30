with open("snippet_8.txt", "r", encoding="utf-8") as f:
    code = f.read()

import re
# check hooks in snippet 8
hooks = re.findall(r'add_action\(\s*[\'"]([^\'"]+)[\'"]', code)
print("Hooks in snippet 8:", hooks)

# Search for any image URLs, video URLs, or font imports in snippet 8
urls = re.findall(r'https?://[^\s\'"<>]+', code)
print(f"URLs referenced in snippet 8 ({len(urls)}):")
for u in set(urls):
    print(" ", u)
