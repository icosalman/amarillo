import json
import re
from html.parser import HTMLParser

with open('homepage_raw.html', 'r', encoding='utf-8') as f:
    html = f.read()

# Helper to extract attribute values whether quoted or unquoted
def get_attr(tag_str, attr_name):
    # match attr_name="value" or attr_name='value' or attr_name=value
    m = re.search(r'(?:\b' + re.escape(attr_name) + r')\s*=\s*(?:"([^"]*)"|\'([^\']*)\'|([^\s>]+))', tag_str, re.I)
    if m:
        return m.group(1) or m.group(2) or m.group(3) or ''
    return None

# 1. Head & Meta Tags
head_m = re.search(r'<head>(.*?)</head>', html, re.I | re.S)
head = head_m.group(1) if head_m else ''

title_m = re.search(r'<title>(.*?)</title>', html, re.I | re.S)
title = title_m.group(1).strip() if title_m else ''

meta_tags = re.findall(r'<meta\s+([^>]+)>', head, re.I)
meta_dict = {}
for m in meta_tags:
    name = get_attr(m, 'name') or get_attr(m, 'property') or get_attr(m, 'http-equiv')
    content = get_attr(m, 'content')
    if name:
        meta_dict[name.lower()] = content

link_tags = re.findall(r'<link\s+([^>]+)>', head, re.I)
canonical = ''
for l in link_tags:
    rel = get_attr(l, 'rel')
    if rel and 'canonical' in rel.lower():
        canonical = get_attr(l, 'href')

print("=================== 1. META & HEAD TAGS ===================")
print(f"Title: '{title}' (Length: {len(title)} chars)")
print(f"Meta Description: '{meta_dict.get('description', 'MISSING')}' (Length: {len(meta_dict.get('description', ''))})")
print(f"Canonical URL: {canonical or 'MISSING'}")
print(f"Meta Robots: {meta_dict.get('robots', 'MISSING')}")
print(f"Viewport: {meta_dict.get('viewport', 'MISSING')}")
print(f"Google Site Verification: {meta_dict.get('google-site-verification', 'MISSING')}")

print("\n--- Open Graph & Twitter Cards ---")
for k, v in meta_dict.items():
    if k.startswith('og:') or k.startswith('twitter:'):
        print(f"  {k}: {v}")

# 2. Schema Markup
print("\n=================== 2. SCHEMA MARKUP (JSON-LD) ===================")
schema_matches = re.findall(r'<script\s+type=["\']?application/ld\+json["\']?[^>]*>(.*?)</script>', html, re.I | re.S)
print(f"Found {len(schema_matches)} JSON-LD blocks:")
for idx, s in enumerate(schema_matches):
    print(f"\n--- Schema #{idx+1} ---")
    try:
        data = json.loads(s.strip())
        print(json.dumps(data, indent=2))
    except Exception as e:
        print("JSON parse error:", e)
        print(s[:500])

# 3. Headings Hierarchy
print("\n=================== 3. HEADINGS HIERARCHY ===================")
h_matches = re.findall(r'<(h[1-6])\b([^>]*)>(.*?)</\1>', html, re.I | re.S)
h_counts = {}
for tag, attrs, text in h_matches:
    t = tag.lower()
    h_counts[t] = h_counts.get(t, 0) + 1
print("Heading counts:", h_counts)
for tag, attrs, text in h_matches:
    clean_text = ' '.join(re.sub(r'<[^>]+>', ' ', text).split())
    print(f"[{tag.upper()}] {clean_text}")

# 4. Images Analysis
print("\n=================== 4. IMAGES ANALYSIS ===================")
img_tags = re.findall(r'<img\s+([^>]+)>', html, re.I)
print(f"Total Images: {len(img_tags)}")
missing_alt = []
with_alt = []
no_dims = []
lazy_loaded = []
formats = {}

for img_str in img_tags:
    src = get_attr(img_str, 'src') or get_attr(img_str, 'data-src') or get_attr(img_str, 'data-lazy-src') or 'NO_SRC'
    alt = get_attr(img_str, 'alt')
    w = get_attr(img_str, 'width')
    h = get_attr(img_str, 'height')
    loading = get_attr(img_str, 'loading')
    
    ext = 'unknown'
    for possible in ['.webp', '.png', '.jpg', '.jpeg', '.svg', '.gif']:
        if possible in src.lower():
            ext = possible
            break
    formats[ext] = formats.get(ext, 0) + 1
    
    if alt is None or not alt.strip():
        missing_alt.append((src, img_str))
    else:
        with_alt.append((src, alt))
        
    if not w or not h:
        no_dims.append(src)
        
    if loading == 'lazy' or 'lazyload' in img_str:
        lazy_loaded.append(src)

