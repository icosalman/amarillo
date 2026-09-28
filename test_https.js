const https = require('https');

https.get('https://amarilloroofingcontractor.com/', (res) => {
    let data = '';
    res.on('data', chunk => data += chunk);
    res.on('end', () => {
        console.log('Status code:', res.statusCode);
        console.log('Data length:', data.length);
        const imgs = [...data.matchAll(/<img\s+[^>]+>/gi)].map(m => m[0]);
        console.log('Img tags count:', imgs.length);
        imgs.forEach((img, i) => console.log(`[${i+1}]`, img.slice(0, 200)));
    });
}).on('error', err => {
    console.error('Error:', err.message);
});
