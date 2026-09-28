const fs = require('fs');

const content = fs.readFileSync('.env', 'utf8');
let user = '', pass = '';
content.split('\n').forEach(l => {
    if (l.startsWith('WP_USER=')) user = l.split('=')[1].trim();
    if (l.startsWith('WP_APP_PASS=')) pass = l.split('=')[1].trim();
});
const auth = Buffer.from(user + ':' + pass).toString('base64');

async function findAttachments() {
    const res = await fetch('https://amarilloroofingcontractor.com/wp-json/wp/v2/media?_fields=id,slug,alt_text,source_url&per_page=50', {
        headers: { 'Authorization': 'Basic ' + auth }
    });
    const media = await res.json();
    console.log(`Found ${media.length} media items:`);
    media.forEach(m => {
        console.log(`ID: ${m.id} | Slug: ${m.slug} | Alt: "${m.alt_text}" | Source: ${m.source_url}`);
    });
}

findAttachments();
