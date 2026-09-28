async function checkAssets() {
    const res = await fetch('https://amarilloroofingcontractor.com/');
    const html = await res.text();
    
    // Scripts
    const scripts = [...html.matchAll(/<script[^>]*src=["']([^"']*)["'][^>]*>/gi)].map(m => m[1]);
    console.log(`Total External Scripts: ${scripts.length}`);
    scripts.forEach(s => console.log(' JS:', s));

    // Stylesheets
    const styles = [...html.matchAll(/<link[^>]*rel=["']stylesheet["'][^>]*href=["']([^"']*)["'][^>]*>/gi)].map(m => m[1]);
    console.log(`\nTotal External Stylesheets: ${styles.length}`);
    styles.forEach(s => console.log(' CSS:', s));

    // Images
    const imgs = [...html.matchAll(/<img[^>]*src=["']([^"']*)["'][^>]*>/gi)].map(m => m[1]);
    console.log(`\nImages on Homepage: ${imgs.length}`);
    imgs.forEach(img => console.log(' IMG:', img));
}
checkAssets();
