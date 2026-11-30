import json, re

def optimize_comm_page():
    with open('comm_page_raw.json', 'r', encoding='utf-8') as f:
        data = json.load(f)
    el = json.loads(data['meta']['_elementor_data'])
    
    def walk(e):
        wid = e.get('id')
        wt = e.get('widgetType')
        setts = e.get('settings', {})
        
        # Section ID for locations
        if wid == '88d7447' or e.get('elType') == 'section':
            sec_str = json.dumps(e)
            if 'Serving Amarillo, Canyon' in sec_str:
                setts['_element_id'] = 'service-areas'
                
        # Form widget optimization
        if wt == 'form' and wid == 'b9388a8':
            setts['_element_id'] = 'lead-form'
            for fld in setts.get('form_fields', []):
                if fld.get('custom_id') == 'field_b8d9f47' or fld.get('field_label') == 'Phone':
                    fld['field_type'] = 'tel'
                    fld['placeholder'] = '(806) 699-8464'
            print("Optimized Commercial Form [b9388a8]")
            
        # Button widget optimization
        if wt == 'button':
            if wid == '7eb63f8': # LOCATIONS WE COVER
                setts['link'] = {'url': '#service-areas', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Locations button [7eb63f8] -> #service-areas")
                
        # Contextual Internal Links
        if wid == 'bb8b9cd': # Intro bullet list
            setts['editor'] = '<ul><li data-section-id="1hwwff0" data-start="0" data-end="122">Amarillo business roofs face extreme heat, high winds, and severe hail storms.</li><li data-section-id="12u8i7h" data-start="123" data-end="237">As a trusted <a href="https://amarilloroofingcontractor.com/">roofing contractor in Amarillo TX</a>, we install energy-efficient commercial systems that lower utility bills and withstand High Plains weather.</li><li data-section-id="s278x3" data-start="238" data-end="351">Small problems turn into costly interior leaks if ignored. Regular inspections protect your commercial asset.</li><li data-section-id="4m348n" data-start="352" data-end="474">Local experience matters. We design and install durable TPO, PVC, EPDM, and metal roofing for retail centers, industrial buildings, and offices.</li></ul>'
            print("Optimized Intro [bb8b9cd] with link to Homepage")
            
        elif wid == 'ba62ab8': # Why Climate Matters
            setts['editor'] = '<p data-start="2034" data-end="2185">Weather in this region is not mild. Summers are hot and dry. Storm seasons bring hail, heavy downpours, and wind gusts that test commercial membranes.</p><p>Proper drainage and commercial <a href="https://amarilloroofingcontractor.com/gutter-installation/">gutter and downspout systems</a> prevent ponding water from compromising flat roofs. Check out our <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo hail damage roof repair guide</a> for tips on protecting commercial assets.</p>'
            print("Optimized Climate [ba62ab8] with links to Gutters & Hail Guide")
            
        elif wid == 'c2cf2da': # Commercial Roof Repair
            setts['editor'] = '<p data-start="3326" data-end="3472">Repair work is often the first step. Not every problem needs a full replacement. In many cases, targeted repairs can restore function quickly.</p><p data-start="3474" data-end="3528">Common commercial repair needs include:</p><ul data-start="3529" data-end="3693"><li data-section-id="1x19w0h" data-start="3529" data-end="3562">sealing punctures and membrane cracks</li><li data-section-id="4lq32u" data-start="3563" data-end="3595">fixing flashing around HVAC units</li><li data-section-id="1u18t3f" data-start="3596" data-end="3629">clearing and resealing drain areas</li><li data-section-id="11e0t7x" data-start="3630" data-end="3660">stopping active leaks fast</li><li data-section-id="b63t7" data-start="3661" data-end="3693">re-securing loose perimeter metal</li></ul><p data-start="3695" data-end="3895">A small leak left alone can cause interior water damage and ruin inventory. If your facility suffered storm impact, explore our dedicated <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roofing in Amarillo</a> services for emergency repairs.</p>'
            print("Optimized Repair [c2cf2da] with link to Storm Damage")
            
        elif wid == '4b1427e': # Commercial Replacement
            setts['editor'] = '<p data-start="3940" data-end="4069">Sometimes repairs are not enough. A system reaches the end of its lifespan. At that point, replacement is the more reliable choice.</p><p>Whether managing industrial buildings or multi-family properties requiring <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roofing</a> solutions, our team delivers turnkey replacements with minimum operational disruption.</p>'
            print("Optimized Replacement [4b1427e] with link to Residential")
            
        elif wid == 'eab842c': # Service areas
            setts['editor'] = '<p data-path-to-node="38">Our commercial roofing expertise covers businesses across the Texas Panhandle:</p><ul data-path-to-node="38"><li><strong>Amarillo</strong> (Potter & Randall Counties)</li><li><a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon, TX</a></li><li><a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford, TX</a></li><li><a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/">Bushland, TX</a></li><li>Surrounding industrial and agricultural corridors</li></ul><p><a href="https://amarilloroofingcontractor.com/contact/">Contact our commercial team</a> to schedule your on-site roof assessment.</p>'
            print("Optimized Areas [eab842c] with links to Canyon, Hereford, Bushland, Contact")

        for c in e.get('elements', []):
            walk(c)
    for s in el:
        walk(s)
        
    with open('comm_elementor_data_updated.json', 'w', encoding='utf-8') as f:
        f.write(json.dumps(el))
    print("Saved comm_elementor_data_updated.json")

def optimize_gutter_page():
    with open('gutter_page_raw.json', 'r', encoding='utf-8') as f:
        data = json.load(f)
    el = json.loads(data['meta']['_elementor_data'])
    
    def walk(e):
        wid = e.get('id')
        wt = e.get('widgetType')
        setts = e.get('settings', {})
        
        # Section ID for locations
        if wid == '9f86d15' or e.get('elType') == 'section':
            sec_str = json.dumps(e)
            if 'Serving Amarillo and Nearby Areas' in sec_str:
                setts['_element_id'] = 'service-areas'
                
        # Form widget optimization
        if wt == 'form' and wid == '607687e':
            setts['_element_id'] = 'lead-form'
            for fld in setts.get('form_fields', []):
                if fld.get('custom_id') == 'field_b8d9f47' or fld.get('field_label') == 'Phone':
                    fld['field_type'] = 'tel'
                    fld['placeholder'] = '(806) 699-8464'
            print("Optimized Gutter Form [607687e]")
            
        # Button widget optimization
        if wt == 'button':
            if wid == 'cb763fc': # Free Roof Inspection
                setts['link'] = {'url': '#lead-form', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Inspection button [cb763fc] -> #lead-form")
            elif wid == 'dc8e9c8': # LOCATIONS WE COVER
                setts['link'] = {'url': '#service-areas', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Locations button [dc8e9c8] -> #service-areas")
                
        # Contextual Internal Links
        if wid == '916a684': # Intro
            setts['editor'] = '<p data-start="316" data-end="503">Your home in Amarillo faces sudden storms, strong winds, and dry spells. Water does not fall often, but when it does, it pours fast. That sudden rush of water can overwhelm your property.</p><p data-start="505" data-end="612">A proper gutter and downspout system directs water away from your foundation, protecting your structural investment. As a trusted <a href="https://amarilloroofingcontractor.com/">roofing contractor in Amarillo TX</a>, we integrate seamless gutters with complete roof protection.</p><p data-start="614" data-end="734">Without reliable gutters, water pools near walls, weakens soil, and damages siding. Local homes need systems designed to handle Amarillo weather conditions.</p>'
            print("Optimized Intro [916a684] with link to Homepage")
            
        elif wid == '4d07f85': # Hail damage gutter repair
            setts['editor'] = '<p data-path-to-node="21">Amarillo is notorious for its destructive hail storms. While shingles often take the brunt of the impact, your gutter system is equally vulnerable. Dented gutters, cracked downspouts, and loosened brackets compromise water diversion, putting your fascia and foundation at risk.</p><p>We provide full gutter restoration alongside our expert <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roof repair</a> services. For guidance on filing insurance claims after hail, review our <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo hail damage roof repair guide</a>.</p>'
            print("Optimized Hail Damage [4d07f85] with links to Storm Damage & Hail Guide")
            
        elif wid == '09bacb3': # Protecting Siding and Windows
            setts['editor'] = '<p data-start="1866" data-end="1902">Rainwater carries dirt and minerals.</p><p data-start="1904" data-end="1926">When it splashes back against your exterior, it stains paint and accelerates wood rot. A well-designed gutter setup shields your exterior brick, trim, and <a href="https://amarilloroofingcontractor.com/siding/">siding</a> from water staining and decay.</p>'
            print("Optimized Siding [09bacb3] with link to Siding")
            
        elif wid == '997f1fa': # Common materials / Roofing synergy
            setts['editor'] = '<p data-start="3696" data-end="3742">You can choose based on budget, durability, and aesthetics. Our seamless aluminum and steel gutters pair flawlessly with both <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roofing</a> shingles and commercial flat roofs.</p><p>For industrial buildings, we also engineer heavy-gauge box gutters for <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing</a> applications.</p>'
            print("Optimized Materials [997f1fa] with links to Residential & Commercial")
            
        elif wid == '3dbce7a': # Service areas
            setts['editor'] = '<p data-path-to-node="43">We take pride in serving our neighbors across the entire Texas Panhandle corridor:</p><ul><li><strong>Amarillo</strong> (Potter & Randall Counties)</li><li><a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon, TX</a></li><li><a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford, TX</a></li><li><a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/">Bushland, TX</a></li></ul><p><a href="https://amarilloroofingcontractor.com/contact/">Contact us today</a> for a free gutter inspection and estimate.</p>'
            print("Optimized Areas [3dbce7a] with links to Canyon, Hereford, Bushland, Contact")

        for c in e.get('elements', []):
            walk(c)
    for s in el:
        walk(s)
        
    with open('gutter_elementor_data_updated.json', 'w', encoding='utf-8') as f:
        f.write(json.dumps(el))
    print("Saved gutter_elementor_data_updated.json")

print("\n--- Optimizing Commercial Page ---")
optimize_comm_page()

print("\n--- Optimizing Gutter Page ---")
optimize_gutter_page()
