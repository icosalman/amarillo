const { wpRequest } = require('./wp_client');
const fs = require('fs');

async function testChunks() {
    const raw = fs.readFileSync('scratch/snippet_6_current.php', 'utf8');
    const sections = raw.split('// ==========================================================================');
    console.log(`Found ${sections.length} sections in Snippet 6.`);

    for (let i = 1; i < sections.length; i++) {
        const testCode = '<?php\n' + sections[i];
        console.log(`\nTesting section ${i}...`);
        const res = await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', {
            code: testCode,
            active: true
        });
        console.log(`Section ${i} active:`, res.data ? res.data.active : 'failed', res.data && res.data.code_error ? res.data.code_error : '');
    }

    await wpRequest('/wp-json/code-snippets/v1/snippets/18', 'POST', { active: false });
}

testChunks().catch(console.error);
