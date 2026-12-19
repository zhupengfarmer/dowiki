'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),target=path.join(root,'outputs/攻略站/data.js');
const updates=require('./updates.json'),seen=new Set();
for(let i=0;i<updates.length;i++){
  const u=updates[i];
  if(!u.id||seen.has(u.id)||!/^\d{4}-\d{2}-\d{2}$/.test(u.date)||!u.siteVersion||!u.gameVersion||!u.title||!u.summary||!Array.isArray(u.changes)||!u.changes.length)throw Error('Invalid update '+i);
  if(i&&u.date>updates[i-1].date)throw Error('Updates must be newest first');
  if(u.changes.some(c=>!c.type||!c.text))throw Error('Invalid change '+u.id);
  seen.add(u.id);
}
if(require.main===module){
  if(!fs.realpathSync(path.dirname(target)).toLowerCase().startsWith('e:\\codex\\'))throw Error('Unsafe destination');
  const box={window:{}};vm.runInNewContext(fs.readFileSync(target,'utf8'),box);
  const d=box.window.WIKI_DATA;
  if(updates[0].gameVersion!==d.version)throw Error('Latest update gameVersion differs from game data version');
  for(const u of updates)for(const c of u.changes)if(c.route&&!fs.existsSync(path.join(path.dirname(target),c.route,'index.html')))throw Error('Update links to missing page '+c.route);
  d.updates=updates;d.updated=updates[0].date;
  fs.writeFileSync(target,'window.WIKI_DATA='+JSON.stringify(d)+';\n');
  console.log('Synced '+updates.length+' updates; website '+updates[0].siteVersion+'; game data '+d.version);
}
module.exports=updates;
