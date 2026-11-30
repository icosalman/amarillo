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

for s_id in [5, 6, 8]:
    req = urllib.request.Request(f"https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/{s_id}", headers=headers)
    try:
        with urllib.request.urlopen(req) as resp:
            data = json.loads(resp.read().decode())
            print(f"================ SNIPPET #{s_id}: {data.get('name')} ================")
            print(data.get('code'))
    except Exception as e:
        print(f"Error fetching snippet #{s_id}:", e)
