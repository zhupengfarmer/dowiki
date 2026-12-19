'use strict';
const fs=require('fs'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'../..'));
const target=path.join(root,'work/tests/shiny-filter-0174');
if(!root.toLowerCase().startsWith('e:\\codex\\'))throw Error('Unexpected workspace');
if(fs.realpathSync(target)!==target||fs.lstatSync(target).isSymbolicLink())throw Error('Unexpected cleanup target');
const entries=[];
function inventory(dir){for(const e of fs.readdirSync(dir,{withFileTypes:true})){const p=path.join(dir,e.name);if(e.isSymbolicLink()||fs.lstatSync(p).isSymbolicLink())throw Error('Link must be preserved');if(!fs.realpathSync(p).startsWith(target+path.sep))throw Error('Outside test workspace');if(e.isDirectory()){inventory(p);entries.push({path:p,dir:true});}else if(e.isFile()){entries.push({path:p,bytes:fs.statSync(p).size});}else throw Error('Unexpected file type');}}
inventory(target);
const record={target,files:entries.filter(e=>!e.dir).length,bytes:entries.reduce((n,e)=>n+(e.bytes||0),0),retained:['work/portal/test-shiny-filter-0174.cjs','work/portal/test-shiny-filter-0174.gd','work/logs/shiny-filter-0174','outputs/闪耀掉落与过滤检查-0.53.174.md']};
fs.writeFileSync(path.join(root,'work/logs/shiny-filter-0174/cleanup-inventory.json'),JSON.stringify({record,entries},null,2));
for(const e of entries){if(e.dir)fs.rmdirSync(e.path);else fs.unlinkSync(e.path);}
fs.rmdirSync(target);
fs.writeFileSync(path.join(root,'work/logs/shiny-filter-0174/cleanup.json'),JSON.stringify({...record,completed:true},null,2));
console.log(record);
