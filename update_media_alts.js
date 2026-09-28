const { wpRequest } = require('./wp_client');

const updates = [
    { id: 1024, alt_text: 'Commercial Flat Roof Repair and Replacement Amarillo TX' },
    { id: 1022, alt_text: 'Commercial Flat Roof Repair and Replacement Amarillo TX' },
    { id: 696, alt_text: 'Commercial Flat Roof Repair and Replacement Amarillo TX' },
    { id: 1559, alt_text: 'Amarillo Roofing Contractor - Local Panhandle Roofers' },
    { id: 433, alt_text: 'Amarillo Roofing Contractor - Local Panhandle Roofers' },
    { id: 1258, alt_text: 'Amarillo Roofing Contractor Logo' },
    { id: 1026, alt_text: 'Asphalt Shingle Roofing Installation Amarillo TX' },
    { id: 1027, alt_text: 'Commercial and Residential Metal Roofing Amarillo TX' },
    { id: 1059, alt_text: 'Durable Slate Tile Roofing Amarillo TX' },
    { id: 1028, alt_text: 'Durable Slate Tile Roofing Amarillo TX' }
];

async function updateAllMediaAlts() {
    console.log('=== UPDATING WORDPRESS MEDIA ALT TEXTS ===\n');
    for (const item of updates) {
        try {
            const res = await wpRequest(`/wp-json/wp/v2/media/${item.id}`, 'POST', {
                alt_text: item.alt_text
            });
            console.log(`[ID ${item.id}] Status: ${res.status} | Updated Alt: "${item.alt_text}"`);
        } catch (e) {
            console.error(`[ID ${item.id}] Error:`, e.message);
        }
    }
    console.log('\n=== MEDIA ALT TEXTS UPDATE FINISHED ===');
}

updateAllMediaAlts();
