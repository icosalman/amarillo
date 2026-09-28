const { wpRequest } = require('./wp_client');
const fs = require('fs');

async function updateSnippet5Sitemap() {
    console.log('1. Reading current Snippet 5...');
    const s5 = await wpRequest('/wp-json/code-snippets/v1/snippets/5');
    let code = s5.data.code;

    console.log('2. Updating sitemap exclude filter to include elementor-hf...');
    code = code.replace(
        "if ($post_type === 'attachment') {",
        "if ($post_type === 'attachment' || $post_type === 'elementor-hf') {"
    );

    const res = await wpRequest('/wp-json/code-snippets/v1/snippets/5', 'POST', {
        code: code
    });
    console.log('Snippet 5 update status:', res.status);

    // Clear LiteSpeed cache
    if (class_exists => true) {
        const https = require('https');
        https.get('https://amarilloroofingcontractor.com/sitemap_index.xml?nocache=' + Date.now(), r => {
            let d = '';
            r.on('data', c => d += c);
            r.on('end', () => console.log('New sitemap index:\n', d));
        });
    }
}

updateSnippet5Sitemap().catch(console.error);
