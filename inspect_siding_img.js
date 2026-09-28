const https = require('https');

https.get('https://amarilloroofingcontractor.com/siding/?t=' + Date.now(), res => {
    let d = '';
    res.on('data', c => d += c);
    res.on('end', () => {
        const imgs = [...d.matchAll(/<img\s+[^>]+>/gi)].map(m => m[0]);
        console.log(`Found ${imgs.length} images on siding page:`);
        imgs.forEach((img, i) => {
            const altMatch = img.match(/alt=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
            const srcMatch = img.match(/data-src=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i) || img.match(/src=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
            console.log(`[${i+1}] ALT: "${altMatch ? (altMatch[1] ?? altMatch[2] ?? altMatch[3]) : 'MISSING'}"\n     SRC: ${srcMatch ? (srcMatch[1] ?? srcMatch[2] ?? srcMatch[3]) : 'UNKNOWN'}\n`);
        });
    });
});
