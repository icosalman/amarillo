// ==========================================================================
// 1. YOAST SEO TITLES & META DESCRIPTIONS (VIA DATABASE & DIRECT FILTERS)
// ==========================================================================
add_action( 'init', function () {
    // Bushland TX (4856)
    $post_4856 = get_post( 4856 );
    if ( $post_4856 && $post_4856->post_title !== 'Roofing Contractor in Bushland TX: Roof Repair and Replacement' ) {
        wp_update_post( [
            'ID' => 4856,
            'post_title' => 'Roofing Contractor in Bushland TX: Roof Repair and Replacement'
        ] );
    }
    update_post_meta( 4856, '_yoast_wpseo_title', '#1 Bushland TX Roofing Contractor | Free Inspection & Storm Repair' );
    update_post_meta( 4856, '_yoast_wpseo_metadesc', 'Trusted roofing contractor in Bushland, TX. Fast storm damage repair, Class 4 impact shingles & emergency roof leak repair. Call (806) 699-8464 for free inspection!' );

    // Canyon TX (142)
    $post_142 = get_post( 142 );
    if ( $post_142 && $post_142->post_title !== 'Canyon TX' ) {
        wp_update_post( [
            'ID' => 142,
            'post_title' => 'Canyon TX'
        ] );
    }
    update_post_meta( 142, '_yoast_wpseo_title', '#1 Roofing Contractor in Canyon TX | Roof Repair & Storm Damage' );
    update_post_meta( 142, '_yoast_wpseo_metadesc', 'Trusted roofing contractor in Canyon, TX. We offer 24/7 emergency roof leak repair, storm damage restoration & full roof replacements. Call (806) 699-8464.' );

    // Contact Page (152)
    update_post_meta( 152, '_yoast_wpseo_title', 'Contact Amarillo Roofing Contractor | Free Inspection TX' );
    update_post_meta( 152, '_yoast_wpseo_metadesc', 'Contact Amarillo Roofing Contractor for free roof inspections, leak repairs & emergency storm damage in Texas Panhandle. Call (806) 699-8464!' );

    // About Us Page (148)
    update_post_meta( 148, '_yoast_wpseo_title', 'About Us | Amarillo Roofing Contractor | Panhandle Roofers' );
    update_post_meta( 148, '_yoast_wpseo_metadesc', 'Learn about Amarillo Roofing Contractor - your trusted, licensed & insured local roofers offering reliable repairs, replacements & storm recovery in Amarillo, TX.' );

    // Siding Page (987)
    update_post_meta( 987, '_yoast_wpseo_title', 'Siding Installation & Repair Amarillo TX | Free Estimates' );
    update_post_meta( 987, '_yoast_wpseo_metadesc', 'Top-rated siding installation & repair in Amarillo TX. Durable, energy-efficient vinyl, fiber cement & metal siding. Get a free inspection & estimate today!' );

    // Hereford TX Page (3893)
    update_post_meta( 3893, '_yoast_wpseo_title', 'Roofing Contractor in Hereford TX | Roof Leak Repair & Replacement' );
    update_post_meta( 3893, '_yoast_wpseo_metadesc', 'Professional roofing contractor serving Hereford, TX. Fast roof leak repairs, residential shingle replacement & storm restoration. Call (806) 699-8464 today.' );

    // Blog Page (150)
    update_post_meta( 150, '_yoast_wpseo_title', 'Roofing Blog & Panhandle Storm Guides | Amarillo Roofing Contractor' );
    update_post_meta( 150, '_yoast_wpseo_metadesc', 'Read roofing guides, Texas Panhandle storm maintenance tips, and shingle repair advice from the local experts at Amarillo Roofing Contractor.' );

    // Hail Damage Guide Blog Post (4855)
    update_post_meta( 4855, '_yoast_wpseo_title', 'How to Handle Roof Hail Damage in Amarillo TX: Repair Guide' );
} );

