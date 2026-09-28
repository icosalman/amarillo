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

async function listSnippets() {
    try {
        const res = await fetch('https://amarilloroofingcontractor.com/wp-json/code-snippets/v1/snippets', {
            headers: { 'Authorization': 'Basic ' + auth }
        });
        const snippets = await res.json();
        console.log(`Found ${snippets.length} snippets:`);
        snippets.forEach(s => {
            console.log(`- ID: ${s.id} | Name: "${s.name}" | Active: ${s.active} | Scope: ${s.scope}`);
        });
    } catch (e) {
        console.error('Error:', e.message);
    }
}

listSnippets();
