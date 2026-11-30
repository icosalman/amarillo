import json, re

def optimize_storm_page():
    with open('storm_page_raw.json', 'r', encoding='utf-8') as f:
        data = json.load(f)
    
    el = json.loads(data['meta']['_elementor_data'])
    
    def walk(e):
        wid = e.get('id')
        wt = e.get('widgetType')
        setts = e.get('settings', {})
        
        # Section ID for locations
        if wid == '0f5d098' or e.get('elType') == 'section':
            # Check if this section contains the Serving Amarillo text
            sec_str = json.dumps(e)
            if 'Serving Amarillo and Nearby Areas' in sec_str:
                setts['_element_id'] = 'service-areas'
        
        # Typo fix: Don't Wail -> Don't Wait
        if "Don't Wail" in setts.get('title', ''):
            setts['title'] = "Don't Wait Until Damage Gets Worse"
            print("Fixed typo: Don't Wail -> Don't Wait on Storm page")
            
        # Form widget optimization
        if wt == 'form' and wid == '5482da3':
            setts['_element_id'] = 'lead-form'
            for fld in setts.get('form_fields', []):
                if fld.get('custom_id') == 'field_b8d9f47' or fld.get('field_label') == 'Phone':
                    fld['field_type'] = 'tel'
                    fld['placeholder'] = '(806) 699-8464'
            print("Optimized Form widget [5482da3] (id='lead-form', phone='tel')")
            
        # Button widget optimization
        if wt == 'button':
            if wid == '97ea3e5': # Call Now
                setts['link'] = {'url': 'tel:8066998464', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Call button [97ea3e5] -> tel:8066998464")
            elif wid == 'c3f422c': # Free Roof Inspection
                setts['link'] = {'url': '#lead-form', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Inspection button [c3f422c] -> #lead-form")
            elif wid == 'f74c4e1': # LOCATIONS WE COVER
                setts['link'] = {'url': '#service-areas', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Locations button [f74c4e1] -> #service-areas")
                
        # Contextual Internal Links
        if wid == 'fed34cc': # Intro
            setts['editor'] = '<p data-start="314" data-end="440">Storms in Amarillo can change fast. One moment it is calm. Next, you have hail, strong wind, and heavy rain hitting your roof.</p><p data-start="442" data-end="475">Your roof takes the first impact.</p><p data-start="477" data-end="614"><strong data-start="477" data-end="507">Storm damage (definition):</strong> Damage caused by sudden weather events like hail, wind, or falling debris that weaken your roofing system.</p><p data-start="616" data-end="731">If damage is not handled early, small issues can turn into costly repairs. As trusted <a href="https://amarilloroofingcontractor.com/">roofing contractors in Amarillo TX</a>, we help you take immediate action when severe weather strikes.</p>'
            print("Optimized Text Editor [fed34cc] with link to Homepage")
            
        elif wid == 'e02a5cb': # Hail damage
            setts['editor'] = '<p data-start="1831" data-end="1879">Hail does not always break your roof right away.</p><p data-start="1881" data-end="1904">Instead, it weakens it.</p><p data-start="1906" data-end="2011"><strong data-start="1906" data-end="1932">Granules (definition):</strong> Small protective particles on shingles that block UV rays and protect asphalt.</p><p data-start="2013" data-end="2028">When hail hits:</p><ul data-start="2029" data-end="2116"><li data-section-id="y3zdo" data-start="2029" data-end="2060">Granules loosen or fall off</li><li data-section-id="eqnw5b" data-start="2061" data-end="2089">Shingles lose protection</li><li data-section-id="1up18tg" data-start="2090" data-end="2116">Sun exposure increases</li></ul><p data-start="2118" data-end="2162">Over time, this leads to cracking and leaks. Read our in-depth <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo hail damage roof repair guide</a> to learn how hail compromises your shingles and how to navigate insurance claims.</p><p data-start="2164" data-end="2255">According to roofing industry studies, granule loss reduces shingle lifespan significantly.</p>'
            print("Optimized Text Editor [e02a5cb] with link to Hail Guide")
            
        elif wid == '252397f': # Step 1 icon box
            setts['description_text'] = 'We check the entire system.<br><br>This includes:<br><br>• shingles <br>• flashing <br>• vents <br>• <a href="https://amarilloroofingcontractor.com/gutter-installation/" style="color:#EC7505;font-weight:600;text-decoration:underline;">gutters and downspouts</a><br><br>We look for both visible and hidden damage.\n'
            print("Optimized Icon Box [252397f] with link to Gutter Installation")
            
        elif wid == '80a52fd': # Step 4 icon box
            setts['description_text'] = 'We complete the work using materials suited for High Plains weather, from precision repairs to complete <a href="https://amarilloroofingcontractor.com/residential-roofing/" style="color:#EC7505;font-weight:600;text-decoration:underline;">residential roof replacement</a>.<br><br>The goal is long-term performance, not short-term fixes.'
            print("Optimized Icon Box [80a52fd] with link to Residential Roofing")
            
        elif wid == '5b487a2': # Insurance section
            setts['editor'] = '<p data-start="4011" data-end="4054">Many homeowners are unsure about insurance claims after a Panhandle storm.</p><p>We provide full documentation and work alongside your insurance adjuster to ensure your property is restored properly. <a href="https://amarilloroofingcontractor.com/contact/">Contact our team</a> to schedule an emergency inspection.</p>'
            print("Optimized Text Editor [5b487a2] with link to Contact page")
            
        elif wid == '9a5af2b': # Service areas
            setts['editor'] = '<p data-start="6182" data-end="6235">Storm damage repair is available across nearby areas:</p><ul data-start="6237" data-end="6319"><li><strong>Amarillo</strong> (Potter & Randall Counties)</li><li><a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon, TX</a></li><li><a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/">Bushland, TX</a></li><li><a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford, TX</a></li><li>Surrounding Texas Panhandle region</li></ul>'
            print("Optimized Text Editor [9a5af2b] with links to Canyon, Bushland, Hereford")

        for c in e.get('elements', []):
            walk(c)
            
    for s in el:
        walk(s)
        
    updated_json_str = json.dumps(el)
    with open('storm_elementor_data_updated.json', 'w', encoding='utf-8') as f:
        f.write(updated_json_str)
    print("Saved storm_elementor_data_updated.json")

def optimize_res_page():
    with open('res_page_raw.json', 'r', encoding='utf-8') as f:
        data = json.load(f)
        
    el = json.loads(data['meta']['_elementor_data'])
    
    def walk(e):
        wid = e.get('id')
        wt = e.get('widgetType')
        setts = e.get('settings', {})
        
        # Section ID for locations
        if wid == '6342b74' or e.get('elType') == 'section':
            sec_str = json.dumps(e)
            if 'Proudly Serving Amarillo' in sec_str:
                setts['_element_id'] = 'service-areas'
                
        # Typo fix: Don't Wail -> Don't Wait
        if "Don't Wail" in setts.get('title', ''):
            setts['title'] = "Don't Wait Until Damage Gets Worse"
            print("Fixed typo: Don't Wail -> Don't Wait on Residential page")
            
        # Form widget optimization
        if wt == 'form' and wid == 'b444848':
            setts['_element_id'] = 'lead-form'
            for fld in setts.get('form_fields', []):
                if fld.get('custom_id') == 'field_b8d9f47' or fld.get('field_label') == 'Phone':
                    fld['field_type'] = 'tel'
                    fld['placeholder'] = '(806) 699-8464'
            print("Optimized Form widget [b444848] (id='lead-form', phone='tel')")
            
        # Button widget optimization
        if wt == 'button':
            if wid == '2162d95': # Call Now
                setts['link'] = {'url': 'tel:8066998464', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Call button [2162d95] -> tel:8066998464")
            elif wid == '74dceca': # Free Roof Inspection
                setts['link'] = {'url': '#lead-form', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Inspection button [74dceca] -> #lead-form")
            elif wid == '60289f9': # LOCATIONS WE COVER
                setts['link'] = {'url': '#service-areas', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Locations button [60289f9] -> #service-areas")
            elif wid == '9f464b3': # Get A Free Quote
                setts['link'] = {'url': '#lead-form', 'is_external': '', 'nofollow': '', 'custom_attributes': ''}
                print("Optimized Quote button [9f464b3] -> #lead-form")
                
        # Contextual Internal Links
        if wid == '1c03ac7': # Intro
            setts['editor'] = '<p data-start="107" data-end="203">The High Plains climate is hard on roofs.<br data-start="148" data-end="151" />You face high winds, hail, and strong UV exposure.</p><p data-start="205" data-end="326">Standard materials break down faster here.<br data-start="247" data-end="250" />That is why <strong data-start="262" data-end="297">residential roofing in Amarillo</strong> must match local conditions. At <a href="https://amarilloroofingcontractor.com/">Amarillo Roofing Contractor</a>, we engineer every roof system specifically for Texas Panhandle weather.</p><p data-start="328" data-end="407">Do you want a system built for real weather?<br data-start="372" data-end="375" />Or a one-size-fits-all approach?</p><p data-start="409" data-end="421">We focus on:</p><ul data-start="423" data-end="563"><li data-start="423" data-end="464"><p data-start="425" data-end="464">Climate-specific installation methods</p></li><li data-start="465" data-end="512"><p data-start="467" data-end="512">Durable materials tested for Panhandle wind</p></li><li data-start="513" data-end="563"><p data-start="515" data-end="563">Detailed inspections and proactive maintenance</p></li></ul><p data-start="565" data-end="665">Local expertise means fewer surprises.<br data-start="603" data-end="606" />It also means clearer communication and steady workmanship.</p><p data-start="667" data-end="718" data-is-last-node="" data-is-only-node="">You get long-term protection, not short-term fixes.</p>'
            print("Optimized Text Editor [1c03ac7] with link to Homepage")
            
        elif wid == 'd717a1f': # Comprehensive services
            setts['editor'] = '<p>Our residential roofing services cover every stage of your roof’s lifecycle. From new shingle installations to routine maintenance, <a href="https://amarilloroofingcontractor.com/gutter-installation/">seamless gutter installation</a>, and even large-scale <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing</a> solutions, we build systems designed to withstand the Texas elements.</p>'
            print("Optimized Text Editor [d717a1f] with links to Gutters & Commercial")
            
        elif wid == '0d9b8e4': # Storm and hail restoration
            setts['editor'] = '<p data-start="54" data-end="246">Did a recent storm damage your home?<br data-start="90" data-end="93" />In Amarillo, hail and strong winds often cause <em>hidden damage</em>. That means problems like shingle bruising or broken seals you cannot see from the ground. Explore our dedicated <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roofing in Amarillo</a> services for rapid emergency response.</p><p data-start="248" data-end="356">Hail bruising weakens the shingle’s protective layer.<br data-start="301" data-end="304" />Seal failure allows wind to lift shingles over time. For step-by-step insurance guidance, see our <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo hail damage repair guide</a>.</p><p data-start="358" data-end="474">We provide detailed roof inspections and high-resolution photo reports.<br data-start="429" data-end="432" />You see the true condition of your system.</p><p data-start="476" data-end="626" data-is-last-node="" data-is-only-node="">While we are not insurance adjusters, we document the facts clearly.<br data-start="544" data-end="547" />That helps you move forward with repairs and restore your home with confidence.</p>'
            print("Optimized Text Editor [0d9b8e4] with links to Storm Damage & Hail Guide")
            
        elif wid == 'ce938d6': # Serving Amarillo, Canyon, Bushland, Hereford
            setts['editor'] = '<p data-start="76" data-end="235">Our residential roofing services cover Amarillo and nearby Panhandle communities.<br data-start="157" data-end="160" />You receive consistent quality and clear communication wherever you live.</p><p data-start="237" data-end="421" data-is-last-node="" data-is-only-node="">From family homes in <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon, TX</a> to rural properties near <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford, TX</a> or <a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/">Bushland, TX</a>, every project follows the same process—careful planning, skilled workmanship, and strong attention to detail. <a href="https://amarilloroofingcontractor.com/contact/">Get in touch today</a> for your free residential estimate.</p>'
            print("Optimized Text Editor [ce938d6] with links to Canyon, Hereford, Bushland, Contact")

        for c in e.get('elements', []):
            walk(c)
            
    for s in el:
        walk(s)
        
    updated_json_str = json.dumps(el)
    with open('res_elementor_data_updated.json', 'w', encoding='utf-8') as f:
        f.write(updated_json_str)
    print("Saved res_elementor_data_updated.json")

print("\n--- Optimizing Storm Page ---")
optimize_storm_page()

print("\n--- Optimizing Residential Page ---")
optimize_res_page()
