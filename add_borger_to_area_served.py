import re, json, urllib.request, base64

with open('amarillo-seo-fixer.php', 'r', encoding='utf-8') as f:
    c = f.read()

# Add Borger after Bushland
c = c.replace(
    '{"@type": "City", "name": "Bushland"}',
    '{"@type": "City", "name": "Bushland"},\n                {"@type": "City", "name": "Borger"}'
)

# Add Hutchinson County after Randall County
c = c.replace(
    '{"@type": "AdministrativeArea", "name": "Randall County"}',
    '{"@type": "AdministrativeArea", "name": "Randall County"},\n                {"@type": "AdministrativeArea", "name": "Hutchinson County"}'
)

with open('amarillo-seo-fixer.php', 'w', encoding='utf-8') as f:
    f.write(c)

print("Updated amarillo-seo-fixer.php successfully!")

# Deploy to Snippet 5
with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

u = creds["username"]
p = creds["app_pass"]
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers_json = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/json"
}

s5_code = c
if s5_code.startswith("<?php"):
    s5_code = s5_code[len("<?php"):].strip()

req_s5 = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/5",
    data=json.dumps({
        "code": s5_code,
        "name": "Master Technical SEO, Schema, Redirects & CRO Fixer",
        "active": True
    }).encode("utf-8"),
    headers=headers_json,
    method="PUT"
)
with urllib.request.urlopen(req_s5) as resp:
    ret_s5 = json.loads(resp.read().decode())
    print("Snippet #5 deployed successfully with Borger areaServed. Active:", ret_s5.get("active"))
