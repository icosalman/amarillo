with open("snippet_8.txt", "r", encoding="utf-8") as f:
    s8 = f.read()

idx = s8.find("// 5. Inject High-Performance Drone Video into Homepage Hero Section")
if idx != -1:
    print(s8[idx:idx+1200])
else:
    print("Not found")
