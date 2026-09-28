const https = require('https');

async function fetchUrl(url) {
    try {
        const res = await fetch(url, {
            headers: {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36'
            },
            redirect: 'follow'
        });
        const text = await res.text();
        return {
            status: res.status,
            headers: Object.fromEntries(res.headers.entries()),
            url: res.url,
            body: text
        };
    } catch (err) {
        return { error: err.message };
    }
}

async function run() {
    console.log('=== 1. CHECKING ROBOTS.TXT ===');
    const robots = await fetchUrl('https://amarilloroofingcontractor.com/robots.txt');
    console.log('Robots Status:', robots.status);
    console.log('Robots Body:\n', robots.body);

    console.log('\n=== 2. CHECKING SITEMAPS ===');
    const sitemapIndex = await fetchUrl('https://amarilloroofingcontractor.com/sitemap_index.xml');
    console.log('sitemap_index.xml Status:', sitemapIndex.status);
    if (sitemapIndex.status === 200) {
        console.log('Sitemap Index snippet:\n', sitemapIndex.body.slice(0, 1500));
    }
    
    const sitemap = await fetchUrl('https://amarilloroofingcontractor.com/sitemap.xml');
    console.log('sitemap.xml Status:', sitemap.status);
    if (sitemap.status === 200 && sitemap.url !== sitemapIndex.url) {
        console.log('Sitemap snippet:\n', sitemap.body.slice(0, 1500));
    }

    console.log('\n=== 3. CHECKING REDIRECTS (HTTP -> HTTPS, WWW vs Non-WWW) ===');
    const urlsToTest = [
        'http://amarilloroofingcontractor.com',
        'http://www.amarilloroofingcontractor.com',
        'https://www.amarilloroofingcontractor.com',
        'https://amarilloroofingcontractor.com'
    ];
    for (const u of urlsToTest) {
        try {
            const res = await fetch(u, { redirect: 'manual' });
            console.log(`${u} -> Status: ${res.status}, Location: ${res.headers.get('location')}`);
        } catch (e) {
            console.log(`${u} -> Error: ${e.message}`);
        }
    }
}

run();
