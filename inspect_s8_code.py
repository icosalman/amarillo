with open("snippet_8_optimized.txt", "r", encoding="utf-8") as f:
    s8 = f.read()

import re
# check hooks and conditions
hooks = re.findall(r'add_action\s*\(\s*[\'"]([^\'"]+)[\'"]\s*,\s*function', s8)
print("Hooks in snippet 8:", hooks)

# check if there is an is_front_page() or similar condition
conditions = re.findall(r'if\s*\([^)]+\)', s8)
print("Conditions in snippet 8 (first 10):", conditions[:10])

# Let's inspect the first 100 lines of snippet 8
lines = s8.split('\n')
for i in range(min(50, len(lines))):
    print(f"L{i+1}: {lines[i]}")
