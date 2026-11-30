import urllib.request

urls = [
    'https://amarilloroofingcontractor.com/wp-content/uploads/2026/01/professional-roofing-contractor-in-amarillo-tx-built-for-texas-weather.jpg',
    'https://amarilloroofingcontractor.com/wp-content/uploads/2026/09/amarillo-residential-roofing-drone-view.mp4'
]

for u in urls:
    req = urllib.request.Request(u, headers={'User-Agent': 'Mozilla/5.0'})
    try:
        with urllib.request.urlopen(req) as resp:
            content = resp.read()
            size = len(content)
            print(f"{u}")
            print(f"  -> Size: {size / 1024:.1f} KB ({size / (1024*1024):.2f} MB), Content-Type: {resp.headers.get('Content-Type')}")
    except Exception as e:
        print(f"Error fetching {u}: {e}")
