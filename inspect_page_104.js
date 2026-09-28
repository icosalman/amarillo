const { wpRequest } = require('./wp_client');

async function inspectPage104() {
    const res = await wpRequest('/wp-json/wp/v2/pages/104?_fields=id,slug,meta');
    console.log('Status:', res.status);
    const meta = res.data.meta;
    console.log('Meta keys:', Object.keys(meta));
}

inspectPage104();
