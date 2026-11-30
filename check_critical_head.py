import urllib.request

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36"})
with urllib.request.urlopen(req) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

print("instant-mobile-lcp-critical in HTML:", "instant-mobile-lcp-critical" in html)
print("preconnect fonts in HTML:", "fonts.googleapis.com" in html)
if "instant-mobile-lcp-critical" in html:
    idx = html.find("instant-mobile-lcp-critical")
    print("\nCritical LCP block in head:")
    print(html[idx-50:idx+450])
