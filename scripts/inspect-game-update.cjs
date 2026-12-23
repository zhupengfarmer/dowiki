'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const root=require('./env.cjs').setup();
const input=process.argv[2]||'F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck';
const log=path.resolve(root,process.env.DOWIKI_UPDATE_LOG||'work/logs/game-update-current');fs.mkdirSync(log,{recursive:true});
if(!fs.realpathSync(log).toLowerCase().startsWith('e:\\codex\\'))throw Error('Storage boundary');
const data=fs.readFileSync(input),sha=(b,a='sha256')=>crypto.createHash(a).update(b).digest('hex');
if(data.toString('ascii',0,4)!=='GDPC'||data.readUInt32LE(4)!==3)throw Error('Unsupported PCK');
if(data.readUInt32LE(20)&1)throw Error('Encrypted directory unsupported');
let at=Number(data.readBigUInt64LE(32));const base=Number(data.readBigUInt64LE(24)),count=data.readUInt32LE(at);at+=4;
const entries=[];
for(let i=0;i<count;i++){
 const n=data.readUInt32LE(at);at+=4;if(n>32768)throw Error('Path length');
 const name=data.toString('utf8',at,at+n).replace(/\0+$/,'');at+=n;
 const offset=Number(data.readBigUInt64LE(at))+base,size=Number(data.readBigUInt64LE(at+8)),md5=data.subarray(at+16,at+32).toString('hex'),flags=data.readUInt32LE(at+32);at+=36;
 if(offset<0||offset+size>data.length)throw Error('Bounds');
 entries.push({index:i,path:name,offset,size,md5,flags});
}
const old=JSON.parse(fs.readFileSync(path.join(root,'outputs/pck-index.json'))),prev=new Map(old.entries.map(e=>[e.path,e]));
const changes=entries.filter(e=>prev.get(e.path)?.md5!==e.md5).map(e=>({...e,change:prev.has(e.path)?'changed':'added'}));
const removed=old.entries.filter(e=>!entries.some(n=>n.path===e.path)).map(e=>e.path);
const manifest={input,engine:[data.readUInt32LE(8),data.readUInt32LE(12),data.readUInt32LE(16)],count,sha256:sha(data),entries};
fs.writeFileSync(path.join(log,'new-pck-index.json'),JSON.stringify(manifest,null,2));
fs.writeFileSync(path.join(log,'package-diff.json'),JSON.stringify({sha256:manifest.sha256,oldCount:old.count,newCount:count,changes,removed},null,2));
for(const e of changes.filter(e=>e.path.endsWith('.gdc')||e.path==='project.binary'||/^lang\/(zh-CN|en_src)\.json$/.test(e.path))){
 if(e.flags&1)throw Error('Encrypted resource unsupported: '+e.path);
 const bytes=data.subarray(e.offset,e.offset+e.size);if(sha(bytes,'md5')!==e.md5)throw Error('Digest '+e.path);
 const dest=path.resolve(log,'members',e.path);if(!dest.startsWith(path.join(log,'members')+path.sep))throw Error('Path boundary');
 fs.mkdirSync(path.dirname(dest),{recursive:true});fs.writeFileSync(dest,bytes);
}
console.log(JSON.stringify({sha256:manifest.sha256,count,changed:changes.length,removed:removed.length,code:changes.filter(e=>/\.(gdc|gd|json)$/.test(e.path)).map(e=>({path:e.path,size:e.size,flags:e.flags})),other:changes.filter(e=>!/\.(gdc|gd|json)$/.test(e.path)).map(e=>e.path)},null,2));
