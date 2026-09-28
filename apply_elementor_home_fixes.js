const fs = require('fs');
const { wpRequest } = require('./wp_client');

// 1. Load original Elementor JSON
const data = JSON.parse(fs.readFileSync('page_104_elementor.json', 'utf8'));

let imageFixedCount = 0;
let buttonsFixedCount = 0;

function updateWidgets(obj) {
    if (!obj || typeof obj !== 'object') return;
    if (Array.isArray(obj)) {
        obj.forEach(updateWidgets);
        return;
    }

    // Fix Flat-Roof image widget
    if (obj.settings && obj.settings.image && obj.settings.image.url) {
        if (obj.settings.image.url.includes('Flat-Roof')) {
            obj.settings.image.alt = 'Commercial Flat Roof Repair and Replacement Amarillo TX';
            imageFixedCount++;
            console.log('Fixed Flat-Roof Image Alt tag!');
        }
    }

    // Fix image-box widgets if any
    if (obj.widgetType === 'image-box' && obj.settings && obj.settings.image) {
        if (obj.settings.image.url && obj.settings.image.url.includes('Flat-Roof')) {
            obj.settings.image.alt = 'Commercial Flat Roof Repair and Replacement Amarillo TX';
            imageFixedCount++;
            console.log('Fixed Flat-Roof Image Box Alt tag!');
        }
    }

    // Fix Buttons
    if (obj.widgetType === 'button' && obj.settings) {
        const text = (obj.settings.text || '').trim();
        if (text === 'More About Us') {
            obj.settings.link = { url: 'https://amarilloroofingcontractor.com/about-us/', is_external: '', nofollow: '', custom_attributes: '' };
            buttonsFixedCount++;
            console.log('Fixed Button "More About Us" -> /about-us/');
        } else if (text === 'Book Now' || text === 'Get Free Inspection' || text === 'Get Your Free Inspection') {
            obj.settings.link = { url: 'https://amarilloroofingcontractor.com/contact/', is_external: '', nofollow: '', custom_attributes: '' };
            buttonsFixedCount++;
            console.log(`Fixed Button "${text}" -> /contact/`);
        } else if (text === 'LOCATIONS WE COVER') {
            obj.settings.link = { url: 'https://amarilloroofingcontractor.com/canyon-tx-roofing/', is_external: '', nofollow: '', custom_attributes: '' };
            buttonsFixedCount++;
            console.log('Fixed Button "LOCATIONS WE COVER" -> /canyon-tx-roofing/');
        }
    }

    if (obj.elements) updateWidgets(obj.elements);
}

updateWidgets(data);

console.log(`\nModifications summary: ${imageFixedCount} image alt(s) fixed, ${buttonsFixedCount} button link(s) fixed.`);

// Save modified JSON locally
const updatedJsonStr = JSON.stringify(data);
fs.writeFileSync('page_104_elementor_fixed.json', updatedJsonStr);

// Convert to Base64 to safely transmit via PHP script
const base64Data = Buffer.from(updatedJsonStr).toString('base64');

// Create deploy snippet in WordPress Snippet 18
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

async function deployFix() {
    console.log('\nConfiguring deploy endpoint in Snippet 18...');
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        code: deploySnippetCode,
        scope: 'global',
        active: true
    });

    console.log('Triggering deployment of Page 104...');
    const res = await fetch('https://amarilloroofingcontractor.com/?deploy_home_elementor_fix=1');
    const text = await res.text();
    console.log('Deployment Result:', text);

    // Deactivate Snippet 18 after deployment so endpoint is not left exposed
    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
        active: false
    });
    console.log('Snippet 18 safely deactivated.');
}

deployFix().catch(console.error);
