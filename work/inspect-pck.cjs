const fs = require('fs');
const path = require('path');
const crypto = require('crypto');
const root = path.resolve(__dirname, '..');
const input = 'C:/Users/000/Downloads/Dungekon-Playtest-0.53.142/Dungekon Online Playtest/DungekonOnline.pck';
const fd = fs.openSync(input, 'r');
function read(at, n) { const b = Buffer.alloc(n); if (fs.readSync(fd,b,0,n,at)!==n) throw Error('Short read'); return b; }
const h = read(0,112);
if(h.toString('ascii',0,4)!=='GDPC'||h.readUInt32LE(4)!==3) throw Error('Unsupported PCK');
let at = Number(h.readBigUInt64LE(32));
const base = Number(h.readBigUInt64LE(24));
const count = read(at,4).readUInt32LE(); at +=4;
const entries=[];
for(let i=0;i<count;i++){
 const n=read(at,4).readUInt32LE(); at+=4;
 if(n>32768)throw Error('Invalid name length');
 const name=read(at,n).toString('utf8').replace(/\0+$/,''); at+=n;
 const b=read(at,36); at+=36;
 const offset=Number(b.readBigUInt64LE(0))+base, size=Number(b.readBigUInt64LE(8));
 const e={index:i,path:name,offset,size,md5:b.subarray(16,32).toString('hex'),flags:b.readUInt32LE(32)};
 if(offset<0||offset+size>fs.fstatSync(fd).size)throw Error('Invalid bounds');
 entries.push(e);
}
fs.writeFileSync(path.join(root,'outputs','pck-index.json'),JSON.stringify({input,engine:[h.readUInt32LE(8),h.readUInt32LE(12),h.readUInt32LE(16)],count,entries},null,2));
const ext={}; for(const e of entries){const k=path.extname(e.path);ext[k]=(ext[k]||0)+1;}
console.log(JSON.stringify({count,ext,code:entries.filter(e=>/\.(gd|gdc|gde|json|csv|godot|cfg)$/.test(e.path)).map(e=>({path:e.path,size:e.size})).slice(0,250)},null,2));
fs.closeSync(fd);
