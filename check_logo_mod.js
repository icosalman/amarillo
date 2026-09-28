const { wpRequest } = require('./wp_client');
const https = require('https');

async function checkLogoAttachment() {
    const code = `
add_action('init', function() {
    if (isset($_GET['check_custom_logo'])) {
        header('Content-Type: application/json');
        $logo_id = get_theme_mod('custom_logo');
        $alt = get_post_meta($logo_id, '_wp_attachment_image_alt', true);
        echo json_encode([
            'logo_id' => $logo_id,
            'alt' => $alt,
            'url' => wp_get_attachment_url($logo_id)
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Check Logo Option',
        code: code,
        active: true
    });

    const res = await new Promise((resolve) => {
        https.get('https://amarilloroofingcontractor.com/?check_custom_logo=1&t=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => resolve(d));
        });
    });

    console.log('Logo info:', res);
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', { active: false });
}

checkLogoAttachment().catch(console.error);
