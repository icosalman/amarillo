function getAttr(tagStr, attrName) {
    const regex = new RegExp(attrName + '\\s*=\\s*(?:"([^"]*)"|\'([^\']*)\'|([^\\s>]+))', 'i');
    const match = tagStr.match(regex);
    if (!match) return null;
    return match[1] ?? match[2] ?? match[3] ?? null;
}

async function deepAuditHomepage() {
    console.log("=== INITIATING DEEP HOMEPAGE AUDIT FOR https://amarilloroofingcontractor.com/ ===\n");

    const startTime = Date.now();
    const res = await fetch('https://amarilloroofingcontractor.com/', {
        headers: {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36'
        }
    });
    const ttfb = Date.now() - startTime;
    const html = await res.text();

    console.log(`HTTP Status: ${res.status}`);
    console.log(`Server: ${res.headers.get('server')}`);
    console.log(`LiteSpeed Cache: ${res.headers.get('x-litespeed-cache')}`);
    console.log(`Response Time (TTFB): ${ttfb} ms`);
    console.log(`HTML Payload Size: ${(html.length / 1024).toFixed(2)} KB\n`);

    // 1. Meta & Header Elements
    const titleMatch = html.match(/<title>([^<]*)<\/title>/i);
    const title = titleMatch ? titleMatch[1].trim() : null;

    let metaDesc = null;
    let robots = 'index, follow (default)';
    let canonical = null;
    let ogTitle = null, ogDesc = null, ogImage = null;

    const metaTags = [...html.matchAll(/<meta\s+[^>]+>/gi)].map(m => m[0]);
    for (const mt of metaTags) {
        const name = (getAttr(mt, 'name') || '').toLowerCase();
        const prop = (getAttr(mt, 'property') || '').toLowerCase();
        const content = getAttr(mt, 'content');
        if (name === 'description') metaDesc = content;
        if (name === 'robots') robots = content;
        if (prop === 'og:title') ogTitle = content;
        if (prop === 'og:description') ogDesc = content;
        if (prop === 'og:image') ogImage = content;
    }

    const linkTags = [...html.matchAll(/<link\s+[^>]+>/gi)].map(m => m[0]);
    for (const lt of linkTags) {
        const rel = (getAttr(lt, 'rel') || '').toLowerCase();
        if (rel === 'canonical') canonical = getAttr(lt, 'href');
    }

    // 2. Headings Analysis
    const h1s = [...html.matchAll(/<h1[^>]*>([\s\S]*?)<\/h1>/gi)]
        .map(m => m[1].replace(/<[^>]+>/g, '').trim())
        .filter(t => t.length > 0);

    const h2s = [...html.matchAll(/<h2[^>]*>([\s\S]*?)<\/h2>/gi)]
        .map(m => m[1].replace(/<[^>]+>/g, '').trim())
        .filter(t => t.length > 0);

    const h3s = [...html.matchAll(/<h3[^>]*>([\s\S]*?)<\/h3>/gi)]
        .map(m => m[1].replace(/<[^>]+>/g, '').trim())
        .filter(t => t.length > 0);

    // 3. Schema Markup Analysis
    const schemaBlocks = [...html.matchAll(/<script\s+[^>]*type=["']?application\/ld\+json["']?[^>]*>([\s\S]*?)<\/script>/gi)];
    const schemasParsed = [];
    for (const sb of schemaBlocks) {
        try {
            const p = JSON.parse(sb[1]);
            schemasParsed.push(p);
        } catch(e) {
            schemasParsed.push({ error: 'JSON_PARSE_ERROR', snippet: sb[1].slice(0, 100) });
        }
    }

    // 4. Links Analysis (Internal, External, Anchors)
    const aTags = [...html.matchAll(/<a\s+[^>]+>([\s\S]*?)<\/a>/gi)];
    const internalLinks = [];
    const externalLinks = [];
    const telLinks = [];
    const mailLinks = [];
    const deadHashLinks = [];

    for (const at of aTags) {
        const fullTag = at[0];
        const innerText = at[1].replace(/<[^>]+>/g, '').trim();
        const href = getAttr(fullTag, 'href');
        if (!href) continue;

        if (href.startsWith('tel:')) {
            telLinks.push({ href, text: innerText });
        } else if (href.startsWith('mailto:')) {
            mailLinks.push({ href, text: innerText });
        } else if (href === '#' || href === '#!') {
            deadHashLinks.push({ text: innerText });
        } else if (href.startsWith('/') || href.includes('amarilloroofingcontractor.com')) {
            internalLinks.push({ href, text: innerText });
        } else if (href.startsWith('http')) {
            externalLinks.push({ href, text: innerText });
        }
    }

    // 5. Images & Alt Analysis
    const imgTags = [...html.matchAll(/<img\s+[^>]+>/gi)].map(m => m[0]);
    const imagesDetailed = [];
    const missingAltList = [];

    for (const it of imgTags) {
        const src = getAttr(it, 'src') || getAttr(it, 'data-src') || 'unknown';
        const alt = getAttr(it, 'alt');
        const isLazy = getAttr(it, 'loading') === 'lazy' || it.includes('data-lazy') || it.includes('litespeed');
        
        // Skip base64 tracking/placeholders
        if (src.includes('data:image/gif') || src.includes('data:image/svg')) continue;

        if (alt === null || alt.trim() === '') {
            missingAltList.push(src);
        }
        imagesDetailed.push({ src, alt: alt || 'MISSING', isLazy });
    }

    // 6. Content & Word Count
    const textOnly = html.replace(/<script[\s\S]*?<\/script>/gi, '')
                         .replace(/<style[\s\S]*?<\/style>/gi, '')
                         .replace(/<[^>]+>/g, ' ')
                         .replace(/\s+/g, ' ')
                         .trim();
    const words = textOnly.split(/\s+/);
    const wordCount = words.length;

    // Keyword Occurrences
    const kwRoofing = (textOnly.match(/roofing/gi) || []).length;
    const kwAmarillo = (textOnly.match(/amarillo/gi) || []).length;
    const kwContractor = (textOnly.match(/contractor/gi) || []).length;
    const kwRepair = (textOnly.match(/repair/gi) || []).length;
    const kwInspection = (textOnly.match(/inspection/gi) || []).length;

    // 7. NAP (Name, Address, Phone) Checks
    const phonesFound = [...new Set((textOnly.match(/(?:\+?1[-.\s]?)?\(?806\)?[-.\s]?\d{3}[-.\s]?\d{4}/g) || []))];
    const emailsFound = [...new Set((textOnly.match(/[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}/g) || []))];
    const hasMapEmbed = html.includes('google.com/maps') || html.includes('maps.google.com') || html.includes('maps.app.goo.gl');

    const result = {
        technical: {
            status: res.status,
            ttfbMs: ttfb,
            htmlSizeKb: (html.length / 1024).toFixed(2),
            litespeedCache: res.headers.get('x-litespeed-cache'),
            server: res.headers.get('server')
        },
        meta: {
            title,
            titleLength: title ? title.length : 0,
            metaDesc,
            metaDescLength: metaDesc ? metaDesc.length : 0,
            canonical,
            robots,
            ogTitle,
            ogDesc,
            ogImage
        },
        headings: {
            h1s,
            h2Count: h2s.length,
            h2s,
            h3Count: h3s.length,
            h3Sample: h3s.slice(0, 10)
        },
        schemas: {
            count: schemasParsed.length,
            schemas: schemasParsed
        },
        links: {
            totalInternal: internalLinks.length,
            uniqueInternalUrls: [...new Set(internalLinks.map(l => l.href))],
            externalLinksCount: externalLinks.length,
            telLinksCount: telLinks.length,
            telLinksSample: telLinks,
            mailLinksCount: mailLinks.length,
            deadHashLinksCount: deadHashLinks.length
        },
        images: {
            totalRealImages: imagesDetailed.length,
            missingAltCount: missingAltList.length,
            missingAltList,
            sampleImages: imagesDetailed.slice(0, 8)
        },
        content: {
            wordCount,
            keywordCounts: {
                amarillo: kwAmarillo,
                roofing: kwRoofing,
                contractor: kwContractor,
                repair: kwRepair,
                inspection: kwInspection
            }
        },
        localSeo: {
            phonesFound,
            emailsFound,
            hasMapEmbed
        }
    };

    const fs = require('fs');
    fs.writeFileSync('homepage_audit_full.json', JSON.stringify(result, null, 2));
    console.log("=== HOMEPAGE AUDIT COMPLETED. SAVED TO homepage_audit_full.json ===");
}

deepAuditHomepage();
