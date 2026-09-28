const { wpRequest } = require('./wp_client');

async function updateSnippet6() {
    const code = `
// ==========================================================================
// 1. YOAST SEO TITLES & META DESCRIPTIONS (VIA DATABASE & DIRECT FILTERS)
// ==========================================================================
add_action( 'init', function () {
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
    update_post_meta( 148, '_yoast_wpseo_metadesc', 'Learn about Amarillo Roofing Contractor — your trusted, licensed & insured local roofers offering reliable repairs, replacements & storm recovery in Amarillo, TX.' );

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
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        return 'Contact Amarillo Roofing Contractor for free roof inspections, leak repairs & emergency storm damage in Texas Panhandle. Call (806) 699-8464!';
    }
    if ( is_page( 'about-us' ) || is_page( 148 ) ) {
        return 'Learn about Amarillo Roofing Contractor — your trusted, licensed & insured local roofers offering reliable repairs, replacements & storm recovery in Amarillo, TX.';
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
        return 'How to Handle Roof Hail Damage in Amarillo TX: Repair Guide';
    }
    return $title;
}, 999 );


// ==========================================================================
// 2. SERVER-SIDE H1 HEADING FIXES (CONTACT, BORGER & BUSHLAND)
// ==========================================================================

add_filter( 'elementor/widget/render_content', function ( $content, $widget ) {
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        if ( strpos( $content, 'Request a Quote' ) !== false ) {
            $content = str_replace( '<h2', '<h1', $content );
            $content = str_replace( '</h2>', '</h1>', $content );
        }
    }
    return $content;
}, 10, 2 );

add_filter( 'the_content', function ( $content ) {
    // Contact Page H1 fallback & content guarantee
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
        if ( empty( $content ) || strlen( $content ) < 1000 ) {
            if ( class_exists( '\\Elementor\\Plugin' ) ) {
                $builder_html = \\Elementor\\Plugin::$instance->frontend->get_builder_content_for_display( 152 );
                if ( ! empty( $builder_html ) ) {
                    $content = $builder_html;
                }
            }
        }
        $content = preg_replace(
            '/<h2([^>]*)>(Request a Quote From[\s\S]*?Amarillo Roofing Contractor)<\/h2>/i',
            '<h1$1>$2</h1>',
            $content,
            1
        );
    }

    // Borger TX & Bushland TX: Convert duplicate in-content H1 to H2
    if ( is_page( [ 'borger-tx-roofing', 'bushland-tx-roofing', 4860, 4856 ] ) ) {
        $content = preg_replace(
            '/<h1 class="wp-block-heading">([\s\S]*?)<\/h1>/i',
            '<h2 class="wp-block-heading">$1</h2>',
            $content,
            1
        );
    }

    return $content;
}, 99 );


// ==========================================================================
// 3. 301 REDIRECTS FOR LEGACY SERVICE AREA
// ==========================================================================
add_action( 'template_redirect', function () {
    $request_uri = trim( $_SERVER['REQUEST_URI'], '/' );
    if ( $request_uri === 'service-area' ) {
        wp_redirect( home_url( '/canyon-tx-roofing/' ), 301 );
        exit;
    }
} );


// ==========================================================================
// 4. CONTACT PAGE SCHEMA (ContactPage & LocalBusiness Schema)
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
`;

    console.log('Updating Snippet 6 with content guarantee...');
    const res = await wpRequest('/wp-json/code-snippets/v1/snippets/6', 'POST', {
        code: code,
        active: true
    });
    console.log('Snippet 6 status:', res.status, 'active:', res.data.active);
}

updateSnippet6().catch(console.error);
