const fs = require('fs');
const path = require('path');

// Simple .env parser if not using an external lib
function loadEnv() {
    const envPath = path.join(__dirname, '..', '.env');
    if (fs.existsSync(envPath)) {
        const content = fs.readFileSync(envPath, 'utf8');
        content.split('\n').forEach(line => {
            const trimmed = line.trim();
            if (trimmed && !trimmed.startsWith('#') && trimmed.includes('=')) {
                const [key, ...vals] = trimmed.split('=');
                process.env[key.trim()] = vals.join('=').trim();
            }
        });
    }
}
loadEnv();

const user = process.env.WP_USER || '';
const pass = process.env.WP_APP_PASS || '';
const auth = Buffer.from(user + ':' + pass).toString('base64');


const snippetCode = `
add_action('wp_head', function () {
    if ( ! is_page('contact') && ! is_page(152) ) {
        return;
    }
    ?>
    <style id="custom-dynamic-contact-style">
    /* ==========================================================================
       AMARILLO ROOFING CONTRACTOR - DYNAMIC CONTACT PAGE LUXURY REDESIGN
       ========================================================================== */

    /* 1. HIDE ACCIDENTAL PLACEHOLDER */
    .elementor-152 .elementor-element-f8b8810,
    .elementor-152 .elementor-element-6023d09 {
        display: none !important;
    }

    /* 2. PAGE BACKGROUND & PADDING */
    .elementor-152 {
        background: linear-gradient(180deg, #f8fafc 0%, #edf2f7 100%) !important;
        padding-top: 55px !important;
        padding-bottom: 85px !important;
    }

    .elementor-152 .elementor-element-fbf9302 {
        max-width: 1180px !important;
        margin: 0 auto !important;
    }

    .elementor-152 .elementor-element-fbf9302 > .e-con-inner {
        display: flex !important;
        flex-direction: row !important;
        gap: 36px !important;
        align-items: stretch !important;
    }

    @media (max-width: 991px) {
        .elementor-152 .elementor-element-fbf9302 > .e-con-inner {
            flex-direction: column !important;
            gap: 28px !important;
        }
    }

    /* 3. LEFT COLUMN: LUXURY MODERN FORM CARD */
    .elementor-152 .elementor-element-0348eff {
        flex: 1.4 !important;
        background: #ffffff !important;
        border-radius: 20px !important;
        padding: 42px 38px !important;
        box-shadow: 0 10px 35px rgba(2, 62, 138, 0.08) !important;
        border: 1px solid #e2e8f0 !important;
        box-sizing: border-box !important;
        transition: transform 0.25s ease, box-shadow 0.25s ease !important;
        position: relative !important;
    }

    .elementor-152 .elementor-element-0348eff:hover {
        box-shadow: 0 16px 42px rgba(2, 62, 138, 0.12) !important;
    }

    /* Form Title */
    .elementor-152 .elementor-element-a69e811 h2.elementor-heading-title {
        font-family: 'Poppins', sans-serif !important;
        font-size: 1.95rem !important;
        font-weight: 800 !important;
        color: #023E8A !important;
        line-height: 1.25 !important;
        margin-bottom: 8px !important;
    }

    /* Subtitle */
    .elementor-152 .elementor-element-809bf90 .description {
        font-size: 15px !important;
        color: #64748b !important;
        margin-bottom: 24px !important;
        line-height: 1.55 !important;
    }

    /* Form Grid */
    .elementor-152 .elementor-form-fields-wrapper {
        display: flex !important;
        flex-wrap: wrap !important;
        gap: 16px !important;
    }

    .elementor-152 .elementor-field-group {
        margin-bottom: 0 !important;
        padding: 0 !important;
    }

    /* Modern Inputs */
    .elementor-152 .elementor-field-textual {
        background-color: #f8fafc !important;
        border: 1.5px solid #cbd5e1 !important;
        border-radius: 10px !important;
        padding: 13px 16px !important;
        font-size: 14.5px !important;
        font-family: 'Open Sans', sans-serif !important;
        color: #1e293b !important;
        transition: all 0.2s ease !important;
        outline: none !important;
        width: 100% !important;
        box-sizing: border-box !important;
    }

    .elementor-152 .elementor-field-textual:focus {
        background-color: #ffffff !important;
        border-color: #EC7505 !important;
        box-shadow: 0 0 0 3.5px rgba(236, 117, 5, 0.18) !important;
    }

    .elementor-152 .elementor-select-wrapper select {
        background-color: #f8fafc !important;
        border: 1.5px solid #cbd5e1 !important;
        border-radius: 10px !important;
        padding: 13px 16px !important;
        font-size: 14.5px !important;
        color: #1e293b !important;
        font-weight: 600 !important;
        width: 100% !important;
        cursor: pointer !important;
        outline: none !important;
    }

    .elementor-152 .elementor-select-wrapper select:focus {
        border-color: #EC7505 !important;
        box-shadow: 0 0 0 3.5px rgba(236, 117, 5, 0.18) !important;
    }

    /* Submit Button */
    .elementor-152 .elementor-field-type-submit {
        width: 100% !important;
        margin-top: 12px !important;
    }

    .elementor-152 .elementor-button {
        width: 100% !important;
        background: linear-gradient(135deg, #EC7505 0%, #ff8c1a 100%) !important;
        color: #ffffff !important;
        font-family: 'Open Sans', sans-serif !important;
        font-size: 16.5px !important;
        font-weight: 800 !important;
        letter-spacing: 0.5px !important;
        padding: 16px 28px !important;
        border-radius: 10px !important;
        border: none !important;
        cursor: pointer !important;
        box-shadow: 0 6px 18px rgba(236, 117, 5, 0.35) !important;
        transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1) !important;
        display: flex !important;
        justify-content: center !important;
        align-items: center !important;
        position: relative !important;
        overflow: hidden !important;
    }

    .elementor-152 .elementor-button:hover {
        transform: translateY(-2px) !important;
        box-shadow: 0 10px 25px rgba(236, 117, 5, 0.45) !important;
        background: linear-gradient(135deg, #df6b00 0%, #ff8002 100%) !important;
    }

    /* 4. RIGHT COLUMN: DYNAMIC CONTACT HUB (DEEP BLUE CARD) */
    .elementor-152 .elementor-element-8e5b0ee {
        flex: 1 !important;
        background: linear-gradient(145deg, #023E8A 0%, #0b2545 100%) !important;
        border-radius: 20px !important;
        padding: 38px 32px !important;
        color: #ffffff !important;
        box-shadow: 0 10px 35px rgba(2, 62, 138, 0.16) !important;
        display: flex !important;
        flex-direction: column !important;
        justify-content: space-between !important;
        border: 1px solid rgba(255, 255, 255, 0.1) !important;
        position: relative !important;
        overflow: hidden !important;
    }

    .elementor-152 .elementor-element-8e5b0ee::after {
        content: '';
        position: absolute;
        top: -50px;
        right: -50px;
        width: 170px;
        height: 170px;
        background: radial-gradient(circle, rgba(236, 117, 5, 0.35) 0%, transparent 70%);
        border-radius: 50%;
        pointer-events: none;
    }

    .elementor-152 .elementor-element-eff5e8c h2.elementor-heading-title {
        font-family: 'Poppins', sans-serif !important;
        font-size: 1.65rem !important;
        font-weight: 800 !important;
        color: #ffffff !important;
        border-bottom: 2px solid rgba(255, 255, 255, 0.15) !important;
        padding-bottom: 12px !important;
        margin-bottom: 18px !important;
    }

    .elementor-152 .elementor-element-4b1a3e6 h2.elementor-heading-title {
        font-size: 13.5px !important;
        text-transform: uppercase !important;
        letter-spacing: 1px !important;
        color: #93c5fd !important;
        font-weight: 700 !important;
        margin-bottom: 4px !important;
    }

    /* Big Clickable Phone Call Block */
    .elementor-152 .elementor-element-4b3283c {
        background: #ffffff !important;
        border-radius: 12px !important;
        padding: 16px 20px !important;
        margin: 8px 0 20px 0 !important;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.18) !important;
        transition: transform 0.2s ease, box-shadow 0.2s ease !important;
        cursor: pointer !important;
    }

    .elementor-152 .elementor-element-4b3283c:hover {
        transform: scale(1.02) !important;
        box-shadow: 0 6px 20px rgba(0, 0, 0, 0.25) !important;
    }

    .elementor-152 .elementor-element-4b3283c h2.elementor-heading-title {
        font-family: 'Poppins', sans-serif !important;
        font-size: 1.35rem !important;
        font-weight: 800 !important;
        color: #023E8A !important;
        margin: 0 !important;
        line-height: 1.3 !important;
    }

    .elementor-152 .elementor-element-4b3283c span {
        color: #EC7505 !important;
        display: block !important;
        font-size: 1.45rem !important;
        letter-spacing: 0.5px !important;
    }

    /* 24/7 Emergency Badge */
    .elementor-152 .elementor-element-8036fb4 h2.elementor-heading-title {
        background: rgba(236, 117, 5, 0.2) !important;
        border: 1px solid rgba(236, 117, 5, 0.4) !important;
        color: #ffb066 !important;
        padding: 8px 14px !important;
        border-radius: 8px !important;
        font-size: 13.5px !important;
        font-weight: 800 !important;
        letter-spacing: 0.5px !important;
        display: inline-block !important;
        margin-bottom: 20px !important;
    }

    /* Office Hours */
    .elementor-152 .elementor-element-c1c74ad h2.elementor-heading-title {
        font-size: 12.5px !important;
        text-transform: uppercase !important;
        letter-spacing: 0.8px !important;
        color: #93c5fd !important;
        font-weight: 700 !important;
        margin-bottom: 2px !important;
    }

    .elementor-152 .elementor-element-4672f22 h2.elementor-heading-title {
        font-size: 15px !important;
        font-weight: 700 !important;
        color: #ffffff !important;
        margin-bottom: 20px !important;
    }

    /* Email Tile */
    .elementor-152 .elementor-element-add7e0a {
        background: rgba(255, 255, 255, 0.1) !important;
        border-radius: 10px !important;
        padding: 12px 16px !important;
        border: 1px solid rgba(255, 255, 255, 0.15) !important;
        transition: background 0.2s ease !important;
    }

    .elementor-152 .elementor-element-add7e0a:hover {
        background: rgba(255, 255, 255, 0.16) !important;
    }

    .elementor-152 .elementor-element-add7e0a h2.elementor-heading-title {
        font-size: 14px !important;
        font-weight: 700 !important;
        margin: 0 !important;
        word-break: break-all !important;
    }

    .elementor-152 .elementor-element-add7e0a font {
        color: #ffbc7d !important;
    }
    </style>
    <?php
}, 999);

// Make the phone and email clickable via small script
add_action('wp_footer', function () {
    if ( ! is_page('contact') && ! is_page(152) ) {
        return;
    }
    ?>
    <script>
    document.addEventListener('DOMContentLoaded', function() {
        // Make phone box clickable
        var phoneBox = document.querySelector('.elementor-152 .elementor-element-4b3283c');
        if (phoneBox) {
            phoneBox.style.cursor = 'pointer';
            phoneBox.addEventListener('click', function() {
                window.location.href = 'tel:8066998464';
            });
        }
        // Make email box clickable
        var emailBox = document.querySelector('.elementor-152 .elementor-element-add7e0a');
        if (emailBox) {
            emailBox.style.cursor = 'pointer';
            emailBox.addEventListener('click', function() {
                window.location.href = 'mailto:info@amarilloroofingcontractor.com';
            });
        }
    });
    </script>
    <?php
}, 999);
`;

