'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const root=require('./env.cjs').setup(),log=path.join(root,'work/logs/game-update-current'),src=path.join(root,'work/reproduction/game-update-current'),sha=(b,a='sha256')=>crypto.createHash(a).update(b).digest('hex');
const next=JSON.parse(fs.readFileSync(path.join(log,'new-pck-index.json'))),prev=require('../outputs/pck-index.json'),diff=JSON.parse(fs.readFileSync(path.join(log,'package-diff.json'))),prior=require('../work/logs/game-update-20261218/source-provenance.json');
if(prev.sha256===next.sha256)throw Error('Already migrated');
const verified=[];
for(const e of next.entries.filter(e=>/^core\/.*\.gdc$/.test(e.path))){
 const changed=diff.changes.some(c=>c.path===e.path),file=e.path.slice(0,-1),source=fs.readFileSync(path.join(changed?src:path.join(root,'outputs/recovered'),file));
 let bytecode;
 if(changed){bytecode=fs.readFileSync(path.join(log,'members',e.path));if(sha(bytecode,'md5')!==e.md5)throw Error('Bytecode '+e.path);}
 else {const v=prior.verified.find(v=>v.path===e.path);if(!v||v.md5!==e.md5||v.recovered!==sha(source))throw Error('Prior source '+e.path);}
 const p=prior.verified.find(v=>v.path===e.path);
 verified.push({path:e.path,md5:e.md5,bytecode:changed?sha(bytecode):p.bytecode,recovered:sha(source),unchanged:!changed});
}
for(const e of diff.changes.filter(e=>e.path.endsWith('.gdc'))){
 const rel=e.path.slice(0,-1),data=fs.readFileSync(path.join(src,rel));
 for(const [file,b]of [['outputs/recovered/'+rel,data],['outputs/recovered/.autoconverted/'+e.path,fs.readFileSync(path.join(log,'members',e.path))]]){
  const dst=path.join(root,file);fs.mkdirSync(path.dirname(dst),{recursive:true});fs.writeFileSync(dst,b);
 }
}
for(const lang of ['zh-CN','en_src'])fs.copyFileSync(path.join(log,'members/lang',lang+'.json'),path.join(root,'work/extracted/lang',lang+'.json'));
fs.copyFileSync(path.join(log,'parsed-tables.json'),path.join(root,'work/attributes/parsed-tables.json'));
fs.copyFileSync(path.join(log,'new-pck-index.json'),path.join(root,'outputs/pck-index.json'));
fs.writeFileSync(path.join(log,'source-provenance.json'),JSON.stringify({gameVersion:'0.53.181',steamBuild:'27571503',installedPackageSha256:next.sha256,verifiedCoreScripts:verified.length,reaEvidence:'ev_b1a3c498e53df1f47ddfda5a214860183b92b426d6c9f0ade5012d327e35ad39',verified,limitations:['Static bytecode recovery and integrity verification; online server behavior is not established by this record.']},null,2));
console.log({gameVersion:'0.53.181',verifiedCore:verified.length,changedCore:verified.filter(v=>!v.unchanged).length});
