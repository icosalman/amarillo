const https = require('https');

https.get('https://amarilloroofingcontractor.com/', (res) => {
    let data = '';
    res.on('data', c => data += c);
    res.on('end', () => {
        const hasReviews = /review|testimonial|5-star|star-rating/i.test(data);
        console.log('Reviews/Testimonials keyword found:', hasReviews);

        const forms = [...data.matchAll(/<form[\s\S]*?<\/form>/gi)].map(m => m[0]);
        console.log('Lead Forms found on homepage:', forms.length);
        forms.forEach((f, i) => console.log(`Form ${i+1} action:`, f.slice(0, 300)));
    });
});
