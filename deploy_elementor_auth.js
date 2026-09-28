const { wpRequest } = require('./wp_client');
const fs = require('fs');

const updatedJsonStr = fs.readFileSync('page_104_elementor_fixed.json', 'utf8');
const base64Data = Buffer.from(updatedJsonStr).toString('base64');

// Put the deploy logic into a snippet
const deploySnippetCode = `
add_action('init', function() {
    if (isset($_GET['deploy_home_elementor_fix'])) {
        $b64 = '${base64Data}';
        $json = base64_decode($b64);
        
        $res = update_post_meta(104, '_elementor_data', wp_slash($json));
        
        if (class_exists('\\\\Elementor\\\\Plugin')) {
            \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
        }
        if (class_exists('\\\\LiteSpeed\\\\Purge')) {
            \\\\LiteSpeed\\\\Purge::purge_all();
        }
        header('X-LiteSpeed-Purge: *');
        header('Content-Type: text/plain; charset=utf-8');
        echo "PAGE 104 DEPLOY SUCCESS: " . var_export($res, true);
        exit;
    }
});
`;

async function deployWithAuth() {
    console.log('1. Setting Snippet 18 active with deploy code...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        code: deploySnippetCode,
        scope: 'global',
        active: true
    });

    console.log('2. Triggering deployment WITH AUTH to bypass LiteSpeed cache...');
    const res = await wpRequest('/?deploy_home_elementor_fix=1');
    console.log('Deploy response status:', res.status);
    console.log('Deploy response data:', res.text || res.data);

    console.log('3. Safely deactivating Snippet 18...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        active: false
    });
    console.log('Done!');
}

deployWithAuth().catch(console.error);
