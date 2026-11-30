import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

username = creds["username"]
app_pass = creds["app_pass"]
auth_str = f"{username}:{app_pass}"
auth_b64 = base64.b64encode(auth_str.encode()).decode()

headers = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {auth_b64}"
}

# 1. Fetch all published pages
req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?per_page=100&status=publish", headers=headers)
with urllib.request.urlopen(req) as resp:
    pages = json.loads(resp.read().decode())
    print(f"Total Published Pages: {len(pages)}")
    for p in pages:
        print(f"  Page ID: {p.get('id')} | Slug: '{p.get('slug')}' | Title: '{p.get('title', {}).get('rendered')}' | Link: {p.get('link')}")

# 2. Fetch all published posts
req2 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/posts?per_page=100&status=publish", headers=headers)
with urllib.request.urlopen(req2) as resp:
    posts = json.loads(resp.read().decode())
    print(f"\nTotal Published Posts: {len(posts)}")
    for p in posts:
        print(f"  Post ID: {p.get('id')} | Slug: '{p.get('slug')}' | Title: '{p.get('title', {}).get('rendered')}' | Link: {p.get('link')}")

# 3. Check Homepage 104 data
req3 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/104?context=edit", headers=headers)
with urllib.request.urlopen(req3) as resp:
    home = json.loads(resp.read().decode())
    print(f"\nHome Page (ID 104):")
    print("Content Raw Length:", len(home.get('content', {}).get('raw', '')))
    print("Meta keys:", list(home.get('meta', {}).keys()))
    if '_elementor_data' in home.get('meta', {}):
        print("_elementor_data found in meta, length:", len(home['meta']['_elementor_data']))
