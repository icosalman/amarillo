import urllib.request, time

req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36"})

# Warm cache
for i in range(2):
    t0 = time.time()
    with urllib.request.urlopen(req) as resp:
        resp.read()
        h = dict(resp.info())
    print(f"Warm run {i+1}: TTFB: {time.time() - t0:.3f}s, Cache: {h.get('x-litespeed-cache')}")
