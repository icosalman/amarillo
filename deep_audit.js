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
        return { ok: true, status: res.status, url: res.url, html: text };
    } catch (e) {
        return { ok: false, error: e.message };
    }
}

async function deepAudit() {
    console.log("=== STARTING DEEP COMPREHENSIVE AUDIT OF AMARILLO ROOFING CONTRACTOR ===");

    // 1. Get URLs from sitemaps
    const sitemaps = [
        'https://amarilloroofingcontractor.com/page-sitemap.xml',
        'https://amarilloroofingcontractor.com/post-sitemap.xml'
    ];

    const discoveredUrls = new Set(['https://amarilloroofingcontractor.com/']);

    for (const sm of sitemaps) {
        const r = await fetchUrl(sm);
        if (r.ok) {
            const locs = [...r.html.matchAll(/<loc>([^<]+)<\/loc>/g)].map(m => m[1]);
            locs.forEach(u => discoveredUrls.add(u.trim()));
        }
    }

    const urlList = Array.from(discoveredUrls);
    console.log(`Discovered ${urlList.length} total URLs to audit.\n`);

    const auditData = [];
    const allInternalLinks = [];
    const brokenLinks = [];

    for (const url of urlList) {
        const res = await fetchUrl(url);
        if (!res.ok) {
            auditData.push({ url, error: res.error });
            continue;
        }

        const html = res.html;

        // Title
        const titleMatch = html.match(/<title>([^<]*)<\/title>/i);
        const title = titleMatch ? titleMatch[1].trim() : null;

        // Meta Description
        const descMatch = html.match(/<meta\s+name=["']description["']\s+content=["']([^"']*)["']/i) ||
                          html.match(/<meta\s+content=["']([^"']*)["']\s+name=["']description["']/i);
        const description = descMatch ? descMatch[1].trim() : null;

        // Canonical
        const canMatch = html.match(/<link\s+rel=["']canonical["']\s+href=["']([^"']*)["']/i) ||
                         html.match(/<link\s+href=["']([^"']*)["']\s+rel=["']canonical["']/i);
        const canonical = canMatch ? canMatch[1].trim() : null;

        // Robots
        const robMatch = html.match(/<meta\s+name=["']robots["']\s+content=["']([^"']*)["']/i);
        const robots = robMatch ? robMatch[1].trim() : 'index, follow (default)';

        // Open Graph
        const ogTitle = (html.match(/<meta\s+property=["']og:title["']\s+content=["']([^"']*)["']/i) || [])[1] || null;
        const ogDesc = (html.match(/<meta\s+property=["']og:description["']\s+content=["']([^"']*)["']/i) || [])[1] || null;
        const ogImage = (html.match(/<meta\s+property=["']og:image["']\s+content=["']([^"']*)["']/i) || [])[1] || null;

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

        // Schemas
        const schemaMatches = [...html.matchAll(/<script\s+type=["']application\/ld\+json["'][^>]*>([\s\S]*?)<\/script>/gi)];
        const schemasFound = [];
        for (const sm of schemaMatches) {
            try {
                const parsed = JSON.parse(sm[1]);
                if (parsed['@graph'] && Array.isArray(parsed['@graph'])) {
                    parsed['@graph'].forEach(g => {
                        if (g['@type']) schemasFound.push(Array.isArray(g['@type']) ? g['@type'].join('+') : g['@type']);
                    });
                } else if (parsed['@type']) {
                    schemasFound.push(Array.isArray(parsed['@type']) ? parsed['@type'].join('+') : parsed['@type']);
                }
            } catch (err) {
                schemasFound.push("JSON_PARSE_ERROR");
            }
        }

        // Images & Missing Alt
        const imgMatches = [...html.matchAll(/<img([^>]+)>/gi)];
        const totalImages = imgMatches.length;
        const missingAltImages = [];
        for (const img of imgMatches) {
            const attrs = img[1];
            const src = (attrs.match(/src=["']([^"']+)["']/i) || [])[1] || 'unknown';
            const altMatch = attrs.match(/alt=["']([^"']*)["']/i);
            if (!altMatch || !altMatch[1].trim()) {
                // Ignore tracking pixels or svg data
                if (!src.includes('data:image/svg+xml') && !src.includes('google-analytics')) {
                    missingAltImages.push(src);
                }
            }
        }

        // Word count (body text without tags, scripts, styles)
        const bodyContent = html.replace(/<script[\s\S]*?<\/script>/gi, '')
                                .replace(/<style[\s\S]*?<\/style>/gi, '')
                                .replace(/<[^>]+>/g, ' ')
                                .replace(/\s+/g, ' ')
                                .trim();
        const wordCount = bodyContent.split(/\s+/).length;

        // Phone numbers and NAP check
        const phoneMatches = [...html.matchAll(/(?:\+?1[-.\s]?)?\(?806\)?[-.\s]?\d{3}[-.\s]?\d{4}/g)].map(m => m[0]);
        const uniquePhones = [...new Set(phoneMatches)];

        // Address checks (Amarillo TX 79101 or 79109 etc.)
        const hasAmarillo = /amarillo/i.test(bodyContent);
        const hasZip = /791\d{2}/.test(bodyContent);

        // Internal Links on page
        const aTags = [...html.matchAll(/<a\s+[^>]*href=["']([^"']+)["'][^>]*>/gi)].map(m => m[1]);
        const pageInternalLinks = aTags.filter(href => 
            href.startsWith('/') || href.startsWith('https://amarilloroofingcontractor.com')
        );

        auditData.push({
            url,
            status: res.status,
            title,
            titleLen: title ? title.length : 0,
            description,
            descLen: description ? description.length : 0,
            canonical,
            canonicalMatch: canonical === url || canonical === url.replace(/\/$/, '') || canonical === url + '/',
            robots,
            ogTitle,
            ogDesc,
            ogImage,
            h1s,
            h1Count: h1s.length,
            h2Count: h2s.length,
            h2Sample: h2s.slice(0, 5),
            h3Count: h3s.length,
            schemas: schemasFound,
            totalImages,
            missingAltCount: missingAltImages.length,
            missingAltSamples: missingAltImages.slice(0, 3),
            wordCount,
            phones: uniquePhones,
            hasZip,
            internalLinkCount: pageInternalLinks.length
        });
    }

    const fs = require('fs');
    fs.writeFileSync('deep_audit_results.json', JSON.stringify(auditData, null, 2));
    console.log("=== AUDIT FINISHED. RESULTS SAVED TO deep_audit_results.json ===");
}

deepAudit();
