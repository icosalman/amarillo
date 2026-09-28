const { wpRequest } = require('./wp_client');
const https = require('https');

async function checkLSCache() {
    const code = `
add_action('init', function() {
    if (isset($_GET['inspect_litespeed_detail'])) {
        header('Content-Type: application/json');
        
        $conf = [];
        if (class_exists('\\LiteSpeed\\Conf')) {
            $conf = \\LiteSpeed\\Conf::get_instance()->get_options();
        }

        echo json_encode([
            'cache_enabled' => $conf['cache'] ?? null,
            'cache_priv' => $conf['cache-priv'] ?? null,
            'cache_commenter' => $conf['cache-commenter'] ?? null,
            'cache_rest' => $conf['cache-rest'] ?? null,
            'cache_page_login' => $conf['cache-page_login'] ?? null,
            'cache_mobile' => $conf['cache-mobile'] ?? null,
            'cache_browser' => $conf['cache-browser'] ?? null,
            'css_minify' => $conf['optm-css_min'] ?? null,
            'css_combine' => $conf['optm-css_comb'] ?? null,
            'js_minify' => $conf['optm-js_min'] ?? null,
            'js_combine' => $conf['optm-js_comb'] ?? null,
            'html_minify' => $conf['optm-html_min'] ?? null,
            'img_optm' => $conf['img_optm-webp'] ?? null,
            'img_webp_replace' => $conf['img_optm-webp_replace'] ?? null,
            'object_cache' => $conf['object_cache'] ?? null,
            'crawler' => $conf['crawler'] ?? null,
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Inspect LSCache Detail',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?inspect_litespeed_detail=1&t=' + Date.now(), r => {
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

    console.log('LiteSpeed Detail:\n', JSON.stringify(res, null, 2));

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

checkLSCache().catch(console.error);
