'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const root=require('./env.cjs').setup(),log=path.join(root,'work/logs/game-update-20261223'),src=path.join(root,'work/reproduction/game-update-20261223'),sha=(b,a='sha256')=>crypto.createHash(a).update(b).digest('hex');
const next=JSON.parse(fs.readFileSync(path.join(log,'new-pck-index.json'))),prev=require('../outputs/pck-index.json'),diff=JSON.parse(fs.readFileSync(path.join(log,'package-diff.json'))),prior=require('../work/logs/game-update-current/source-provenance.json');
if(prev.sha256===next.sha256)throw Error('Already migrated');
if(prior.gameVersion!=='0.53.181'||prev.sha256!==prior.installedPackageSha256)throw Error('Expected verified 181 baseline');
const backup=path.join(src,'before');fs.mkdirSync(backup,{recursive:true});
const backups=['outputs/pck-index.json','work/attributes/parsed-tables.json','work/extracted/lang/zh-CN.json','work/extracted/lang/en_src.json',...diff.changes.filter(e=>e.path.endsWith('.gdc')).map(e=>'outputs/recovered/'+e.path.slice(0,-1))];
for(const rel of backups){const dst=path.join(backup,rel);fs.mkdirSync(path.dirname(dst),{recursive:true});fs.copyFileSync(path.join(root,rel),dst);}
const verified=[];
for(const e of next.entries.filter(e=>/^core\/.*\.gdc$/.test(e.path))){
 const changed=diff.changes.some(c=>c.path===e.path),file=e.path.slice(0,-1),source=fs.readFileSync(path.join(changed?src:path.join(root,'outputs/recovered'),file));
 const p=prior.verified.find(v=>v.path===e.path);let bytecode;
 if(changed){bytecode=fs.readFileSync(path.join(log,'members',e.path));if(sha(bytecode,'md5')!==e.md5)throw Error('Bytecode '+e.path);}
 else if(!p||p.md5!==e.md5||p.recovered!==sha(source))throw Error('Prior source '+e.path);
 verified.push({path:e.path,md5:e.md5,bytecode:changed?sha(bytecode):p.bytecode,recovered:sha(source),unchanged:!changed});
}
for(const e of diff.changes.filter(e=>e.path.endsWith('.gdc'))){
 const rel=e.path.slice(0,-1);const dst=path.join(root,'outputs/recovered',rel);fs.writeFileSync(dst,fs.readFileSync(path.join(src,rel)));
}
for(const lang of ['zh-CN','en_src'])fs.copyFileSync(path.join(log,'members/lang',lang+'.json'),path.join(root,'work/extracted/lang',lang+'.json'));
fs.copyFileSync(path.join(log,'parsed-tables.json'),path.join(root,'work/attributes/parsed-tables.json'));
fs.copyFileSync(path.join(log,'new-pck-index.json'),path.join(root,'outputs/pck-index.json'));
fs.writeFileSync(path.join(log,'source-provenance.json'),JSON.stringify({gameVersion:'0.53.182',steamBuild:'27617426',installedPackageSha256:next.sha256,verifiedCoreScripts:verified.length,reaEvidence:'ev_31b727ede426024a45c16c3af222fc3fc5bf9fbb25f620a1bb347f2c4a25bcf3',verified,limitations:['Static bytecode recovery and integrity verification; online server behavior is not established by this record.']},null,2));
console.log({gameVersion:'0.53.182',verifiedCore:verified.length,changedCore:verified.filter(v=>!v.unchanged).length});
