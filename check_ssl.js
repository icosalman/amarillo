const https = require('https');
const tls = require('tls');

const socket = tls.connect(443, 'www.amarilloroofingcontractor.com', { servername: 'www.amarilloroofingcontractor.com' }, () => {
    console.log('Connected to www.amarilloroofingcontractor.com:443');
    const cert = socket.getPeerCertificate();
    console.log('Cert subject:', cert.subject);
    console.log('Cert altnames:', cert.subjectaltname);
    console.log('Authorized:', socket.authorized, 'Auth error:', socket.authorizationError);
    socket.end();
});

socket.on('error', (err) => {
    console.log('TLS Error:', err.message);
});
