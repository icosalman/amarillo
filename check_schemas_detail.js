async function checkSchemas() {
    const urls = [
        'https://amarilloroofingcontractor.com/',
        'https://amarilloroofingcontractor.com/residential-roofing/',
        'https://amarilloroofingcontractor.com/hereford-tx/'
    ];

    for (const u of urls) {
        console.log(`\n=================== ${u} ===================`);
        const res = await fetch(u);
        const html = await res.text();
        const s = [...html.matchAll(/<script\s+[^>]*type=["']?application\/ld\+json["']?[^>]*>([\s\S]*?)<\/script>/gi)];
        s.forEach((m, idx) => {
            try {
                const p = JSON.parse(m[1]);
                console.log(`Schema Block ${idx + 1}:`);
                if (p['@graph']) {
                    p['@graph'].forEach(g => {
                        console.log(`  - Type: ${g['@type']} | Name: ${g.name || ''} | ID: ${g['@id'] || ''}`);
                    });
                } else {
                    console.log(`  - Type: ${p['@type']} | Name: ${p.name || ''}`);
                }
            } catch (e) {
                console.log('JSON Parse Error');
            }
        });
    }
}
checkSchemas();
