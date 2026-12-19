'use strict';
const fs=require('fs'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'..')),checks=JSON.parse(fs.readFileSync(path.join(root,'outputs/武僧图片攻略/验证结果.json'),'utf8'));
if(!checks.ownedBrowserExited||checks.passed!==checks.total)throw Error('Validation not complete or owned browser still running');
const candidates=['work/tests/monk-visual','work/cache/monk-visual-browser'],targets=[];
function enumerate(p,files=[]){
 for(const d of fs.readdirSync(p,{withFileTypes:true})){
  const file=path.join(p,d.name),stat=fs.lstatSync(file);
  if(stat.isSymbolicLink())throw Error('Preserve link; cleanup skipped: '+file);
  if(stat.isDirectory())enumerate(file,files);
  else files.push({file,bytes:stat.size});
 }
 return files;
}
for(const rel of candidates){
 const absolute=path.resolve(root,rel);
 if(!fs.existsSync(absolute))continue;
 if(fs.lstatSync(absolute).isSymbolicLink())throw Error('Refuse link '+absolute);
 const physical=fs.realpathSync(absolute);
 if(physical.toLowerCase()!==absolute.toLowerCase()||!physical.toLowerCase().startsWith(root.toLowerCase()+path.sep))throw Error('Unexpected physical destination '+physical);
 const files=enumerate(physical);
 targets.push({relative:rel,physical,files,bytes:files.reduce((a,f)=>a+f.bytes,0)});
}
// Save exact owned file list before removing only these two regenerable task directories.
const log=path.join(root,'work/logs/monk-visual-cleanup.json');
const record={date:'2026-12-11',ownedBrowserExited:checks.ownedBrowserExited,targets,files:targets.reduce((a,t)=>a+t.files.length,0),bytes:targets.reduce((a,t)=>a+t.bytes,0),completed:false};
fs.writeFileSync(log,JSON.stringify(record,null,2));
for(const t of targets)fs.rmSync(t.physical,{recursive:true,force:false});
record.completed=targets.every(t=>!fs.existsSync(t.physical));
fs.writeFileSync(log,JSON.stringify(record,null,2));
console.log(JSON.stringify({directories:targets.length,files:record.files,bytes:record.bytes,completed:record.completed}));
