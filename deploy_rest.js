const { wpRequest } = require('./wp_client');
const fs = require('fs');

const updatedJsonStr = fs.readFileSync('page_104_elementor_fixed.json', 'utf8');
const base64Data = Buffer.from(updatedJsonStr).toString('base64');

const snippetCode = `
add_action('rest_api_init', function() {
    register_rest_route('custom/v1', '/deploy-104', [
        'methods' => 'POST',
        'permission_callback' => function() {
            return current_user_can('edit_pages');
        },
        'callback' => function() {
            $b64 = '${base64Data}';
            $json = base64_decode($b64);
            $res = update_post_meta(104, '_elementor_data', wp_slash($json));
            
            if (class_exists('\\\\Elementor\\\\Plugin')) {
                \\\\Elementor\\\\Plugin::$instance->files_manager->clear_cache();
            }
            if (class_exists('\\\\LiteSpeed\\\\Purge')) {
                \\\\LiteSpeed\\\\Purge::purge_all();
            }
            return [
                'success' => true,
                'updated' => $res,
                'chars' => strlen($json)
            ];
        }
    ]);
});
`;

async function deployViaRest() {
    console.log('1. Setting Snippet 18 with custom REST route...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        code: snippetCode,
        scope: 'global',
        active: true
    });

    console.log('2. Calling POST /wp-json/custom/v1/deploy-104 ...');
    const res = await wpRequest('/wp-json/custom/v1/deploy-104', 'POST', {});
    console.log('Deploy response status:', res.status);
    console.log('Deploy response data:', res.data);

    console.log('3. Safely deactivating Snippet 18...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        active: false
    });
}

deployViaRest().catch(console.error);
