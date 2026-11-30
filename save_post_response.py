import urllib.request, json, base64

with open("auth_credentials.json", "r") as f:
    creds = json.load(f)

u = creds["username"]
p = creds["app_pass"]
b64_auth = base64.b64encode(f"{u}:{p}".encode()).decode()

headers_post = {
    "User-Agent": "Mozilla/5.0",
    "Authorization": f"Basic {b64_auth}",
    "Content-Type": "application/x-www-form-urlencoded"
}

# Snippet 16 might be active or inactive. Let's make sure it is active.
req_act = urllib.request.Request(
    "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
    data=json.dumps({"active": True}).encode("utf-8"),
    headers={"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {b64_auth}", "Content-Type": "application/json"},
    method="PUT"
)
with urllib.request.urlopen(req_act) as resp:
    print("Activated 16")

req_post = urllib.request.Request(
    "https://amarilloroofingcontractor.com/?do_deploy_both_pages=1",
    data=b"do_deploy_both_pages=1",
    headers=headers_post,
    method="POST"
)

try:
    with urllib.request.urlopen(req_post) as resp:
        content = resp.read()
        with open("post_response.txt", "wb") as f:
            f.write(content)
        print("Wrote post_response.txt. Size:", len(content))
except Exception as e:
    print("Error:", e)
finally:
    req_deact = urllib.request.Request(
        "https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/16",
        data=json.dumps({"active": False}).encode("utf-8"),
        headers={"User-Agent": "Mozilla/5.0", "Authorization": f"Basic {b64_auth}", "Content-Type": "application/json"},
        method="PUT"
    )
    with urllib.request.urlopen(req_deact) as resp:
        print("Deactivated 16")
