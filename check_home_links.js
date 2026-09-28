async function checkLinks() {
    const res = await fetch('https://amarilloroofingcontractor.com/');
    const html = await res.text();
    const a = [...html.matchAll(/<a\s+[^>]*href=["']?#[^>]*>([\s\S]*?)<\/a>/gi)];
    console.log('Count of href=# or anchor:', a.length);
    a.forEach((x, i) => {
        const full = x[0];
        const text = x[1].replace(/<[^>]+>/g, '').trim();
        const hrefMatch = full.match(/href=(?:"([^"]*)"|'([^']*)'|([^\s>]+))/i);
        const href = hrefMatch ? (hrefMatch[1] || hrefMatch[2] || hrefMatch[3]) : '';
        console.log(`[${i + 1}] href="${href}" | Text: "${text}"`);
    });
}
checkLinks();
