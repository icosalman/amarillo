import urllib.request, re

urls = [
    'https://amarilloroofingcontractor.com/siding/high-quality-siding-weather-protection-texas-panhandle-4/',
    'https://amarilloroofingcontractor.com/home/siding-2/'
]

for u in urls:
    req = urllib.request.Request(u, headers={'User-Agent': 'Mozilla/5.0'})
    try:
        with urllib.request.urlopen(req, timeout=10) as r:
            print('URL:', u)
            print('Status:', r.status)
            print('Final URL:', r.geturl())
            content = r.read().decode('utf-8', errors='ignore')
            title = re.search(r'<title>(.*?)</title>', content, re.I)
            canon = re.search(r'rel=["\']canonical["\']\s+href=["\']([^"\']+)["\']', content, re.I)
            if not canon:
                canon = re.search(r'href=["\']([^"\']+)["\']\s+rel=["\']canonical["\']', content, re.I)
            print('Title:', title.group(1) if title else 'None')
            print('Canonical in HTML:', canon.group(1) if canon else 'None')
            print('Length:', len(content))
            print('-'*50)
    except Exception as e:
        print('URL:', u, 'Err:', e)
