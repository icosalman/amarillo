const fs = require('fs');
const path = require('path');

function loadEnv() {
    const envPath = path.join(__dirname, '.env');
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

const user = process.env.WP_USER;
const pass = process.env.WP_APP_PASS;
const auth = Buffer.from(user + ':' + pass).toString('base64');

async function checkYoast() {
    const res = await fetch('https://amarilloroofingcontractor.com/wp-json/wp/v2/pages/220?_fields=id,slug,meta,yoast_head_json', {
        headers: { 'Authorization': `Basic ${auth}` }
    });
    const p = await res.json();
    console.log('ID:', p.id);
    console.log('Meta:', p.meta);
    if (p.yoast_head_json) {
        console.log('Yoast title:', p.yoast_head_json.title);
        console.log('Yoast description:', p.yoast_head_json.description);
    }
}

checkYoast();
