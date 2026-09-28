const { wpRequest } = require('./wp_client');
const https = require('https');

async function auditPluginSettings() {
    const code = `
add_action('init', function() {
    if (isset($_GET['audit_all_plugin_settings'])) {
        header('Content-Type: application/json');
        
        // 1. LiteSpeed Settings
        $litespeed_options = get_option('litespeed.conf', []);
        
        // 2. Autoptimize Settings
        $ao_css = get_option('autoptimize_css');
        $ao_js = get_option('autoptimize_js');
        $ao_html = get_option('autoptimize_html');
        $ao_img = get_option('autoptimize_imgopt');
        
        // 3. WPSpeed Settings
        $wpspeed_opts = get_option('wpspeed_options', []);
        
        // 4. Elementor Settings
        $el_css_print = get_option('elementor_css_print_method');
        $el_dom = get_option('elementor_optimized_dom_output');
        $el_assets = get_option('elementor_improved_asset_loading');
        $el_css_loading = get_option('elementor_improved_css_loading');
        
        // 5. WPCode / IHAF
        $ihaf_header = get_option('ihaf_insert_header');
        $ihaf_footer = get_option('ihaf_insert_footer');
        
        // 6. Yoast SEO
        $wpseo = get_option('wpseo');
        $wpseo_titles = get_option('wpseo_titles');

        echo json_encode([
            'litespeed' => [
                'cache' => $litespeed_options['cache'] ?? null,
                'cache_priv' => $litespeed_options['cache-priv'] ?? null,
                'css_minify' => $litespeed_options['optm-css_min'] ?? null,
                'css_comb' => $litespeed_options['optm-css_comb'] ?? null,
                'js_minify' => $litespeed_options['optm-js_min'] ?? null,
                'js_comb' => $litespeed_options['optm-js_comb'] ?? null,
                'html_minify' => $litespeed_options['optm-html_min'] ?? null,
                'img_optm' => $litespeed_options['img_optm-webp'] ?? null,
                'object_cache' => $litespeed_options['object_cache'] ?? null,
                'browser_cache' => $litespeed_options['cache-browser'] ?? null,
            ],
            'autoptimize' => [
                'css' => $ao_css,
                'js' => $ao_js,
                'html' => $ao_html,
                'img' => $ao_img
            ],
            'wpspeed' => $wpspeed_opts,
            'elementor' => [
                'css_print' => $el_css_print,
                'optimized_dom' => $el_dom,
                'improved_assets' => $el_assets,
                'improved_css' => $el_css_loading
            ],
            'ihaf' => [
                'has_header' => !empty($ihaf_header),
                'header_sample' => substr($ihaf_header ?? '', 0, 200),
                'has_footer' => !empty($ihaf_footer),
                'footer_sample' => substr($ihaf_footer ?? '', 0, 200)
            ],
            'yoast' => [
                'stripcategorybase' => $wpseo_titles['stripcategorybase'] ?? null,
                'disable_attachment' => $wpseo_titles['disable-attachment'] ?? null,
                'tracking' => $wpseo['tracking'] ?? null,
            ]
        ]);
        exit;
    }
});
`;

    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Audit Plugin Settings Helper',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?audit_all_plugin_settings=1&t=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => {
                try {
                    resolve(JSON.parse(d));
                } catch(e) {
                    resolve({ raw: d });
                }
            });
        });
    });

    console.log('Plugin Settings Audit:\n', JSON.stringify(res, null, 2));

    // Restore snippet 18
    const logoFilterCode = `
add_filter('elementor/widget/render_content', function($content, $widget) {
    return str_replace(
        ['alt="default-logo"', "alt='default-logo'", 'alt=default-logo'],
        'alt="Amarillo Roofing Contractor - Local Panhandle Roofers"',
        $content
    );
}, 99, 2);

add_filter('wp_get_attachment_image_attributes', function($attr) {
    if (isset($attr['alt']) && ($attr['alt'] === 'default-logo' || $attr['alt'] === 'logo' || empty($attr['alt']))) {
        $attr['alt'] = 'Amarillo Roofing Contractor - Local Panhandle Roofers';
    }
    return $attr;
}, 99);
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Header Logo & Media Alt Optimizer',
        code: logoFilterCode,
        active: true
    });
}

auditPluginSettings().catch(console.error);
