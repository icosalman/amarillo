with open("snippet_8.txt", "r", encoding="utf-8") as f:
    code = f.read()

lines = code.split('\n')
for i in range(770, min(870, len(lines))):
    print(f"L{i+1}: {lines[i]}")
