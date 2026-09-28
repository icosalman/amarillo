const https = require('https');

function getPage(url) {
    return new Promise(resolve => {
        https.get(url, res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => resolve(d));
        });
    });
}

async function main() {
    const contactHtml = await getPage('https://amarilloroofingcontractor.com/contact/?nocache=' + Date.now());
    const borgerHtml = await getPage('https://amarilloroofingcontractor.com/borger-tx-roofing/?nocache=' + Date.now());

    const cMatches = [...contactHtml.matchAll(/<h1[^>]*>([\s\S]*?)<\/h1>/gi)].map(m => m[1].trim());
    const bMatches = [...borgerHtml.matchAll(/<h1[^>]*>([\s\S]*?)<\/h1>/gi)].map(m => m[1].trim());

    console.log('Contact H1 count (nocache):', cMatches.length);
    cMatches.forEach(m => console.log(' -', m));

    console.log('\nBorger H1 count (nocache):', bMatches.length);
    bMatches.forEach(m => console.log(' -', m));
}

main().catch(console.error);
