const https = require('https');

https.get('https://amarilloroofingcontractor.com/?nocache=' + Date.now(), (res) => {
    let data = '';
    res.on('data', c => data += c);
    res.on('end', () => {
        const aTags = [...data.matchAll(/<a\s+[^>]*>([\s\S]*?)<\/a>/gi)];
        const targetTexts = ['More About Us', 'Book Now', 'Get Free Inspection', 'Get Your Free Inspection', 'LOCATIONS WE COVER', 'CONTACT US'];

        console.log('=== EXACT BUTTON AUDIT ===\n');
        targetTexts.forEach(txt => {
            const found = aTags.find(a => a[1].includes(txt));
            if (found) {
                const fullTag = found[0];
                const hrefMatch = fullTag.match(/href=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
                const href = hrefMatch ? (hrefMatch[1] || hrefMatch[2] || hrefMatch[3]) : 'NONE';
                console.log(`Text: "${txt}" | href: "${href}"`);
            } else {
                console.log(`Text: "${txt}" | NOT FOUND`);
            }
        });
    });
});