// Direct Yoast Meta Filters
add_filter( 'wpseo_metadesc', function ( $desc ) {
    if ( is_single( 4855 ) || is_single( 'hail-damage-roof-repair-amarillo-guide' ) ) {
        return 'Did a Texas Panhandle hailstorm hit your roof? Learn how to detect hidden hail bruising, navigate Texas insurance claims (HB 2102), and know when to repair vs replace.';
    }
    if ( is_page( 'bushland-tx-roofing' ) || is_page( 4856 ) ) {
        return 'Trusted roofing contractor in Bushland, TX. Fast storm damage repair, Class 4 impact shingles & emergency roof leak repair. Call (806) 699-8464 for free inspection!';
    }
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        return 'Contact Amarillo Roofing Contractor for free roof inspections, leak repairs & emergency storm damage in Texas Panhandle. Call (806) 699-8464!';
    }
    if ( is_page( 'about-us' ) || is_page( 148 ) ) {
        return 'Learn about Amarillo Roofing Contractor - your trusted, licensed & insured local roofers offering reliable repairs, replacements & storm recovery in Amarillo, TX.';
    }
    if ( is_page( 'siding' ) || is_page( 987 ) ) {
        return 'Top-rated siding installation & repair in Amarillo TX. Durable, energy-efficient vinyl, fiber cement & metal siding. Get a free inspection & estimate today!';
    }
    if ( is_page( 'hereford-tx' ) || is_page( 3893 ) ) {
        return 'Professional roofing contractor serving Hereford, TX. Fast roof leak repairs, residential shingle replacement & storm restoration. Call (806) 699-8464 today.';
    }
    if ( is_page( 'blog' ) || is_page( 150 ) ) {
        return 'Read roofing guides, Texas Panhandle storm maintenance tips, and shingle repair advice from the local experts at Amarillo Roofing Contractor.';
    }
    return $desc;
}, 999 );

add_filter( 'wpseo_title', function ( $title ) {
    if ( is_page( 'bushland-tx-roofing' ) || is_page( 4856 ) ) {
        return '#1 Bushland TX Roofing Contractor | Free Inspection & Storm Repair';
    }
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        return 'Contact Amarillo Roofing Contractor | Free Inspection TX';
    }
    if ( is_page( 'about-us' ) || is_page( 148 ) ) {
        return 'About Us | Amarillo Roofing Contractor | Panhandle Roofers';
    }
    if ( is_page( 'siding' ) || is_page( 987 ) ) {
        return 'Siding Installation & Repair Amarillo TX | Free Estimates';
    }
    if ( is_page( 'hereford-tx' ) || is_page( 3893 ) ) {
        return 'Roofing Contractor in Hereford TX | Roof Leak Repair & Replacement';
    }
    if ( is_page( 'blog' ) || is_page( 150 ) ) {
        return 'Roofing Blog & Panhandle Storm Guides | Amarillo Roofing Contractor';
    }
    if ( is_single( 4855 ) || is_single( 'hail-damage-roof-repair-amarillo-guide' ) ) {
        return 'Amarillo Hail Damage Roof Repair Guide: Claims & Costs';
    }
    return $title;
}, 999 );


// ==========================================================================
// 2. CONTACT PAGE CONTENT & H1 HEADING FIXES
// ==========================================================================

add_action( 'elementor/page_templates/header-footer/before_content', function () {
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        static $rendered = false;
        if ( ! $rendered && class_exists( '\Elementor\Plugin' ) ) {
            $rendered = true;
            $html = \Elementor\Plugin::$instance->frontend->get_builder_content_for_display( 152 );
            $html = preg_replace(
                '/<h2([^>]*)>(Request a Quote From[sS]*?Amarillo Roofing Contractor)</h2>/i',
                '<h1$1>$2</h1>',
                $html,
                1
            );
            echo $html;
        }
    }
} );

add_filter( 'elementor/widget/render_content', function ( $content, $widget ) {
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        if ( strpos( $content, 'Request a Quote' ) !== false ) {
            $content = str_replace( '<h2', '<h1', $content );
            $content = str_replace( '</h2>', '</h1>', $content );
        }
    }
    return $content;
}, 10, 2 );

