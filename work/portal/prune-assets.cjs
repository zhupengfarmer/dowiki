'use strict';
const fs=require('fs'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=fs.realpathSync(path.join(root,'outputs/攻略站')),assets=fs.realpathSync(path.join(out,'assets'));
if(!out.toLowerCase().startsWith('e:\\codex\\')||!assets.startsWith(out+path.sep))throw Error('Unexpected output');
const refs=new Set();function scan(dir){for(const d of fs.readdirSync(dir,{withFileTypes:true})){const file=path.join(dir,d.name);if(d.isSymbolicLink())continue;if(d.isDirectory()&&d.name!=='assets')scan(file);else if(d.isFile()&&/\.(html|js|css)$/.test(d.name)){for(const m of fs.readFileSync(file,'utf8').matchAll(/assets\/[a-f0-9]{16}\.png/g))refs.add(m[0]);}}}scan(out);
const removed=[];let bytes=0;for(const d of fs.readdirSync(assets,{withFileTypes:true})){if(!d.isFile()||!/^\w{16}\.png$/.test(d.name)||refs.has('assets/'+d.name))continue;const file=path.join(assets,d.name),physical=fs.realpathSync(file);if(!physical.startsWith(assets+path.sep)||fs.lstatSync(file).isSymbolicLink())throw Error('Unsafe asset');const size=fs.statSync(file).size;fs.unlinkSync(file);removed.push(d.name);bytes+=size;}
for(const ref of refs)if(!fs.existsSync(path.join(out,ref)))throw Error('Missing referenced asset '+ref);
const report={removed:removed.length,bytes,referenced:refs.size,files:removed};fs.writeFileSync(path.join(root,'work/logs/portal-asset-cleanup-v1.5.0.json'),JSON.stringify(report,null,2));console.log(JSON.stringify({removed:removed.length,bytes,referenced:refs.size}));
