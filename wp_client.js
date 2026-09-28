const https = require('https');
const fs = require('fs');

const content = fs.readFileSync('.env', 'utf8');
let user = '', pass = '';
content.split('\n').forEach(l => {
    if (l.startsWith('WP_USER=')) user = l.split('=')[1].trim();
    if (l.startsWith('WP_APP_PASS=')) pass = l.split('=')[1].trim();
});
const auth = Buffer.from(user + ':' + pass).toString('base64');

function wpRequest(path, method = 'GET', body = null) {
    return new Promise((resolve, reject) => {
        const req = https.request({
            hostname: 'amarilloroofingcontractor.com',
            port: 443,
            path: path,
            method: method,
            headers: {
                'Authorization': 'Basic ' + auth,
                'Content-Type': 'application/json',
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'
            }
        }, (res) => {
            let data = '';
            res.on('data', chunk => data += chunk);
            res.on('end', () => {
                try {
                    resolve({ status: res.statusCode, data: JSON.parse(data) });
                } catch(e) {
                    resolve({ status: res.statusCode, text: data });
                }
            });
        });
        req.on('error', reject);
        if (body) req.write(typeof body === 'string' ? body : JSON.stringify(body));
        req.end();
    });
}

module.exports = { wpRequest };

// Test run
if (require.main === module) {
    wpRequest('/wp-json/wp/v2/media?_fields=id,slug,alt_text,source_url&per_page=20').then(res => {
        console.log('Status:', res.status);
        if (Array.isArray(res.data)) {
            console.log(`Found ${res.data.length} media items:`);
            res.data.forEach(m => console.log(`ID: ${m.id} | Slug: ${m.slug} | Alt: "${m.alt_text}" | URL: ${m.source_url}`));
        } else {
            console.log(res);
        }
    }).catch(console.error);
}
