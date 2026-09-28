const { wpRequest } = require('./wp_client');

async function inspectLogoWidget() {
    const res = await wpRequest('/wp-json/wp/v2/pages/104?context=edit'); // just to check connection
    const snippetCode = `
add_action('init', function() {
    if (isset($_GET['dump_logo_widget'])) {
        header('Content-Type: application/json');
        $raw182 = get_post_meta(182, '_elementor_data', true);
        $d = json_decode($raw182, true);
        $logoWidget = null;
        function findLogo($items, &$out) {
            foreach ($items as $el) {
                if (isset($el['widgetType']) && $el['widgetType'] === 'site-logo') {
                    $out = $el;
                    return;
                }
                if (!empty($el['elements'])) findLogo($el['elements'], $out);
            }
        }
        findLogo($d, $logoWidget);
        echo json_encode($logoWidget);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Dump Logo Widget Helper',
        code: snippetCode,
        active: true
    });

    const https = require('https');
    const result = await new Promise((resolve) => {
        https.get('https://amarilloroofingcontractor.com/?dump_logo_widget=1&t=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => resolve(d));
        });
    });

    console.log('Logo Widget Settings:\n', result);

    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', { active: false });
}

inspectLogoWidget().catch(console.error);
