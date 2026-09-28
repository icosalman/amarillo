const https = require('https');

https.get('https://amarilloroofingcontractor.com/?nocache=' + Date.now(), (res) => {
    let data = '';
    res.on('data', c => data += c);
    res.on('end', () => {
        console.log('=== HOMEPAGE VERIFICATION ===\n');

        // Check Flat-Roof.jpg
        const flatRoofImg = (data.match(/<img[^>]*Flat-Roof[^>]*>/i) || [])[0];
        console.log('Flat-Roof img tag:\n', flatRoofImg, '\n');

        // Check all img alts
        const imgs = [...data.matchAll(/<img\s+[^>]+>/gi)].map(m => m[0]);
        console.log('All images on homepage:');
        imgs.forEach((img, i) => {
            const altMatch = img.match(/alt=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
            const srcMatch = img.match(/data-src=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i) || img.match(/src=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
            const alt = altMatch ? (altMatch[1] ?? altMatch[2] ?? altMatch[3]) : 'MISSING';
            const src = srcMatch ? (srcMatch[1] ?? srcMatch[2] ?? srcMatch[3]) : 'UNKNOWN';
            console.log(`[${i+1}] ALT: "${alt}" | SRC: ${src.slice(0, 70)}...`);
        });

        // Check Buttons
        console.log('\n=== BUTTON LINKS CHECK ===');
        const buttonsToCheck = ['More About Us', 'Book Now', 'Get Free Inspection', 'Get Your Free Inspection', 'LOCATIONS WE COVER', 'CONTACT US'];
        buttonsToCheck.forEach(btnText => {
            const regex = new RegExp('<a[^>]*href=(?:"([^"]*)"|\'([^\']*)\'|([^\\s>]+))[^>]*>[\\s\\S]*?' + btnText, 'i');
            const match = data.match(regex);
            const href = match ? (match[1] || match[2] || match[3]) : 'NOT_FOUND';
            console.log(`Button "${btnText}" => href="${href}"`);
        });
    });
}).on('error', console.error);
