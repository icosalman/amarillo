import json, urllib.request, base64

# 1. READ CURRENT amarilo-seo-fixer.php
with open("amarillo-seo-fixer.php", "r", encoding="utf-8") as f:
    current_code = f.read()

# Marker before hook closing
hook_close_marker = "}, 5);"
idx = current_code.rfind(hook_close_marker)
if idx == -1:
    print("ERROR: hook_close_marker not found!")
    exit(1)

part1 = current_code[:idx].rstrip()
part2 = current_code[idx:]

borger_schema = '''

    // J. BORGER TX LOCAL LANDING PAGE SCHEMA
    if (is_page('borger-tx-roofing')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "RoofingContractor",
              "@id": "https://amarilloroofingcontractor.com/borger-tx-roofing/#roofingcontractor",
              "name": "Amarillo Roofing Contractor - Borger TX",
              "alternateName": "Borger Roofing Contractor",
              "url": "https://amarilloroofingcontractor.com/borger-tx-roofing/",
              "logo": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Logo.png",
              "image": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Flat-Roof.jpg",
              "telephone": "(806) 699-8464",
              "priceRange": "$$",
              "address": {
                "@type": "PostalAddress",
                "addressLocality": "Borger",
                "addressRegion": "TX",
                "postalCode": "79007",
                "addressCountry": "US"
              },
              "geo": {
                "@type": "GeoCoordinates",
                "latitude": 35.6678,
                "longitude": -101.3974
              },
              "areaServed": [
                {"@type": "City", "name": "Borger"},
                {"@type": "AdministrativeArea", "name": "Hutchinson County"}
              ],
              "parentOrganization": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/borger-tx-roofing/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "How quickly can you inspect a damaged roof in Borger TX?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "We provide rapid response scheduling across Borger and Hutchinson County. After severe wind or hail storms, our emergency crews arrive promptly to perform free 21-point roof damage inspections and emergency tarping if active leaks exist."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do Class 4 impact shingles reduce homeowners insurance in Borger?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Most Texas homeowners insurance carriers offer substantial annual premium discounts (often 20% to 30%) when you replace your roof with certified Class 4 impact-resistant asphalt shingles."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do you assist Borger homeowners with insurance claims?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. We document all storm damage with high-resolution photographic evidence, compile detailed repair scopes, and meet directly with your insurance company adjuster on your roof to ensure your claim is fairly evaluated."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do you offer commercial flat roofing in Borger and Hutchinson County?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. We install and repair heavy-duty commercial roofing systems including TPO, PVC, EPDM, metal roofing, and silicone restoration coatings for Borger businesses, industrial warehouses, and refinery facilities."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }
'''

full_code = part1 + borger_schema + part2

with open("amarillo-seo-fixer.php", "w", encoding="utf-8") as f:
    f.write(full_code)

print("Updated amarillo-seo-fixer.php with Borger schema! Total chars:", len(full_code))