print(f"Formats: {formats}")
print(f"Images with Alt: {len(with_alt)}")
print(f"Images Missing Alt: {len(missing_alt)}")
print(f"Images Missing Dimensions (width/height): {len(no_dims)}")
print(f"Images Lazy Loaded: {len(lazy_loaded)}")

if with_alt:
    print("\nSample Images WITH Alt:")
    for src, alt in with_alt[:5]:
        print(f"  Alt: '{alt}' | Src: {src[:70]}")
if missing_alt:
    print("\nImages MISSING Alt:")
    for src, full in missing_alt:
        print(f"  Src: {src[:80]}")

# 5. Links Analysis
print("\n=================== 5. LINKS & ANCHORS ANALYSIS ===================")
a_tags = re.findall(r'<a\s+([^>]+)>(.*?)</a>', html, re.I | re.S)
print(f"Total Links: {len(a_tags)}")
internal = []
external = []
tel = []
mailto = []
empty = []
generic = []
generic_keywords = {'learn more', 'read more', 'click here', 'book now', 'contact us', 'get free inspection', 'more about us', 'locations we cover', 'get your free inspection'}

for attrs, inner in a_tags:
    href = get_attr(attrs, 'href') or ''
    anchor = ' '.join(re.sub(r'<[^>]+>', ' ', inner).split()).strip()
    
    if href.startswith('tel:'):
        tel.append((href, anchor))
    elif href.startswith('mailto:'):
        mailto.append((href, anchor))
    elif not href or href == '#' or href.startswith('#'):
        empty.append((href, anchor))
    elif 'amarilloroofingcontractor.com' in href or href.startswith('/'):
        internal.append((href, anchor))
    else:
        external.append((href, anchor))
        
    if anchor.lower() in generic_keywords:
        generic.append((href, anchor))

print(f"Internal Links: {len(internal)}")
print(f"External Links: {len(external)}")
print(f"Phone (tel:) Links: {len(tel)}")
print(f"Email (mailto:) Links: {len(mailto)}")
print(f"Empty/Anchor/Hash Links: {len(empty)}")
print(f"Generic Anchor Text Links: {len(generic)}")

print("\nSample Internal Links:")
for h, a in internal[:10]:
    print(f"  '{a}' -> {h}")

if generic:
    print("\nGeneric Anchor Links:")
    for h, a in generic:
        print(f"  '{a}' -> {h}")

# 6. Colors, Fonts & CSS
print("\n=================== 6. DESIGN, COLORS & TYPOGRAPHY ===================")
# Find fonts
fonts = re.findall(r'fonts\.googleapis\.com/css[^"\'>\s]+', html)
print(f"Google Fonts imported: {fonts}")

# Find color hex codes in inline css / style attributes
hex_colors = set(re.findall(r'#([0-9a-fA-F]{3,8})\b', html))
print(f"Colors found in code ({len(hex_colors)} hex codes): {list(hex_colors)[:15]}")

# 7. Content & Keywords
print("\n=================== 7. CONTENT METRICS & KEYWORD DENSITY ===================")
clean_body = re.sub(r'<(script|style|svg|noscript)[^>]*>.*?</\1>', ' ', html, flags=re.I | re.S)
visible_text = ' '.join(re.sub(r'<[^>]+>', ' ', clean_body).split())
words = re.findall(r'\b[a-zA-Z0-9_\'-]+\b', visible_text.lower())
word_count = len(words)

print(f"Visible Word Count: {word_count}")
print(f"HTML Size: {len(html)} bytes ({len(html)/1024:.1f} KB)")
print(f"Text Size: {len(visible_text)} bytes ({len(visible_text)/1024:.1f} KB)")
print(f"Text-to-HTML Ratio: {(len(visible_text)/len(html))*100:.2f}%")

target_kws = [
    "amarillo", "roofing", "roof", "roofers", "contractor", "contractors",
    "roof repair", "roof replacement", "commercial roofing",
    "residential roofing", "storm damage", "hail damage",
    "emergency roof", "free estimate", "free inspection", "gutters", "siding",
    "canyon", "hereford", "bushland", "borger"
]
for kw in target_kws:
    cnt = len(re.findall(r'\b' + re.escape(kw) + r'\b', visible_text.lower()))
    pct = (cnt / word_count * 100) if word_count > 0 else 0
    print(f" - '{kw}': {cnt} times ({pct:.2f}%)")
