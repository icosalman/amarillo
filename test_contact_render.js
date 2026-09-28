const { wpRequest } = require('./wp_client');
const https = require('https');

async function testContactRender() {
    const code = `
add_action('init', function() {
    if (isset($_GET['test_contact_the_content'])) {
        $p = get_post(152);
        
        $elementor_frontend = null;
        if (class_exists('\\Elementor\\Plugin')) {
            $elementor_frontend = \\Elementor\\Plugin::$instance->frontend->get_builder_content_for_display(152);
        }
        
        echo json_encode([
            'post_content_len' => strlen($p->post_content),
            'the_content_filtered_len' => strlen(apply_filters('the_content', $p->post_content)),
            'elementor_builder_len' => strlen($elementor_frontend ?? ''),
            'elementor_sample' => substr($elementor_frontend ?? '', 0, 300)
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Test Contact Content Filter',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?test_contact_the_content=1&t=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => resolve(d));
        });
    });

    console.log('Contact content test:\n', res);
    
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

testContactRender().catch(console.error);
