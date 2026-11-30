import urllib.request, time

times = []
for i in range(3):
    start = time.time()
    req = urllib.request.Request("https://amarilloroofingcontractor.com/", headers={"User-Agent": "Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36"})
    with urllib.request.urlopen(req) as resp:
        body = resp.read()
        headers = dict(resp.info())
    elapsed = time.time() - start
    times.append(elapsed)
    print(f"Run {i+1}: Elapsed: {elapsed:.3f}s, Bytes: {len(body)}, LiteSpeed: {headers.get('x-litespeed-cache')}")

print(f"Average response time: {sum(times)/len(times):.3f}s")
