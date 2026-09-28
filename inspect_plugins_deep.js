const { wpRequest } = require('./wp_client');
const https = require('https');

async function inspectPluginsDeep() {
    const code = `
add_action('init', function() {
    if (isset($_GET['inspect_deep_plugins'])) {
        header('Content-Type: application/json');
        
        $data = [];
        
        // 1. LiteSpeed Cache
        if (class_exists('\\LiteSpeed\\Conf')) {
            $conf = \\LiteSpeed\\Conf::get_instance()->get_options();
            $data['litespeed'] = [
                'cache' => !empty($conf['cache']),
                'cache_priv' => !empty($conf['cache-priv']),
                'cache_commenter' => !empty($conf['cache-commenter']),
                'cache_rest' => !empty($conf['cache-rest']),
                'cache_page_login' => !empty($conf['cache-page_login']),
                'cache_browser' => !empty($conf['cache-browser']),
                'optm_css_min' => !empty($conf['optm-css_min']),
                'optm_css_comb' => !empty($conf['optm-css_comb']),
                'optm_js_min' => !empty($conf['optm-js_min']),
                'optm_js_comb' => !empty($conf['optm-js_comb']),
                'optm_html_min' => !empty($conf['optm-html_min']),
                'img_optm_webp' => !empty($conf['img_optm-webp']),
                'img_optm_webp_replace' => !empty($conf['img_optm-webp_replace']),
                'object_cache' => !empty($conf['object_cache']),
                'crawler' => !empty($conf['crawler']),
                'heartbeat' => !empty($conf['misc-heartbeat_front']),
            ];
        } else {
            $data['litespeed'] = 'class_not_found';
        }

        // 2. Autoptimize
        $data['autoptimize'] = [
            'css' => get_option('autoptimize_css') == 'on',
            'js' => get_option('autoptimize_js') == 'on',
            'html' => get_option('autoptimize_html') == 'on',
            'imgopt' => get_option('autoptimize_imgopt') == 'on',
            'defer_js' => get_option('autoptimize_js_defer') == 'on',
            'aggregate_css' => get_option('autoptimize_css_aggregate') == 'on',
        ];

        // 3. WPSpeed
        $data['wpspeed'] = get_option('wpspeed_options', []);

        // 4. Elementor Settings & Experiment Flags
        $data['elementor'] = [
            'css_print_method' => get_option('elementor_css_print_method'),
            'optimized_dom' => get_option('elementor_optimized_dom_output'),
            'improved_assets' => get_option('elementor_improved_asset_loading'),
            'improved_css' => get_option('elementor_improved_css_loading'),
            'font_display' => get_option('elementor_font_display'),
        ];

        // 5. Database & Revisions Status
        global $wpdb;
        $rev_count = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->posts WHERE post_type = 'revision'");
        $auto_drafts = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->posts WHERE post_status = 'auto-draft'");
        $trash = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->posts WHERE post_status = 'trash'");
        $spam = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->comments WHERE comment_approved = 'spam'");
        $expired_transients = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->options WHERE option_name LIKE '_transient_timeout_%' AND option_value < " . time());

        $data['database_status'] = [
            'revisions' => (int)$rev_count,
            'auto_drafts' => (int)$auto_drafts,
            'trash' => (int)$trash,
            'spam_comments' => (int)$spam,
            'expired_transients' => (int)$expired_transients
        ];

        // 6. Active Plugins Summary
        $active_plugins = get_option('active_plugins', []);
        $data['active_plugins'] = $active_plugins;

        echo json_encode($data, JSON_PRETTY_PRINT);
        exit;
    }
});
`;
    console.log('Activating Snippet 17 for plugin inspection...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        name: 'Deep Plugin Inspector',
        code: code,
        scope: 'global',
        active: true
    });

    const res = await new Promise((resolve, reject) => {
        https.get('https://amarilloroofingcontractor.com/?inspect_deep_plugins=1&t=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => {
                try {
                    resolve(JSON.parse(d));
                } catch(e) {
                    resolve({ raw: d });
                }
            });
        }).on('error', reject);
    });

    console.log('--- Deep Plugin Inspection Results ---');
    console.log(JSON.stringify(res, null, 2));

    console.log('Deactivating Snippet 17...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        active: false
    });
}

inspectPluginsDeep().catch(console.error);
