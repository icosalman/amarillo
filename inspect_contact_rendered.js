const https = require('https');

https.get('https://amarilloroofingcontractor.com/contact/?t=' + Date.now(), res => {
    let d = '';
    res.on('data', c => d += c);
    res.on('end', () => {
        const m = d.match(/<div[^>]*data-elementor-id=["']?152["']?[^>]*>([\s\S]*?)<\/div>/i);
        if (m) {
            console.log('Found elementor-152 container! Length:', m[0].length);
            console.log('Snippet:', m[0].substring(0, 500));
        } else {
            console.log('elementor-152 container not found. Searching for main content...');
            const main = d.match(/<main[^>]*>([\s\S]*?)<\/main>/i) || d.match(/<article[^>]*>([\s\S]*?)<\/article>/i);
            if (main) {
                console.log('Found main/article:', main[0].substring(0, 500));
            } else {
                console.log('Looking for form:');
                const form = d.match(/<form[^>]*>([\s\S]*?)<\/form>/i);
                console.log('Form:', form ? form[0].substring(0, 300) : 'none');
            }
        }
    });
});
