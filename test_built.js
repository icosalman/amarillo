const { wpRequest } = require('./wp_client');
const https = require('https');

async function testBuiltWith() {
    const code = `
add_action('init', function() {
    if (isset($_GET['test_built_with'])) {
        $built = false;
        if (class_exists('\\Elementor\\Plugin')) {
            $built = \\Elementor\\Plugin::$instance->db->is_built_with_elementor(152);
        }
        echo json_encode([
            'is_built_with_elementor' => $built,
            'edit_mode' => get_post_meta(152, '_elementor_edit_mode', true),
            'has_elementor_data' => !empty(get_post_meta(152, '_elementor_data', true))
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Test Built With',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?test_built_with=1&t=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => resolve(d));
        });
    });

    console.log('Result:\n', res);
    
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

testBuiltWith().catch(console.error);
