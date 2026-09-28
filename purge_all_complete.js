const { wpRequest } = require('./wp_client');
const https = require('https');

async function purgeAllCaches() {
    const code = `
add_action('init', function() {
    if (isset($_GET['purge_all_caches_complete'])) {
        $res = [];
        
        // 1. LiteSpeed Purge
        if (class_exists('\\LiteSpeed\\Purge')) {
            \\LiteSpeed\\Purge::purge_all();
            $res['litespeed'] = 'purged';
        }
        
        // 2. Autoptimize Clear
        if (class_exists('autoptimizeCache')) {
            autoptimizeCache::clearall();
            $res['autoptimize'] = 'cleared';
        }
        
        // 3. Elementor Clear
        if (class_exists('\\Elementor\\Plugin')) {
            \\Elementor\\Plugin::$instance->files_manager->clear_cache();
            $res['elementor'] = 'cleared';
        }

        header('X-LiteSpeed-Purge: *');
        echo json_encode($res);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        name: 'Master Cache Purger',
        code: code,
        scope: 'global',
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?purge_all_caches_complete=1&t=' + Date.now(), r => {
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

    console.log('Purge All Result:\n', JSON.stringify(res, null, 2));

    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        active: false
    });
}

purgeAllCaches().catch(console.error);
