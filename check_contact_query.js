const { wpRequest } = require('./wp_client');
const https = require('https');

async function checkTemplateInclude() {
    const code = `
add_action('init', function() {
    if (isset($_GET['check_template'])) {
        global $wp_query;
        $url = home_url('/contact/');
        // query for contact
        $query = new WP_Query(['pagename' => 'contact']);
        echo json_encode([
            'found_posts' => $query->found_posts,
            'queried_object_id' => $query->get_queried_object_id(),
            'is_page' => $query->is_page(),
            'is_single' => $query->is_single(),
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Check Template',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?check_template=1&t=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => resolve(d));
        });
    });

    console.log('Query info:', res);
    
    // Restore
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

checkTemplateInclude().catch(console.error);
