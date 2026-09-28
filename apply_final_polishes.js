const { wpRequest } = require('./wp_client');

async function applyFinalPolishes() {
    console.log('1. Fixing Siding media attachment alt text...');
    const mediaRes = await wpRequest('/wp-json/wp/v2/media?search=metal-siding-installation');
    if (mediaRes.data && mediaRes.data.length > 0) {
        const id = mediaRes.data[0].id;
        await wpRequest(`/wp-json/wp/v2/media/${id}`, 'POST', {
            alt_text: 'Durable metal siding installation and replacement in Amarillo TX'
        });
        console.log(`Updated Media ID ${id} alt text!`);
    }

    console.log('2. Updating Page 987 (siding) elementor data...');
    const page987 = await wpRequest('/wp-json/wp/v2/pages/987?context=edit');
    if (page987.data && page987.data.meta && page987.data.meta._elementor_data) {
        let el987 = page987.data.meta._elementor_data;
        el987 = el987.replace(
            /"metal-siding-installation-amarillo-tx\.jpg",([^}]*)"alt":""/g,
            '"metal-siding-installation-amarillo-tx.jpg",$1"alt":"Durable metal siding installation and replacement in Amarillo TX"'
        );
        // Also if JSON parsed
        const parsed987 = JSON.parse(page987.data.meta._elementor_data);
        function fixSiding(items) {
            items.forEach(el => {
                if (el.settings && el.settings.image && (el.settings.image.url || '').includes('metal-siding')) {
                    el.settings.image.alt = 'Durable metal siding installation and replacement in Amarillo TX';
                }
                if (el.elements) fixSiding(el.elements);
            });
        }
        fixSiding(parsed987);
        await wpRequest('/wp-json/wp/v2/pages/987', 'POST', {
            meta: {
                _elementor_data: JSON.stringify(parsed987)
            }
        });
        console.log('Page 987 elementor data updated.');
    }

    console.log('3. Updating Page 152 (contact) elementor data with H1 header_size...');
    const page152 = await wpRequest('/wp-json/wp/v2/pages/152?context=edit');
    if (page152.data && page152.data.meta && page152.data.meta._elementor_data) {
        const parsed152 = JSON.parse(page152.data.meta._elementor_data);
        function fixContactH1(items) {
            items.forEach(el => {
                if (el.id === 'a69e811') {
                    el.settings.header_size = 'h1';
                    console.log('Found and updated widget a69e811 to header_size = h1');
                }
                if (el.elements) fixContactH1(el.elements);
            });
        }
        fixContactH1(parsed152);
        await wpRequest('/wp-json/wp/v2/pages/152', 'POST', {
            meta: {
                _elementor_data: JSON.stringify(parsed152)
            }
        });
        console.log('Page 152 elementor data updated with H1.');
    }

    console.log('4. Deduplicating H1 on Borger TX (4860) and Bushland TX (4856)...');
    const borger = await wpRequest('/wp-json/wp/v2/pages/4860?context=edit');
    if (borger.data && borger.data.content && borger.data.content.raw) {
        const newBorger = borger.data.content.raw.replace(
            /<!-- wp:heading \{"level":1\} -->\s*<h1 class="wp-block-heading">([\s\S]*?)<\/h1>\s*<!-- \/wp:heading -->/i,
            '<!-- wp:heading {"level":2} -->\n<h2 class="wp-block-heading">$1</h2>\n<!-- /wp:heading -->'
        );
        await wpRequest('/wp-json/wp/v2/pages/4860', 'POST', {
            content: newBorger
        });
        console.log('Borger TX content updated to H2.');
    }

    const bushland = await wpRequest('/wp-json/wp/v2/pages/4856?context=edit');
    if (bushland.data && bushland.data.content && bushland.data.content.raw) {
        const newBushland = bushland.data.content.raw.replace(
            /<!-- wp:heading \{"level":1\} -->\s*<h1 class="wp-block-heading">([\s\S]*?)<\/h1>\s*<!-- \/wp:heading -->/i,
            '<!-- wp:heading {"level":2} -->\n<h2 class="wp-block-heading">$1</h2>\n<!-- /wp:heading -->'
        );
        await wpRequest('/wp-json/wp/v2/pages/4856', 'POST', {
            content: newBushland
        });
        console.log('Bushland TX content updated to H2.');
    }

    console.log('5. Triggering Elementor Cache Clear & LiteSpeed Purge via Snippet 18...');
    const purgeSnippet = `
add_action('init', function() {
    if (isset($_GET['purge_all_caches_final'])) {
        if (class_exists('\\Elementor\\Plugin')) {
            \\Elementor\\Plugin::$instance->files_manager->clear_cache();
        }
        if (class_exists('\\LiteSpeed\\Purge')) {
            \\LiteSpeed\\Purge::purge_all();
        }
        header('X-LiteSpeed-Purge: *');
        echo "CACHE_PURGED_SUCCESSFULLY";
        exit;
    }
});
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Cache Purge Final',
        code: purgeSnippet,
        scope: 'global',
        active: true
    });

    const https = require('https');
    const purgeRes = await new Promise(resolve => {
        https.get('https://amarilloroofingcontractor.com/?purge_all_caches_final=1&t=' + Date.now(), res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => resolve(d));
        });
    });
    console.log('Purge response:', purgeRes);

    // Restore snippet 18 to the Header Logo Alt filter
    const logoFilterCode = `
add_filter('elementor/widget/render_content', function($content, $widget) {
    return str_replace(
        ['alt="default-logo"', "alt='default-logo'", 'alt=default-logo'],
        'alt="Amarillo Roofing Contractor - Local Panhandle Roofers"',
        $content
    );
}, 99, 2);

add_filter('wp_get_attachment_image_attributes', function($attr) {
    if (isset($attr['alt']) && ($attr['alt'] === 'default-logo' || $attr['alt'] === 'logo' || empty($attr['alt']))) {
        $attr['alt'] = 'Amarillo Roofing Contractor - Local Panhandle Roofers';
    }
    return $attr;
}, 99);
`;
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        name: 'Header Logo & Media Alt Optimizer',
        code: logoFilterCode,
        scope: 'global',
        active: true
    });
    console.log('Snippet 18 restored to Header Logo Alt Optimizer.');
}

applyFinalPolishes().catch(console.error);
