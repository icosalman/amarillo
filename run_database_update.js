const { wpRequest } = require('./wp_client');

async function runUpdate() {
    console.log('1. Setting up REST endpoint in Snippet 18...');
    const restCode = `
add_action('rest_api_init', function() {
    register_rest_route('custom/v1', '/update-elementor-data', [
        'methods' => 'POST',
        'permission_callback' => function() {
            return current_user_can('edit_pages');
        },
        'callback' => function() {
            $report = [];

            // 1. UPDATE POST 104 (Homepage)
            $raw104 = get_post_meta(104, '_elementor_data', true);
            if ($raw104) {
                $data104 = json_decode($raw104, true);
                
                function fix104(&$items) {
                    $fixed = 0;
                    foreach ($items as &$el) {
                        if (isset($el['widgetType'])) {
                            // Buttons
                            if ($el['widgetType'] === 'button' && isset($el['settings'])) {
                                $txt = trim($el['settings']['text'] ?? '');
                                if ($txt === 'More About Us') {
                                    $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/about-us/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                                    $fixed++;
                                } elseif ($txt === 'Book Now' || $txt === 'Get Free Inspection' || $txt === 'Get Your Free Inspection') {
                                    $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/contact/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                                    $fixed++;
                                } elseif ($txt === 'LOCATIONS WE COVER') {
                                    $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/canyon-tx-roofing/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                                    $fixed++;
                                }
                            }
                            // Images & Image-boxes
                            if (isset($el['settings']['image']) && is_array($el['settings']['image'])) {
                                $url = $el['settings']['image']['url'] ?? '';
                                if (strpos($url, 'Flat-Roof') !== false) {
                                    $el['settings']['image']['alt'] = 'Commercial Flat Roof Repair and Replacement Amarillo TX';
                                    $fixed++;
                                } elseif (strpos($url, 'asphalt-shingles') !== false) {
                                    $el['settings']['image']['alt'] = 'Asphalt Shingle Roofing Installation Amarillo TX';
                                    $fixed++;
                                } elseif (strpos($url, 'metal_roof') !== false) {
                                    $el['settings']['image']['alt'] = 'Commercial and Residential Metal Roofing Amarillo TX';
                                    $fixed++;
                                } elseif (strpos($url, 'Slate-Tile-Roof') !== false) {
                                    $el['settings']['image']['alt'] = 'Durable Slate Tile Roofing Amarillo TX';
                                    $fixed++;
                                }
                            }
                        }
                        if (!empty($el['elements'])) {
                            $fixed += fix104($el['elements']);
                        }
                    }
                    return $fixed;
                }
                
                $fixedCount104 = fix104($data104);
                $new104 = wp_slash(json_encode($data104));
                $res104 = update_post_meta(104, '_elementor_data', $new104);
                $report['post_104'] = ['fixed_items' => $fixedCount104, 'updated' => $res104];
            }

            // 2. UPDATE POST 182 (Header)
            $raw182 = get_post_meta(182, '_elementor_data', true);
            if ($raw182) {
                $data182 = json_decode($raw182, true);
                function fix182(&$items) {
                    $fixed = 0;
                    foreach ($items as &$el) {
                        if (isset($el['widgetType']) && $el['widgetType'] === 'button') {
                            $txt = trim($el['settings']['text'] ?? '');
                            if (stripos($txt, 'CONTACT US') !== false) {
                                $el['settings']['link'] = ['url' => 'https://amarilloroofingcontractor.com/contact/', 'is_external' => '', 'nofollow' => '', 'custom_attributes' => ''];
                                $fixed++;
                            }
                        }
                        if (!empty($el['elements'])) {
                            $fixed += fix182($el['elements']);
                        }
                    }
                    return $fixed;
                }
                $fixedCount182 = fix182($data182);
                $new182 = wp_slash(json_encode($data182));
                $res182 = update_post_meta(182, '_elementor_data', $new182);
                $report['post_182'] = ['fixed_items' => $fixedCount182, 'updated' => $res182];
            }

            // 3. UPDATE POST 1390 (Footer)
            $raw1390 = get_post_meta(1390, '_elementor_data', true);
            if ($raw1390) {
                $data1390 = json_decode($raw1390, true);
                function fix1390(&$items) {
                    $fixed = 0;
                    foreach ($items as &$el) {
                        if (isset($el['settings']['image']) && is_array($el['settings']['image'])) {
                            $url = $el['settings']['image']['url'] ?? '';
                            if (strpos($url, 'logo.jpeg') !== false) {
                                $el['settings']['image']['alt'] = 'Amarillo Roofing Contractor';
                                $fixed++;
                            }
                        }
                        if (!empty($el['elements'])) {
                            $fixed += fix1390($el['elements']);
                        }
                    }
                    return $fixed;
                }
                $fixedCount1390 = fix1390($data1390);
                $new1390 = wp_slash(json_encode($data1390));
                $res1390 = update_post_meta(1390, '_elementor_data', $new1390);
                $report['post_1390'] = ['fixed_items' => $fixedCount1390, 'updated' => $res1390];
            }

            // Clear Elementor Cache & LiteSpeed
            if (class_exists('\\\\Elementor\\\\Plugin')) {
                \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
            }
            if (class_exists('\\\\LiteSpeed\\\\Purge')) {
                \\\\LiteSpeed\\\\Purge::purge_all();
            }

            return [
                'status' => 'success',
                'report' => $report
            ];
        }
    ]);
});
`;

    const setRes = await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Database Elementor Fixes REST Endpoint',
        code: restCode,
        scope: 'global',
        active: true
    });
    console.log('Snippet 18 config status:', setRes.status);

    console.log('2. Calling POST /wp-json/custom/v1/update-elementor-data ...');
    const callRes = await wpRequest('/wp-json/custom/v1/update-elementor-data', 'POST', {});
    console.log('Update Call Status:', callRes.status);
    console.log('Update Call Data:', JSON.stringify(callRes.data, null, 2));

    console.log('3. Safely deactivating Snippet 18...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        active: false
    });
    console.log('Snippet 18 deactivated successfully.');
}

runUpdate().catch(console.error);
