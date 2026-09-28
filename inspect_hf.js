const { wpRequest } = require('./wp_client');
const https = require('https');

async function main() {
    const code = `
add_action('init', function() {
    if (isset($_GET['inspect_hf_data'])) {
        header('Content-Type: application/json');
        echo json_encode([
            'h' => get_post_meta(182, '_elementor_data', true),
            'f' => get_post_meta(1390, '_elementor_data', true)
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Inspect HF Helper',
        code: code,
        scope: 'global',
        active: true
    });

    const data = await new Promise((resolve, reject) => {
        https.get('https://amarilloroofingcontractor.com/?inspect_hf_data=1&t=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => resolve(d));
        }).on('error', reject);
    });

    const parsed = JSON.parse(data);
    console.log('Header data length:', parsed.h ? parsed.h.length : 0);
    console.log('Footer data length:', parsed.f ? parsed.f.length : 0);

    const hJson = JSON.parse(parsed.h);
    const fJson = JSON.parse(parsed.f);

    console.log('\n--- HEADER WIDGETS ---');
    function scanH(obj) {
        if (!obj || typeof obj !== 'object') return;
        if (Array.isArray(obj)) return obj.forEach(scanH);
        if (obj.widgetType) {
            console.log('Widget:', obj.widgetType, 'ID:', obj.id, 'Text:', obj.settings ? obj.settings.text : '', 'Link:', obj.settings ? obj.settings.link : '', 'Img:', obj.settings && obj.settings.image ? obj.settings.image : '');
        }
        if (obj.elements) scanH(obj.elements);
    }
    scanH(hJson);

    console.log('\n--- FOOTER WIDGETS ---');
    function scanF(obj) {
        if (!obj || typeof obj !== 'object') return;
        if (Array.isArray(obj)) return obj.forEach(scanF);
        if (obj.widgetType) {
            console.log('Widget:', obj.widgetType, 'ID:', obj.id, 'Text:', obj.settings ? obj.settings.text : '', 'Link:', obj.settings ? obj.settings.link : '', 'Img:', obj.settings && obj.settings.image ? obj.settings.image : '');
        }
        if (obj.elements) scanF(obj.elements);
    }
    scanF(fJson);

    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        active: false
    });
    console.log('\nSnippet 18 deactivated.');
}

main().catch(console.error);
