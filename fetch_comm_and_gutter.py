import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

u = creds["username"]
p = creds["app_pass"]
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}"
}

# 1. Search for commercial-roofing page
print("=== Searching for /commercial-roofing/ ===")
req_comm = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?slug=commercial-roofing&context=edit", headers=headers)
with urllib.request.urlopen(req_comm) as resp:
    comm_pages = json.loads(resp.read().decode())
    if comm_pages:
        comm_page = comm_pages[0]
        print(f"Found Commercial Page! ID: {comm_page.get('id')}, Title: {comm_page.get('title', {}).get('raw')}")
        with open("comm_page_raw.json", "w", encoding="utf-8") as f:
            json.dump(comm_page, f, indent=2)
    else:
        print("Commercial page not found by slug!")

# 2. Search for gutter-installation page
print("\n=== Searching for /gutter-installation/ ===")
req_gutter = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?slug=gutter-installation&context=edit", headers=headers)
with urllib.request.urlopen(req_gutter) as resp:
    gutter_pages = json.loads(resp.read().decode())
    if gutter_pages:
        gutter_page = gutter_pages[0]
        print(f"Found Gutter Page! ID: {gutter_page.get('id')}, Title: {gutter_page.get('title', {}).get('raw')}")
        with open("gutter_page_raw.json", "w", encoding="utf-8") as f:
            json.dump(gutter_page, f, indent=2)
    else:
        print("Gutter page not found by slug!")
