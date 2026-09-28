const { wpRequest } = require('./wp_client');
const https = require('https');

async function checkPost152() {
    const code = `
add_action('init', function() {
    if (isset($_GET['inspect_raw_152'])) {
        header('Content-Type: application/json');
        $post = get_post(152);
        echo json_encode([
            'ID' => $post->ID,
            'post_title' => $post->post_title,
            'post_name' => $post->post_name,
            'post_status' => $post->post_status,
            'post_type' => $post->post_type,
            'template' => get_page_template_slug(152),
            'elementor_edit_mode' => get_post_meta(152, '_elementor_edit_mode', true),
            'elementor_data_len' => strlen(get_post_meta(152, '_elementor_data', true)),
            'content_len' => strlen($post->post_content)
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Inspect Raw 152',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?inspect_raw_152=1&t=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => resolve(d));
        });
    });

    console.log('Raw 152:', res);
    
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

checkPost152().catch(console.error);
