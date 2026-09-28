const fs = require('fs');

async function inspectContactPage() {
    const res = await fetch('https://amarilloroofingcontractor.com/contact/');
    const html = await res.text();
    
    // Extract everything between <div data-elementor-type="wp-page" data-elementor-id="152" ...> and footer
    const pageStart = html.indexOf('data-elementor-id="152"');
    const footerStart = html.indexOf('<footer');
    const pageHtml = html.substring(pageStart, footerStart > -1 ? footerStart : undefined);

    // Let's strip script and style tags
    const cleanHtml = pageHtml
        .replace(/<script[\s\S]*?<\/script>/gi, '')
        .replace(/<style[\s\S]*?<\/style>/gi, '')
        .replace(/<svg[\s\S]*?<\/svg>/gi, '');

    // Let's print out all headings and forms and key texts
    const headings = [...cleanHtml.matchAll(/<h[1-6][^>]*>([\s\S]*?)<\/h[1-6]>/gi)].map(m => m[1].replace(/<[^>]+>/g, '').trim());
    console.log("=== HEADINGS ===");
    console.log(headings);

    const forms = [...cleanHtml.matchAll(/<form[\s\S]*?<\/form>/gi)].map(m => m[0]);
    console.log(`\n=== FORMS FOUND: ${forms.length} ===`);
    forms.forEach((f, i) => console.log(`Form ${i+1}:\n`, f.slice(0, 500)));

    // Let's check for any contact info
    const textMatches = cleanHtml.replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').trim();
    console.log("\n=== VISIBLE TEXT SUMMARY (first 2000 chars) ===");
    console.log(textMatches.slice(0, 2000));
}

inspectContactPage();

