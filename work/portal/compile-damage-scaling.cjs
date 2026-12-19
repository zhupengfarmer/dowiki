'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),root=path.resolve(__dirname,'../..'),out=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/damage-scaling-20261212'),b={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
const report=require('./damage-scaling-data.cjs')(D,require('../attributes/parsed-tables.json'));
fs.writeFileSync(path.join(logs,'scaling-coverage.json'),JSON.stringify({gameVersion:D.version,siteVersion:D.updates[0].siteVersion,sourceCount:report.sourceCount,entryCount:D.damageScaling.entryCount,componentCount:D.damageScaling.componentCount,coverage:report.coverage,unknown:report.unknown},null,2));
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';\n');console.log(JSON.stringify({sourceCount:report.sourceCount,...D.damageScaling,routes:Object.keys(D.damageScaling.routes)}));
