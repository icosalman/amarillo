function getAttr(tagStr, attrName) {
    const regex = new RegExp(attrName + '\\s*=\\s*(?:"([^"]*)"|\'([^\']*)\'|([^\\s>]+))', 'i');
    const match = tagStr.match(regex);
    if (!match) return null;
    return match[1] ?? match[2] ?? match[3] ?? null;
}

async function verifyFixes() {
    console.log("=== VERIFYING LIVE FIXES ON WEBSITE ===\n");

    const testPages = [
        'https://amarilloroofingcontractor.com/contact/',
        'https://amarilloroofingcontractor.com/borger-tx-roofing/',
        'https://amarilloroofingcontractor.com/bushland-tx-roofing/',
        'https://amarilloroofingcontractor.com/about-us/',
        'https://amarilloroofingcontractor.com/siding/',
        'https://amarilloroofingcontractor.com/hereford-tx/',
        'https://amarilloroofingcontractor.com/blog/',
        'https://amarilloroofingcontractor.com/2026/09/27/hail-damage-roof-repair-amarillo-guide/'
    ];

    for (const url of testPages) {
        // Add cache-busting timestamp query param to check bypass cache
        const res = await fetch(url + '?nocache=' + Date.now());
        const html = await res.text();

        // Title
        const titleMatch = html.match(/<title>([^<]*)<\/title>/i);
        const title = titleMatch ? titleMatch[1].trim() : 'NONE';

        // Meta Description
        let metaDesc = 'NONE';
        const metaTags = [...html.matchAll(/<meta\s+[^>]+>/gi)].map(m => m[0]);
        for (const mt of metaTags) {
            const name = getAttr(mt, 'name');
            if (name && name.toLowerCase() === 'description') {
                metaDesc = getAttr(mt, 'content') || 'EMPTY';
                break;
            }
        }

        // H1 tags
        const h1s = [...html.matchAll(/<h1[^>]*>([\s\S]*?)<\/h1>/gi)]
            .map(m => m[1].replace(/<[^>]+>/g, '').trim())
            .filter(t => t.length > 0);

        // Schemas
        const schemaBlocks = [...html.matchAll(/<script\s+[^>]*type=["']?application\/ld\+json["']?[^>]*>([\s\S]*?)<\/script>/gi)];
        const schemas = [];
        schemaBlocks.forEach(sb => {
            try {
                const p = JSON.parse(sb[1]);
                if (p['@type']) schemas.push(p['@type']);
                if (p['@graph']) p['@graph'].forEach(g => { if (g['@type']) schemas.push(g['@type']); });
            } catch(e) {}
        });

        console.log(`\nURL: ${url}`);
        console.log(`Title (${title.length}):`, title);
        console.log(`Meta Description (${metaDesc.length}):`, metaDesc);
        console.log(`H1 Count: ${h1s.length}`, h1s);
        console.log(`Schemas:`, [...new Set(schemas)].join(', '));
    }
}

verifyFixes();
