const dns = require('dns');
dns.setDefaultResultOrder('ipv4first');

async function inspectHomeImages() {
    const res = await fetch('https://amarilloroofingcontractor.com/', {
        headers: {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
        }
    });
    const html = await res.text();
    const imgs = [...html.matchAll(/<img\s+[^>]+>/gi)].map(m => m[0]);
    console.log('Total img tags in HTML:', imgs.length);
    imgs.forEach((img, i) => {
        console.log(`\nImage ${i + 1}:`);
        console.log(img.slice(0, 300));
    });

    // Check background images in styles
    const bgMatches = [...html.matchAll(/background(?:-image)?:\s*url\(([^)]+)\)/gi)].map(m => m[1]);
    console.log('\nBackground images in CSS/styles:', bgMatches.length);
    bgMatches.slice(0, 5).forEach((bg, i) => console.log(`BG ${i + 1}:`, bg));
}
inspectHomeImages();
