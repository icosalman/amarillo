import json

with open("homepage_elementor_data.json", "r", encoding="utf-8") as f:
    data = json.load(f)

# Track modifications
modified_count = 0

def update_elementor_nodes(elements):
    global modified_count
    for el in elements:
        el_id = el.get("id")
        settings = el.get("settings", {})
        w_type = el.get("widgetType")

        # 1. Widget #6: Testimonials subtext
        if el_id == "922d88b" and "editor" in settings:
            settings["editor"] = '<p>We help homeowners across Amarillo find reliable roofing contractors for <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roof repair</a>, <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roof replacement</a>, <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage restoration</a>, and emergency roofing services.</p>'
            modified_count += 1
            print("Updated Widget #6: 922d88b (Services internal links)")

        # 2. Widget #17: Understanding Roofing in the Texas Panhandle
        elif el_id == "dd08e3f" and "editor" in settings:
            content = settings["editor"]
            content = content.replace("Frequent hailstorms", 'Frequent <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">hailstorms &amp; hail damage</a>')
            content = content.replace("Highest impact rating under UL 2218", 'Highest impact rating under UL 2218 (see our <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">hail damage roof repair guide</a>)')
            settings["editor"] = content
            modified_count += 1
            print("Updated Widget #17: dd08e3f (Hail blog guide internal links)")

        # 3. Widget #19: Why Choose Local Roofing Experts
        elif el_id == "9d9610a" and "editor" in settings:
            settings["editor"] = '<p>When you hire a local contractor, you get more than labor.</p><p>You get proven experience built for Texas High Plains weather. Learn <a href="https://amarilloroofingcontractor.com/about-us/">more about our Amarillo roofing team</a> and our dedicated workmanship.</p><p>In Amarillo, that matters.</p>'
            modified_count += 1
            print("Updated Widget #19: 9d9610a (About Us internal link)")

        # 4. Widget #40: Residential Roofing Services
        elif el_id == "b269b65" and "editor" in settings:
            content = settings["editor"]
            content = content.replace("Your home needs a strong and stable roof.", 'Your home needs a strong and stable roof. Through our complete <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roofing services</a>, we keep your home fully protected.')
            settings["editor"] = content
            modified_count += 1
            print("Updated Widget #40: b269b65 (Residential Roofing internal link)")

        # 5. Widget #42: Commercial Roofing Solutions
        elif el_id == "6968188" and "editor" in settings:
            content = settings["editor"]
            content = content.replace("Commercial roofs are different.", 'Commercial roofs require specialized expertise. Through our certified <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing solutions</a>, we handle flat and low-slope roofing systems across Amarillo.')
            settings["editor"] = content
            modified_count += 1
            print("Updated Widget #42: 6968188 (Commercial Roofing internal link)")

        # 6. Widget #44: Storm Damage Repair
        elif el_id == "eaaf5b4" and "editor" in settings:
            content = settings["editor"]
            content = content.replace("Storms can cause hidden damage.", 'Panhandle storms frequently cause hidden structural issues. Our team provides fast <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage roof repair and restoration</a>, assisting you with insurance claims.')
            settings["editor"] = content
            modified_count += 1
            print("Updated Widget #44: eaaf5b4 (Storm Damage internal link)")

        # 7. Widget #46: Gutter and Drainage Systems
        elif el_id == "2b288bc" and "editor" in settings:
            content = settings["editor"]
            content = content.replace("Water must be controlled.", 'Water must be effectively controlled and diverted away from your foundation. Our custom <a href="https://amarilloroofingcontractor.com/gutter-installation/">seamless gutter and downspout installation</a> prevents leaks and soil erosion.')
            settings["editor"] = content
            modified_count += 1
            print("Updated Widget #46: 2b288bc (Gutter Installation internal link)")

        # 8. Widget #48: Siding Services
        elif el_id == "8c404e8" and "editor" in settings:
            content = settings["editor"]
            content = content.replace("Your siding works with your roof.", 'Your siding works hand-in-hand with your roof to seal exterior walls against Panhandle winds and rain. Discover our professional <a href="https://amarilloroofingcontractor.com/siding/">exterior siding installation services</a>.')
            settings["editor"] = content
            modified_count += 1
            print("Updated Widget #48: 8c404e8 (Siding internal link)")

        # 9. Widget #50: Serving Amarillo, Canyon, Hereford, Bushland
        elif el_id == "c847849" and "editor" in settings:
            settings["editor"] = '<p>We proudly serve homeowners and businesses across the Texas Panhandle:</p><ul><li><strong>Amarillo</strong> (Potter &amp; Randall Counties)</li><li><a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/"><strong>Canyon, TX Roofing Services</strong></a></li><li><a href="https://amarilloroofingcontractor.com/hereford-tx/"><strong>Hereford, TX Roofing Services</strong></a></li><li><a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/"><strong>Bushland, TX Roofing Services</strong></a></li><li><a href="https://amarilloroofingcontractor.com/borger-tx-roofing/"><strong>Borger, TX Roofing Services</strong></a></li><li>Nearby High Plains communities</li></ul><p>Local service means faster emergency response and roofing systems built specifically for Panhandle conditions.</p>'
            modified_count += 1
            print("Updated Widget #50: c847849 (Locations internal links)")

        # 10. Widget #71: FAQ Final Answer
        elif el_id == "ad68f7e" and "editor" in settings:
            settings["editor"] = '<p>Yes.</p><p>Inspections help detect issues early before costly leaks develop. <a href="https://amarilloroofingcontractor.com/contact/">Schedule your free roof inspection with our Amarillo team today</a>.</p>'
            modified_count += 1
            print("Updated Widget #71: ad68f7e (Contact internal link)")

        # 11. Image Boxes Links (Materials)
        if el_id == "f6d7464" and w_type == "image-box":
            settings["link"] = {"url": "https://amarilloroofingcontractor.com/commercial-roofing/", "is_external": "", "nofollow": "", "custom_attributes": ""}
            modified_count += 1
            print("Added link to Flat Roofing Systems image box")
        elif el_id in ["8c2c794", "bc8925d", "be2adee"] and w_type == "image-box":
            settings["link"] = {"url": "https://amarilloroofingcontractor.com/residential-roofing/", "is_external": "", "nofollow": "", "custom_attributes": ""}
            modified_count += 1
            print(f"Added link to Residential material image box {el_id}")

        # 12. Icon Boxes Links (Common Problems)
        if el_id == "da3e9ab" and w_type == "icon-box":
            settings["link"] = {"url": "https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/", "is_external": "", "nofollow": "", "custom_attributes": ""}
            modified_count += 1
            print("Added link to Weather Wear icon box (Blog)")
        elif el_id == "0b5d9d9" and w_type == "icon-box":
            settings["link"] = {"url": "https://amarilloroofingcontractor.com/storm-damage-roofing/", "is_external": "", "nofollow": "", "custom_attributes": ""}
            modified_count += 1
            print("Added link to Wind Damage icon box (Storm Damage)")
        elif el_id == "a2d600d" and w_type == "icon-box":
            settings["link"] = {"url": "https://amarilloroofingcontractor.com/gutter-installation/", "is_external": "", "nofollow": "", "custom_attributes": ""}
            modified_count += 1
            print("Added link to Water Intrusion icon box (Gutters)")

        if "elements" in el:
            update_elementor_nodes(el["elements"])

update_elementor_nodes(data)

print(f"\nTotal Nodes Modified: {modified_count}")

with open("homepage_elementor_data_updated.json", "w", encoding="utf-8") as f:
    json.dump(data, f, ensure_ascii=False)

print("Saved homepage_elementor_data_updated.json successfully.")
