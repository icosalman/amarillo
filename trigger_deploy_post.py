import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

u = creds["username"]
p = creds["app_pass"]
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}

# Sending POST request ensures LiteSpeed Cache does NOT serve cached page
print("Sending POST request to bypass LiteSpeed cache and trigger PHP...")
req_trigger = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?do_deploy_both_pages=1",
    data=b"trigger=1",
    headers=headers,
    method="POST"
)

try:
    with urllib.request.urlopen(req_trigger) as resp:
        body = resp.read().decode('utf-8', errors='replace').encode('ascii', errors='replace').decode('ascii')
        print("POST RESPONSE STATUS:", resp.getcode())
        print("POST RESPONSE BODY:\n" + body[:1000])
except Exception as e:
    print("POST error:", e)
