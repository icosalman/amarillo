const { wpRequest } = require('./wp_client');
const https = require('https');

async function main() {
    console.log('1. Setting up Snippet 18 with exact update logic...');
    
    // In JS template literal: \\LiteSpeed\\Purge produces \LiteSpeed\Purge in the string sent to WordPress!
    const phpCode = `
add_action('init', function() {
    if (isset($_GET['do_elementor_data_update'])) {
        $out = [];

        // 1. POST 104 (Homepage)
        $raw104 = get_post_meta(104, '_elementor_data', true);
        if ($raw104) {
            $data104 = json_decode($raw104, true);
            $modCount104 = 0;

            function recurseFix104(&$elements, &$count) {
                foreach ($elements as &$el) {
                    if (isset($el['widgetType'])) {
                        // Fix Buttons
                        if ($el['widgetType'] === 'button' && isset($el['settings'])) {
                            $txt = trim($el['settings']['text'] ?? '');
                            if ($txt === 'More About Us') {
                                $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/about-us/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                                $count++;
                            } elseif ($txt === 'Book Now' || $txt === 'Get Free Inspection' || $txt === 'Get Your Free Inspection') {
                                $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/contact/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                                $count++;
                            } elseif ($txt === 'LOCATIONS WE COVER') {
                                $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/canyon-tx-roofing/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                                $count++;
                            }
                        }
                        
                        // Fix Images
                        if (isset($el['settings']['image']) && is_array($el['settings']['image'])) {
                            $url = $el['settings']['image']['url'] ?? '';
                            if (strpos($url, 'Flat-Roof') !== false) {
                                $el['settings']['image']['alt'] = 'Commercial Flat Roof Repair and Replacement Amarillo TX';
                                $count++;
                            } elseif (strpos($url, 'asphalt-shingles') !== false) {
                                $el['settings']['image']['alt'] = 'Asphalt Shingle Roofing Installation Amarillo TX';
                                $count++;
                            } elseif (strpos($url, 'metal_roof') !== false) {
                                $el['settings']['image']['alt'] = 'Commercial and Residential Metal Roofing Amarillo TX';
                                $count++;
                            } elseif (strpos($url, 'Slate-Tile-Roof') !== false) {
                                $el['settings']['image']['alt'] = 'Durable Slate Tile Roofing Amarillo TX';
                                $count++;
                            }
                        }
                    }
                    if (!empty($el['elements'])) {
                        recurseFix104($el['elements'], $count);
                    }
                }
            }

            recurseFix104($data104, $modCount104);
            $newJson104 = wp_slash(json_encode($data104));
            $saved104 = update_post_meta(104, '_elementor_data', $newJson104);
            $out['post_104'] = ['modified_elements' => $modCount104, 'saved' => $saved104];
        }

        // 2. POST 182 (Header)
        $raw182 = get_post_meta(182, '_elementor_data', true);
        if ($raw182) {
            $data182 = json_decode($raw182, true);
            $modCount182 = 0;

            function recurseFix182(&$elements, &$count) {
                foreach ($elements as &$el) {
                    if (isset($el['widgetType']) && $el['widgetType'] === 'button') {
                        $txt = trim($el['settings']['text'] ?? '');
                        if (stripos($txt, 'CONTACT US') !== false) {
                            $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/contact/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                            $count++;
                        }
                    }
                    if (!empty($el['elements'])) {
                        recurseFix182($el['elements'], $count);
                    }
                }
            }

            recurseFix182($data182, $modCount182);
            $newJson182 = wp_slash(json_encode($data182));
            $saved182 = update_post_meta(182, '_elementor_data', $newJson182);
            $out['post_182'] = ['modified_elements' => $modCount182, 'saved' => $saved182];
        }

        // 3. POST 1390 (Footer)
        $raw1390 = get_post_meta(1390, '_elementor_data', true);
        if ($raw1390) {
            $data1390 = json_decode($raw1390, true);
            $modCount1390 = 0;

            function recurseFix1390(&$elements, &$count) {
                foreach ($elements as &$el) {
                    if (isset($el['settings']['image']) && is_array($el['settings']['image'])) {
                        $url = $el['settings']['image']['url'] ?? '';
                        if (strpos($url, 'logo.jpeg') !== false) {
                            $el['settings']['image']['alt'] = 'Amarillo Roofing Contractor';
                            $count++;
                        }
                    }
                    if (!empty($el['elements'])) {
                        recurseFix1390($el['elements'], $count);
                    }
                }
            }

            recurseFix1390($data1390, $modCount1390);
            $newJson1390 = wp_slash(json_encode($data1390));
            $saved1390 = update_post_meta(1390, '_elementor_data', $newJson1390);
            $out['post_1390'] = ['modified_elements' => $modCount1390, 'saved' => $saved1390];
        }

        // Clear Elementor Cache if class exists
        if (class_exists('\\Elementor\\Plugin')) {
            \\Elementor\\Plugin::$instance->files_manager->clear_cache();
            $out['elementor_cache_cleared'] = true;
        }

        // Purge LiteSpeed Cache if class exists
        if (class_exists('\\LiteSpeed\\Purge')) {
            \\LiteSpeed\\Purge::purge_all();
            $out['litespeed_purged'] = true;
        }
        header('X-LiteSpeed-Purge: *');

        header('Content-Type: application/json');
        echo json_encode([
            'status' => 'success',
            'details' => $out
        ]);
        exit;
    }
});
`;

    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Database Update Runner',
        code: phpCode,
        scope: 'global',
        active: true
    });
    console.log('Snippet 18 active.');

    console.log('2. Calling trigger URL with query param...');
    const res = await new Promise((resolve, reject) => {
        https.get('https://amarilloroofingcontractor.com/?do_elementor_data_update=1&nocache=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => {
                try {
                    resolve(JSON.parse(d));
                } catch(e) {
                    resolve({ raw: d.substring(0, 300) });
                }
            });
        }).on('error', reject);
    });

    console.log('3. Trigger Result:\n', JSON.stringify(res, null, 2));

    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        active: false
    });
    console.log('4. Snippet 18 deactivated.');
}

main().catch(console.error);
