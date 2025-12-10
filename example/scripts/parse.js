const cds = require('@sap/cds');

const files = cds.resolve('*', false);
console.log(files);
