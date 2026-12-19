'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261212'),baseline=path.join(root,'work/reproduction/baseline-0.53.171');
const prev=JSON.parse(fs.readFileSync(path.join(fs.existsSync(path.join(baseline,'outputs/pck-index.json'))?baseline:root,'outputs/pck-index.json'))),next=JSON.parse(fs.readFileSync(path.join(log,'new-pck-index.json'))),diff=JSON.parse(fs.readFileSync(path.join(log,'package-diff.json')));
const pck=fs.readFileSync(next.input),hash=(b,a='sha256')=>crypto.createHash(a).update(b).digest('hex');if(hash(pck)!==diff.sha256)throw Error('Installed package changed');
function backup(rel){const src=path.join(root,rel),dst=path.join(baseline,rel);if(fs.existsSync(src)&&!fs.existsSync(dst)){fs.mkdirSync(path.dirname(dst),{recursive:true});fs.copyFileSync(src,dst);}}
for(const rel of ['outputs/pck-index.json','work/attributes/parsed-tables.json','outputs/攻略站/data.js','work/portal/updates.json'])backup(rel);
const migrated=[];
for(const c of diff.changes){if(!/\.gdc$/.test(c.path)&&!/^lang\/.*\.json$/.test(c.path))continue;const e=next.entries.find(e=>e.path===c.path),bytes=pck.subarray(e.offset,e.offset+e.size);if(hash(bytes,'md5')!==e.md5)throw Error('Invalid pack member '+c.path);
 const destinations=c.path.endsWith('.gdc')?['outputs/recovered/'+c.path.replace(/\.gdc$/,'.gd'),'outputs/recovered/.autoconverted/'+c.path,'work/extracted/'+c.path]:['work/extracted/'+c.path];
 for(const rel of destinations){backup(rel);const dest=path.join(root,rel);fs.mkdirSync(path.dirname(dest),{recursive:true});if(rel.endsWith('.gd'))fs.copyFileSync(path.join(root,'work/reproduction/game-update-next-20261212',c.path.replace(/\.gdc$/,'.gd')),dest);else fs.writeFileSync(dest,bytes);migrated.push(rel);}
}
fs.copyFileSync(path.join(log,'new-pck-index.json'),path.join(root,'outputs/pck-index.json'));
const oldL=JSON.parse(fs.readFileSync(path.join(baseline,'work/extracted/lang/zh-CN.json'))),newL=JSON.parse(fs.readFileSync(path.join(root,'work/extracted/lang/zh-CN.json'))),locale=[];
for(const group of new Set([...Object.keys(oldL),...Object.keys(newL)]))for(const key of new Set([...Object.keys(oldL[group]||{}),...Object.keys(newL[group]||{})]))if(oldL[group]?.[key]!==newL[group]?.[key])locale.push({group,key,before:oldL[group]?.[key],after:newL[group]?.[key]});
fs.writeFileSync(path.join(log,'localization-diff.json'),JSON.stringify(locale,null,2));
const oldMap=new Map(prev.entries.map(e=>[e.path,e])),verified=[];
const oldProof=require('../logs/damage-scaling-20261212/source-provenance.json');
for(const e of next.entries.filter(e=>/^core\/.*\.gdc$/.test(e.path))){const bytePath=path.join(root,'outputs/recovered/.autoconverted',e.path),sourcePath=path.join(root,'outputs/recovered',e.path.replace(/\.gdc$/,'.gd')),unchanged=oldMap.get(e.path)?.md5===e.md5,bytes=pck.subarray(e.offset,e.offset+e.size);if(hash(bytes,'md5')!==e.md5)throw Error('Pack checksum '+e.path);if(unchanged){const proof=oldProof.verified.find(v=>v.path===e.path);if(!proof||proof.recovered!==hash(fs.readFileSync(sourcePath))||proof.bytecode!==hash(bytes))throw Error('Unverified unchanged source '+e.path);}if(hash(fs.readFileSync(bytePath),'md5')!==e.md5){backup('outputs/recovered/.autoconverted/'+e.path);fs.writeFileSync(bytePath,bytes);}verified.push({path:e.path,md5:e.md5,bytecode:hash(bytes),recovered:hash(fs.readFileSync(sourcePath)),unchanged});}
fs.writeFileSync(path.join(log,'source-provenance.json'),JSON.stringify({gameVersion:'0.53.172',installedPackageSha256:diff.sha256,verifiedCoreScripts:verified.length,verified,reaEvidence:'ev_950cecdff379d8bcc96edaf93a78b58d7d01e847cdbcd7dfa8817b13e35f628a'},null,2));
fs.writeFileSync(path.join(log,'migration.json'),JSON.stringify({from:'0.53.171',to:'0.53.172',migrated,localeChanges:locale.length,unchangedCore:verified.filter(v=>v.unchanged).map(v=>v.path)},null,2));
console.log(JSON.stringify({version:require('./game-version.cjs'),verifiedCore:verified.length,localeChanges:locale},null,2));
