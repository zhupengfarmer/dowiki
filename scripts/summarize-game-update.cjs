'use strict';
const fs=require('node:fs'),path=require('node:path'),{spawnSync}=require('node:child_process');
const root=require('./env.cjs').setup(),log=path.resolve(root,process.env.DOWIKI_UPDATE_LOG||'work/logs/game-update-current'),dir=path.resolve(root,process.env.DOWIKI_UPDATE_RECOVERY||'work/reproduction/game-update-current');
const {parseFile}=require('../work/gd-literals.cjs'),before=require('../work/attributes/parsed-tables.json'),all={...before},changed=[];
for(const name of fs.readdirSync(path.join(dir,'core')).filter(n=>n.endsWith('.gd'))){
 const next=parseFile(path.join(dir,'core',name));if(next.errors.length)throw Error(JSON.stringify(next.errors));const key=name.slice(0,-3);all[key]=next.constants;
 for(const [table,value]of Object.entries(next.constants)){
  const prev=before[key]?.[table];if(JSON.stringify(prev)===JSON.stringify(value))continue;
  if(value&&typeof value==='object'&&!Array.isArray(value)){
   for(const id of new Set([...Object.keys(prev||{}),...Object.keys(value)]))if(JSON.stringify(prev?.[id])!==JSON.stringify(value[id]))changed.push({file:key,table,id,before:prev?.[id],after:value[id]});
  }else changed.push({file:key,table,before:prev,after:value});
 }
 const patch=spawnSync('git',['diff','--no-index','--',path.join(root,'outputs/recovered/core',name),path.join(dir,'core',name)],{encoding:'utf8',windowsHide:true,maxBuffer:12000000});
 fs.writeFileSync(path.join(log,key+'.diff'),patch.stdout||'');
}
fs.writeFileSync(path.join(log,'parsed-tables.json'),JSON.stringify(all,null,2));
fs.writeFileSync(path.join(log,'table-diff.json'),JSON.stringify(changed,null,2));
console.log(JSON.stringify(changed.map(x=>({file:x.file,table:x.table,id:x.id,before:JSON.stringify(x.before)?.slice(0,110),after:JSON.stringify(x.after)?.slice(0,160)})),null,2));
