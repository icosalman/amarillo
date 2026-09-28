async function inspectHome() {
    const res = await fetch('https://amarilloroofingcontractor.com/');
    const html = await res.text();
    
    const canMatches = [...html.matchAll(/<link\s+[^>]*rel=["']canonical["'][^>]*>/gi)].map(m => m[0]);
    const descMatches = [...html.matchAll(/<meta\s+[^>]*name=["']description["'][^>]*>/gi)].map(m => m[0]);
    const ldMatches = [...html.matchAll(/<script\s+[^>]*type=["']application\/ld\+json["'][^>]*>/gi)].map(m => m[0]);
    const allLinks = [...html.matchAll(/<a\s+[^>]*href=["']([^"']+)["'][^>]*>/gi)].map(m => m[1]);

    console.log('=== CANONICAL TAGS ===');
    console.log(canMatches);

    console.log('=== META DESCRIPTION TAGS ===');
    console.log(descMatches);

    console.log('=== SCHEMA LD+JSON TAGS ===');
    console.log(ldMatches);

    console.log('=== TOTAL LINKS ON HOMEPAGE ===');
    console.log('Total <a> tags:', allLinks.length);
    console.log('Internal links sample:', allLinks.filter(l => l.includes('amarilloroofingcontractor.com') || l.startsWith('/')).slice(0, 10));
}

inspectHome();
