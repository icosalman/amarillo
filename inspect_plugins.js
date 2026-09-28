const { wpRequest } = require('./wp_client');

async function inspectPlugins() {
    const res = await wpRequest('/wp-json/wp/v2/plugins');
    if (Array.isArray(res.data)) {
        console.log(`Found ${res.data.length} plugins:\n`);
        res.data.forEach(p => {
            console.log(`- [${p.status.toUpperCase()}] ${p.name.rendered} (v${p.version}) [${p.plugin}]`);
        });
    } else {
        console.log('Plugin endpoint returned:', res.status, res.data);
    }
}

inspectPlugins().catch(console.error);