// ==========================================================================
// 3. 301 REDIRECTS FOR LEGACY SERVICE AREA & CANNIBALIZING HOME URLS
// ==========================================================================
add_action( 'template_redirect', function () {
    $request_uri = trim( $_SERVER['REQUEST_URI'], '/' );
    if ( $request_uri === 'service-area' ) {
        wp_redirect( home_url( '/canyon-tx-roofing/' ), 301 );
        exit;
    }
    if ( strpos( $request_uri, 'home/roof-repair' ) !== false ) {
        wp_redirect( home_url( '/residential-roofing/' ), 301 );
        exit;
    }
    if ( strpos( $request_uri, 'home/roof-damage-after-a-storm' ) !== false || strpos( $request_uri, 'home/hail-damage-roofing' ) !== false ) {
        wp_redirect( home_url( '/storm-damage-roofing/' ), 301 );
        exit;
    }
} );


// ==========================================================================
// 4. CONTACT PAGE SCHEMA
// ==========================================================================
add_action( 'wp_head', function () {
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@type": "ContactPage",
          "@id": "https://amarilloroofingcontractor.com/contact/#contactpage",
          "url": "https://amarilloroofingcontractor.com/contact/",
          "name": "Contact Amarillo Roofing Contractor",
          "description": "Contact Amarillo Roofing Contractor for free roof inspections, leak repairs & emergency storm damage in Texas Panhandle.",
          "mainEntity": {
            "@type": "RoofingContractor",
            "@id": "https://amarilloroofingcontractor.com/#roofingcontractor",
            "name": "Amarillo Roofing Contractor",
            "telephone": "(806) 699-8464",
            "email": "info@amarilloroofingcontractor.com",
            "address": {
              "@type": "PostalAddress",
              "streetAddress": "Amarillo TX",
              "addressLocality": "Amarillo",
              "addressRegion": "TX",
              "postalCode": "79101",
              "addressCountry": "US"
            },
            "openingHoursSpecification": [
              {
                "@type": "OpeningHoursSpecification",
                "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"],
                "opens": "08:00",
                "closes": "19:00"
              }
            ]
          }
        }
        </script>
        <?php
    }
}, 5 );

