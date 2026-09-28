const { wpRequest } = require('./wp_client');

// Create a temporary snippet to inspect and fix Page 104 Elementor Data
const snippetCode = `
add_action('init', function() {
    if (isset($_GET['inspect_104'])) {
        $data = get_post_meta(104, '_elementor_data', true);
        header('Content-Type: application/json');
        echo $data;
        exit;
    }
});
`;

async function getElementorData() {
    // Add endpoint into snippet 18
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        code: snippetCode,
        scope: 'global',
        active: true
    });

    const res = await fetch('https://amarilloroofingcontractor.com/?inspect_104=1');
    const json = await res.json();
    console.log('Successfully retrieved Page 104 Elementor Data!');
    console.log('Sections count:', json.length);

    // Save to local file so we can inspect and safely manipulate it
    const fs = require('fs');
    fs.writeFileSync('page_104_elementor.json', JSON.stringify(json, null, 2));
    console.log('Saved to page_104_elementor.json');
}

getElementorData().catch(console.error);
