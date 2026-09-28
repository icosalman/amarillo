async function checkNAP() {
    const res = await fetch('https://amarilloroofingcontractor.com/contact/');
    const text = await res.text();
    
    // Check for phone numbers
    const phones = text.match(/(?:\+?1[-. ]?)?\(?([0-9]{3})\)?[-. ]?([0-9]{3})[-. ]?([0-9]{4})/g);
    console.log('Phones found on Contact:', [...new Set(phones)]);

    // Check for addresses
    const addr = text.match(/<address[\s\S]*?<\/address>/gi);
    console.log('Address tags:', addr);

    // Check for iframe maps
    const iframes = text.match(/<iframe[^>]*src=["']([^"']*)["'][^>]*>/gi);
    console.log('Iframes (Google Maps etc):', iframes);

    // Check for social links
    const social = text.match(/href=["'](https?:\/\/(?:www\.)?(?:facebook|instagram|twitter|x|linkedin|yelp|bbb|google)\.com\/[^"']*)["']/gi);
    console.log('Social/Authority links:', social);

    // Let's also check homepage for map and social
    const homeRes = await fetch('https://amarilloroofingcontractor.com/');
    const homeText = await homeRes.text();
    const homeSocial = homeText.match(/href=["'](https?:\/\/(?:www\.)?(?:facebook|instagram|twitter|x|linkedin|yelp|bbb|google)\.com\/[^"']*)["']/gi);
    console.log('Homepage Social/Authority links:', homeSocial);
    const homeIframes = homeText.match(/<iframe[^>]*src=["']([^"']*)["'][^>]*>/gi);
    console.log('Homepage Iframes:', homeIframes);
}
checkNAP();
