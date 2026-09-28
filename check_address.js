async function checkTextAddress() {
    const res = await fetch('https://amarilloroofingcontractor.com/');
    const text = await res.text();
    const footerMatch = text.match(/Our Address[\s\S]{1,500}/i);
    console.log('Footer Address Section on Home:');
    console.log(footerMatch ? footerMatch[0].slice(0, 400) : 'Not found');

    const contactRes = await fetch('https://amarilloroofingcontractor.com/contact/');
    const contactText = await contactRes.text();
    const contactFooter = contactText.match(/Our Address[\s\S]{1,500}/i);
    console.log('\nFooter Address Section on Contact:');
    console.log(contactFooter ? contactFooter[0].slice(0, 400) : 'Not found');
}
checkTextAddress();
