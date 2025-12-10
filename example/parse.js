const cds = require('@sap/cds');
const fs = require('fs');

// read your CDS file
const source = fs.readFileSync('db/schema.cds', 'utf8');

// parse it
const csn = cds.parse.cdl(source);

// print result
console.log(JSON.stringify(csn, null, 2));
