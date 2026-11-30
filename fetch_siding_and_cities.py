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

targets = [
    ("siding", "siding_page_raw.json"),
    ("canyon-tx-roofing", "canyon_page_raw.json"),
    ("hereford-tx", "hereford_page_raw.json"),
    ("bushland-tx-roofing", "bushland_page_raw.json")
]

results = {}

for slug, filename in targets:
    url = f"https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?slug={slug}&context=edit"
    req = urllib.request.Request(url, headers=headers)
    try:
        with urllib.request.urlopen(req) as resp:
            pages = json.loads(resp.read().decode())
            if pages:
                p = pages[0]
                pid = p.get("id")
                title = p.get("title", {}).get("raw")
                results[slug] = {"id": pid, "title": title}
                with open(filename, "w", encoding="utf-8") as f:
                    json.dump(p, f, indent=2)
                print(f"Found '{slug}'! ID: {pid}, Title: '{title}' -> Saved {filename}")
            else:
                print(f"Page with slug '{slug}' NOT found!")
    except Exception as e:
        print(f"Error fetching '{slug}':", e)

with open("siding_and_cities_summary.json", "w") as f:
    json.dump(results, f, indent=2)
