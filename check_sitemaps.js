async function testSitemapsAndWww() {
    const urls = [
        'https://amarilloroofingcontractor.com/page-sitemap.xml',
        'https://amarilloroofingcontractor.com/post-sitemap.xml',
        'https://amarilloroofingcontractor.com/elementor-hf-sitemap.xml',
        'https://amarilloroofingcontractor.com/attachment-sitemap.xml'
    ];

    for (const u of urls) {
        console.log(`\n=================== ${u} ===================`);
        try {
            const r = await fetch(u);
            const text = await r.text();
            console.log(`Status: ${r.status}`);
            console.log(text.slice(0, 3000));
        } catch (e) {
            console.log('Error:', e.message);
        }
    }
}

testSitemapsAndWww();