async function applySnippet() {
    console.log("Creating/Updating Snippet for Dynamic Contact Page...");
    
    // Check if snippet with this name already exists
    const listRes = await fetch('https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets', {
        headers: { 'Authorization': 'Basic ' + auth }
    });
    const list = await listRes.json();
    
    const existing = Array.isArray(list) ? list.find(s => s.name === 'Dynamic Contact Page Redesign & Styles') : null;

    let targetUrl = 'https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets';
    let method = 'POST';

    if (existing) {
        console.log("Found existing snippet ID:", existing.id, "- updating it...");
        targetUrl = 'https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/' + existing.id;
        method = 'POST';
    }

    const payload = {
        name: 'Dynamic Contact Page Redesign & Styles',
        desc: 'Transforms /contact/ into an ultra-modern, high-converting dynamic page with sleek form, responsive styling, and click-to-call blocks.',
        code: snippetCode,
        scope: 'front-end',
        active: true,
        priority: 15
    };

    const res = await fetch(targetUrl, {
        method: method,
        headers: {
            'Authorization': 'Basic ' + auth,
            'Content-Type': 'application/json'
        },
        body: JSON.stringify(payload)
    });

    const result = await res.json();
    console.log("Snippet result:", result.id ? ("Success! Snippet ID: " + result.id + ", Active: " + result.active) : result);
}

applySnippet().catch(console.error);

