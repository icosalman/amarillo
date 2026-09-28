const https = require('https');

async function crawlSite() {
    // 1. Get all URLs from page-sitemap.xml and post-sitemap.xml
    const sitemapRes = await fetch('https://amarilloroofingcontractor.com/page-sitemap.xml');
    const sitemapXml = await sitemapRes.text();
    
    const locMatches = [...sitemapXml.matchAll(/<loc>([^<]+)<\/loc>/g)].map(m => m[1]);
    
    const postRes = await fetch('https://amarilloroofingcontractor.com/post-sitemap.xml');
    const postXml = await postRes.text();
    const postMatches = [...postXml.matchAll(/<loc>([^<]+)<\/loc>/g)].map(m => m[1]);

    const allUrls = [...new Set([...locMatches, ...postMatches])];
    console.log(`Found ${allUrls.length} URLs in sitemaps:`, allUrls);

    const auditResults = [];

    for (const url of allUrls) {
        console.log(`\nAuditing: ${url}...`);
        const startTime = Date.now();
        try {
            const res = await fetch(url, {
                headers: {
                    'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
                }
            });
            const ttfb = Date.now() - startTime;
            const html = await res.text();

            // Title
            const titleMatch = html.match(/<title>([^<]*)<\/title>/i);
            const title = titleMatch ? titleMatch[1].trim() : 'MISSING';

            // Meta description
            const descMatch = html.match(/<meta\s+name=["']description["']\s+content=["']([^"']*)["']/i) ||
                              html.match(/<meta\s+content=["']([^"']*)["']\s+name=["']description["']/i);
            const description = descMatch ? descMatch[1].trim() : 'MISSING';

            // Canonical
            const canMatch = html.match(/<link\s+rel=["']canonical["']\s+href=["']([^"']*)["']/i) ||
                             html.match(/<link\s+href=["']([^"']*)["']\s+rel=["']canonical["']/i);
            const canonical = canMatch ? canMatch[1].trim() : 'MISSING';

            // Robots meta
            const robotsMatch = html.match(/<meta\s+name=["']robots["']\s+content=["']([^"']*)["']/i);
            const robotsMeta = robotsMatch ? robotsMatch[1] : 'DEFAULT';

            // H1 tags
            const h1s = [...html.matchAll(/<h1[^>]*>([\s\S]*?)<\/h1>/gi)].map(m => m[1].replace(/<[^>]+>/g, '').trim());

            // H2 tags
            const h2s = [...html.matchAll(/<h2[^>]*>([\s\S]*?)<\/h2>/gi)].map(m => m[1].replace(/<[^>]+>/g, '').trim());

            // Schemas
            const schemaMatches = [...html.matchAll(/<script\s+type=["']application\/ld\+json["'][^>]*>([\s\S]*?)<\/script>/gi)];
            const schemaTypes = [];
            for (const sm of schemaMatches) {
                try {
                    const parsed = JSON.parse(sm[1]);
                    if (parsed['@graph']) {
                        schemaTypes.push(...parsed['@graph'].map(g => g['@type']));
                    } else if (parsed['@type']) {
                        schemaTypes.push(parsed['@type']);
                    }
                } catch(e) {
                    schemaTypes.push('PARSE_ERROR');
                }
            }

            // Images and alt tags
            const imgMatches = [...html.matchAll(/<img\s+([^>]*?)>/gi)];
            let totalImages = imgMatches.length;
            let missingAlt = 0;
            let sampleMissing = [];
            for (const img of imgMatches) {
                const altMatch = img[1].match(/alt=["']([^"']*)["']/i);
                if (!altMatch || !altMatch[1].trim()) {
                    missingAlt++;
                    const srcMatch = img[1].match(/src=["']([^"']*)["']/i);
                    if (sampleMissing.length < 3 && srcMatch) sampleMissing.push(srcMatch[1]);
                }
            }

            // Word count (rough text content)
            const bodyOnly = html.replace(/<script[\s\S]*?<\/script>/gi, '')
                                 .replace(/<style[\s\S]*?<\/style>/gi, '')
                                 .replace(/<[^>]+>/g, ' ')
                                 .replace(/\s+/g, ' ');
            const words = bodyOnly.trim().split(/\s+/).length;

            auditResults.push({
                url,
                status: res.status,
                ttfbMs: ttfb,
                title,
                titleLen: title.length,
                description,
                descLen: description.length,
                canonical,
                canonicalMatch: canonical === url,
                robotsMeta,
                h1Count: h1s.length,
                h1s,
                h2Count: h2s.length,
                h2sSample: h2s.slice(0, 5),
                schemaTypes: schemaTypes.flat(),
                totalImages,
                missingAlt,
                sampleMissing,
                wordCount: words
            });
        } catch (err) {
            auditResults.push({ url, error: err.message });
        }
    }

    const fs = require('fs');
    fs.writeFileSync('audit_results.json', JSON.stringify(auditResults, null, 2));
    console.log('\n=== AUDIT COMPLETE. Saved to audit_results.json ===');
}

crawlSite();