// ==========================================================================
// 5. BUSHLAND LOCATION PAGE SCHEMA (RoofingContractor & FAQPage Schema)
// ==========================================================================
add_action( 'wp_head', function () {
    if ( is_page( 'bushland-tx-roofing' ) || is_page( 4856 ) ) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "RoofingContractor",
              "@id": "https://amarilloroofingcontractor.com/bushland-tx-roofing/#roofingcontractor",
              "name": "Amarillo Roofing Contractor - Bushland Service Area",
              "url": "https://amarilloroofingcontractor.com/bushland-tx-roofing/",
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
                "latitude": 35.1878,
                "longitude": -102.0674
              },
              "areaServed": [
                {
                  "@type": "AdministrativeArea",
                  "name": "Bushland, TX"
                },
                {
                  "@type": "AdministrativeArea",
                  "name": "Potter County, TX"
                }
              ],
              "openingHoursSpecification": [
                {
                  "@type": "OpeningHoursSpecification",
                  "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday"],
                  "opens": "07:00",
                  "closes": "19:00"
                }
              ]
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/bushland-tx-roofing/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "Who should I call for storm damage roof repair in Bushland, TX?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "You should call a local, fully licensed and insured Texas roofing contractor specializing in insurance claims, such as Amarillo Roofing Contractor at (806) 699-8464. We provide same-day emergency tarping, free comprehensive photo inspections, and direct representation during insurance adjuster assessments."
                  }
                },
                {
                  "@type": "Question",
                  "name": "What are the benefits of Class 4 impact-resistant shingles in Bushland?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "UL 2218 Class 4 shingles undergo laboratory testing to withstand the impact of a 2-inch steel ball dropped from 20 feet without cracking. In Bushland, Class 4 shingles prevent hail ruptures, maintain roof waterproofing, and qualify homeowners for a 15% to 25% annual discount on their homeowner property insurance premiums."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How quickly can emergency roof leak repair be completed in Bushland?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Our emergency response team typically arrives within 2 to 4 hours in the Bushland area to install heavy-duty waterproof tarps and seal exposed flashings. Permanent roof repairs or full shingle replacements are scheduled immediately once weather conditions stabilize and insurance approvals are finalized."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Is metal roofing suitable for Bushland acreage homes and workshops?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Yes. 24-gauge or 26-gauge standing seam metal roofing is one of the most durable solutions for Bushland ranches and outbuildings. Metal roofs offer superior resistance to 140+ mph winds, do not absorb moisture, carry a Class A fire rating, and frequently last over 50 years with minimal maintenance."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can roofers legally waive insurance deductibles in Texas?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "No. Under Texas House Bill 2102 (effective September 1, 2019), it is a state violation for roofing contractors to pay, waive, rebate, or absorb a property owner's insurance deductible. Amarillo Roofing Contractor operates in strict compliance with Texas law, providing verified invoices and deductible documentation directly to your insurer."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }
}, 5 );
// ==========================================================================
// 6. HAIL DAMAGE GUIDE BLOG POST SCHEMA (BlogPosting & FAQPage Schema)
// ==========================================================================
add_action( 'wp_head', function () {
    if ( is_single( 4855 ) || is_single( 'hail-damage-roof-repair-amarillo-guide' ) ) {
        ?>
        <script type="application/ld+json">
        {
          "@context": "https://schema.org",
          "@graph": [
            {
              "@type": "BlogPosting",
              "@id": "https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/#article",
              "isPartOf": {
                "@type": "WebPage",
                "@id": "https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/"
              },
              "headline": "How to Handle Roof Hail Damage in Amarillo, TX: Repair & Insurance Claim Guide",
              "description": "Did a Texas Panhandle hailstorm hit your roof? Learn how to detect hidden hail bruising, navigate Texas insurance claims (HB 2102), and know when to repair vs replace.",
              "datePublished": "2026-09-27T05:51:18+00:00",
              "dateModified": "2026-11-02T12:15:00+00:00",
              "inLanguage": "en-US",
              "mainEntityOfPage": "https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/",
              "publisher": {
                "@type": "RoofingContractor",
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor",
                "name": "Amarillo Roofing Contractor",
                "telephone": "(806) 699-8464",
                "url": "https://amarilloroofingcontractor.com/"
              },
              "author": {
                "@type": "RoofingContractor",
                "@id": "https://amarilloroofingcontractor.com/#roofingcontractor",
                "name": "Amarillo Roofing Contractor"
              }
            },
            {
              "@type": "FAQPage",
              "@id": "https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/#faq",
              "mainEntity": [
                {
                  "@type": "Question",
                  "name": "Who should I call first after a hailstorm in Amarillo: the roofer or the insurance company?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Call a licensed, local roofing contractor first for a free photographic inspection. An experienced roofer verifies whether your roof sustained legitimate functional damage before you contact your insurer, avoiding unnecessary zero-dollar claims on your permanent insurance history."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How long do I have to file a hail damage roof claim in Texas?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Most standard Texas homeowners insurance policies provide up to one year (365 days) from the certified storm date to file a claim. However, you should initiate your claim within 30 to 60 days to prevent secondary weather leaks that insurance carriers may contest."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can an insurance company drop me or raise my rates for filing a hail claim in Texas?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "No. Under Texas Department of Insurance (TDI) regulations, weather-related storm damage is classified as an 'Act of God.' Insurance companies cannot cancel your policy, refuse renewal, or raise your individual premiums solely because you filed a legitimate weather claim."
                  }
                },
                {
                  "@type": "Question",
                  "name": "How much hail damage warrants a full roof replacement?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "Insurance adjusters typically require 8 to 10 verified hail strikes within a 10-foot by 10-foot (100 square feet) test square across at least two directional roof slopes. If hail strikes are widespread, soft metals are dented, and shingles fail the brittleness test, a full replacement is approved."
                  }
                },
                {
                  "@type": "Question",
                  "name": "Can a roofing contractor pay or waive my insurance deductible in Texas?",
                  "acceptedAnswer": {
                    "@type": "Answer",
                    "text": "No. Under Texas House Bill 2102 (effective September 1, 2019), it is a state violation and Class B misdemeanor for a contractor to pay, waive, rebate, or absorb an insured's deductible. Responsible Amarillo roofers operate in strict legal compliance, providing verified invoices to your carrier."
                  }
                }
              ]
            }
          ]
        }
        </script>
        <?php
    }
}, 5 );
