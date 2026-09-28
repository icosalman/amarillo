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

async function testWpApi() {
    console.log('Testing WP REST API with user:', user);
    try {
        const res = await fetch('https://amarilloroofingcontractor.com/wp-json/wp/v2/pages?per_page=100', {
            headers: {
                'Authorization': `Basic ${auth}`
            }
        });
        console.log('Pages HTTP Status:', res.status);
        if (res.status === 200) {
            const pages = await res.json();
            console.log(`Successfully retrieved ${pages.length} pages:`);
            pages.forEach(p => {
                console.log(`- ID: ${p.id} | Slug: ${p.slug} | Title: ${p.title.rendered}`);
            });
        } else {
            const err = await res.text();
            console.log('Error response:', err.slice(0, 500));
        }
    } catch (e) {
        console.error('Fetch error:', e.message);
    }
}

testWpApi();
