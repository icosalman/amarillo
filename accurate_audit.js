const fs = require('fs');

function getAttr(tagStr, attrName) {
    const regex = new RegExp(attrName + '\\s*=\\s*(?:"([^"]*)"|\'([^\']*)\'|([^\\s>]+))', 'i');
    const match = tagStr.match(regex);
    if (!match) return null;
    return match[1] ?? match[2] ?? match[3] ?? null;
}

const https = require('https');

function fetchUrl(url) {
    return new Promise((resolve) => {
        const u = new URL(url);
        const req = https.get({
            hostname: u.hostname,
            path: u.pathname + u.search,
            headers: {
                'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
            },
            family: 4
        }, (res) => {
            let data = '';
            res.on('data', chunk => data += chunk);
            res.on('end', () => resolve({ ok: true, status: res.statusCode, html: data }));
        });
        req.on('error', (e) => resolve({ ok: false, error: e.message }));
        req.setTimeout(10000, () => {
            req.destroy();
            resolve({ ok: false, error: 'Timeout' });
        });
    });
}

async function runAccurateAudit() {
    console.log("=== RUNNING ACCURATE CRAWL & AUDIT (HANDLING LITESPEED MINIFICATION) ===\n");

    const sitemaps = [
        'https://amarilloroofingcontractor.com/page-sitemap.xml',
        'https://amarilloroofingcontractor.com/post-sitemap.xml'
    ];

    const urls = new Set(['https://amarilloroofingcontractor.com/']);
    for (const sm of sitemaps) {
        const r = await fetchUrl(sm);
        if (r.ok) {
            const locs = [...r.html.matchAll(/<loc>([^<]+)<\/loc>/g)].map(m => m[1]);
            locs.forEach(u => urls.add(u.trim()));
        }
    }

    const urlList = Array.from(urls);
    console.log(`Found ${urlList.length} pages to audit:\n`);

    const pageReports = [];

    for (const pageUrl of urlList) {
        const r = await fetchUrl(pageUrl);
        if (!r.ok) {
            pageReports.push({ url: pageUrl, error: r.error });
            continue;
        }

        const html = r.html;

        // Title
        const titleMatch = html.match(/<title>([^<]*)<\/title>/i);
        const title = titleMatch ? titleMatch[1].trim() : null;

        // Meta Description
        let metaDesc = null;
        const metaTags = [...html.matchAll(/<meta\s+[^>]+>/gi)].map(m => m[0]);
        for (const mt of metaTags) {
            const name = getAttr(mt, 'name');
            if (name && name.toLowerCase() === 'description') {
                metaDesc = getAttr(mt, 'content');
                break;
            }
        }

        // Canonical
        let canonical = null;
        const linkTags = [...html.matchAll(/<link\s+[^>]+>/gi)].map(m => m[0]);
        for (const lt of linkTags) {
            const rel = getAttr(lt, 'rel');
            if (rel && rel.toLowerCase() === 'canonical') {
                canonical = getAttr(lt, 'href');
                break;
            }
        }

        // Robots
        let robots = 'index, follow (default)';
        for (const mt of metaTags) {
            const name = getAttr(mt, 'name');
            if (name && name.toLowerCase() === 'robots') {
                robots = getAttr(mt, 'content') || robots;
                break;
            }
        }

        // Headings
        const h1s = [...html.matchAll(/<h1[^>]*>([\s\S]*?)<\/h1>/gi)]
            .map(m => m[1].replace(/<[^>]+>/g, '').trim())
            .filter(t => t.length > 0);

        const h2s = [...html.matchAll(/<h2[^>]*>([\s\S]*?)<\/h2>/gi)]
            .map(m => m[1].replace(/<[^>]+>/g, '').trim())
            .filter(t => t.length > 0);

        const h3s = [...html.matchAll(/<h3[^>]*>([\s\S]*?)<\/h3>/gi)]
            .map(m => m[1].replace(/<[^>]+>/g, '').trim())
            .filter(t => t.length > 0);

        // Schemas (JSON-LD)
        const schemaBlocks = [...html.matchAll(/<script\s+[^>]*type=["']?application\/ld\+json["']?[^>]*>([\s\S]*?)<\/script>/gi)];
        const schemasFound = [];
        let hasFaqSchema = false;
        let hasRoofingContractorSchema = false;
        let hasServiceSchema = false;

        for (const sb of schemaBlocks) {
            try {
                const parsed = JSON.parse(sb[1]);
                const inspectObj = (obj) => {
                    if (!obj || typeof obj !== 'object') return;
                    if (Array.isArray(obj)) {
                        obj.forEach(inspectObj);
                    } else {
                        if (obj['@type']) {
                            const t = Array.isArray(obj['@type']) ? obj['@type'].join('+') : obj['@type'];
                            schemasFound.push(t);
                            if (t.includes('FAQPage')) hasFaqSchema = true;
                            if (t.includes('RoofingContractor') || t.includes('LocalBusiness')) hasRoofingContractorSchema = true;
                            if (t.includes('Service')) hasServiceSchema = true;
                        }
                        if (obj['@graph']) inspectObj(obj['@graph']);
                    }
                };
                inspectObj(parsed);
            } catch (err) {
                schemasFound.push('JSON_PARSE_ERROR');
            }
        }

        // Images and Alt tags
        const imgTags = [...html.matchAll(/<img\s+[^>]+>/gi)].map(m => m[0]);
        const missingAlt = [];
        for (const it of imgTags) {
            const alt = getAttr(it, 'alt');
            const src = getAttr(it, 'src') || getAttr(it, 'data-src') || 'unknown';
            if (alt === null || alt.trim() === '') {
                if (!src.includes('data:image/svg+xml') && !src.includes('gravatar')) {
                    missingAlt.push(src);
                }
            }
        }

        // Word Count
        const textContent = html.replace(/<script[\s\S]*?<\/script>/gi, '')
                                .replace(/<style[\s\S]*?<\/style>/gi, '')
                                .replace(/<[^>]+>/g, ' ')
                                .replace(/\s+/g, ' ')
                                .trim();
        const wordCount = textContent.split(/\s+/).length;

        // Internal Links
        const aTags = [...html.matchAll(/<a\s+[^>]+>/gi)].map(m => m[0]);
        const internalLinks = [];
        const externalLinks = [];
        for (const at of aTags) {
            const href = getAttr(at, 'href');
            if (href) {
                if (href.startsWith('/') || href.includes('amarilloroofingcontractor.com')) {
                    internalLinks.push(href);
                } else if (href.startsWith('http')) {
                    externalLinks.push(href);
                }
            }
        }

        pageReports.push({
            url: pageUrl,
            status: r.status,
            title,
            titleLength: title ? title.length : 0,
            metaDesc,
            metaDescLength: metaDesc ? metaDesc.length : 0,
            canonical,
            canonicalValid: canonical ? (canonical.replace(/\/$/, '') === pageUrl.replace(/\/$/, '')) : false,
            robots,
            h1s,
            h1Count: h1s.length,
            h2Count: h2s.length,
            h3Count: h3s.length,
            schemasFound: [...new Set(schemasFound)],
            hasFaqSchema,
            hasRoofingContractorSchema,
            hasServiceSchema,
            totalImages: imgTags.length,
            missingAltCount: missingAlt.length,
            missingAltSamples: missingAlt.slice(0, 3),
            wordCount,
            internalLinksCount: internalLinks.length,
            externalLinksCount: externalLinks.length
        });
    }

    fs.writeFileSync('accurate_audit_results.json', JSON.stringify(pageReports, null, 2));
    console.log("=== ACCURATE AUDIT COMPLETE. SAVED TO accurate_audit_results.json ===");
}

runAccurateAudit();
