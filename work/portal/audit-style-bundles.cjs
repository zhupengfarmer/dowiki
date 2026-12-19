'use strict';
const fs=require('node:fs'),path=require('node:path');
const root=path.resolve(__dirname,'../..'),siteDir=path.join(root,'outputs/攻略站'),fragmentDir=__dirname;
const css=fs.readFileSync(path.join(siteDir,'site.css'),'utf8');
const active=['ornaments.css','combat.css','combat-conditions.css','damage.css','encyclopedia.css','derived-effects.css','monster-atlas.css','stage-xp.css','endgame-page.css','assassin.css','elementalist.css','mage.css','ranger.css','status.css','stats.css','desktop-layout.css'];
const classes=new Set([...css.matchAll(/\.([a-zA-Z_][\w-]*)/g)].map(m=>m[1]));
const results=active.map(file=>{
 const source=fs.readFileSync(path.join(fragmentDir,file),'utf8');
 const required=[...new Set([...source.matchAll(/\.([a-zA-Z_][\w-]*)/g)].map(m=>m[1]))];
 const missing=required.filter(name=>!classes.has(name));
 return {file,bytes:Buffer.byteLength(source),uniqueClasses:required.length,missingClasses:missing.length,examples:missing.slice(0,25)};
});
const report={siteVersion:JSON.parse(fs.readFileSync(path.join(fragmentDir,'updates.json'),'utf8'))[0].siteVersion,siteCssBytes:Buffer.byteLength(css),checkedFragments:results.length,missing:results.filter(x=>x.missingClasses),results};
const out=path.join(root,'work/logs/style-bundle-audit-v'+report.siteVersion+'.json');fs.writeFileSync(out,JSON.stringify(report,null,2)+'\n');
console.log(JSON.stringify(report,null,2));
if(report.missing.length)process.exitCode=1;
