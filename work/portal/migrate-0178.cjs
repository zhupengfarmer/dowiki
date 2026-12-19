'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261215b'),base=path.join(root,'work/reproduction/baseline-0.53.177');
const sha=(b,a='sha256')=>crypto.createHash(a).update(b).digest('hex'),read=f=>fs.readFileSync(path.join(root,f));
function backup(rel){const a=path.join(root,rel),b=path.join(base,rel);if(fs.existsSync(a)&&!fs.existsSync(b)){fs.mkdirSync(path.dirname(b),{recursive:true});fs.copyFileSync(a,b);}}
const old=JSON.parse(read('outputs/pck-index.json')),next=require('../logs/game-update-20261215b/new-pck-index.json'),diff=require('../logs/game-update-20261215b/package-diff.json'),proof=require('../logs/game-update-20261215/source-provenance.json'),pack=fs.readFileSync(next.input);
if(sha(pack)!==diff.sha256)throw Error('Package changed during audit');
const site=path.join(root,'outputs/攻略站'),manifest=[];
for(const rel of fs.readdirSync(site,{recursive:true})){const p=path.join(site,rel);if(fs.statSync(p).isFile())manifest.push({path:'public/'+rel.split(path.sep).join('/'),sha256:sha(fs.readFileSync(p))});if(/\.(js|json)$/.test(rel))backup('outputs/攻略站/'+rel);}
for(const folder of ['outputs/攻略站统计服务','work/deps/planner-engine'])for(const rel of fs.readdirSync(path.join(root,folder),{recursive:true})){const p=path.join(root,folder,rel);if(fs.statSync(p).isFile()&&!/^(user|\.godot)[\\/]/.test(rel))manifest.push({path:(folder.endsWith('planner-engine')?'planner-engine/':'')+rel.split(path.sep).join('/'),sha256:sha(fs.readFileSync(p))});}
fs.writeFileSync(path.join(log,'release-baseline-hashes.json'),JSON.stringify(manifest));
for(const rel of ['outputs/pck-index.json','work/attributes/parsed-tables.json','work/portal/updates.json','work/portal/i18n/manual.json','work/portal/build-planner-engine.cjs','work/portal/planner-engine.gd','work/portal/planner.js'])backup(rel);
for(const c of diff.changes){if(!c.path.endsWith('.gdc')&&!/^lang\/.*\.json$/.test(c.path))continue;const e=next.entries.find(e=>e.path===c.path),bytes=pack.subarray(e.offset,e.offset+e.size);if(sha(bytes,'md5')!==e.md5)throw Error(c.path);
 const rels=c.path.endsWith('.gdc')?['outputs/recovered/'+c.path.slice(0,-1),'outputs/recovered/.autoconverted/'+c.path,'work/extracted/'+c.path]:['work/extracted/'+c.path];
 for(const rel of rels){backup(rel);const dest=path.join(root,rel);fs.mkdirSync(path.dirname(dest),{recursive:true});if(rel.endsWith('.gd'))fs.copyFileSync(path.join(root,'work/reproduction/game-update-20261215b',c.path.slice(0,-1)),dest);else fs.writeFileSync(dest,bytes);}}
const verified=[];
for(const e of next.entries.filter(x=>/^core\/.*\.gdc$/.test(x.path))){const bytes=pack.subarray(e.offset,e.offset+e.size),source=read('outputs/recovered/'+e.path.slice(0,-1)),unchanged=old.entries.find(x=>x.path===e.path)?.md5===e.md5;
 if(sha(bytes,'md5')!==e.md5)throw Error('Member hash '+e.path);if(unchanged){const prev=proof.verified.find(x=>x.path===e.path);if(!prev||prev.bytecode!==sha(bytes)||prev.recovered!==sha(source))throw Error('Unverified '+e.path);}verified.push({path:e.path,md5:e.md5,bytecode:sha(bytes),recovered:sha(source),unchanged});}
fs.writeFileSync(path.join(log,'source-provenance.json'),JSON.stringify({gameVersion:'0.53.178',steamBuild:'27408329',installedPackageSha256:diff.sha256,verifiedCoreScripts:verified.length,reaEvidence:'ev_9211d0b7c30edc544795aad42cb944dcadb710720b72265070d739c0470b537c',verified},null,2));
fs.copyFileSync(path.join(log,'new-pck-index.json'),path.join(root,'outputs/pck-index.json'));
const parsed=JSON.parse(read('work/attributes/parsed-tables.json')),{parseFile}=require('../gd-literals.cjs');for(const e of verified.filter(x=>!x.unchanged)){const name=path.basename(e.path,'.gdc'),r=parseFile(path.join(root,'outputs/recovered',e.path.slice(0,-1)));if(r.errors.length)throw Error(JSON.stringify(r.errors));parsed[name]=r.constants;}
fs.writeFileSync(path.join(root,'work/attributes/parsed-tables.json'),JSON.stringify(parsed,null,2));
for(const lang of ['zh-CN','en_src']){const before=JSON.parse(fs.readFileSync(path.join(base,'work/extracted/lang/'+lang+'.json'))),after=JSON.parse(read('work/extracted/lang/'+lang+'.json')),loc=[];for(const group of Object.keys(after))for(const [key,value]of Object.entries(after[group]))if(before[group]?.[key]!==value)loc.push({group,key,before:before[group]?.[key],after:value});fs.writeFileSync(path.join(log,'localization-diff-'+lang+'.json'),JSON.stringify(loc,null,2));}
console.log({gameVersion:'0.53.178',core:verified.length,changedCore:verified.filter(x=>!x.unchanged).map(x=>x.path)});
