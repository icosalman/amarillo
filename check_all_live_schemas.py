import urllib.request, json, re

urls = {
    'Siding': 'https://amarilloroofingcontractor.com/siding/',
    'Canyon': 'https://amarilloroofingcontractor.com/canyon-tx-roofing/',
    'Hereford': 'https://amarilloroofingcontractor.com/hereford-tx/',
    'Bushland': 'https://amarilloroofingcontractor.com/bushland-tx-roofing/'
}

for name, url in urls.items():
    print('========================================')
    print('LIVE SCHEMA FOR:', name, url)
    print('========================================')
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
    with urllib.request.urlopen(req) as resp:
        html = resp.read().decode('utf-8', errors='ignore')
    schemas = re.findall(r'<script type="application/ld\+json">(.*?)</script>', html, re.DOTALL)
    for s in schemas:
        try:
            d = json.loads(s.strip())
            graph = d.get('@graph', [d])
            for item in graph:
                itype = item.get('@type')
                iname = item.get('name')
                print(f"Type: {itype} | Name: {iname}")
                if itype == 'FAQPage':
                    print('  FAQs:', len(item.get('mainEntity', [])))
                    for q in item.get('mainEntity', []):
                        print('   - Q:', q.get('name'))
        except Exception as e:
            print('JSON parse error:', e)
