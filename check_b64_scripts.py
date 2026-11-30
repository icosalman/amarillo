import urllib.request, re, base64

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

b64_scripts = re.findall(r'src="data:text/javascript;base64,([^"]+)"', html)
print("Total base64 scripts found:", len(b64_scripts))

found = False
for b in b64_scripts:
    try:
        decoded = base64.b64decode(b).decode("utf-8", errors="ignore")
        if "isDesktop" in decoded:
            found = True
            print("FOUND isDesktop inside base64 script!")
            idx = decoded.find("isDesktop")
            print(decoded[idx-50:idx+250])
    except Exception as e:
        pass

if not found:
    print("isDesktop in raw html:", "isDesktop" in html)
