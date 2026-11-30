import urllib.request, time

img_url = 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/01/residential-roofing-amarillo-tx.webp.webp'
t0 = time.time()
req = urllib.request.Request(img_url, headers={'User-Agent': 'Mozilla/5.0'})
with urllib.request.urlopen(req) as resp:
    data = resp.read()
    t1 = time.time()
    ct = resp.headers.get("content-type")

print(f"Size: {len(data):,} bytes ({len(data)/1024:.1f} KB)")
print(f"Content-Type: {ct}")
print(f"Download time: {(t1-t0)*1000:.1f} ms")
