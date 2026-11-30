import json, uuid

def make_id():
    return uuid.uuid4().hex[:7]

def build_bushland_elementor():
    elements = [
        # Hero Section
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "60", "right": "30", "bottom": "60", "left": "30", "isLinked": False},
                "background_background": "classic",
                "background_color": "#023E8A"
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Roofing Contractor in Bushland TX — Roof Repair & Replacement",
                        "header_size": "h1",
                        "align": "center",
                        "title_color": "#FFFFFF",
                        "typography_typography": "custom",
                        "typography_font_family": "Open Sans",
                        "typography_font_weight": "700"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '<p style="text-align: center; color: #f1f5f9; font-size: 1.15rem; max-width: 900px; margin: 15px auto;">Looking for a dependable, trusted <strong>roofing contractor in Bushland, TX</strong>? Located just west of Amarillo in Potter County, Bushland homes and ranches face severe Texas Panhandle windstorms, frequent hail, and intense High Plains weather swings. At <a href="https://amarilloroofingcontractor.com/" style="color: #EC7505; text-decoration: underline;">Amarillo Roofing Contractor</a>, we provide local homeowners and businesses with fast, comprehensive roof inspections, emergency <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/" style="color: #EC7505; text-decoration: underline;">storm damage repairs</a>, and full <a href="https://amarilloroofingcontractor.com/residential-roofing/" style="color: #EC7505; text-decoration: underline;">residential roof replacements</a>.</p>',
                        "align": "center"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "button",
                    "settings": {
                        "text": "Call Now (806) 699-8464",
                        "link": {"url": "tel:8066998464", "is_external": "", "nofollow": "", "custom_attributes": ""},
                        "align": "center",
                        "button_background_color": "#EC7505",
                        "button_text_color": "#FFFFFF",
                        "typography_typography": "custom",
                        "typography_font_weight": "700"
                    },
                    "elements": []
                }
            ]
        },
        # Services Section
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "50", "right": "24", "bottom": "50", "left": "24", "isLinked": False},
                "content_width": "boxed",
                "boxed_width": {"unit": "px", "size": 1140}
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Our Bushland, TX Roofing & Exterior Services",
                        "header_size": "h2",
                        "align": "left",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '''<p>Whether you need a quick leak repair after a high-wind storm or a durable new roofing system for your home or acreage, our team delivers superior craftsmanship:</p>
<ul>
<li><strong>Hail &amp; Wind Storm Damage Repair:</strong> Prompt 21-point roof inspections, emergency tarping, and complete insurance claim support. Read our <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo &amp; Bushland hail damage repair guide</a> for step-by-step claims advice.</li>
<li><strong>Residential Shingle &amp; Metal Roofing:</strong> Heavy-duty architectural shingles and long-lasting standing seam metal roofs engineered for Panhandle wind resistance. Explore our <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roofing</a> options.</li>
<li><strong>Commercial Roofing Solutions:</strong> Durable flat roof membranes (TPO, PVC, EPDM) and protective coatings for Bushland commercial properties and agricultural facilities. Learn more about our <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing</a> services.</li>
<li><strong>Seamless Gutter Installation:</strong> Protect your home's foundation and siding from heavy rainwater runoff with custom 5-inch and 6-inch <a href="https://amarilloroofingcontractor.com/gutter-installation/">seamless gutters</a>.</li>
<li><strong>Exterior Siding Installation &amp; Repair:</strong> Enhance energy efficiency and weather protection with durable vinyl, steel, and fiber cement <a href="https://amarilloroofingcontractor.com/siding/">siding</a>.</li>
</ul>'''
                    },
                    "elements": []
                }
            ]
        },
        # Built for Bushland Weather
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "50", "right": "24", "bottom": "50", "left": "24", "isLinked": False},
                "background_background": "classic",
                "background_color": "#F8FAFC"
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Built for Bushland Weather: Class 4 Impact-Resistant Roofs",
                        "header_size": "h2",
                        "align": "left",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '<p>Due to the wide-open terrain in Bushland, winds regularly exceed 50+ mph during Panhandle thunderstorm season. We specialize in installing <strong>Class 4 impact-resistant shingles</strong> and standing seam metal roofing that withstand large hailstones and qualify Bushland homeowners for substantial annual discounts on their home insurance premiums.</p>'
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Why Bushland Homeowners Choose Us",
                        "header_size": "h2",
                        "align": "left",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '''<ul>
<li>✅ <strong>Fast Local Response:</strong> Located right next door in the Amarillo metro area for same-day inspection appointments.</li>
<li>✅ <strong>Zero-Stress Insurance Claims:</strong> We meet your insurance adjuster on your roof to ensure full compensation for storm damage.</li>
<li>✅ <strong>Honest, Line-Item Quotes:</strong> Free written estimates with no hidden fees or high-pressure sales tactics.</li>
</ul>'''
                    },
                    "elements": []
                }
            ]
        },
        # CTA Section
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "50", "right": "24", "bottom": "50", "left": "24", "isLinked": False},
                "align_items": "center"
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Schedule Your Free Bushland Roof Inspection Today",
                        "header_size": "h2",
                        "align": "center",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '''<p style="text-align: center;">Don't let minor roof damage become a major problem inside your home. Call Bushland's reliable local roofers today or <a href="https://amarilloroofingcontractor.com/contact/">contact us online</a> for a free inspection and detailed written quote.</p>
<p style="text-align: center;">📞 <strong>Call Today: <a href="tel:8066998464">(806) 699-8464</a></strong><br>
🌐 <strong>Also serving: <a href="https://amarilloroofingcontractor.com/">Amarillo</a> | <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon TX</a> | <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford TX</a> | <a href="https://amarilloroofingcontractor.com/borger-tx-roofing/">Borger TX</a></strong></p>''',
                        "align": "center"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "button",
                    "settings": {
                        "text": "Get Your Free Inspection Today",
                        "link": {"url": "https://amarilloroofingcontractor.com/contact/", "is_external": "", "nofollow": "", "custom_attributes": ""},
                        "align": "center",
                        "button_background_color": "#EC7505",
                        "button_text_color": "#FFFFFF",
                        "typography_typography": "custom",
                        "typography_font_weight": "700"
                    },
                    "elements": []
                }
            ]
        }
    ]
    return elements