# 2. BORGER UPDATED CONTENT HTML
borger_content = '''<!-- wp:heading {"level":1} -->
<h1 class="wp-block-heading">Roofing Contractor in Borger TX — Roof Repair &amp; Replacement</h1>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Need an experienced, trustworthy <strong>roofing contractor in Borger, TX</strong>? Located about 45 minutes northeast of Amarillo in Hutchinson County, Borger is home to hardworking Texas families, oil refineries, and local businesses that endure harsh High Plains weather swings. Between sudden Panhandle hailstorms, 60+ mph high-wind gusts, and intense summer UV heat, your roof faces relentless punishment. At <a href="https://amarilloroofingcontractor.com/">Amarillo Roofing Contractor</a>, we deliver dependable roof inspections, emergency <a href="https://amarilloroofingcontractor.com/storm-damage-roofing/">storm damage repairs</a>, and full <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roof replacements</a> for property owners across Borger.</p>
<!-- /wp:paragraph -->

<!-- wp:heading {"level":2} -->
<h2>Our Comprehensive Borger Roofing &amp; Exterior Services</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>From minor roof leak repairs to complete storm damage replacements, our certified roofing specialists handle every project with precision and care:</p>
<!-- /wp:paragraph -->

<!-- wp:list -->
<ul>
<li><strong>Hail &amp; Wind Storm Damage Repair:</strong> Prompt on-site inspections, emergency tarping, and complete storm restoration documentation. Read our <a href="https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo &amp; Panhandle hail damage repair guide</a> for essential insurance claim tips.</li>
<li><strong>Residential Shingle &amp; Metal Roof Replacement:</strong> Heavy-duty architectural and Class 4 impact-resistant asphalt shingles engineered to withstand high Texas winds. Discover our <a href="https://amarilloroofingcontractor.com/residential-roofing/">residential roofing</a> solutions.</li>
<li><strong>Commercial Flat Roof Coatings &amp; Replacement:</strong> Energy-efficient TPO, PVC, EPDM, and silicone roof coatings engineered for Borger industrial facilities, retail buildings, and refineries. Learn more about our <a href="https://amarilloroofingcontractor.com/commercial-roofing/">commercial roofing</a> systems.</li>
<li><strong>Seamless Rain Gutter Installation:</strong> Custom-fabricated 5-inch and 6-inch seamless aluminum gutters designed to divert heavy Panhandle runoff away from your foundation. Explore our <a href="https://amarilloroofingcontractor.com/gutter-installation/">gutter installation</a> services.</li>
<li><strong>Durable Siding Installation &amp; Repair:</strong> Boost thermal efficiency and protect exterior walls with weather-resistant vinyl, fiber cement, and metal <a href="https://amarilloroofingcontractor.com/siding/">siding</a>.</li>
</ul>
<!-- /wp:list -->

<!-- wp:heading {"level":2} -->
<h2>Navigating Borger Roof Insurance Claims</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Following severe Panhandle hailstorms, filing a roof insurance claim can be stressful. We simplify the entire insurance restoration process:</p>
<!-- /wp:paragraph -->

<!-- wp:list {"ordered":true} -->
<ol>
<li><strong>Free 21-Point Inspection:</strong> We document every hail bruise, granule loss spot, creased shingle, and flashing gap with high-resolution photos.</li>
<li><strong>Meeting Your Insurance Adjuster:</strong> We attend the adjuster inspection on your roof in Borger to ensure all collateral and roof damage is properly approved.</li>
<li><strong>Hassle-Free Restoration:</strong> We replace your roof using premium materials, leaving your property spotless. Most Borger homeowners only pay their policy deductible!</li>
</ol>
<!-- /wp:list -->

<!-- wp:heading {"level":2} -->
<h2>Why Homeowners in Borger, TX Choose Us</h2>
<!-- /wp:heading -->

<!-- wp:list -->
<ul>
<li>✅ <strong>Fast Response Times:</strong> Quick scheduling for roof inspections throughout Borger, Fritch, Stinnett, and Hutchinson County.</li>
<li>✅ <strong>Class 4 Shingle Discounts:</strong> Install impact-resistant shingles that qualify you for up to a 20-30% annual discount on your Texas homeowners insurance policy.</li>
<li>✅ <strong>Transparent Estimates:</strong> Honest, upfront pricing with zero hidden fees and no high-pressure sales tactics.</li>
</ul>
<!-- /wp:list -->

<!-- wp:separator -->
<hr class="wp-block-separator has-alpha-channel-opacity" />
<!-- /wp:separator -->

<!-- wp:heading {"level":2} -->
<h2>Schedule Your Free Borger Roof Inspection Today</h2>
<!-- /wp:heading -->

<!-- wp:paragraph -->
<p>Don't wait for hidden hail damage or loosened flashing to turn into costly indoor ceiling leaks. <a href="https://amarilloroofingcontractor.com/contact/">Contact Borger's trusted roofing team</a> today for a comprehensive, no-obligation inspection.</p>
<!-- /wp:paragraph -->

<!-- wp:paragraph -->
<p>📞 <strong>Call for 24/7 Emergency Service: <a href="tel:8066998464">(806) 699-8464</a></strong><br>
🌐 <strong>Also Serving: <a href="https://amarilloroofingcontractor.com/">Amarillo</a> | <a href="https://amarilloroofingcontractor.com/canyon-tx-roofing/">Canyon TX</a> | <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford TX</a> | <a href="https://amarilloroofingcontractor.com/bushland-tx-roofing/">Bushland TX</a></strong></p>
<!-- /wp:paragraph -->'''

with open("borger_content_updated.html", "w", encoding="utf-8") as f:
    f.write(borger_content)

print("Saved borger_content_updated.html successfully!")

# 3. BUSHLAND CONTENT WITH BORGER CROSS-LINK
with open("bushland_content_updated.html", "r", encoding="utf-8") as f:
    bushland_content = f.read()

if "Borger TX" not in bushland_content:
    bushland_content = bushland_content.replace(
        '| <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford TX</a>',
        '| <a href="https://amarilloroofingcontractor.com/hereford-tx/">Hereford TX</a> | <a href="https://amarilloroofingcontractor.com/borger-tx-roofing/">Borger TX</a>'
    )
    with open("bushland_content_updated.html", "w", encoding="utf-8") as f:
        f.write(bushland_content)
    print("Updated Bushland content to cross-link Borger TX!")
