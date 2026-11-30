import urllib.request

url = 'https://amarilloroofingcontractor.com/robots.txt'

# Send PURGE method
try:
    req_purge = urllib.request.Request(url, method='PURGE')
    req_purge.add_header('User-Agent', 'Mozilla/5.0')
    resp_purge = urllib.request.urlopen(req_purge)
    print("PURGE request sent.")
    print(resp_purge.read().decode())
except Exception as e:
    print(f"PURGE request failed or not allowed: {e}")

# Check if cache is missed now
try:
    req = urllib.request.Request(url)
    req.add_header('User-Agent', 'Mozilla/5.0')
    resp = urllib.request.urlopen(req)
    print("\nAfter PURGE attempt:")
    print(resp.info())
    print(resp.read().decode())
except Exception as e:
    print(e)
