async function getSchemas() {
    const res = await fetch('https://amarilloroofingcontractor.com/');
    const html = await res.text();
    const regex = /<script\s+type=["']application\/ld\+json["'][^>]*>([\s\S]*?)<\/script>/gi;
    let match;
    let count = 0;
    while ((match = regex.exec(html)) !== null) {
        count++;
        console.log(`\n=================== SCHEMA BLOCK ${count} ===================`);
        try {
            const obj = JSON.parse(match[1]);
            console.log(JSON.stringify(obj, null, 2));
        } catch(e) {
            console.log(match[1]);
        }
    }
}
getSchemas();
