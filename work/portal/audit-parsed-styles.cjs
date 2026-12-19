'use strict';
const fs=require('node:fs'),path=require('node:path'),{connect}=require('./cdp-audit-client.cjs');
const files=['ornaments.css','combat.css','combat-conditions.css','damage.css','encyclopedia.css','derived-effects.css','monster-atlas.css','stage-xp.css','endgame-page.css','elementalist.css','assassin.css','mage.css','ranger.css','status.css','stats.css','desktop-layout.css'];
(async()=>{const c=await connect();try{
 await c.call('Page.navigate',{url:'http://127.0.0.1:4173/'});for(let i=0;i<80;i++){await new Promise(r=>setTimeout(r,40));if(await c.evaluate('!!window.wiki'))break;}
 const parsed=await c.evaluate(`(()=>{const names=new Set();function scan(rules){for(const r of rules){if(r.selectorText)for(const m of r.selectorText.matchAll(/\\.([a-zA-Z_][\\w-]*)/g))names.add(m[1]);if(r.cssRules)scan(r.cssRules)}}for(const sheet of document.styleSheets)scan(sheet.cssRules);return [...names]})()`),actual=new Set(parsed);
 const results=files.map(file=>{const source=fs.readFileSync(path.join(__dirname,file),'utf8').replace(/\/\*[\s\S]*?\*\//g,'');const required=[...new Set([...source.matchAll(/\.([a-zA-Z_][\w-]*)/g)].map(m=>m[1]))];return {file,required:required.length,missing:required.filter(c=>!actual.has(c))}});
 const report={files:files.length,parsedClasses:actual.size,failures:results.filter(r=>r.missing.length),results};fs.writeFileSync(path.resolve(__dirname,'../logs/style-audit-20261213/parsed-styles.json'),JSON.stringify(report,null,2)+'\n');console.log(JSON.stringify(report));if(report.failures.length)process.exitCode=1;
}finally{await c.close()}})().catch(e=>{console.error(e.stack);process.exitCode=1});
