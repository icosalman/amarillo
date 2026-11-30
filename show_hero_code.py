with open("snippet_8.txt", "r", encoding="utf-8") as f:
    code = f.read()

lines = code.split('\n')
for idx, l in enumerate(lines):
    if any(k in l for k in ['drone-view.mp4', 'built-for-texas-weather.jpg', 'video', 'hero']):
        print(f"L{idx+1}: {l.strip()[:140]}")
