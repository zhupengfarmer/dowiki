'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),root=path.resolve(__dirname,'../..');
function load(p){const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,p),'utf8'),b);return b.window.WIKI_DATA;}
const before=load('work/tmp/status-audit-baseline-data.js'),after=load('outputs/攻略站/data.js');
const keys=['classes','guides','plans','weapons','slots','upgrade','boards','xp','shop','affixes','acquisition','progressionRules','stages','zones'];
const checks=keys.map(key=>({key,pass:JSON.stringify(before[key])===JSON.stringify(after[key])}));
const result={siteVersion:after.updates[0].siteVersion,gameVersion:after.version,baselineSiteVersion:before.updates[0].siteVersion,passed:checks.filter(c=>c.pass).length,total:checks.length,checks};
fs.writeFileSync(path.join(root,'work/logs/status-audit-20261212/baseline-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify(result));if(result.passed!==result.total)process.exitCode=1;
