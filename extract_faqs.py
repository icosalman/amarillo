import json, re

def extract_faqs_from_page(filename, name):
    print(f"\n=================== {name} FAQs ===================")
    with open(filename, 'r', encoding='utf-8') as f:
        d = json.load(f)
    content = d.get('content', {}).get('rendered', '')
    
    # Extract questions and answers from rendered content
    # Find accordion blocks or H3 followed by content
    # In Elementor, accordions have <div class="elementor-tab-title"...><h3...>Question</h3> and <div class="elementor-tab-content"...>Answer</div>
    # Or find all H3 in FAQ section
    h3_matches = list(re.finditer(r'<h3[^>]*>(.*?)</h3>', content, re.I | re.S))
    for m in h3_matches:
        q_text = ' '.join(re.sub(r'<[^>]+>', ' ', m.group(1)).split())
        # check if it's an FAQ question
        if any(w in q_text.lower() for w in ['what', 'how', 'can', 'should', 'is', 'do', 'are']):
            # grab following text until next tag
            start = m.end()
            next_part = content[start:start+1000]
            ans_m = re.search(r'<p[^>]*>(.*?)</p>', next_part, re.I | re.S)
            ans = ' '.join(re.sub(r'<[^>]+>', ' ', ans_m.group(1)).split()) if ans_m else ''
            print(f"Q: {q_text}")
            print(f"A: {ans}\n")

extract_faqs_from_page('comm_page_raw.json', 'COMMERCIAL ROOFING')
extract_faqs_from_page('gutter_page_raw.json', 'GUTTER INSTALLATION')
