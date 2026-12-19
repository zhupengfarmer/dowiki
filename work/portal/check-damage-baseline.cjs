'use strict';
const fs=require('fs'),vm=require('vm'),path=require('path'),root=path.resolve(__dirname,'../..');
function load(file){const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,file),'utf8'),b);return b.window.WIKI_DATA;}
const before=load('work/tmp/damage-scaling-baseline-data.js'),after=load('outputs/攻略站/data.js');
const clean=v=>Array.isArray(v)?v.map(clean):v&&typeof v==='object'?Object.fromEntries(Object.entries(v).filter(([k])=>k!=='damageScaling').map(([k,v])=>[k,clean(v)])):v;
const keys=['classes','guides','plans','weapons','slots','upgrade','boards','xp','shop','affixes','acquisition','progressionRules','stages','zones'];
const checks=keys.map(key=>({name:key,pass:JSON.stringify(clean(before[key]))===JSON.stringify(clean(after[key]))}));
const fields=['id','key','cat','name','image','route','desc','template','tokens','max','class','classes','slot','rar','tags','kind','growth'];
for(const [id,e]of Object.entries(before.entries))for(const key of fields)checks.push({name:id+' '+key,pass:JSON.stringify(e[key])===JSON.stringify(after.entries[id]?.[key])});
const result={siteVersion:after.updates[0].siteVersion,gameVersion:after.version,baselineSiteVersion:before.updates[0].siteVersion,total:checks.length,passed:checks.filter(c=>c.pass).length,failures:checks.filter(c=>!c.pass)};
fs.writeFileSync(path.join(root,'work/logs/damage-scaling-20261212/baseline-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify(result));if(result.passed!==result.total)process.exitCode=1;
