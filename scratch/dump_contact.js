const fs = require('fs');

async function dumpElementor152() {
    const res = await fetch('https://amarilloroofingcontractor.com/contact/');
    const html = await res.text();
    const start = html.indexOf('data-elementor-id="152"');
    const end = html.indexOf('</main>') !== -1 ? html.indexOf('</main>') : html.indexOf('<footer');
    fs.writeFileSync('scratch/contact_page_dump.html', html.substring(start, end));
    console.log("Dumped contact page HTML, length:", end - start);
}

dumpElementor152();
