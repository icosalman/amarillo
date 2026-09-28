const { wpRequest } = require('./wp_client');
const https = require('https');

async function cleanRevisions() {
    console.log('1. Setting up safe database cleanup (keeping last 3 revisions per post)...');
    const code = `
add_action('init', function() {
    if (isset($_GET['clean_revisions_safely'])) {
        global $wpdb;
        
        // Find posts with revisions
        $parent_ids = $wpdb->get_col("SELECT DISTINCT post_parent FROM $wpdb->posts WHERE post_type = 'revision' AND post_parent > 0");
        $deleted_count = 0;

        foreach ($parent_ids as $pid) {
            // Get all revision IDs for this parent, newest first
            $rev_ids = $wpdb->get_col($wpdb->prepare(
                "SELECT ID FROM $wpdb->posts WHERE post_type = 'revision' AND post_parent = %d ORDER BY post_date DESC",
                $pid
            ));
            
            // Keep first 3, delete the rest
            if (count($rev_ids) > 3) {
                $to_delete = array_slice($rev_ids, 3);
                $ids_string = implode(',', array_map('intval', $to_delete));
                
                // Delete postmeta for these revisions
                $wpdb->query("DELETE FROM $wpdb->postmeta WHERE post_id IN ($ids_string)");
                // Delete posts
                $del = $wpdb->query("DELETE FROM $wpdb->posts WHERE ID IN ($ids_string)");
                $deleted_count += $del;
            }
        }

        // Delete expired transients
        $time = time();
        $del_trans = $wpdb->query("DELETE a, b FROM $wpdb->options a, $wpdb->options b
            WHERE a.option_name LIKE '_transient_%'
            AND a.option_name NOT LIKE '_transient_timeout_%'
            AND b.option_name = CONCAT('_transient_timeout_', SUBSTRING(a.option_name, 12))
            AND b.option_value < $time");

        // Optimize tables
        $wpdb->query("OPTIMIZE TABLE $wpdb->posts, $wpdb->postmeta, $wpdb->options");

        // Check new count
        $new_revisions = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->posts WHERE post_type = 'revision'");

        echo json_encode([
            'deleted_revisions' => $deleted_count,
            'remaining_revisions' => (int)$new_revisions,
            'deleted_transients' => $del_trans,
            'tables_optimized' => true
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        name: 'Database Safe Cleaner',
        code: code,
        scope: 'global',
        active: true
    });

    console.log('2. Triggering safe cleanup...');
    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?clean_revisions_safely=1&t=' + Date.now(), r => {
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

    console.log('Cleanup Result:\n', JSON.stringify(res, null, 2));

    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        active: false
    });
    console.log('Snippet 17 deactivated.');
}

cleanRevisions().catch(console.error);
