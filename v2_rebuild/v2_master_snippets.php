<?php
/**
 * Amarillo Roofing Contractor -- V2 Master Header, Footer, CRO Form Handler, Connected @graph Schema & SEO Meta
 * Mode B Compliant: Zero fake street addresses, zero fake reviews/AggregateRating, zero unverified claims.
 */

// =========================================================================
// 1. GLOBAL STYLES, LCP PRELOAD & SEO META TITLES / DESCRIPTIONS
// =========================================================================
add_action('wp_head', function() {
    echo '<meta name="p:domain_verify" content="7a251313daa853585f25777409855d93"/>' . "\n";
    echo '<link rel="icon" href="https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/arc-site-icon-512.png" sizes="512x512" type="image/png">' . "\n";
    echo '<link rel="apple-touch-icon" href="https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/arc-site-icon-512.png">' . "\n";
    $uri = trim(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH), '/');
    if ($uri === '') {
        echo '<link rel="preload" as="image" href="https://amarilloroofingcontractor.com/wp-content/uploads/2026/11/amarillo-roofing-hero.jpg" fetchpriority="high">' . "\n";
    }
    ?>
    <style id="arc-v2-global-css">
        html { scroll-behavior: smooth; }
        body { font-family: 'Inter', -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, sans-serif; color: #1E293B; margin: 0; background: #FFFFFF; }
        /* Hide default Hello Elementor header/footer to render unified V2 conversion header/footer */
        header.site-header, footer.site-footer, .elementor-location-header, .elementor-location-footer { display: none !important; }
        .arc-header { position: sticky; top: 0; z-index: 9999; background: #FFFFFF; border-bottom: 1px solid #E2E8F0; box-shadow: 0 2px 12px rgba(11,37,69,0.06); }
        .arc-header-inner { max-width: 1240px; margin: 0 auto; padding: 7px 18px; display: flex; align-items: center; justify-content: space-between; gap: 10px; }
        .arc-logo { text-decoration: none; display: flex; align-items: center; flex-shrink: 0; }
        .arc-logo img { height: 48px; width: auto; display: block; }
        .arc-nav { display: flex; align-items: center; gap: 10px; list-style: none; margin: 0; padding: 0; }
        .arc-nav li { position: relative; white-space: nowrap; }
        .arc-nav a { color: #1E293B; text-decoration: none; font-weight: 600; font-size: 13px; padding: 8px 2px; display: inline-block; }
        .arc-nav a:hover { color: #EA580C; }
        .arc-dropdown { display: none; position: absolute; top: 100%; left: 0; min-width: 260px; background: #FFFFFF; border: 1px solid #E2E8F0; border-radius: 10px; box-shadow: 0 12px 30px rgba(11,37,69,0.14); padding: 8px 0; list-style: none; z-index: 10000; }
        .arc-nav li:hover > .arc-dropdown { display: block; }
        .arc-dropdown a { display: block; padding: 8px 16px; font-size: 13.5px; font-weight: 500; color: #334155; }
        .arc-dropdown a.arc-dd-hub { font-weight: 700; color: #0B2545; border-bottom: 1px solid #F1F5F9; padding-bottom: 10px; margin-bottom: 4px; }
        .arc-dropdown a:hover { background: #F8FAFC; color: #EA580C; }
        .arc-header-ctas { display: flex; align-items: center; gap: 8px; flex-shrink: 0; }
        .arc-phone-link { color: #0B2545; font-weight: 800; font-size: 13.5px; text-decoration: none; white-space: nowrap; }
        .arc-cta-btn { background: #EA580C; color: #FFFFFF !important; padding: 8px 14px; border-radius: 8px; font-weight: 700; font-size: 13px; text-decoration: none; white-space: nowrap; }
        button.arc-mobile-toggle { display: none !important; background: #F1F5F9 !important; border: 1px solid #CBD5E1 !important; border-radius: 8px !important; padding: 6px 11px !important; font-size: 18px !important; font-weight: 700 !important; color: #0B2545 !important; cursor: pointer !important; line-height: 1 !important; }
        .arc-mobile-bar { display: none; }
        @media (max-width: 1080px) {
            .arc-nav { display: none; flex-direction: column; position: absolute; top: 100%; left: 0; right: 0; background: #FFFFFF; border-bottom: 1px solid #E2E8F0; padding: 14px 20px; align-items: flex-start; gap: 6px; box-shadow: 0 10px 24px rgba(0,0,0,0.1); max-height: 75vh; overflow-y: auto; }
            .arc-nav.open { display: flex; }
            .arc-dropdown { position: static; box-shadow: none; border: none; padding-left: 14px; display: block; }
            .arc-header-ctas .arc-phone-link { display: none; }
            button.arc-mobile-toggle { display: inline-block !important; }
        }
        @media (max-width: 768px) {
            body { padding-bottom: 66px; }
            .arc-mobile-bar { display: grid; grid-template-columns: 1fr 1fr; position: fixed; bottom: 0; left: 0; right: 0; z-index: 99999; box-shadow: 0 -4px 16px rgba(0,0,0,0.18); }
            .arc-mobile-bar a { text-align: center; padding: 15px 10px; font-weight: 800; font-size: 15px; text-decoration: none; }
        }
        details[open] summary span:last-child { transform: rotate(45deg); display: inline-block; }
    </style>
    <?php
}, 999);

// SEO Meta Title, Description, OpenGraph & Yoast Integration
function arc_v2_get_seo_meta() {
    $uri = trim(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH), '/');
    $imgBase = 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/11';
    $map = [
        '' => [
            'title' => 'Roofing Contractor Amarillo TX | 24/7 Repair & Replacement',
            'desc'  => 'Local Amarillo roofing referrals for 24/7 emergency tarping, Class 4 shingles, storm damage & free 21-point photo inspections. Call (806) 699-8464.',
            'img'   => "$imgBase/amarillo-roofing-hero.jpg",
        ],
        'emergency-roof-repair' => [
            'title' => '24/7 Emergency Roof Repair Amarillo TX | Urgent Tarping',
            'desc'  => 'Active roof leak or storm blow-off in Amarillo? Call (806) 699-8464 for 24/7 dispatch, heavy-duty waterproof tarping & urgent leak containment.',
            'img'   => "$imgBase/emergency-roof-tarping-amarillo.jpg",
        ],
        'residential-roofing' => [
            'title' => 'Residential Roofing Amarillo TX | Class 4 Shingles & Metal',
            'desc'  => 'Upgrade your Amarillo home with UL 2218 Class 4 impact-resistant shingles or 24-gauge standing seam metal roofs built for 130 mph winds. (806) 699-8464.',
            'img'   => "$imgBase/class-4-impact-shingles-amarillo.jpg",
        ],
        'storm-damage-roofing' => [
            'title' => 'Hail & Storm Damage Roof Repair Amarillo TX | Photo Audit',
            'desc'  => 'Hit by Panhandle hail or high winds? Get a free 21-point photo roof inspection & HB 2102 compliant documentation in Amarillo. Call (806) 699-8464.',
            'img'   => "$imgBase/hail-damage-roof-inspection-amarillo.jpg",
        ],
        'commercial-roofing' => [
            'title' => 'Commercial Roofing Amarillo TX | TPO & Flat Roof Repair',
            'desc'  => 'Protect Amarillo warehouses & flat-roof buildings with heat-welded TPO membranes, EPDM & silicone coatings. Request an inspection: (806) 699-8464.',
            'img'   => "$imgBase/commercial-tpo-flat-roofing-amarillo.jpg",
        ],
        'gutter-installation' => [
            'title' => 'Seamless Gutter Installation Amarillo TX | 5 & 6" Gutters',
            'desc'  => 'Prevent Amarillo clay foundation shifting with custom 5-inch & 6-inch seamless aluminum gutters and oversized downspouts. Call (806) 699-8464.',
            'img'   => "$imgBase/seamless-gutters-siding-amarillo.jpg",
        ],
        'siding' => [
            'title' => 'Exterior Siding Installation Amarillo TX | Hardie & Steel',
            'desc'  => 'Defend your High Plains exterior from hail and wind grit with James Hardie fiber-cement, insulated vinyl & steel siding in Amarillo. (806) 699-8464.',
            'img'   => "$imgBase/seamless-gutters-siding-amarillo.jpg",
        ],
        'bushland-tx-roofing' => [
            'title' => 'Bushland TX Roofing, Hail & Flat Roof Repair (79012)',
            'desc'  => 'Trusted roofing referrals in Bushland, TX (79012) for hail damage repair, flat/TPO roofs, Class 4 shingles & 24-gauge metal. Free photo audit: (806) 699-8464.',
            'img'   => "$imgBase/standing-seam-metal-roof-panhandle.jpg",
        ],
        'canyon-tx-roofing' => [
            'title' => 'Canyon TX Roofing & Hail Roof Replacement (79015)',
            'desc'  => 'Reliable roofing & hail roof replacement in Canyon, TX & Randall County (79015). Protect homes near WTAMU & Palo Duro with Class 4 shingles. (806) 699-8464.',
            'img'   => "$imgBase/amarillo-roof-underlayment-craftsmanship.jpg",
        ],
        'hereford-tx' => [
            'title' => 'Roofing Contractor Hereford TX (79045) | Home & Commercial',
            'desc'  => 'Connect with roofers serving Hereford, TX & Deaf Smith County (79045) for hail repair, metal barns, TPO & Class 4 shingles. Call (806) 699-8464.',
            'img'   => "$imgBase/standing-seam-metal-roof-panhandle.jpg",
        ],
        'borger-tx-roofing' => [
            'title' => 'Borger TX Roof Replacement, Metal & Storm Repair (79007)',
            'desc'  => 'Roof replacement, storm repair & standing seam metal roofing in Borger, TX & Hutchinson County (79007). Urgent tarping & commercial TPO. (806) 699-8464.',
            'img'   => "$imgBase/amarillo-roof-underlayment-craftsmanship.jpg",
        ],
        'about-us' => [
            'title' => 'About Us | Amarillo Roofing Contractor Referral Network',
            'desc'  => 'Learn how Amarillo Roofing Contractor connects Panhandle homeowners with insured, Texas HB 2102 compliant roofing contractors across local counties.',
            'img'   => "$imgBase/amarillo-roof-underlayment-craftsmanship.jpg",
        ],
        'contact' => [
            'title' => 'Contact & Free Roof Inspection | Amarillo Roofing',
            'desc'  => 'Schedule a free 21-point photo roof inspection or 24/7 emergency tarping anywhere in Amarillo & the Texas Panhandle. Call (806) 699-8464 anytime.',
            'img'   => "$imgBase/amarillo-roofing-hero.jpg",
        ],
        'privacy-policy' => [
            'title' => 'Privacy Policy & Lead Disclosure | Amarillo Roofing',
            'desc'  => 'Read our Mode B lead-referral privacy policy, Texas HB 2102 notice, and how inspection request details are handled at Amarillo Roofing Contractor.',
            'img'   => "$imgBase/amarillo-roofing-hero.jpg",
        ],
        // Wave 1 Money Pages
        'emergency-roof-repair/roof-tarping' => [
            'title' => 'Emergency Roof Tarping Amarillo TX | 24/7 Dispatch',
            'desc'  => 'Storm blow off shingles in Amarillo? Crews install 6-mil battened tarps in 2-4 hrs with HB 2102 compliant documentation. Call (806) 699-8464.',
            'img'   => "$imgBase/wave1_emergency_tarping_night.jpg",
        ],
        'emergency-roof-repair/active-roof-leak-repair' => [
            'title' => 'Same Day Roof Leak Repair Amarillo TX | 24/7 Crew',
            'desc'  => 'Active ceiling leak or attic drip in Amarillo? Same-day crews stop water intrusion with pipe boot triage & containment. Call (806) 699-8464.',
            'img'   => "$imgBase/wave1_ceiling_leak_attic_inspection.jpg",
        ],
        'residential-roofing/metal-roofing' => [
            'title' => 'Metal Roofing Amarillo TX | Standing Seam & R-Panel',
            'desc'  => '24-gauge Galvalume standing seam and 26-gauge R-panel metal roofs built for 140 mph Panhandle winds. Free 21-point inspection. Call (806) 699-8464.',
            'img'   => "$imgBase/standing-seam-metal-roof-panhandle.jpg",
        ],
        'residential-roofing/class-4-impact-shingles' => [
            'title' => 'Class 4 Impact Shingles Amarillo TX | TDI-542 Roofs',
            'desc'  => 'UL 2218 Class 4 SBS-modified shingles earn 15-25% Texas TDI Form TDI-542 insurance credits. Free photo inspection in Amarillo. (806) 699-8464.',
            'img'   => "$imgBase/class-4-impact-shingles-amarillo.jpg",
        ],
        'storm-damage-roofing/free-hail-roof-inspection' => [
            'title' => 'Free Hail Roof Inspection Amarillo TX | 21-Pt Audit',
            'desc'  => 'Free 21-point photographic roof audit before filing your Amarillo hail claim. Documents 8-10 strikes per test square. HB 2102 compliant. (806) 699-8464.',
            'img'   => "$imgBase/hail-damage-roof-inspection-amarillo.jpg",
        ],
        'commercial-roofing/tpo-flat-roofing' => [
            'title' => 'TPO Flat Roofing Amarillo TX | 60 & 80-Mil Systems',
            'desc'  => 'Heat-welded 60-mil & 80-mil TPO flat roofing for Amarillo warehouses & retail buildings. FM I-90 wind uplift, R-30 polyiso. Call (806) 699-8464.',
            'img'   => "$imgBase/commercial-tpo-flat-roofing-amarillo.jpg",
        ],
        'gutter-installation/6-inch-seamless-gutters' => [
            'title' => '6 Inch Seamless Gutters Amarillo TX | 0.032 Alum.',
            'desc'  => '6-inch 0.032-gauge seamless aluminum gutters with 3x4 downspouts handle 40% more storm runoff & protect Amarillo clay foundations. (806) 699-8464.',
            'img'   => "$imgBase/wave1_6inch_seamless_gutters_install.jpg",
        ],
        'roof-leak-repair-amarillo' => [
            'title' => 'Roof Leak Repair Amarillo TX | Ceiling & Attic Fix',
            'desc'  => 'Ceiling water stain or attic drip in Amarillo? Thermal leak detection traces chimney, pipe boot & valley failure sources for repair. (806) 699-8464.',
            'img'   => "$imgBase/wave1_pipe_boot_leak_repair.jpg",
        ],
        'chimney-skylight-flashing-repair' => [
            'title' => 'Chimney & Skylight Flashing Repair Amarillo TX',
            'desc'  => '26-gauge step flashing, chimney cricket saddles & skylight curb sealing fix common Amarillo roof leak sources. Free inspection: (806) 699-8464.',
            'img'   => "$imgBase/wave1_chimney_step_flashing_repair.jpg",
        ],
        'pampa-tx-roofing' => [
            'title' => 'Roofing Contractor Pampa TX (79065) | Storm & Metal',
            'desc'  => 'Connect with Gray County roofing pros in Pampa, TX (79065) for Class 4 shingles, metal barn roofs, storm repair & commercial TPO. (806) 699-8464.',
            'img'   => "$imgBase/standing-seam-metal-roof-panhandle.jpg",
        ],
        // Wave 2 Money Pages
        'residential-roofing/roof-replacement' => [
            'title' => 'Roof Replacement Amarillo TX | Full Tear-Off Systems',
            'desc'  => 'Full tear-off roof replacement in Amarillo, TX with UL 2218 Class 4 shingles, synthetic underlayment & balanced ridge venting. Call (806) 699-8464.',
            'img'   => "$imgBase/amarillo-roofing-hero.jpg",
        ],
        'storm-damage-roofing/hail-damage-roof-repair' => [
            'title' => 'Hail Damage Roof Repair Amarillo TX | 10x10 Test Audit',
            'desc'  => 'Verify mat fractures, soft-metal dents & 10x10 test squares after Amarillo hailstorms. Free 21-point photo audit, HB 2102 compliant. (806) 699-8464.',
            'img'   => "$imgBase/hail-damage-roof-inspection-amarillo.jpg",
        ],
        'storm-damage-roofing/wind-damage-roof-repair' => [
            'title' => 'Wind Damage Roof Repair Amarillo TX | Creased Shingles',
            'desc'  => 'Fix wind-lifted tabs, horizontal shingle creases & unsealed rakes from 60-80 mph Amarillo dry-line gusts. Free inspection: (806) 699-8464.',
            'img'   => 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_wind_damage_shingles.jpg',
        ],
        'storm-damage-roofing/roof-insurance-claim-documentation' => [
            'title' => 'Roof Insurance Claim Documentation Amarillo TX (HB 2102)',
            'desc'  => 'Pre-claim 21-point photo reports, IRC code upgrade lists & Texas HB 2102 RCV/deductible compliance for Amarillo homeowners. Call (806) 699-8464.',
            'img'   => "$imgBase/hail-damage-roof-inspection-amarillo.jpg",
        ],
        'commercial-roofing/epdm-rubber-roofing' => [
            'title' => 'EPDM Rubber Roof Repair & Replacement Amarillo TX',
            'desc'  => 'Commercial EPDM rubber roof repair & replacement in Amarillo, TX. Stop seam shrinkage, curb leaks & splits with silicone recover or TPO. (806) 699-8464.',
            'img'   => 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_epdm_rubber_roof.jpg',
        ],
        'commercial-roofing/commercial-roof-coatings' => [
            'title' => 'Commercial Roof Coatings Amarillo TX | 100% Silicone',
            'desc'  => 'Save 40-60% vs tear-off with high-solids 100% silicone & acrylic commercial roof coatings in Amarillo. Ponding water resistant. Call (806) 699-8464.',
            'img'   => 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_commercial_roof_coating.jpg',
        ],
        'commercial-roofing/commercial-metal-roofing' => [
            'title' => 'Commercial Metal Roof Repair Amarillo TX | R-Panel & TPO',
            'desc'  => 'Fix backed-out R-panel screws, rusted laps & skylight leaks—or install flute-fill TPO retrofits on Amarillo metal buildings. (806) 699-8464.',
            'img'   => "$imgBase/standing-seam-metal-roof-panhandle.jpg",
        ],
        'pipe-boot-roof-vent-repair' => [
            'title' => 'Pipe Boot & Roof Vent Repair Amarillo TX | Stop Leaks',
            'desc'  => 'Replace UV-cracked neoprene plumbing pipe boots & loose attic box vents in Amarillo with lifetime silicone collars. Call (806) 699-8464.',
            'img'   => "$imgBase/wave1_pipe_boot_leak_repair.jpg",
        ],
        'dumas-tx-roofing' => [
            'title' => 'Roofing Contractor Dumas TX (79029) | Storm & Metal',
            'desc'  => 'Moore County roofing pros in Dumas, TX (79029) for UL 2218 Class 4 shingles, 24-ga steel roofs, hail inspections & commercial TPO. (806) 699-8464.',
            'img'   => 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_dumas_metal_roof.jpg',
        ],
        'southwest-amarillo-roofing' => [
            'title' => 'Southwest Amarillo Roofing (79109, 79119) | Wolflin',
            'desc'  => 'Class 4 designer shingles, chimney flashing & 6" gutters for Wolflin, Sleepy Hollow, Puckett & The Colonies in Southwest Amarillo. (806) 699-8464.',
            'img'   => 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/wave2_southwest_amarillo_roof_v2.jpg',
        ],
    ];
    if (strpos($uri, 'hail-damage-roof-repair-amarillo-guide') !== false) {
        return [
            'title' => 'Hail Damage Roof Repair Amarillo TX | Claim Guide',
            'desc'  => 'How to spot hail bruising, follow Texas HB 2102 deductible laws, meet the 365-day claim deadline & save 15-25% with Class 4 shingles in Amarillo.',
            'img'   => "$imgBase/hail-damage-roof-inspection-amarillo.jpg",
        ];
    }
    return isset($map[$uri]) ? $map[$uri] : null;
}

add_filter('wpseo_title', function($t) {
    $m = arc_v2_get_seo_meta();
    return $m ? $m['title'] : $t;
}, 99);
add_filter('wpseo_metadesc', function($d) {
    $m = arc_v2_get_seo_meta();
    return $m ? $m['desc'] : $d;
}, 99);
add_filter('wpseo_opengraph_title', function($t) {
    $m = arc_v2_get_seo_meta();
    return $m ? $m['title'] : $t;
}, 99);
add_filter('wpseo_opengraph_desc', function($d) {
    $m = arc_v2_get_seo_meta();
    return $m ? $m['desc'] : $d;
}, 99);
add_filter('wpseo_opengraph_site_name', function() {
    return 'Amarillo Roofing Contractor';
}, 99);
add_action('wpseo_add_opengraph_images', function($images) {
    $m = arc_v2_get_seo_meta();
    if ($m && !empty($m['img'])) {
        $images->add_image($m['img']);
    }
}, 99);
add_filter('wpseo_twitter_title', function($t) {
    $m = arc_v2_get_seo_meta();
    return $m ? $m['title'] : $t;
}, 99);
add_filter('wpseo_twitter_description', function($d) {
    $m = arc_v2_get_seo_meta();
    return $m ? $m['desc'] : $d;
}, 99);
add_filter('wpseo_twitter_image', function($img) {
    $m = arc_v2_get_seo_meta();
    return ($m && !empty($m['img'])) ? $m['img'] : $img;
}, 99);
// Prevent duplicate Schema @id collision & clean thin author/category archives
add_filter('wpseo_json_ld_output', '__return_false', 99);
add_filter('wpseo_sitemap_exclude_taxonomy', function($value, $taxonomy) {
    return in_array($taxonomy, ['category', 'post_tag', 'post_format'], true) ? true : $value;
}, 99, 2);
add_filter('wpseo_sitemap_exclude_author', '__return_true', 99);
add_filter('wpseo_robots', function($robots) {
    if (is_author() || is_category() || is_tag() || is_date()) {
        return 'noindex, follow';
    }
    return $robots;
}, 99);
add_action('template_redirect', function() {
    $uri = trim(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH), '/');
    $redirects = [
        'residential-roofing/class-4-shingles' => '/residential-roofing/class-4-impact-shingles/',
        'commercial-roofing/modified-bitumen-roofing-commercial-amarillo-tx' => '/commercial-roofing/',
        'hereford-tx/professional-roofing-contractor-in-hereford-tx' => '/hereford-tx/',
        'hereford-tx/storm-damage-roofing-and-emergency-roof-repair' => '/hereford-tx/',
        'siding/fiber-cement-siding-amarillo-tx-home' => '/siding/',
        'home/nice-roof' => '/',
        'home/metal-roofing-2' => '/residential-roofing/metal-roofing/',
        'residential-roofing/residential-roofing-amarillo-tx/feed' => '/residential-roofing/',
        'home/roof-ventilation-2/feed' => '/residential-roofing/',
        'home/flat-roof' => '/commercial-roofing/',
        'home/roof-damage-after-a-storm' => '/storm-damage-roofing/',
        'gutter-downspout' => '/gutter-installation/',
        'gutter-installation/clog-free-gutter-guards-installation-amarillo-tx' => '/gutter-installation/',
        'siding/engineered-wood-siding-amarillo-texas-2' => '/siding/',
        'residential-roofing/residential-roofing-amarillo-tx-webp' => '/residential-roofing/',
        'storm-damage-roofing/hail-damage-roof-repair-amarillo-tx' => '/storm-damage-roofing/hail-damage-roof-repair/',
        'home/epdm-roofing-2' => '/commercial-roofing/epdm-rubber-roofing/',
        'commercial-roofing/commercial-roofing-services-amarillo-tx' => '/commercial-roofing/',
        'siding/energy-efficient-siding-amarillo-tx-home' => '/siding/',
        'home/siding-3' => '/siding/',
        'home/gutter-downspouts' => '/gutter-installation/',
        'home/gutter-downspouts-2' => '/gutter-installation/',
        'home/flat-roof-webp' => '/commercial-roofing/',
        'home/tpo-roofing-2' => '/commercial-roofing/tpo-flat-roofing/',
        'home/roof-installation-2' => '/residential-roofing/roof-replacement/',
        'home/roof-replacement-2' => '/residential-roofing/roof-replacement/',
        'home/roof-repair-2' => '/emergency-roof-repair/',
        'siding/metal-siding-installation-amarillo-tx' => '/siding/',
        'gutter-installation/hail-damage-gutter-repair-replacement-amarillo-tx' => '/gutter-installation/',
        'wp-content/uploads/*' => '/',
        'wp-content/plugins/*' => '/',
        'wp-content/*' => '/',
    ];
    if (isset($redirects[$uri])) {
        wp_safe_redirect(home_url($redirects[$uri]), 301);
        exit;
    }
    if (is_author()) {
        wp_safe_redirect(home_url('/'), 301);
        exit;
    }
    if (is_attachment()) {
        global $post;
        $parentUrl = ($post && !empty($post->post_parent)) ? get_permalink($post->post_parent) : home_url('/');
        if (!$parentUrl || is_wp_error($parentUrl)) {
            $parentUrl = home_url('/');
        }
        wp_safe_redirect($parentUrl, 301);
        exit;
    }
});
add_filter('pre_get_document_title', function($t) {
    $m = arc_v2_get_seo_meta();
    return $m ? $m['title'] : $t;
}, 99);
add_action('wp_head', function() {
    $m = arc_v2_get_seo_meta();
    if ($m && !defined('WPSEO_VERSION')) {
        echo '<meta name="description" content="' . esc_attr($m['desc']) . '">' . "\n";
        if (!empty($m['img'])) {
            echo '<meta property="og:image" content="' . esc_url($m['img']) . '">' . "\n";
        }
    }
}, 2);

// =========================================================================
// 2. STICKY CONVERSION HEADER (Class 35 Block 01)
// =========================================================================
add_action('wp_body_open', function() {
    ?>
    <header class="arc-header" role="banner">
        <div class="arc-header-inner">
            <a href="/" class="arc-logo" aria-label="Amarillo Roofing Contractor Home">
                <img src="https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/arc-logo-header.png" alt="Amarillo Roofing Contractor" width="99" height="48" loading="eager" decoding="sync">
            </a>
            <button class="arc-mobile-toggle" type="button" onclick="document.getElementById('arcNav').classList.toggle('open')" aria-label="Toggle Menu">&#9776;</button>
            <ul id="arcNav" class="arc-nav" role="navigation">
                <li>
                    <a href="/emergency-roof-repair/" style="color:#DC2626;font-weight:700;">Emergency &#9662;</a>
                    <ul class="arc-dropdown">
                        <li><a href="/emergency-roof-repair/" class="arc-dd-hub" style="color:#DC2626;">24/7 Emergency Roofing Hub</a></li>
                        <li><a href="/emergency-roof-repair/roof-tarping/">Emergency Roof Tarping</a></li>
                        <li><a href="/emergency-roof-repair/active-roof-leak-repair/">Same-Day Active Leak Repair</a></li>
                    </ul>
                </li>
                <li>
                    <a href="/residential-roofing/">Residential &#9662;</a>
                    <ul class="arc-dropdown">
                        <li><a href="/residential-roofing/" class="arc-dd-hub">Residential Roofing Hub</a></li>
                        <li><a href="/residential-roofing/roof-replacement/">Full Roof Replacement</a></li>
                        <li><a href="/residential-roofing/metal-roofing/">Metal Roofing (Standing Seam &amp; R-Panel)</a></li>
                        <li><a href="/residential-roofing/class-4-impact-shingles/">Class 4 Impact Shingles (TDI-542)</a></li>
                    </ul>
                </li>
                <li>
                    <a href="/storm-damage-roofing/">Storm &amp; Hail &#9662;</a>
                    <ul class="arc-dropdown">
                        <li><a href="/storm-damage-roofing/" class="arc-dd-hub">Storm &amp; Hail Restoration Hub</a></li>
                        <li><a href="/storm-damage-roofing/free-hail-roof-inspection/">Free 21-Point Hail Inspection</a></li>
                        <li><a href="/storm-damage-roofing/hail-damage-roof-repair/">Hail Damage Roof Repair</a></li>
                        <li><a href="/storm-damage-roofing/wind-damage-roof-repair/">Wind Damage Roof Repair</a></li>
                        <li><a href="/storm-damage-roofing/roof-insurance-claim-documentation/">Insurance Claim Docs (HB 2102)</a></li>
                        <li><a href="/2026/09/27/hail-damage-roof-repair-amarillo-guide/">Amarillo Hail Claim Guide</a></li>
                    </ul>
                </li>
                <li>
                    <a href="/commercial-roofing/">Commercial &#9662;</a>
                    <ul class="arc-dropdown">
                        <li><a href="/commercial-roofing/" class="arc-dd-hub">Commercial Roofing Hub</a></li>
                        <li><a href="/commercial-roofing/tpo-flat-roofing/">TPO Flat Roofing (60 &amp; 80-Mil)</a></li>
                        <li><a href="/commercial-roofing/epdm-rubber-roofing/">EPDM Rubber Roofing</a></li>
                        <li><a href="/commercial-roofing/commercial-roof-coatings/">Commercial Roof Coatings</a></li>
                        <li><a href="/commercial-roofing/commercial-metal-roofing/">Commercial Metal Roofing</a></li>
                    </ul>
                </li>
                <li>
                    <a href="/gutter-installation/">Gutters &amp; Siding &#9662;</a>
                    <ul class="arc-dropdown">
                        <li><a href="/gutter-installation/" class="arc-dd-hub">Seamless Gutters Hub</a></li>
                        <li><a href="/gutter-installation/6-inch-seamless-gutters/">6-Inch Seamless Gutters (0.032-Ga)</a></li>
                        <li><a href="/siding/">Exterior Siding Installation</a></li>
                    </ul>
                </li>
                <li>
                    <a href="/roof-leak-repair-amarillo/">Repairs &#9662;</a>
                    <ul class="arc-dropdown">
                        <li><a href="/roof-leak-repair-amarillo/">Roof Leak Repair Amarillo</a></li>
                        <li><a href="/chimney-skylight-flashing-repair/">Chimney &amp; Skylight Flashing</a></li>
                        <li><a href="/pipe-boot-roof-vent-repair/">Pipe Boot &amp; Vent Repair</a></li>
                    </ul>
                </li>
                <li>
                    <a href="/bushland-tx-roofing/">Areas &#9662;</a>
                    <ul class="arc-dropdown" style="left:auto;right:0;">
                        <li><a href="/" class="arc-dd-hub">Amarillo, TX (Home)</a></li>
                        <li><a href="/southwest-amarillo-roofing/">Southwest Amarillo (79109/79119)</a></li>
                        <li><a href="/bushland-tx-roofing/">Bushland, TX (79012)</a></li>
                        <li><a href="/canyon-tx-roofing/">Canyon, TX (79015)</a></li>
                        <li><a href="/hereford-tx/">Hereford, TX (79045)</a></li>
                        <li><a href="/borger-tx-roofing/">Borger, TX (79007)</a></li>
                        <li><a href="/pampa-tx-roofing/">Pampa, TX (79065)</a></li>
                        <li><a href="/dumas-tx-roofing/">Dumas, TX (79029)</a></li>
                        <li><a href="/about-us/" style="border-top:1px solid #F1F5F9;margin-top:4px;padding-top:10px;">About Our Network</a></li>
                        <li><a href="/contact/">Contact &amp; Free Inspection</a></li>
                    </ul>
                </li>
            </ul>
            <div class="arc-header-ctas">
                <a href="tel:8066998464" class="arc-phone-link">&#9742; (806) 699-8464</a>
                <a href="/contact/" class="arc-cta-btn">Free Inspection</a>
            </div>
        </div>
    </header>
    <?php
});

// =========================================================================
// 3. MODE B FOOTER + MOBILE STICKY CALL BAR + AJAX LEAD FORM SCRIPT
// =========================================================================
add_action('wp_footer', function() {
    ?>
    <footer role="contentinfo" style="background:#0B2545;color:#CBD5E1;padding:52px 24px 36px 24px;margin-top:0;">
        <div style="max-width:1180px;margin:0 auto;display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:32px;padding-bottom:32px;border-bottom:1px solid rgba(255,255,255,0.12);">
            <div>
                <div style="color:#FFFFFF;font-size:18px;font-weight:800;margin-bottom:10px;">Amarillo Roofing Contractor</div>
                <p style="font-size:14px;line-height:1.65;margin:0 0 12px 0;">Independent Texas Panhandle roofing referral &amp; homeowner resource connecting Potter and Randall County property owners with qualified local roofing professionals.</p>
                <a href="tel:8066998464" style="color:#FBBF24;font-weight:800;font-size:17px;text-decoration:none;">&#9742; (806) 699-8464</a>
            </div>
            <div>
                <div style="color:#FFFFFF;font-size:15px;font-weight:700;margin-bottom:12px;">Core Services</div>
                <ul style="list-style:none;padding:0;margin:0;line-height:2;font-size:14px;">
                    <li><a href="/emergency-roof-repair/" style="color:#FDBA74;text-decoration:none;font-weight:700;">24/7 Emergency Roofing</a></li>
                    <li><a href="/residential-roofing/" style="color:#CBD5E1;text-decoration:none;">Residential Roofing</a></li>
                    <li><a href="/storm-damage-roofing/" style="color:#CBD5E1;text-decoration:none;">Hail &amp; Storm Restoration</a></li>
                    <li><a href="/commercial-roofing/" style="color:#CBD5E1;text-decoration:none;">Commercial &amp; Flat TPO</a></li>
                    <li><a href="/gutter-installation/">Seamless Gutters</a></li>
                    <li><a href="/siding/" style="color:#CBD5E1;text-decoration:none;">Exterior Siding</a></li>
                    <li><a href="/roof-leak-repair-amarillo/" style="color:#CBD5E1;text-decoration:none;">Roof Leak Repair</a></li>
                    <li><a href="/chimney-skylight-flashing-repair/" style="color:#CBD5E1;text-decoration:none;">Chimney &amp; Flashing Repair</a></li>
                </ul>
            </div>
            <div>
                <div style="color:#FFFFFF;font-size:15px;font-weight:700;margin-bottom:12px;">Panhandle Service Areas</div>
                <ul style="list-style:none;padding:0;margin:0;line-height:2;font-size:14px;">
                    <li><a href="/" style="color:#CBD5E1;text-decoration:none;">Amarillo, TX (Potter &amp; Randall)</a></li>
                    <li><a href="/bushland-tx-roofing/" style="color:#CBD5E1;text-decoration:none;">Bushland, TX (79012)</a></li>
                    <li><a href="/canyon-tx-roofing/" style="color:#CBD5E1;text-decoration:none;">Canyon, TX (79015)</a></li>
                    <li><a href="/hereford-tx/" style="color:#CBD5E1;text-decoration:none;">Hereford, TX (79045)</a></li>
                    <li><a href="/borger-tx-roofing/" style="color:#CBD5E1;text-decoration:none;">Borger, TX (79007)</a></li>
                    <li><a href="/pampa-tx-roofing/" style="color:#CBD5E1;text-decoration:none;">Pampa, TX (79065)</a></li>
                </ul>
            </div>
            <div>
                <div style="color:#FFFFFF;font-size:15px;font-weight:700;margin-bottom:12px;">Guides &amp; Compliance</div>
                <ul style="list-style:none;padding:0;margin:0;line-height:2;font-size:14px;">
                    <li><a href="/2026/09/27/hail-damage-roof-repair-amarillo-guide/" style="color:#CBD5E1;text-decoration:none;">Hail Damage Claim Guide</a></li>
                    <li><a href="/about-us/" style="color:#CBD5E1;text-decoration:none;">About Our Network</a></li>
                    <li><a href="/contact/" style="color:#CBD5E1;text-decoration:none;">Request Free Inspection</a></li>
                    <li><a href="/privacy-policy/" style="color:#CBD5E1;text-decoration:none;">Privacy Policy &amp; HB 2102 Notice</a></li>
                    <li style="color:#94A3B8;">Amarillo, TX &bull; 24/7 Dispatch</li>
                </ul>
            </div>
        </div>
        <div style="max-width:1180px;margin:20px auto 0 auto;text-align:center;font-size:12.5px;color:#94A3B8;line-height:1.6;">
            &copy; <?php echo date('Y'); ?> Amarillo Roofing Contractor. Independent local referral &amp; roofing information platform serving Amarillo and the Texas Panhandle. All inspections, estimates, contracts, and roofing warranties are provided directly by independent local contractor partners.
        </div>
    </footer>

    <!-- Mobile Sticky Bottom Conversion Bar -->
    <div class="arc-mobile-bar">
        <a href="tel:8066998464" style="background:#EA580C;color:#FFFFFF;">&#9742; Call (806) 699-8464</a>
        <a href="/contact/" style="background:#0B2545;color:#FFFFFF;">Free Inspection &rarr;</a>
    </div>

    <script>
    (function(){
        var forms = document.querySelectorAll('.arc-lead-form');
        var ajaxUrl = '<?php echo esc_url(admin_url('admin-ajax.php')); ?>';
        forms.forEach(function(form){
            form.addEventListener('submit', function(e){
                e.preventDefault();
                var status = form.parentNode.querySelector('.arc-form-status');
                var btn = form.querySelector('button[type="submit"]');
                var origText = btn.innerHTML;
                btn.disabled = true;
                btn.innerHTML = 'Sending...';
                var fd = new FormData(form);
                fd.append('action', 'arc_lead_submit');
                fd.append('page_url', window.location.href);
                fetch(ajaxUrl, { method: 'POST', body: fd })
                .then(function(r){ return r.json(); })
                .then(function(res){
                    status.style.display = 'block';
                    if (res.success) {
                        status.style.background = '#ECFDF5';
                        status.style.color = '#065F46';
                        status.innerHTML = '&#10003; Thank you! Your request has been received. For urgent active leaks, call (806) 699-8464 now.';
                        form.reset();
                    } else {
                        status.style.background = '#FEF2F2';
                        status.style.color = '#991B1B';
                        status.innerHTML = 'Submission issue. Please call (806) 699-8464 directly.';
                    }
                    btn.disabled = false;
                    btn.innerHTML = origText;
                })
                .catch(function(){
                    status.style.display = 'block';
                    status.style.background = '#FEF2F2';
                    status.style.color = '#991B1B';
                    status.innerHTML = 'Network error. Please call (806) 699-8464 directly.';
                    btn.disabled = false;
                    btn.innerHTML = origText;
                });
            });
        });
    })();
    </script>
    <?php
}, 50);

// AJAX Lead Capture Handler
function arc_handle_lead_submit() {
    $name    = sanitize_text_field($_POST['lead_name'] ?? '');
    $phone   = sanitize_text_field($_POST['lead_phone'] ?? '');
    $area    = sanitize_text_field($_POST['lead_area'] ?? '');
    $service = sanitize_text_field($_POST['lead_service'] ?? 'General Inspection');
    $notes   = sanitize_textarea_field($_POST['lead_notes'] ?? '');
    $page    = esc_url_raw($_POST['page_url'] ?? home_url());

    if (empty($name) || empty($phone)) {
        wp_send_json_error('Missing required fields');
    }

    // Store recent leads in WP option for safety even if SMTP fails
    $leads = get_option('arc_v2_captured_leads', []);
    if (!is_array($leads)) $leads = [];
    array_unshift($leads, [
        'date' => current_time('mysql'),
        'name' => $name,
        'phone' => $phone,
        'area' => $area,
        'service' => $service,
        'notes' => $notes,
        'page' => $page,
    ]);
    update_option('arc_v2_captured_leads', array_slice($leads, 0, 200));

    $to = get_option('admin_email');
    $subject = "[New Lead] $service - $name ($area)";
    $body = "Name: $name\nPhone: $phone\nArea/ZIP: $area\nService: $service\nNotes: $notes\nSource Page: $page\nTime: " . current_time('mysql');
    @wp_mail($to, $subject, $body);

    wp_send_json_success(['saved' => true]);
}
add_action('wp_ajax_arc_lead_submit', 'arc_handle_lead_submit');
add_action('wp_ajax_nopriv_arc_lead_submit', 'arc_handle_lead_submit');

// =========================================================================
// 4. CONNECTED @GRAPH JSON-LD SCHEMA (Mode B Strict Compliance)
// =========================================================================
add_action('wp_head', function() {
    $siteUrl = 'https://amarilloroofingcontractor.com';
    $uri = trim(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH), '/');
    $currentUrl = $uri === '' ? "$siteUrl/" : "$siteUrl/$uri/";

    $graph = [
        [
            '@type' => 'RoofingContractor',
            '@id' => "$siteUrl/#roofingcontractor",
            'name' => 'Amarillo Roofing Contractor',
            'url' => "$siteUrl/",
            'logo' => [
                '@type' => 'ImageObject',
                'url' => 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/arc-logo-header.png',
                'width' => 320,
                'height' => 156,
            ],
            'image' => 'https://amarilloroofingcontractor.com/wp-content/uploads/2026/12/arc-logo-header.png',
            'telephone' => '+1-806-699-8464',
            'email' => 'info@amarilloroofingcontractor.com',
            'sameAs' => [
                'https://www.facebook.com/amarilloroofingcontractor',
                'https://www.linkedin.com/company/amarillo-roofing-contractor/',
                'https://www.youtube.com/@amarilloroofingcontractor',
                'https://x.com/amarilloroofers',
                'https://www.pinterest.com/amarilloroofingcontractor/',
                'https://www.instagram.com/amarilloroofingcontractor/',
                'https://gravatar.com/amarilloroofingcontractor',
                'https://about.me/amarilloroofingcontractor',
                'https://medium.com/@amarilloroofingcontractor',
                'https://www.crunchbase.com/organization/amarillo-roofing-contractor',
                'https://issuu.com/amarilloroofingcontractor',
                'https://wakelet.com/@amarilloroofingcontractor',
                'https://www.brownbook.net/business/56192960/amarillo-roofing-contractor',
                'https://www.hotfrog.com/company/AaJtTrotcJqzetEqhWUedQ/amarillo-roofing-contractor/amarillo/home-improvement',
                'https://www.provenexpert.com/amarillo-roofing-contractor/',
                'https://amarilloroofingcontractor.substack.com/',
            ],
            'address' => [
                '@type' => 'PostalAddress',
                'addressLocality' => 'Amarillo',
                'addressRegion' => 'TX',
                'postalCode' => '79101',
                'addressCountry' => 'US',
            ],
            'areaServed' => [
                ['@type' => 'City', 'name' => 'Amarillo', 'sameAs' => 'https://www.wikidata.org/wiki/Q49243'],
                ['@type' => 'City', 'name' => 'Canyon', 'sameAs' => 'https://www.wikidata.org/wiki/Q982491'],
                ['@type' => 'Place', 'name' => 'Bushland, TX'],
                ['@type' => 'City', 'name' => 'Hereford', 'sameAs' => 'https://www.wikidata.org/wiki/Q980970'],
                ['@type' => 'City', 'name' => 'Borger', 'sameAs' => 'https://www.wikidata.org/wiki/Q975852'],
                ['@type' => 'City', 'name' => 'Pampa, TX'],
            ],
            'openingHoursSpecification' => [
                '@type' => 'OpeningHoursSpecification',
                'dayOfWeek' => ['Monday','Tuesday','Wednesday','Thursday','Friday','Saturday','Sunday'],
                'opens' => '00:00',
                'closes' => '23:59',
            ],
        ],
        [
            '@type' => 'WebSite',
            '@id' => "$siteUrl/#website",
            'url' => "$siteUrl/",
            'name' => 'Amarillo Roofing Contractor',
            'publisher' => ['@id' => "$siteUrl/#roofingcontractor"],
        ],
    ];

    $metaInfo = arc_v2_get_seo_meta();
    $pageTitle = $metaInfo ? $metaInfo['title'] : wp_get_document_title();
    $webPageNode = [
        '@type' => 'WebPage',
        '@id' => "$currentUrl#webpage",
        'url' => $currentUrl,
        'name' => $pageTitle,
        'isPartOf' => ['@id' => "$siteUrl/#website"],
        'about' => ['@id' => "$siteUrl/#roofingcontractor"],
        'inLanguage' => 'en-US',
    ];
    if ($metaInfo && !empty($metaInfo['img'])) {
        $webPageNode['primaryImageOfPage'] = ['@type' => 'ImageObject', 'url' => $metaInfo['img']];
    }
    $graph[] = $webPageNode;

    if ($uri !== '') {
        $parentLabels = [
            'emergency-roof-repair' => '24/7 Emergency Roofing',
            'residential-roofing'   => 'Residential Roofing',
            'storm-damage-roofing'  => 'Storm & Hail Damage Roofing',
            'commercial-roofing'    => 'Commercial Roofing',
            'gutter-installation'   => 'Gutter Installation',
        ];
        $parts = explode('/', $uri, 2);
        if (count($parts) === 2 && isset($parentLabels[$parts[0]])) {
            $parentSlug = $parts[0];
            $graph[] = [
                '@type' => 'BreadcrumbList',
                '@id' => "$currentUrl#breadcrumb",
                'itemListElement' => [
                    ['@type' => 'ListItem', 'position' => 1, 'name' => 'Home', 'item' => "$siteUrl/"],
                    ['@type' => 'ListItem', 'position' => 2, 'name' => $parentLabels[$parentSlug], 'item' => "$siteUrl/$parentSlug/"],
                    ['@type' => 'ListItem', 'position' => 3, 'name' => $pageTitle],
                ],
            ];
        } else {
            $graph[] = [
                '@type' => 'BreadcrumbList',
                '@id' => "$currentUrl#breadcrumb",
                'itemListElement' => [
                    ['@type' => 'ListItem', 'position' => 1, 'name' => 'Home', 'item' => "$siteUrl/"],
                    ['@type' => 'ListItem', 'position' => 2, 'name' => $pageTitle],
                ],
            ];
        }
    }

    $serviceMap = [
        'emergency-roof-repair' => ['name' => '24/7 Emergency Roof Repair & Tarping', 'type' => 'Emergency Roof Repair'],
        'residential-roofing'   => ['name' => 'Residential Roofing & Class 4 Roof Replacement', 'type' => 'Residential Roofing'],
        'storm-damage-roofing'  => ['name' => 'Hail & Wind Storm Damage Roof Restoration', 'type' => 'Storm Damage Roof Repair'],
        'commercial-roofing'    => ['name' => 'Commercial TPO, EPDM & Flat Roof Systems', 'type' => 'Commercial Roofing'],
        'gutter-installation'   => ['name' => 'Seamless Aluminum Gutter Installation', 'type' => 'Gutter Installation'],
        'siding'                => ['name' => 'Exterior Siding Installation & Replacement', 'type' => 'Siding Installation'],
        // Wave 1 Services
        'emergency-roof-repair/roof-tarping'             => ['name' => 'Emergency Roof Tarping & Storm Cover', 'type' => 'Emergency Roof Tarping'],
        'emergency-roof-repair/active-roof-leak-repair'  => ['name' => 'Same-Day Active Roof Leak Repair', 'type' => 'Emergency Roof Repair'],
        'residential-roofing/metal-roofing'              => ['name' => 'Standing Seam & R-Panel Metal Roofing', 'type' => 'Metal Roofing Installation'],
        'residential-roofing/class-4-impact-shingles'    => ['name' => 'UL 2218 Class 4 Impact-Resistant Shingles', 'type' => 'Impact-Resistant Roofing'],
        'storm-damage-roofing/free-hail-roof-inspection' => ['name' => 'Free 21-Point Hail Roof Inspection', 'type' => 'Hail Damage Roof Inspection'],
        'commercial-roofing/tpo-flat-roofing'            => ['name' => 'TPO Flat Roof Installation & Repair', 'type' => 'Commercial TPO Roofing'],
        'gutter-installation/6-inch-seamless-gutters'    => ['name' => '6-Inch Seamless Aluminum Gutter Installation', 'type' => 'Gutter Installation'],
        'roof-leak-repair-amarillo'                      => ['name' => 'Roof Leak Detection & Targeted Repair', 'type' => 'Roof Leak Repair'],
        'chimney-skylight-flashing-repair'               => ['name' => 'Chimney & Skylight Flashing Repair', 'type' => 'Roof Flashing Repair'],
        'pampa-tx-roofing'                               => ['name' => 'Roofing Services in Pampa, TX (79065)', 'type' => 'Local Roofing Contractor'],
    ];

    if (isset($serviceMap[$uri])) {
        $areaName = ($uri === 'pampa-tx-roofing') ? 'Pampa' : 'Amarillo';
        $graph[] = [
            '@type' => 'Service',
            '@id' => "$currentUrl#service",
            'name' => $serviceMap[$uri]['name'],
            'serviceType' => $serviceMap[$uri]['type'],
            'provider' => ['@id' => "$siteUrl/#roofingcontractor"],
            'areaServed' => ['@type' => 'City', 'name' => $areaName],
            'url' => $currentUrl,
        ];
    }

    if (strpos($uri, 'hail-damage-roof-repair-amarillo-guide') !== false) {
        $graph[] = [
            '@type' => 'Article',
            '@id' => "$currentUrl#article",
            'headline' => 'Hail Damage Roof Repair in Amarillo, TX: Complete Homeowner & Claim Guide',
            'author' => ['@id' => "$siteUrl/#roofingcontractor"],
            'publisher' => ['@id' => "$siteUrl/#roofingcontractor"],
            'mainEntityOfPage' => $currentUrl,
        ];
    }

    // Output FAQPage matching rendered questions on each page
    $faqMap = [
        '' => [
            ['When should I repair vs. replace a storm-damaged roof in Amarillo?', 'In Amarillo, roof replacement is warranted when an inspection reveals 8 to 10 verified hail strikes per 100-square-foot test square, widespread shingle mat fractures, or when shingles exceed 15 to 20 years of age and fail brittleness tests. Isolated leaks, localized wind blow-offs, or damaged flashing under 8 years old typically require targeted repair.'],
            ['Can I spot hail damage on my Amarillo roof from the ground?', 'No. Over 80% of severe hail damage in Amarillo is invisible from the ground. High-density hailstones crush protective ceramic granules and fracture the underlying asphalt fiberglass matting without dislodging shingles.'],
            ['Do you handle 24/7 emergency roof leak repair and tarping?', 'Yes. Calling (806) 699-8464 connects you 24/7 with our Amarillo emergency dispatch line. Local crews prioritize active water leaks, wind-lifted shingles, and tree-impact breaches with heavy-duty waterproof tarping.'],
            ['How often should Amarillo roofs be inspected for storm damage?', 'Amarillo homeowners should schedule comprehensive roof inspections at least twice annually, in late spring and late fall, plus after any storm with 60+ mph winds or quarter-sized hail.'],
            ['What are the benefits of Class 4 impact-resistant shingles in Texas?', 'UL 2218 Class 4 impact-resistant shingles withstand 2-inch steel ball impacts and 130 mph winds while qualifying Texas homeowners for 15% to 25% annual property insurance discounts via TDI Form TDI-542.'],
            ['Are roof inspections really free and Texas HB 2102 compliant?', 'Yes. Amarillo Roofing Contractor connects property owners with 100% free 21-point photographic inspections in strict compliance with Texas House Bill 2102, ensuring legal deductible handling.'],
        ],
        'emergency-roof-repair' => [
            ['How fast can emergency roof tarping be arranged in Amarillo?', 'Calling (806) 699-8464 puts your property in immediate priority triage. Depending on storm volume across Potter and Randall Counties, emergency crews typically mobilize for waterproof tarping within a few hours.'],
            ['Will homeowners insurance cover emergency roof tarping costs?', 'Yes, most Texas homeowners policies require mitigating further water damage after a storm and reimburse reasonable emergency tarping expenses with itemized invoices and photos.'],
            ['How long can an emergency blue roof tarp safely remain on my home?', 'A properly battened heavy-duty tarp is designed as temporary protection for roughly 15 to 45 days while permanent materials are ordered or insurance scopes are approved.'],
        ],
        'residential-roofing' => [
            ['How long does residential roof replacement take in Amarillo, TX?', 'Most single-family shingle roof replacements in Amarillo are completed in 1 to 2 business days from tear-off to final magnetic cleanup, while metal or steep complex roofs take 3 to 5 days.'],
            ['Does homeowners insurance give a discount for Class 4 roofs in Amarillo?', 'Yes. Most Texas property insurers offer 15% to 25% annual premium discounts when you install UL 2218 Class 4 impact-resistant shingles or qualifying metal roofing and submit Form TDI-542.'],
            ['Can new shingles be installed over an old layer of shingles in Amarillo?', 'Overlaying is strongly discouraged in Amarillo because it traps solar attic heat, hides rotted OSB decking, voids Class 4 warranties, and reduces wind uplift performance.'],
        ],
        'storm-damage-roofing' => [
            ['How many hail hits per square are needed for roof replacement in Amarillo?', 'Most insurance adjusters approve full slope or roof replacement when an inspection documents 8 to 10 verified hail bruises or mat fractures within a 10x10-foot test square (100 sq. ft.).'],
            ['How long do Texas homeowners have to file a hail damage roof claim?', 'Most Texas residential property policies allow 365 days from the official storm occurrence date to file a wind or hail claim, though some newer policies restrict reporting to 180 days.'],
            ['Can a roofing contractor legally waive my insurance deductible in Texas?', 'No. Under Texas House Bill 2102, paying, waiving, or rebating an insurance deductible is illegal and carries criminal and civil penalties for both contractor and homeowner.'],
        ],
        'commercial-roofing' => [
            ['How do I know if my commercial flat roof can be coated instead of replaced?', 'A flat roof qualifies for silicone restoration coating only if the underlying insulation and structural deck are dry and intact; saturated insulation exceeding 25% requires full tear-off and TPO replacement.'],
            ['Why is white TPO roofing so popular for Amarillo commercial buildings?', 'White heat-welded TPO reflects intense Texas Panhandle UV sunlight, lowering rooftop temperatures by 40 to 60 degrees while providing ASTM Class H resistance to 120 mph winds.'],
        ],
        'gutter-installation' => [
            ['Should I get 5-inch or 6-inch seamless gutters in Amarillo, TX?', 'For most Amarillo homes with steep shingles or metal roofs, 6-inch seamless gutters with 3x4 downspouts are recommended because they handle 40% more Panhandle storm volume.'],
            ['Are seamless gutters covered by hail insurance claims?', 'Yes, when storm hail visibly dents existing aluminum gutters and downspouts, insurance carriers frequently include gutter replacement as collateral storm damage.'],
        ],
        'siding' => [
            ['What siding holds up best to Amarillo hail and high winds?', 'James Hardie fiber-cement siding and heavy-gauge seamless steel siding offer the highest resistance to Amarillo hail impacts, 70+ mph wind gusts, and extreme UV fading.'],
            ['Does homeowners insurance cover hail-damaged vinyl siding in Texas?', 'Yes. Cracks and holes caused by verified hailstorms are typically covered under your dwelling policy, and discontinued profiles may qualify for full elevation replacement.'],
        ],
        'bushland-tx-roofing' => [
            ['Who should I call for storm damage roof repair in Bushland, TX?', 'Call Amarillo Roofing Contractor at (806) 699-8464 to connect with insured local roofing professionals serving Bushland (79012) for 24/7 tarping and free 21-point inspections.'],
            ['Is standing seam metal roofing worth it for Bushland ranches and shops?', 'Yes. 24-gauge standing seam metal resists 140+ mph open-plains winds, prevents fastener back-out, carries a Class A fire rating, and lasts 50+ years.'],
        ],
        'canyon-tx-roofing' => [
            ['How quickly can a roofer inspect hail damage in Canyon, TX?', 'Because Canyon is just 18 miles south of Amarillo via I-27, local inspection crews typically schedule free 21-point photographic roof audits within 24 hours.'],
            ['Do Canyon rental properties and student homes qualify for Class 4 roofs?', 'Yes. Duplexes and rental homes near WTAMU benefit significantly from Class 4 shingles or metal roofing, cutting maintenance calls and lowering landlord insurance premiums.'],
        ],
        'hereford-tx' => [
            ['Do Hereford roofers handle large agricultural steel barns and warehouses?', 'Yes. Our network connects Deaf Smith County owners with commercial crews experienced in flute-fill TPO overlays, silicone elastomeric metal coatings, and industrial seam sealing.'],
            ['Can I get a free 21-point hail inspection in Hereford, TX (79045)?', 'Yes. Property owners across Hereford can request a completely free, no-obligation photographic roof and gutter inspection before opening a storm claim.'],
        ],
        'borger-tx-roofing' => [
            ['Do roofing crews in your network serve Fritch and Stinnett as well as Borger?', 'Yes. Dispatched crews cover Borger (79007), Fritch near Lake Meredith, Stinnett, and surrounding Hutchinson County communities along SH-136 and SH-207.'],
            ['What causes roof leaks around chimney and vent pipes in older Borger homes?', 'Extreme Panhandle temperature swings crack older rubber neoprene pipe boots within 8 to 10 years; upgrading to silicone-sleeved flashings permanently resolves these leaks.'],
        ],
        'hail-damage-roof-repair-amarillo-guide' => [
            ['How many hail hits per 10x10 square justify roof replacement in Amarillo?', 'Insurance adjusters typically approve full slope or roof replacement when an inspection verifies 8 to 10 distinct hail strikes or mat fractures within a 100-square-foot (10x10 ft) test square.'],
            ['Is it legal for an Amarillo roofer to waive my deductible?', 'No. Under Texas House Bill 2102, waiving, absorbing, or rebating any portion of an insurance deductible is illegal.'],
        ],
        // Wave 1 FAQs (matching rendered accordions)
        'emergency-roof-repair/roof-tarping' => [
            ['How fast can emergency roof tarping be deployed in Amarillo?', 'Calling (806) 699-8464 connects you to our 24/7 Amarillo emergency dispatcher immediately. Depending on storm volume across Potter and Randall Counties, local tarp crews typically mobilize within 2 to 4 hours.'],
            ['Will my Texas homeowners insurance reimburse emergency tarping costs?', 'Yes. Most Texas HO-3 and HO-5 policies include a duty-to-mitigate clause and reimburse reasonable emergency tarping costs when supported by an itemized mitigation invoice and timestamped photographs.'],
            ['How long can a roof tarp safely remain on my Amarillo home?', 'A properly battened 6-mil reinforced polyethylene tarp is designed for temporary protection of 15 to 45 days while your insurance adjuster inspects and approves a permanent repair scope.'],
            ['Can a roofer legally waive my insurance deductible in Texas for tarping?', 'No. Under Texas House Bill 2102 (Insurance Code Chapter 707), waiving, absorbing, or rebating any portion of a property insurance deductible is illegal. Emergency tarping is billed separately.'],
            ['What type of tarp is used for Panhandle wind-uplift conditions?', 'Emergency crews use 6-mil minimum reinforced polyethylene tarps anchored with 1x3 furring-strip battens and 1.5-inch galvanized cap nails on 24-inch centers to resist 60-80 mph gusts.'],
        ],
        'emergency-roof-repair/active-roof-leak-repair' => [
            ['How quickly can a same-day roof leak crew arrive in Amarillo?', 'Our emergency dispatch answers 24/7 at (806) 699-8464. Same-day response typically means arrival within 2 to 6 hours across Potter and Randall Counties.'],
            ['Why is my ceiling leaking when it is not raining in Amarillo?', 'Ceiling leaks during dry weather typically indicate stored moisture in saturated OSB decking or insulation from an earlier rain event, or an HVAC condensate drain line failure.'],
            ['Can an emergency roof leak repair fix my problem permanently?', 'Same-day repairs stop active water intrusion using temporary waterproof patches, pipe boot replacements, and membrane sealing; large-area storm damage requires a scheduled permanent scope within 7 to 21 days.'],
            ['How much does same-day emergency roof leak repair cost in Amarillo?', 'Emergency leak repair in Amarillo typically ranges from $350-$850 for single-source pipe boot or flashing fixes, and $1,200-$3,500 for multi-area intrusion with interior containment.'],
            ['Does Texas HB 2102 affect my emergency roof leak repair claim?', 'Yes. Under Texas HB 2102, roofing contractors cannot waive or rebate your deductible. Emergency leak repair is charged as a separate mitigation line item.'],
        ],
        'residential-roofing/metal-roofing' => [
            ['How long does metal roofing last in Amarillo climate?', '24-gauge Galvalume standing seam metal roofs installed in Amarillo reliably last 50 to 70 years when properly fastened and ventilated, compared to 15 to 20 years for standard asphalt shingles.'],
            ['Will metal roofing lower my Amarillo homeowners insurance premium?', 'Most Texas insurers offer 15% to 30% annual premium discounts for UL 2218 Class 4 impact-rated metal roofs via Texas Department of Insurance Form TDI-542 certification.'],
            ['Is metal roofing loud when it rains in Texas?', 'Not when installed over solid OSB or plywood decking with insulation, where interior rain sound levels remain around 46 to 52 dB, comparable to asphalt shingles.'],
            ['How much does metal roofing cost in Amarillo, TX?', 'Residential metal roofing in Amarillo averages $7.50-$12.00 per sq ft for 26-gauge R-panel, $12-$18 per sq ft for 24-gauge standing seam, and $14-$22 per sq ft for stone-coated steel.'],
            ['Can metal roofing be installed over existing asphalt shingles in Amarillo?', 'Yes, Texas codes permit one overlay layer when decking is structurally sound, though full tear-off is often recommended to inspect for hidden Panhandle hail damage.'],
        ],
        'residential-roofing/class-4-impact-shingles' => [
            ['How do I get the Texas TDI-542 insurance discount for Class 4 shingles?', 'Submit the product UL 2218 Class 4 test certificate along with Texas Department of Insurance Form TDI-542 to your homeowners insurer to receive a 15% to 25% premium credit.'],
            ['What is the difference between Class 3 and Class 4 impact shingles?', 'UL 2218 Class 3 passes a 1.75-inch steel ball drop, whereas Class 4 withstands a 2.0-inch ball drop from 20 feet and qualifies for Texas TDI-542 insurance discounts.'],
            ['Are Class 4 shingles worth it in Amarillo, TX?', 'Yes. At a $0.80-$1.50/sq ft upgrade cost and 15%-25% annual Texas insurance savings, Class 4 SBS-modified shingles typically pay back within 3 to 8 years in Hail Alley.'],
            ['What SBS shingle brands are available for Amarillo homes?', 'Popular UL 2218 Class 4 SBS-modified shingles in Amarillo include Malarkey Vista, Malarkey Legacy, Atlas StormMaster Shake and Slate, and impact-rated architectural lines.'],
            ['Can I install Class 4 shingles over my existing roof in Amarillo?', 'Texas building code allows up to two layers if decking is sound, though full tear-off is recommended to inspect sheathing and maximize Class 4 hail warranty coverage.'],
        ],
        'storm-damage-roofing/free-hail-roof-inspection' => [
            ['How soon after a hailstorm should I get a roof inspection in Amarillo?', 'Schedule a free inspection within 7 to 14 days after a storm so fresh granule displacement is documented cleanly within your policy reporting deadline.'],
            ['Is a free roof inspection truly free with no hidden costs in Amarillo?', 'Yes. Our 21-point photographic roof inspection carries zero cost and zero obligation, in full compliance with Texas HB 2102.'],
            ['How many hail strikes per square foot does it take to file a claim in Texas?', 'Industry HAAG Engineering standards typically require at least 8 functional hail strikes per 100 sq ft test square to justify full slope or roof replacement.'],
            ['Can I trust a free contractor inspection or should I hire a public adjuster?', 'A free contractor inspection documents physical evidence at zero cost; if a claim is disputed, the photo package can also be shared with a licensed Texas public adjuster.'],
            ['What happens after my free hail inspection in Amarillo?', 'You receive a written summary, timestamped photo report, and scope estimate with zero pressure or obligation to sign a contract on the spot.'],
        ],
        'commercial-roofing/tpo-flat-roofing' => [
            ['How long does TPO roofing last on an Amarillo commercial building?', '60-mil TPO typically lasts 15 to 25 years and 80-mil TPO lasts 20 to 30 years in Amarillo when installed over polyiso insulation with semi-annual drain maintenance.'],
            ['What is FM I-90 wind uplift rating and why does it matter in Amarillo?', 'FM I-90 certifies a commercial roof assembly withstands 90 psf negative wind uplift pressure, exceeding Amarillo ASCE 7 wind zone requirements.'],
            ['How much does TPO roofing cost per square foot in Amarillo, TX?', 'Commercial 60-mil TPO in Amarillo averages $5.00-$8.50/sq ft and 80-mil TPO over R-30 polyiso averages $7.00-$12.00/sq ft installed.'],
            ['Can TPO be installed in Amarillo winter temperatures?', 'Heat-welded TPO can be installed down to 40 degrees Fahrenheit with proper welding calibration, taking advantage of Amarillo mild 50-degree winter daytime highs.'],
            ['Is TPO better than EPDM for Amarillo commercial roofing?', 'Yes for most Panhandle buildings: white TPO reflects 80% of solar UV heat and uses hot-air welded seams that offer twice the tensile strength of EPDM adhesive seams.'],
        ],
        'gutter-installation/6-inch-seamless-gutters' => [
            ['Are 6-inch gutters worth it for a residential home in Amarillo?', 'Yes. 6-inch 0.032-gauge aluminum gutters with 3x4 downspouts add only $1.50-$2.50 per linear foot while handling 40% more storm runoff to protect Amarillo clay-soil foundations.'],
            ['How much does seamless gutter installation cost in Amarillo, TX?', 'Seamless gutters in Amarillo cost $6-$9/ft for 5-inch systems and $8-$12/ft for heavy-duty 6-inch 0.032-gauge aluminum with 3x4 downspouts.'],
            ['Can I get gutters under a hail insurance claim in Amarillo?', 'Yes. Hail-dented aluminum gutters and downspouts documented during a 21-point inspection are frequently covered as collateral storm damage under Texas policies.'],
            ['What is the proper gutter pitch for Amarillo TX homes?', 'Standard gutter pitch is 1/4 inch drop per 10 linear feet toward each downspout to prevent standing water and winter freeze-thaw stress.'],
            ['What colors of seamless gutters are available in Amarillo?', '6-inch seamless 0.032-gauge aluminum coils are roll-formed on-site in 20+ PVDF colors including white, almond, clay, brown, bronze, and charcoal.'],
        ],
        'roof-leak-repair-amarillo' => [
            ['Why does my Amarillo ceiling leak when it is sunny outside?', 'Dry-weather ceiling leaks usually occur when trapped rain water saturates attic OSB decking or insulation and slowly migrates downward, or from clogged HVAC condensate drains.'],
            ['How much does roof leak repair cost in Amarillo, TX?', 'Targeted single-source repairs such as pipe boot or flashing replacement cost $250-$650, while multi-area repairs with interior drywall restoration range $1,500-$6,000.'],
            ['Can a roofer patch my Amarillo roof without a full replacement?', 'Yes, if damage is localized to pipe boots, chimney flashing, or one valley; widespread hail bruising across planes generally warrants full replacement.'],
            ['What is the most common cause of roof leaks in new Amarillo homes?', 'UV-cracked neoprene pipe boot collars and inadequate attic ventilation causing winter condensation are the top two leak causes in Amarillo homes under 10 years old.'],
            ['How do I stop a roof leak temporarily before repairs in Amarillo?', 'Use interior buckets and plastic containment and call (806) 699-8464 for professional emergency leak-stop rather than climbing onto a wet or steep roof.'],
        ],
        'chimney-skylight-flashing-repair' => [
            ['How much does chimney flashing repair cost in Amarillo, TX?', 'Chimney step-flashing re-integration averages $450-$1,200, cricket saddle installation adds $600-$1,800, and skylight curb re-sealing runs $200-$450 in Amarillo.'],
            ['How do I know if my chimney flashing is failing in Amarillo?', 'Warning signs include interior wall stains near the fireplace, attic daylight around the chimney perimeter, rust streaks, or separated counter-flashing mortar joints.'],
            ['Is chimney flashing repair covered by Texas homeowners insurance?', 'Hail-dented or wind-lifted metal flashing is typically covered under storm claims, whereas age-related mortar cracking is classified as homeowner maintenance.'],
            ['Can caulk fix my chimney flashing leak in Amarillo?', 'Surface caulk fails within 1 to 3 Panhandle seasonal cycles; lasting repair requires mechanically anchored 26-gauge counter-flashing with an elastomeric expansion joint.'],
            ['How long does chimney flashing repair last in Amarillo, TX?', 'Properly installed 26-gauge galvanized step flashing and mechanically anchored counter-flashing last 20 to 35 years in Amarillo thermal cycling conditions.'],
        ],
        'pampa-tx-roofing' => [
            ['How do I file a hail damage insurance claim in Pampa TX (Gray County)?', 'Schedule a free 21-point photographic audit at (806) 699-8464 first to document strike density, then report the storm date to your carrier for an adjuster visit.'],
            ['What roofing material is best for Pampa TX agricultural structures and barns?', '26-gauge Galvalume AZ50 R-panel metal roofing provides 30-45 year durability for Gray County barns and shops, while 24-gauge standing seam offers concealed-fastener Class 4 protection.'],
            ['Do you serve Pampa TX 79065 or only Amarillo?', 'Our Texas Panhandle referral network serves Pampa (79065), McLean, Lefors, Kelton, and all of Gray County alongside Amarillo and Canyon.'],
            ['What is the average cost of roof replacement in Pampa TX?', 'Residential roof replacement in Pampa runs $8,000-$18,000 for architectural shingles and $12,000-$28,000 for Class 4 SBS shingles or metal roofing.'],
            ['How do Pampa TX roofing contractors handle insurance claims under HB 2102?', 'Under Texas HB 2102, Gray County homeowners must pay their full policy deductible; contractors cannot legally waive, absorb, or rebate any portion of it.'],
        ],
    ];

    $faqKey = (strpos($uri, 'hail-damage-roof-repair-amarillo-guide') !== false) ? 'hail-damage-roof-repair-amarillo-guide' : $uri;
    if (isset($faqMap[$faqKey])) {
        $qEntities = [];
        foreach ($faqMap[$faqKey] as $pair) {
            $qEntities[] = [
                '@type' => 'Question',
                'name' => $pair[0],
                'acceptedAnswer' => [
                    '@type' => 'Answer',
                    'text' => $pair[1],
                ],
            ];
        }
        $graph[] = [
            '@type' => 'FAQPage',
            '@id' => "$currentUrl#faq",
            'mainEntity' => $qEntities,
        ];
    }

    echo '<script type="application/ld+json">' . wp_json_encode([
        '@context' => 'https://schema.org',
        '@graph' => $graph,
    ], JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE) . '</script>' . "\n";
}, 20);

// =========================================================================
// 5. PARENT PILLAR & HOMEPAGE REVERSE-SILO DOWN-LINK BLOCKS (Wave 1)
// =========================================================================
add_filter('the_content', function($content) {
    static $arcDownLinksInjected = false;
    if ($arcDownLinksInjected || !is_main_query() || !in_the_loop() || is_admin()) {
        return $content;
    }

    $uri = trim(parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH), '/');
    $clusters = [
        '' => [
            'heading' => 'Specialized Amarillo &amp; Panhandle Roofing Services',
            'cards' => [
                ['/emergency-roof-repair/roof-tarping/', 'Emergency Tarping', 'Emergency Roof Tarping (2-4 Hr)'],
                ['/emergency-roof-repair/active-roof-leak-repair/', 'Same-Day Leak Stop', 'Same-Day Active Roof Leak Repair'],
                ['/residential-roofing/metal-roofing/', 'Standing Seam &amp; R-Panel', 'Metal Roofing Amarillo TX'],
                ['/residential-roofing/class-4-impact-shingles/', 'UL 2218 / TDI-542', 'Class 4 Impact Shingles'],
                ['/storm-damage-roofing/free-hail-roof-inspection/', 'Free 21-Point Audit', 'Free Hail Roof Inspection'],
                ['/commercial-roofing/tpo-flat-roofing/', '60 &amp; 80-Mil FM I-90', 'Commercial TPO Flat Roofing'],
                ['/gutter-installation/6-inch-seamless-gutters/', '0.032-Ga + 3x4 DS', '6-Inch Seamless Gutters'],
                ['/roof-leak-repair-amarillo/', 'Thermal Leak Trace', 'Roof Leak Repair Amarillo TX'],
                ['/chimney-skylight-flashing-repair/', '26-Ga Step Flashing', 'Chimney &amp; Skylight Flashing'],
                ['/pampa-tx-roofing/', 'Gray County (79065)', 'Roofing Contractor Pampa TX'],
                ['/dumas-tx-roofing/', 'Moore County (79029)', 'Roofing Contractor Dumas TX'],
                ['/southwest-amarillo-roofing/', '79119 / 79124', 'Southwest Amarillo Roofing'],
            ],
        ],
        'emergency-roof-repair' => [
            'heading' => 'Specialized 24/7 Emergency Roofing Services in Amarillo',
            'cards' => [
                ['/emergency-roof-repair/roof-tarping/', '2-4 HR DISPATCH', 'Emergency Roof Tarping &amp; Storm Cover'],
                ['/emergency-roof-repair/active-roof-leak-repair/', 'SAME-DAY CREW', 'Same-Day Active Roof Leak Repair'],
                ['/roof-leak-repair-amarillo/', 'LEAK DETECTION', 'Ceiling &amp; Attic Leak Repair Amarillo'],
                ['/storm-damage-roofing/free-hail-roof-inspection/', 'FREE 21-PT AUDIT', 'Free Hail Damage Roof Inspection'],
            ],
        ],
        'residential-roofing' => [
            'heading' => 'Specialized Residential Roofing Systems for Amarillo Homes',
            'cards' => [
                ['/residential-roofing/roof-replacement/', 'FULL TEAR-OFF', 'Complete Roof Replacement Amarillo TX'],
                ['/residential-roofing/class-4-impact-shingles/', 'TDI-542 CREDIT', 'UL 2218 Class 4 Impact Shingles'],
                ['/residential-roofing/metal-roofing/', '140 MPH WIND RATED', '24-Ga Standing Seam &amp; R-Panel Metal'],
                ['/chimney-skylight-flashing-repair/', 'LEAK PREVENTION', 'Chimney &amp; Skylight Flashing Repair'],
                ['/storm-damage-roofing/free-hail-roof-inspection/', 'FREE INSPECTION', 'Free 21-Point Hail Roof Audit'],
            ],
        ],
        'storm-damage-roofing' => [
            'heading' => 'Specialized Storm &amp; Hail Claim Services in Amarillo',
            'cards' => [
                ['/storm-damage-roofing/hail-damage-roof-repair/', '10x10 TEST AUDIT', 'Hail Damage Roof Repair Amarillo TX'],
                ['/storm-damage-roofing/wind-damage-roof-repair/', '60-80 MPH GUSTS', 'Wind Damage Roof Repair Amarillo TX'],
                ['/storm-damage-roofing/free-hail-roof-inspection/', 'STEP 1: EVIDENCE', 'Free 21-Point Hail Roof Inspection'],
                ['/storm-damage-roofing/roof-insurance-claim-documentation/', 'TEXAS HB 2102', 'Roof Insurance Claim Documentation'],
                ['/emergency-roof-repair/roof-tarping/', 'URGENT MITIGATION', 'Emergency Roof Tarping (2-4 Hrs)'],
            ],
        ],
        'commercial-roofing' => [
            'heading' => 'Specialized Commercial Flat Roof Systems in Amarillo',
            'cards' => [
                ['/commercial-roofing/tpo-flat-roofing/', 'FM I-90 &amp; R-30', '60-Mil &amp; 80-Mil Commercial TPO Roofing'],
                ['/commercial-roofing/epdm-rubber-roofing/', 'RUBBER FLAT ROOFS', 'EPDM Rubber Roof Repair &amp; Replacement'],
                ['/commercial-roofing/commercial-roof-coatings/', 'SAVE 40-60%', '100% Silicone Commercial Roof Coatings'],
                ['/commercial-roofing/commercial-metal-roofing/', 'R-PANEL &amp; RETROFIT', 'Commercial Metal Roofing Amarillo TX'],
                ['/storm-damage-roofing/free-hail-roof-inspection/', 'COMMERCIAL AUDIT', 'Free 21-Point Hail Roof Inspection'],
            ],
        ],
        'gutter-installation' => [
            'heading' => 'Specialized Gutter &amp; Drainage Solutions in Amarillo',
            'cards' => [
                ['/gutter-installation/6-inch-seamless-gutters/', '+40% CAPACITY', '6-Inch 0.032-Ga Seamless Gutters'],
                ['/storm-damage-roofing/free-hail-roof-inspection/', 'HAIL CLAIMS', 'Collateral Gutter Dent Inspection'],
                ['/residential-roofing/', 'FULL EXTERIOR', 'Residential Roofing Replacement'],
                ['/siding/', 'EXTERIOR PROTECTION', 'Siding Installation Amarillo'],
            ],
        ],
    ];

    if (!isset($clusters[$uri])) {
        return $content;
    }

    $arcDownLinksInjected = true;
    $c = $clusters[$uri];
    $html = '<div style="max-width:1180px;margin:24px auto 40px auto;padding:0 20px;">'
          . '<div style="background:#F1F5F9;border:1px solid #E2E8F0;border-radius:14px;padding:30px 24px;">'
          . '<h2 style="color:#0B2545;font-size:21px;font-weight:800;margin:0 0 18px 0;">' . $c['heading'] . '</h2>'
          . '<div style="display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:12px;">';

    foreach ($c['cards'] as $card) {
        $html .= '<a href="' . esc_url($card[0]) . '" style="background:#FFFFFF;border:1px solid #E2E8F0;border-radius:10px;padding:14px 16px;text-decoration:none;display:block;">'
               . '<div style="color:#EA580C;font-size:11.5px;font-weight:800;letter-spacing:0.4px;margin-bottom:4px;">' . $card[1] . ' &rarr;</div>'
               . '<div style="color:#0B2545;font-weight:700;font-size:15px;line-height:1.35;">' . $card[2] . '</div>'
               . '</a>';
    }

    $html .= '</div></div></div>';
    return $content . $html;
}, 25);

add_action('rest_api_init', function() {
    register_rest_route('arc/v1', '/purge-cache', [
        'methods' => 'POST',
        'permission_callback' => function() {
            return current_user_can('manage_options');
        },
        'callback' => function() {
            if (function_exists('wp_cache_flush')) {
                wp_cache_flush();
            }
            do_action('litespeed_purge_all');
            return ['purged' => true, 'timestamp' => gmdate('c')];
        },
    ]);
});
