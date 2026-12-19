'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),out=path.join(root,'work/logs/game-update-20261215b');fs.mkdirSync(out,{recursive:true});
const input='F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck',b=fs.readFileSync(input);
if(b.toString('ascii',0,4)!=='GDPC'||b.readUInt32LE(4)!==3)throw Error('Unsupported PCK');
const base=Number(b.readBigUInt64LE(24));let at=Number(b.readBigUInt64LE(32));const count=b.readUInt32LE(at);at+=4;const entries=[];
for(let i=0;i<count;i++){const n=b.readUInt32LE(at);at+=4;const name=b.toString('utf8',at,at+n).replace(/\0+$/,'');at+=n;const offset=Number(b.readBigUInt64LE(at))+base,size=Number(b.readBigUInt64LE(at+8)),md5=b.subarray(at+16,at+32).toString('hex'),flags=b.readUInt32LE(at+32);at+=36;if(offset+size>b.length)throw Error('Bounds');entries.push({index:i,path:name,offset,size,md5,flags});}
const old=JSON.parse(fs.readFileSync(path.join(root,'outputs/pck-index.json'))),prev=new Map(old.entries.map(e=>[e.path,e])),next=new Map(entries.map(e=>[e.path,e]));
const changes=entries.filter(e=>prev.get(e.path)?.md5!==e.md5).map(e=>({path:e.path,kind:prev.has(e.path)?'changed':'added',size:e.size})),removed=old.entries.filter(e=>!next.has(e.path)).map(e=>e.path);
fs.writeFileSync(path.join(out,'new-pck-index.json'),JSON.stringify({input,engine:[b.readUInt32LE(8),b.readUInt32LE(12),b.readUInt32LE(16)],count,entries},null,2));
const report={input,bytes:b.length,sha256:crypto.createHash('sha256').update(b).digest('hex'),oldCount:old.count,newCount:count,changes,removed};fs.writeFileSync(path.join(out,'package-diff.json'),JSON.stringify(report,null,2));
console.log(JSON.stringify({...report,changes:changes.filter(e=>/\.(gdc|json|cfg|godot)$/.test(e.path))},null,2));

