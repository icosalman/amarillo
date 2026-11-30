import json

with open("amarillo-seo-fixer.php", "r", encoding="utf-8") as f:
    current_code = f.read()

# Let's verify where section 5 ends
# Currently line 510:
#     }
# }, 5);
# 
# // 6. UX & JAVASCRIPT FIXES: Phone inputs, CTA buttons & smooth scrolling

split_marker = "// 6. UX & JAVASCRIPT FIXES"
if split_marker not in current_code:
    print("ERROR: split marker not found!")
    exit(1)

parts = current_code.split(split_marker)
part1 = parts[0].rstrip()
part2 = split_marker + parts[1]

# Remove the closing `}, 5);` from part1 so we can append our new schemas
hook_end_marker = "}, 5);"
if hook_end_marker not in part1:
    print("ERROR: hook_end_marker not found in part1!")
    exit(1)

idx = part1.rfind(hook_end_marker)
part1_body = part1[:idx].rstrip()

new_schemas = '''

    // F. SIDING SERVICES SCHEMA
    if (is_page('siding')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "Service",
              "@id": "https://amarilloroofingcontractor.com/siding/#service",
              "name": "Siding Installation & Repair in Amarillo TX",
              "serviceType": "Siding Installation & Repair",
              "description": "Professional siding installation, repair, and replacement in Amarillo TX. High-performance vinyl, fiber cement, engineered wood, and metal siding built for Panhandle wind and hail.",
              "provider": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              },
              "areaServed": [
                {"@type": "City", "name": "Amarillo"},
                {"@type": "City", "name": "Canyon"},
                {"@type": "City", "name": "Bushland"},
                {"@type": "City", "name": "Hereford"},
                {"@type": "AdministrativeArea", "name": "Potter County"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ],
              "hasOfferCatalog": {
                "@type": "OfferCatalog",
                "name": "Siding Services",
                "itemListElement": [
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Vinyl Siding Installation"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Fiber Cement & Hardie Board Siding"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Metal & Steel Siding Systems"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Hail & Storm Damage Siding Repair"}},
                  {"@type": "Offer", "itemOffered": {"@type": "Service", "name": "Exterior Moisture Barrier & Insulation Upgrades"}}
                ]
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/siding/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "How long does siding last in Amarillo?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Lifespan depends on the material chosen: Vinyl siding lasts 20 to 30 years, Fiber cement siding lasts 30 to 50 years, and heavy-gauge metal siding can last even longer under Texas Panhandle weather conditions."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can new siding reduce energy bills?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Properly installed siding includes modern moisture barriers and insulated backer board that dramatically reduce thermal transfer, keeping your home cooler during scorching Amarillo summers and warmer during winter freezes."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do Panhandle storms damage siding?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Severe hailstorms and 60+ mph wind gusts common in Amarillo can crack vinyl, dent metal panels, or loosen fasteners. We provide comprehensive storm damage inspections and insurance claim support."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Should I repair or replace my siding?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Isolated impact marks or loose fasteners can be quickly repaired. However, widespread cracking, warped panels, or concealed moisture intrusion behind the wall envelope warrant a full siding replacement."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Is siding worth the investment?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. New siding dramatically improves curb appeal and resale value, lowers heating and cooling costs, and protects your home's structural framing from moisture damage, rot, and pest intrusion."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }

    // G. CANYON TX LOCAL LANDING PAGE SCHEMA
    if (is_page('canyon-tx-roofing')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "RoofingContractor",
              "@id": "https://amarilloroofingcontractor.com/canyon-tx-roofing/#roofingcontractor",
              "name": "Amarillo Roofing Contractor - Canyon TX",
              "alternateName": "Canyon Roofing Contractor",
              "url": "https://amarilloroofingcontractor.com/canyon-tx-roofing/",
              "logo": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Logo.png",
              "image": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Flat-Roof.jpg",
              "telephone": "(806) 699-8464",
              "priceRange": "$$",
              "address": {
                "@type": "PostalAddress",
                "addressLocality": "Canyon",
                "addressRegion": "TX",
                "postalCode": "79015",
                "addressCountry": "US"
              },
              "geo": {
                "@type": "GeoCoordinates",
                "latitude": 34.9803,
                "longitude": -101.9188
              },
              "areaServed": [
                {"@type": "City", "name": "Canyon"},
                {"@type": "AdministrativeArea", "name": "Randall County"}
              ],
              "parentOrganization": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/canyon-tx-roofing/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "How do I know if my roof in Canyon TX needs repair?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Common signs include missing or lifted shingles, water stains on ceilings, leaks after heavy rain, or visible storm damage after severe Randall County wind and hail."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Is hail damage a common roofing issue in Canyon?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Hailstorms are frequent in the Texas Panhandle. Even small hail can bruise shingles, compromise granule protection, and create hidden leaks that deteriorate your roof over time."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How long does a residential roof last in Canyon TX?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Standard architectural asphalt shingles last 20 to 25 years. However, Class 4 impact-resistant shingles and standing seam metal roofing last significantly longer under High Plains weather."
                  }
                },
                {
                  "@type": "Question",
                  "name": "What roofing materials work best for Canyon homes?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Class 4 impact-resistant shingles are the most popular choice for Canyon homeowners due to their hail resistance and insurance premium discounts. Standing seam metal is also exceptional for wind resistance."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How often should I schedule a roof inspection in Canyon?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "At least once per year and immediately after any severe storm. Proactive inspections detect loose flashing and hairline punctures before water reaches attic insulation."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can strong Canyon winds damage a roof without visible signs?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. High winds frequently break the adhesive seal beneath shingles and loosen metal perimeter flashing without tearing shingles completely away, causing concealed leaks."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }

    // H. HEREFORD TX LOCAL LANDING PAGE SCHEMA
    if (is_page('hereford-tx')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "RoofingContractor",
              "@id": "https://amarilloroofingcontractor.com/hereford-tx/#roofingcontractor",
              "name": "Amarillo Roofing Contractor - Hereford TX",
              "alternateName": "Hereford Roofing Contractor",
              "url": "https://amarilloroofingcontractor.com/hereford-tx/",
              "logo": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Logo.png",
              "image": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Flat-Roof.jpg",
              "telephone": "(806) 699-8464",
              "priceRange": "$$",
              "address": {
                "@type": "PostalAddress",
                "addressLocality": "Hereford",
                "addressRegion": "TX",
                "postalCode": "79045",
                "addressCountry": "US"
              },
              "geo": {
                "@type": "GeoCoordinates",
                "latitude": 34.8151,
                "longitude": -102.3977
              },
              "areaServed": [
                {"@type": "City", "name": "Hereford"},
                {"@type": "AdministrativeArea", "name": "Deaf Smith County"}
              ],
              "parentOrganization": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/hereford-tx/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "What roofing services are available in Hereford TX?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "We provide complete residential shingle and metal roofing, commercial flat roofing (TPO, PVC, coatings), emergency storm damage roof repair, and seamless gutter installation throughout Hereford and Deaf Smith County."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do you assist with insurance claims for storm damage in Hereford?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Our team conducts full 21-point roof damage assessments, documents all wind and hail impacts, and meets directly with your insurance adjuster to ensure your property is fully restored."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Which roofing systems withstand Hereford's rural agricultural weather?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Class 4 impact-resistant shingles and heavy-gauge standing seam metal roofing are ideal for Hereford, providing maximum resistance against high winds, severe hail, and blowing dust."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How quickly can I get a free roofing estimate in Hereford?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "We offer fast scheduling across the Hereford corridor, providing free on-site inspections and honest itemized estimates within 24 to 48 hours."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }

    // I. BUSHLAND TX LOCAL LANDING PAGE SCHEMA
    if (is_page('bushland-tx-roofing')) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "RoofingContractor",
              "@id": "https://amarilloroofingcontractor.com/bushland-tx-roofing/#roofingcontractor",
              "name": "Amarillo Roofing Contractor - Bushland TX",
              "alternateName": "Bushland Roofing Contractor",
              "url": "https://amarilloroofingcontractor.com/bushland-tx-roofing/",
              "logo": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Logo.png",
              "image": "https://amarilloroofingcontractor.com/wp-content/uploads/2025/12/Flat-Roof.jpg",
              "telephone": "(806) 699-8464",
              "priceRange": "$$",
              "address": {
                "@type": "PostalAddress",
                "addressLocality": "Bushland",
                "addressRegion": "TX",
                "postalCode": "79012",
                "addressCountry": "US"
              },
              "geo": {
                "@type": "GeoCoordinates",
                "latitude": 35.1917,
                "longitude": -102.0674
              },
              "areaServed": [
                {"@type": "City", "name": "Bushland"},
                {"@type": "AdministrativeArea", "name": "Potter County"}
              ],
              "parentOrganization": {
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor"
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/bushland-tx-roofing/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "Why do Bushland homes need high-wind roofing systems?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Because of Bushland's open plains topography, wind speeds regularly exceed 50+ mph during Panhandle storm seasons. We install reinforced starter courses, Class 4 impact shingles, and standing seam metal designed to eliminate shingle blow-offs."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do Class 4 impact shingles lower insurance costs in Bushland?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. Most Texas homeowners insurance providers offer significant premium discounts (up to 20-30%) when you install certified Class 4 impact-resistant shingles on your Bushland home."
                  }
                },
                {
                  "@type": "Question",
                  "name": "What should I do after hail hits my Bushland property?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Contact us immediately for a free 21-point roof inspection. Hail strikes crush the fiberglass mat beneath granules, causing leaks that often remain invisible from ground level until severe water stains appear."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Do you repair roofs for Bushland ranches, barns, and outbuildings?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. We service residential homes, rural ranches, acreage properties, barns, and commercial structures throughout Bushland and western Potter County."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }
}, 5);

'''

full_updated_code = part1_body + new_schemas + part2

with open("amarillo-seo-fixer.php", "w", encoding="utf-8") as f:
    f.write(full_updated_code)

print("Updated amarillo-seo-fixer.php with all schemas successfully! Total length:", len(full_updated_code))