def build_borger_elementor():
    elements = [
        # Hero Section
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "60", "right": "30", "bottom": "60", "left": "30", "isLinked": False},
                "background_background": "classic",
                "background_color": "#023E8A"
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Roofing Contractor in Borger TX — Roof Repair & Replacement",
                        "header_size": "h1",
                        "align": "center",
                        "title_color": "#FFFFFF",
                        "typography_typography": "custom",
                        "typography_font_family": "Open Sans",
                        "typography_font_weight": "700"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '<p style="text-align: center; color: #f1f5f9; font-size: 1.15rem; max-width: 900px; margin: 15px auto;">Need an experienced, trustworthy <strong>roofing contractor in Borger, TX</strong>? Located about 45 minutes northeast of Amarillo in Hutchinson County, Borger is home to hardworking Texas families, oil refineries, and local businesses that endure harsh High Plains weather swings. Between sudden Panhandle hailstorms, 60+ mph high-wind gusts, and intense summer UV heat, your roof faces relentless punishment. At <a href="https://amarilloroofingcontractor.com/" style="color: #EC7505; text-decoration: underline;">Amarillo Roofing Contractor</a>, we deliver dependable roof inspections, emergency <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/" style="color: #EC7505; text-decoration: underline;">storm damage repairs</a>, and full <a href="https://amarilloroofingcontractor.com/residential-roofing/" style="color: #EC7505; text-decoration: underline;">residential roof replacements</a> for property owners across Borger.</p>',
                        "align": "center"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "button",
                    "settings": {
                        "text": "Call Now (806) 699-8464",
                        "link": {"url": "tel:8066998464", "is_external": "", "nofollow": "", "custom_attributes": ""},
                        "align": "center",
                        "button_background_color": "#EC7505",
                        "button_text_color": "#FFFFFF",
                        "typography_typography": "custom",
                        "typography_font_weight": "700"
                    },
                    "elements": []
                }
            ]
        },
        # Services Section
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "50", "right": "24", "bottom": "50", "left": "24", "isLinked": False},
                "content_width": "boxed",
                "boxed_width": {"unit": "px", "size": 1140}
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Our Comprehensive Borger Roofing & Exterior Services",
                        "header_size": "h2",
                        "align": "left",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '''<p>From minor roof leak repairs to complete storm damage replacements, our certified roofing specialists handle every project with precision and care:</p>
<ul>
<li><strong>Hail &amp; Wind Storm Damage Repair:</strong> Prompt on-site inspections, emergency tarping, and complete storm restoration documentation. Read our <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo &amp; Panhandle hail damage repair guide</a> for essential insurance claim tips.</li>
<li><strong>Residential Shingle &amp; Metal Roof Replacement:</strong> Heavy-duty architectural and Class 4 impact-resistant asphalt shingles engineered to withstand high Texas winds. Discover our <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roofing</a> solutions.</li>
<li><strong>Commercial Flat Roof Coatings &amp; Replacement:</strong> Energy-efficient TPO, PVC, EPDM, and silicone roof coatings engineered for Borger industrial facilities, retail buildings, and refineries. Learn more about our <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing</a> systems.</li>
<li><strong>Seamless Rain Gutter Installation:</strong> Custom-fabricated 5-inch and 6-inch seamless aluminum gutters designed to divert heavy Panhandle runoff away from your foundation. Explore our <a href="https://amarilloroofingcontractor.com/gutter-installation/">gutter installation</a> services.</li>
<li><strong>Durable Siding Installation &amp; Repair:</strong> Boost thermal efficiency and protect exterior walls with weather-resistant vinyl, fiber cement, and metal <a href="https://amarilloroofingcontractor.com/siding/">siding</a>.</li>
</ul>'''
                    },
                    "elements": []
                }
            ]
        },
        # Insurance Claims & Why Choose Us Section
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "50", "right": "24", "bottom": "50", "left": "24", "isLinked": False},
                "background_background": "classic",
                "background_color": "#F8FAFC"
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Navigating Borger Roof Insurance Claims",
                        "header_size": "h2",
                        "align": "left",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '''<p>Following severe Panhandle hailstorms, filing a roof insurance claim can be stressful. We simplify the entire insurance restoration process:</p>
<ol>
<li><strong>Free 21-Point Inspection:</strong> We document every hail bruise, granule loss spot, creased shingle, and flashing gap with high-resolution photos.</li>
<li><strong>Meeting Your Insurance Adjuster:</strong> We attend the adjuster inspection on your roof in Borger to ensure all collateral and roof damage is properly approved.</li>
<li><strong>Hassle-Free Restoration:</strong> We replace your roof using premium materials, leaving your property spotless. Most Borger homeowners only pay their policy deductible!</li>
</ol>'''
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Why Homeowners in Borger, TX Choose Us",
                        "header_size": "h2",
                        "align": "left",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '''<ul>
<li>✅ <strong>Fast Response Times:</strong> Quick scheduling for roof inspections throughout Borger, Fritch, Stinnett, and Hutchinson County.</li>
<li>✅ <strong>Class 4 Shingle Discounts:</strong> Install impact-resistant shingles that qualify you for up to a 20-30% annual discount on your Texas homeowners insurance policy.</li>
<li>✅ <strong>Transparent Estimates:</strong> Honest, upfront pricing with zero hidden fees and no high-pressure sales tactics.</li>
</ul>'''
                    },
                    "elements": []
                }
            ]
        },
        # CTA Section
        {
            "id": make_id(),
            "elType": "container",
            "isInner": False,
            "settings": {
                "flex_direction": "column",
                "padding": {"unit": "px", "top": "50", "right": "24", "bottom": "50", "left": "24", "isLinked": False},
                "align_items": "center"
            },
            "elements": [
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "heading",
                    "settings": {
                        "title": "Schedule Your Free Borger Roof Inspection Today",
                        "header_size": "h2",
                        "align": "center",
                        "title_color": "#023E8A"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "text-editor",
                    "settings": {
                        "editor": '''<p style="text-align: center;">Don't wait for hidden hail damage or loosened flashing to turn into costly indoor ceiling leaks. <a href="https://amarilloroofingcontractor.com/contact/">Contact Borger's trusted roofing team</a> today for a comprehensive, no-obligation inspection.</p>
<p style="text-align: center;">📞 <strong>Call for 24/7 Emergency Service: <a href="tel:8066998464">(806) 699-8464</a></strong><br>
🌐 <strong>Also Serving: <a href="https://amarilloroofingcontractor.com/">Amarillo</a> | <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon TX</a> | <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford TX</a> | <a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/">Bushland TX</a></strong></p>''',
                        "align": "center"
                    },
                    "elements": []
                },
                {
                    "id": make_id(),
                    "elType": "widget",
                    "widgetType": "button",
                    "settings": {
                        "text": "Get Your Free Inspection Today",
                        "link": {"url": "https://amarilloroofingcontractor.com/contact/", "is_external": "", "nofollow": "", "custom_attributes": ""},
                        "align": "center",
                        "button_background_color": "#EC7505",
                        "button_text_color": "#FFFFFF",
                        "typography_typography": "custom",
                        "typography_font_weight": "700"
                    },
                    "elements": []
                }
            ]
        }
    ]
    return elements

bushland_el = build_bushland_elementor()
borger_el = build_borger_elementor()

with open('bushland_elementor_data.json', 'w', encoding='utf-8') as f:
    json.dump(bushland_el, f, indent=2)

with open('borger_elementor_data.json', 'w', encoding='utf-8') as f:
    json.dump(borger_el, f, indent=2)

print("Generated bushland_elementor_data.json and borger_elementor_data.json successfully!")
