const { wpRequest } = require('./wp_client');
const https = require('https');

async function inspectElementorExperiments() {
    const code = `
add_action('init', function() {
    if (isset($_GET['inspect_elementor_experiments'])) {
        header('Content-Type: application/json');
        
        $experiments = [];
        if (class_exists('\\Elementor\\Plugin')) {
            $manager = \\Elementor\\Plugin::$instance->experiments;
            if ($manager) {
                $features = $manager->get_features();
                foreach ($features as $key => $feature) {
                    $experiments[$key] = [
                        'title' => $feature['title'],
                        'state' => $manager->get_feature_actual_state($key),
                        'default' => $feature['default']
                    ];
                }
            }
        }
        echo json_encode($experiments);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Inspect Elementor Experiments',
        code: code,
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?inspect_elementor_experiments=1&t=' + Date.now(), r => {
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

    console.log('Elementor Features:\n', JSON.stringify(res, null, 2));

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

inspectElementorExperiments().catch(console.error);
