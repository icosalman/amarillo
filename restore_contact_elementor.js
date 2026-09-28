const { wpRequest } = require('./wp_client');
const https = require('https');

async function restoreContact() {
    console.log('1. Checking and fixing Page 152 _elementor_data...');
    const fixCode = `
add_action('init', function() {
    if (isset($_GET['repair_page_152'])) {
        $raw = get_post_meta(152, '_elementor_data', true);
        $decoded = json_decode($raw, true);
        
        $status = 'raw_len: ' . strlen($raw);
        if (!$decoded) {
            // Try stripslashes
            $decoded = json_decode(stripslashes($raw), true);
            $status .= ' (decoded after stripslashes)';
        } else {
            $status .= ' (decoded directly)';
        }

        if ($decoded) {
            // Ensure a69e811 has header_size = h1
            function setH1(&$elements) {
                foreach ($elements as &$el) {
                    if (isset($el['id']) && $el['id'] === 'a69e811') {
                        $el['settings']['header_size'] = 'h1';
                    }
                    if (!empty($el['elements'])) {
                        setH1($el['elements']);
                    }
                }
            }
            setH1($decoded);

            // Re-save with wp_slash
            $res = update_post_meta(152, '_elementor_data', wp_slash(json_encode($decoded)));
            
            if (class_exists('\\Elementor\\Plugin')) {
                \\Elementor\\Plugin::$instance->files_manager->clear_cache();
            }
            if (class_exists('\\LiteSpeed\\Purge')) {
                \\LiteSpeed\\Purge::purge_all();
            }

            echo json_encode([
                'success' => true,
                'status' => $status,
                'saved' => $res
            ]);
        } else {
            echo json_encode([
                'success' => false,
                'status' => 'could not decode JSON: ' . json_last_error_msg(),
                'sample' => substr($raw, 0, 200)
            ]);
        }
        exit;
    }
});
`;

    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Repair 152 Helper',
        code: fixCode,
        scope: 'global',
        active: true
    });

    const result = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?repair_page_152=1&t=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => {
                try {
                    resolve(JSON.parse(d));
                } catch(e) {
                    resolve({ raw: d });
                }
            });
        });
    });

    console.log('Repair result:', result);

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
        scope: 'global',
        active: true
    });
    console.log('Snippet 18 restored.');
}

restoreContact().catch(console.error);
