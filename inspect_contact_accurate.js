const https = require('https');

function fetchUrl(url) {
    return new Promise(resolve => {
        https.get(url, res => {
            let d = '';
            res.on('data', c => d += c);
            res.on('end', () => resolve(d));
        });
    });
}

async function main() {
    const html = await fetchUrl('https://amarilloroofingcontractor.com/contact/?nocache=' + Date.now());
    console.log('Status: OK, HTML len:', html.length);
    const h1s = [...html.matchAll(/<h1[^>]*>([\s\S]*?)<\/h1>/gi)];
    console.log('H1 count:', h1s.length);
    if (h1s.length) {
        h1s.forEach(h => console.log(' H1:', h[1].trim()));
    } else {
        const h2s = [...html.matchAll(/<h2[^>]*>([\s\S]*?)<\/h2>/gi)];
        console.log('H2 count:', h2s.length);
        h2s.forEach(h => console.log(' H2:', h[1].trim().replace(/\s+/g, ' ')));
    }
}

main().catch(console.error);
