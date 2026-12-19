'use strict';
const fs=require('fs'),path=require('path');
const original=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');
const prefix=original.slice(0,original.indexOf('async function main(){')).replaceAll('portal-browser','portal-encyclopedia-browser').replaceAll('portal-screenshots','portal-encyclopedia-screenshots');
new Function('require','__dirname',prefix+fs.readFileSync(path.join(__dirname,'verify-encyclopedia-main.js'),'utf8'))(require,__dirname);
