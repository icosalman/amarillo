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

req = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/136?context=edit", headers=headers)
with urllib.request.urlopen(req) as resp:
    data = json.loads(resp.read().decode())
    meta = data.get("meta", {})
    el_data = meta.get("_elementor_data", "")
    print("Page 136 _elementor_data length:", len(el_data))
    has_wail = "Don't Wail" in el_data
    has_wait = "Don't Wait" in el_data
    has_lead = "#lead-form" in el_data
    print("Page 136 has Don't Wail:", has_wail)
    print("Page 136 has Don't Wait:", has_wait)
    print("Page 136 has #lead-form:", has_lead)

req2 = urllib.request.Request("https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/220?context=edit", headers=headers)
with urllib.request.urlopen(req2) as resp:
    data2 = json.loads(resp.read().decode())
    meta2 = data2.get("meta", {})
    el_data2 = meta2.get("_elementor_data", "")
    print("Page 220 _elementor_data length:", len(el_data2))
    has_wail2 = "Don't Wail" in el_data2
    has_wait2 = "Don't Wait" in el_data2
    has_lead2 = "#lead-form" in el_data2
    print("Page 220 has Don't Wail:", has_wail2)
    print("Page 220 has Don't Wait:", has_wait2)
    print("Page 220 has #lead-form:", has_lead2)
