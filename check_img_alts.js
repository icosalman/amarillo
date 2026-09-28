const https = require('https');

https.get('https://amarilloroofingcontractor.com/', (res) => {
    let data = '';
    res.on('data', c => data += c);
    res.on('end', () => {
        const imgs = [...data.matchAll(/<img\s+[^>]+>/gi)].map(m => m[0]);
        console.log('Found', imgs.length, 'images:\n');
        imgs.forEach((img, i) => {
            const altMatch = img.match(/alt=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
            const srcMatch = img.match(/data-src=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i) || img.match(/src=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
            const alt = altMatch ? (altMatch[1] ?? altMatch[2] ?? altMatch[3]) : 'MISSING';
            const src = srcMatch ? (srcMatch[1] ?? srcMatch[2] ?? srcMatch[3]) : 'UNKNOWN';
            console.log(`[${i+1}] ALT: "${alt}"\n     SRC: ${src}\n`);
        });
    });
});
