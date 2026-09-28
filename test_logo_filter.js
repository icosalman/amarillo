const { wpRequest } = require('./wp_client');
const https = require('https');

async function testLogoFilter() {
    const code = `
add_filter('elementor/widget/render_content', function($content, $widget) {
    $content = str_replace(
        ['alt="default-logo"', "alt='default-logo'", 'alt=default-logo'],
        'alt="Amarillo Roofing Contractor - Local Panhandle Roofers"',
        $content
    );
    return $content;
}, 99, 2);

// Also filter in the_content and wp_footer if needed
add_filter('the_content', function($content) {
    return str_replace(
        ['alt="default-logo"', "alt='default-logo'", 'alt=default-logo'],
        'alt="Amarillo Roofing Contractor - Local Panhandle Roofers"',
        $content
    );
}, 99);
`;

    console.log('Activating filter in Snippet 18...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Logo Alt Filter Test',
        code: code,
        scope: 'global',
        active: true
    });

    console.log('Testing live homepage...');
    const result = await new Promise((resolve) => {
        https.get('https://amarilloroofingcontractor.com/?t=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => {
                const m = d.match(/<img[^>]*Logo-300x200[^>]*>/i);
                resolve(m ? m[0] : 'not found');
            });
        });
    });

    console.log('Logo Tag Rendered:\n', result);
}

testLogoFilter().catch(console.error);
