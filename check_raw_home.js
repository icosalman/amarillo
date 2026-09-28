async function checkRawHome() {
    const res = await fetch('https://amarilloroofingcontractor.com/');
    console.log('Status:', res.status);
    console.log('Headers:', Object.fromEntries(res.headers.entries()));
    const html = await res.text();
    console.log('HTML Length:', html.length);
    console.log('First 500 chars:\n', html.slice(0, 500));
    console.log('\nLast 500 chars:\n', html.slice(-500));
}
checkRawHome();
