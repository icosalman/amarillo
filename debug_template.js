const { wpRequest } = require('./wp_client');
const https = require('https');

async function checkTemplate() {
    const code = `
add_filter('template_include', function($template) {
    if (isset($_GET['debug_template'])) {
        header('Content-Type: application/json');
        echo json_encode([
            'template' => $template,
            'is_page' => is_page(),
            'is_singular' => is_singular(),
            'post_id' => get_the_ID(),
            'has_blocks' => has_blocks(get_the_ID())
        ]);
        exit;
    }
    return $template;
}, 9999);
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Debug Template',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/contact/?debug_template=1&t=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => resolve(d));
        });
    });

    console.log('Template debug result:\n', res);
    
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

checkTemplate().catch(console.error);
