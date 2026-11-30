import re
import urllib.request, ssl

with open('homepage_raw.html', 'r', encoding='utf-8') as f:
    html = f.read()

real_imgs = re.findall(r'(https?://[^"\'\s>]+\.(?:jpg|jpeg|png|webp|svg))', html, re.I)
print(f"Total image URLs referenced: {len(real_imgs)}")
unique_imgs = sorted(list(set(real_imgs)))
for img in unique_imgs:
    print(" ", img)

# Let's check size and format of these images
context = ssl.create_default_context()
print("\nFetching image sizes:")
for img in unique_imgs:
    try:
        req = urllib.request.Request(img, headers={'User-Agent': 'Mozilla/5.0'})
        with urllib.request.urlopen(req, context=context, timeout=5) as resp:
            size_kb = len(resp.read()) / 1024
            content_type = resp.headers.get('Content-Type')
            print(f"  {img} -> {size_kb:.1f} KB ({content_type})")
    except Exception as e:
        print(f"  {img} -> ERROR: {e}")
