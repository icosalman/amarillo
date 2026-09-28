async function checkInternalLinks() {
    const pages = [
        'https://amarilloroofingcontractor.com/',
        'https://amarilloroofingcontractor.com/residential-roofing/',
        'https://amarilloroofingcontractor.com/commercial-roofing/',
        'https://amarilloroofingcontractor.com/storm-damage-roofing/',
        'https://amarilloroofingcontractor.com/gutter-installation/',
        'https://amarilloroofingcontractor.com/siding/',
        'https://amarilloroofingcontractor.com/about-us/',
        'https://amarilloroofingcontractor.com/contact/',
        'https://amarilloroofingcontractor.com/service-area/',
        'https://amarilloroofingcontractor.com/hereford-tx/',
        'https://amarilloroofingcontractor.com/bushland-tx-roofing/',
        'https://amarilloroofingcontractor.com/borger-tx-roofing/'
    ];

    const allLinks = new Set();
    for (const p of pages) {
        const res = await fetch(p);
        const html = await res.text();
        const matches = [...html.matchAll(/href=["'](https?:\/\/amarilloroofingcontractor\.com[^"']*)["']/gi)].map(m => m[1]);
        matches.forEach(l => {
            const clean = l.split('#')[0];
            if (clean) allLinks.add(clean);
        });
    }

    console.log(`Checking ${allLinks.size} unique internal links...`);
    for (const l of allLinks) {
        try {
            const r = await fetch(l, { method: 'HEAD', redirect: 'manual' });
            if (r.status >= 300) {
                console.log(`[STATUS ${r.status}] ${l} -> Location: ${r.headers.get('location')}`);
            }
        } catch (e) {
            console.log(`[ERROR] ${l}: ${e.message}`);
        }
    }
    console.log('Internal links check complete.');
}
checkInternalLinks();
