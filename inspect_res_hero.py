import urllib.request, re, json

url = 'https://amarilloroofingcontractor.com/residential-roofing/'
req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/16.5 Mobile/15E148 Safari/604.1'})

with urllib.request.urlopen(req) as resp:
    html = resp.read().decode('utf-8', errors='ignore')

print('HTML total length:', len(html))

# Search for all image tags
images = re.findall(r'<img[^>]+>', html)
print(f'Total <img> tags: {len(images)}')
for i, img in enumerate(images[:10]):
    print(f'  Img {i+1}: {img[:200]}')

# Search for background-image in inline styles
inline_bgs = re.findall(r'style="[^"]*background(?:-image)?:[^"]*"', html)
print(f'\nTotal inline background styles: {len(inline_bgs)}')
for bg in inline_bgs[:10]:
    print('  Inline bg:', bg)

# Search for background-image in CSS links or internal CSS
# What CSS files are loaded?
css_files = re.findall(r'<link[^>]+rel=["\']stylesheet["\'][^>]+href=["\']([^"\']+)["\']', html)
print(f'\nTotal CSS files linked: {len(css_files)}')
for c in css_files:
    if 'post-220' in c or 'elementor' in c:
        print('  Elementor CSS:', c)

# Let's inspect res_page_raw.json for the hero section background image!
with open('res_page_raw.json', 'r', encoding='utf-8') as f:
    res_data = json.load(f)

el_data = json.loads(res_data['meta']['_elementor_data'])
print('\nTop-level Elementor elements in Residential page:')
for idx, sec in enumerate(el_data):
    sec_id = sec.get('id')
    sec_type = sec.get('elType')
    setts = sec.get('settings', {})
    bg = setts.get('background_image', {})
    bg_color = setts.get('background_color')
    bg_type = setts.get('background_background')
    print(f'Section {idx}: id={sec_id} | elType={sec_type} | bg_type={bg_type} | bg_img={bg} | bg_color={bg_color}')
