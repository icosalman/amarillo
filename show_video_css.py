with open("snippet_8.txt", "r", encoding="utf-8") as f:
    s8 = f.read()

idx = s8.find(".hero-drone-video-wrap {")
if idx != -1:
    print(s8[idx:idx+1000])
