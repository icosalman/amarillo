const { wpRequest } = require('./wp_client');
const fs = require('fs');

async function deploySnippet6() {
    console.log('1. Preparing perfected Snippet 6 code...');

    const code = `
// ==========================================================================
// 1. YOAST SEO TITLES & META DESCRIPTIONS (VIA DATABASE & DIRECT FILTERS)
// ==========================================================================
add_action( 'init', function () {
    // Canyon TX (142) - Keep menu label strictly as 'Canyon TX'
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

// Direct Yoast Meta Filters (Guarantees output even with persistent cache)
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
    
    // Header Site Logo alt fix
    $name = $widget->get_name();
    if ( $name === 'site-logo' || strpos( $name, 'logo' ) !== false ) {
        $content = str_replace(
            [ 'alt="default-logo"', "alt='default-logo'", 'alt=default-logo', 'alt="logo"', "alt='logo'", 'alt=logo' ],
            'alt="Amarillo Roofing Contractor - Local Panhandle Roofers"',
            $content
        );
    }
    
    return $content;
}, 10, 2 );

add_filter( 'wp_get_attachment_image_attributes', function ( $attr ) {
    if ( isset( $attr['alt'] ) && ( $attr['alt'] === 'default-logo' || $attr['alt'] === 'logo' || empty( $attr['alt'] ) ) ) {
        $attr['alt'] = 'Amarillo Roofing Contractor - Local Panhandle Roofers';
    }
    return $attr;
}, 999 );

add_filter( 'the_content', function ( $content ) {
    // Contact Page H1 fallback
    if ( is_page( 'contact' ) || is_page( 152 ) ) {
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
// 3. HOMEPAGE & GLOBAL OUTPUT BUFFER: FIX IMAGE ALTS & DIRECT BUTTON INTERNAL LINKS
// ==========================================================================
add_action( 'template_redirect', function () {
    // 3A. Redirect old /service-area/ to /canyon-tx-roofing/
    $request_uri = trim( $_SERVER['REQUEST_URI'], '/' );
    if ( $request_uri === 'service-area' ) {
        wp_redirect( home_url( '/canyon-tx-roofing/' ), 301 );
        exit;
    }

    // 3B. Global/Homepage output buffer to guarantee clean links & alt tags
    ob_start( function ( $html ) {
        // Fix Flat-Roof.jpg empty alt if present
        $html = preg_replace(
            '/(<img[^>]*Flat-Roof[^>]*?)\s+alt=(?:""|\'\'|""|\s*)/i',
            '$1 alt="Commercial Flat Roof Repair and Replacement Amarillo TX"',
            $html
        );
        $html = str_replace(
            'class="attachment-full size-full wp-image-1024" alt=""',
            'class="attachment-full size-full wp-image-1024" alt="Commercial Flat Roof Repair and Replacement Amarillo TX"',
            $html
        );

        // Fix Logo alt tags
        $html = str_replace( [ 'alt="default-logo"', "alt='default-logo'", 'alt=default-logo' ], 'alt="Amarillo Roofing Contractor - Local Panhandle Roofers"', $html );
        $html = str_replace( [ 'alt="logo"', "alt='logo'", 'alt=logo' ], 'alt="Amarillo Roofing Contractor - Local Panhandle Roofers"', $html );

        // Fix direct button internal linking (handles href="#", href='#', or unquoted href=#)
        $html = preg_replace( '/<a([^>]*)href=(?:"#"|\'#\'|#)([^>]*)>([\s\S]*?More About Us[\s\S]*?)<\/a>/i', '<a$1href="https://amarilloroofingcontractor.com/about-us/"$2>$3</a>', $html );
        $html = preg_replace( '/<a([^>]*)href=(?:"#"|\'#\'|#)([^>]*)>([\s\S]*?Book Now[\s\S]*?)<\/a>/i', '<a$1href="https://amarilloroofingcontractor.com/contact/"$2>$3</a>', $html );
        $html = preg_replace( '/<a([^>]*)href=(?:"#"|\'#\'|#)([^>]*)>([\s\S]*?Get Free Inspection[\s\S]*?)<\/a>/i', '<a$1href="https://amarilloroofingcontractor.com/contact/"$2>$3</a>', $html );
        $html = preg_replace( '/<a([^>]*)href=(?:"#"|\'#\'|#)([^>]*)>([\s\S]*?Get Your Free Inspection[\s\S]*?)<\/a>/i', '<a$1href="https://amarilloroofingcontractor.com/contact/"$2>$3</a>', $html );
        $html = preg_replace( '/<a([^>]*)href=(?:"#"|\'#\'|#)([^>]*)>([\s\S]*?LOCATIONS WE COVER[\s\S]*?)<\/a>/i', '<a$1href="https://amarilloroofingcontractor.com/canyon-tx-roofing/"$2>$3</a>', $html );
        $html = preg_replace( '/<a([^>]*)href=(?:"#"|\'#\'|#)([^>]*)>([\s\S]*?CONTACT US[\s\S]*?)<\/a>/i', '<a$1href="https://amarilloroofingcontractor.com/contact/"$2>$3</a>', $html );

        return $html;
    } );
}, 1 );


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


// ==========================================================================
// 5. CLIENT-SIDE FALLBACK NAVIGATION & ACCESSIBILITY SCRIPT
// ==========================================================================
add_action( 'wp_footer', function () {
    ?>
    <script>
    document.addEventListener("DOMContentLoaded", function() {
        // Fix Flat-Roof.jpg missing alt in DOM if any
        document.querySelectorAll('img[src*="Flat-Roof"], img[data-src*="Flat-Roof"]').forEach(function(img) {
            var alt = img.getAttribute('alt');
            if (!alt || alt.trim() === '') {
                img.setAttribute('alt', 'Commercial Flat Roof Repair and Replacement Amarillo TX');
            }
        });

        // Fix Logo alt tags in DOM
        document.querySelectorAll('img[src*="Logo"], img[data-src*="Logo"], img[src*="logo"], img[data-src*="logo"]').forEach(function(img) {
            var alt = img.getAttribute('alt');
            if (!alt || alt === 'default-logo' || alt === 'logo' || alt.trim() === '') {
                img.setAttribute('alt', 'Amarillo Roofing Contractor - Local Panhandle Roofers');
            }
        });

        // Ensure Contact Page has an active H1 in DOM
        if (window.location.pathname.includes('/contact')) {
            var h2s = document.querySelectorAll('h2');
            for (var i = 0; i < h2s.length; i++) {
                if (h2s[i].textContent.includes('Request a Quote')) {
                    if (!document.querySelector('h1')) {
                        var h1 = document.createElement('h1');
                        h1.className = h2s[i].className;
                        h1.innerHTML = h2s[i].innerHTML;
                        h2s[i].parentNode.replaceChild(h1, h2s[i]);
                    }
                    break;
                }
            }
        }

        // Convert any leftover CTA buttons with href="#" directly to their internal target
        document.querySelectorAll('a[href="#"]').forEach(function(btn) {
            var txt = btn.textContent.trim().toLowerCase();
            if (txt.includes('about')) {
                btn.setAttribute('href', 'https://amarilloroofingcontractor.com/about-us/');
            } else if (txt.includes('contact') || txt.includes('book') || txt.includes('inspection') || txt.includes('quote') || txt.includes('estimate')) {
                btn.setAttribute('href', 'https://amarilloroofingcontractor.com/contact/');
            } else if (txt.includes('location')) {
                btn.setAttribute('href', 'https://amarilloroofingcontractor.com/canyon-tx-roofing/');
            }
        });
    });
    </script>
    <?php
}, 999 );
`;

    console.log('2. Updating and activating Snippet 6...');
    const res = await wpRequest('/wp-json/code-snippets/v1/snippets/6', 'POST', {
        name: 'On-Page SEO Meta & Titles Automation',
        code: code,
        scope: 'global',
        active: true
    });

    console.log('Snippet 6 Update Status:', res.status);
    console.log('Snippet 6 Active:', res.data ? res.data.active : 'unknown');
}

deploySnippet6().catch(console.error);
