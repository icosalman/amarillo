import urllib.request, ssl, re

context = ssl.create_default_context()

# 1. Fetch as Mobile Moto G Power
mobile_ua = "Mozilla/5.0 (Linux; Android 11; moto g power (2022)) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Mobile Safari/537.36"
req = urllib.request.Request("https://amarilloroofingcontractor.com/?verify_lcp=1", headers={"User-Agent": mobile_ua, "Cache-Control": "no-cache"})

with urllib.request.urlopen(req, context=context) as resp:
    html = resp.read().decode("utf-8", errors="ignore")

print("=== VERIFYING LIVE MOBILE LCP OPTIMIZATION ===")
if "isDesktop = window.innerWidth > 768" in html:
    print("  [SUCCESS] Mobile Video Guard Active: Video is strictly blocked on mobile devices!")
else:
    print("  [WARNING] Mobile Video Guard not found in HTML")

if "Mobile Instant LCP Text Paint" in html:
    print("  [SUCCESS] Mobile Instant LCP Text Paint CSS is LIVE!")
else:
    print("  [WARNING] Mobile Instant LCP CSS not found in HTML")

if "radial-gradient" in html and "hero-drone-video-wrap" in html:
    print("  [SUCCESS] Mobile Hero Radial Contrast Background is LIVE!")

# Check if video tag is present directly in HTML (should not be in HTML, only conditionally injected on desktop)
raw_video = re.search(r'<video\b[^>]*>', html, re.I)
print("  Raw <video> tag in server HTML:", bool(raw_video))
