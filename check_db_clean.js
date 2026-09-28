const { wpRequest } = require('./wp_client');
const https = require('https');

async function checkDbStats() {
    const code = `
add_action('init', function() {
    if (isset($_GET['check_db_cleanliness'])) {
        global $wpdb;
        $revisions = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->posts WHERE post_type = 'revision'");
        $auto_drafts = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->posts WHERE post_status = 'auto-draft'");
        $transients = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->options WHERE option_name LIKE '_transient_%'");
        $spam_comments = $wpdb->get_var("SELECT COUNT(*) FROM $wpdb->comments WHERE comment_approved = 'spam'");
        
        echo json_encode([
            'revisions' => (int)$revisions,
            'auto_drafts' => (int)$auto_drafts,
            'transients' => (int)$transients,
            'spam_comments' => (int)$spam_comments
        ]);
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        name: 'Check DB Cleanliness',
        code: code,
        scope: 'global',
        active: true
    });

    const res = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?check_db_cleanliness=1&t=' + Date.now(), r => {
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

    console.log('Database Cleanliness Stats:\n', JSON.stringify(res, null, 2));

    await wpRequest('/wp-json/code-snippets/v1/snippets/17', 'POST', {
        active: false
    });
}

checkDbStats().catch(console.error);
