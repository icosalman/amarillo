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

async function viewSnippet(id) {
    const res = await fetch(`https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets/${id}`, {
        headers: { 'Authorization': `Basic ${auth}` }
    });
    const s = await res.json();
    console.log(`=== SNIPPET ${id}: ${s.name} ===`);
    console.log(s.code);
}

async function run() {
    await viewSnippet(5);
    console.log('\n----------------------------------------\n');
    await viewSnippet(6);
}

run();
