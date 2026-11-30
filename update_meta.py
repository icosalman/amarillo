import json
import re
import urllib.request
import base64

with open('page_104_meta.json', 'r', encoding='utf-8') as f:
    meta_json = f.read()

if meta_json.startswith('"') and meta_json.endswith('"'):
    meta_json = json.loads(meta_json)
if isinstance(meta_json, list):
    meta_json = json.dumps(meta_json)

# 1. Update H1
meta_json = meta_json.replace(
    'Roofing Contractor in Amarillo TX \u2013 Free Estimates &amp; 24/7 Emergency Response', 
    'Roofing Contractor in Amarillo, TX'
)
meta_json = meta_json.replace(
    'Roofing Contractor in Amarillo TX - Free Estimates &amp; 24/7 Emergency Response', 
    'Roofing Contractor in Amarillo, TX'
)

# 2. Add Trust Strip Cells
trust_original = r'<p>\u2705 Licensed &amp; insured contractors serving Amarillo since day one<\/p><p>\u2705 Hail, wind &amp; storm damage specialists<\/p><p>\u2705 Most homeowners pay only their deductible<\/p>'
trust_new = trust_original + r'<p>\u2705 Workmanship Warranty on all projects<\/p><p>\u2705 Flexible Financing options available<\/p>'
meta_json = meta_json.replace(trust_original, trust_new)

# Let's check for Process steps (inspection, estimate, material, install, final)
# We will just print them first to see what we are replacing
with open("debug_process.txt", "w", encoding="utf-8") as fw:
    editors = re.findall(r'\"editor\"\s*:\s*\"(.*?)\"', meta_json)
    for e in editors:
        if 'inspection' in e.lower() or 'estimate' in e.lower() or 'final' in e.lower():
            fw.write(e + "\n---\n")

# Save updated meta temporarily
with open('page_104_meta_updated.json', 'w', encoding='utf-8') as f:
    f.write(meta_json)

print("Updated H1 and Trust strip. Wrote to page_104_meta_updated.json")
