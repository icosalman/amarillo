import urllib.request

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

idx = html.find("</body>")
if idx != -1:
    print("Last 2000 chars before </body>:")
    print(html[idx-2000:idx])
else:
    print("</body> not found")
