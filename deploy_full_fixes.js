const { wpRequest } = require('./wp_client');
const https = require('https');

async function deployElementorDataFixes() {
    console.log('--- Step 1: Deploying Database Updates for Posts 104, 182, 1390 ---');

    const updatePhpCode = `
add_action('init', function() {
    if (isset($_GET['execute_elementor_data_fixes'])) {
        $results = [];

        // 1. UPDATE POST 104 (Homepage)
        $raw104 = get_post_meta(104, '_elementor_data', true);
        if ($raw104) {
            $data104 = json_decode($raw104, true);
            
            function fixP104Widgets(&$elements) {
                foreach ($elements as &$el) {
                    if (isset($el['widgetType'])) {
                        // Button links
                        if ($el['widgetType'] === 'button' && isset($el['settings'])) {
                            $txt = trim($el['settings']['text'] ?? '');
                            if ($txt === 'More About Us') {
                                $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/about-us/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                            } elseif ($txt === 'Book Now' || $txt === 'Get Free Inspection' || $txt === 'Get Your Free Inspection') {
                                $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/contact/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                            } elseif ($txt === 'LOCATIONS WE COVER') {
                                $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/canyon-tx-roofing/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                            }
                        }
                        
                        // Image alt texts
                        if (isset($el['settings']['image']) && is_array($el['settings']['image'])) {
                            $url = $el['settings']['image']['url'] ?? '';
                            if (strpos($url, 'Flat-Roof') !== false) {
                                $el['settings']['image']['alt'] = 'Commercial Flat Roof Repair and Replacement Amarillo TX';
                            } elseif (strpos($url, 'asphalt-shingles') !== false) {
                                $el['settings']['image']['alt'] = 'Asphalt Shingle Roofing Installation Amarillo TX';
                            } elseif (strpos($url, 'metal_roof') !== false) {
                                $el['settings']['image']['alt'] = 'Commercial and Residential Metal Roofing Amarillo TX';
                            } elseif (strpos($url, 'Slate-Tile-Roof') !== false) {
                                $el['settings']['image']['alt'] = 'Durable Slate Tile Roofing Amarillo TX';
                            }
                        }
                    }
                    if (!empty($el['elements'])) {
                        fixP104Widgets($el['elements']);
                    }
                }
            }
            
            fixP104Widgets($data104);
            $new104 = wp_slash(json_encode($data104));
            $u104 = update_post_meta(104, '_elementor_data', $new104);
            $results['p104'] = $u104 ? 'updated' : 'unchanged/failed';
        }

        // 2. UPDATE POST 182 (Header)
        $raw182 = get_post_meta(182, '_elementor_data', true);
        if ($raw182) {
            $data182 = json_decode($raw182, true);
            function fixP182Widgets(&$elements) {
                foreach ($elements as &$el) {
                    if (isset($el['widgetType']) && $el['widgetType'] === 'button') {
                        $txt = trim($el['settings']['text'] ?? '');
                        if (stripos($txt, 'CONTACT US') !== false) {
                            $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/contact/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                        }
                    }
                    if (!empty($el['elements'])) {
                        fixP182Widgets($el['elements']);
                    }
                }
            }
            fixP182Widgets($data182);
            $new182 = wp_slash(json_encode($data182));
            $u182 = update_post_meta(182, '_elementor_data', $new182);
            $results['p182'] = $u182 ? 'updated' : 'unchanged/failed';
        }

        // 3. UPDATE POST 1390 (Footer)
        $raw1390 = get_post_meta(1390, '_elementor_data', true);
        if ($raw1390) {
            $data1390 = json_decode($raw1390, true);
            function fixP1390Widgets(&$elements) {
                foreach ($elements as &$el) {
                    if (isset($el['settings']['image']) && is_array($el['settings']['image'])) {
                        $url = $el['settings']['image']['url'] ?? '';
                        if (strpos($url, 'logo.jpeg') !== false) {
                            $el['settings']['image']['alt'] = 'Amarillo Roofing Contractor';
                        }
                    }
                    if (!empty($el['elements'])) {
                        fixP1390Widgets($el['elements']);
                    }
                }
            }
            fixP1390Widgets($data1390);
            $new1390 = wp_slash(json_encode($data1390));
            $u1390 = update_post_meta(1390, '_elementor_data', $new1390);
            $results['p1390'] = $u1390 ? 'updated' : 'unchanged/failed';
        }

        // Clear Elementor CSS & Page cache
        if (class_exists('\\\\Elementor\\\\Plugin')) {
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }

        // Purge LiteSpeed Cache
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {
            \\\\LiteSpeed\\\\Purge::purge_all();
        }
        header('X-LiteSpeed-Purge: *');

        header('Content-Type: application/json');
        echo json_encode([
            'success' => true,
            'results' => $results
        ]);
        exit;
    }
});
`;

    console.log('Writing deploy code to Snippet 18...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Database Elementor Fixes Runner',
        code: updatePhpCode,
        scope: 'global',
        active: true
    });

    console.log('Triggering fix execution endpoint...');
    const result = await new Promise((resolve, reject) => {
        https.get('https://amarilloroofingcontractor.com/?execute_elementor_data_fixes=1&t=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => {
                try {
                    resolve(JSON.parse(d));
                } catch(e) {
                    resolve({ raw: d });
                }
            });
        }).on('error', reject);
    });

    console.log('Execution result:', result);

    console.log('Deactivating Snippet 18...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        active: false
    });
    console.log('Snippet 18 deactivated safely.');
}

deployElementorDataFixes().catch(console.error);
