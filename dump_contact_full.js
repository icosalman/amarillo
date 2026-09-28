const https = require('https');
const fs = require('fs');

https.get('https://amarilloroofingcontractor.com/contact/', res => {
    let d = '';
    res.on('data', c => d += c);
    res.on('end', () => {
        fs.writeFileSync('scratch/contact_live_dump.html', d);
        console.log('Saved contact_live_dump.html, length:', d.length);

        // Find all tags in d
        const matches = [...d.matchAll(/<([a-z0-9]+)[^>]*>/gi)].map(m => m[1].toLowerCase());
        const counts = {};
        matches.forEach(t => counts[t] = (counts[t] || 0) + 1);
        console.log('Tag counts:', counts);
    });
});
