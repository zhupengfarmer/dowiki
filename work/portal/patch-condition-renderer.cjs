'use strict';
const fs=require('fs'),path=require('path');
for(const [file,pattern,replacement]of [['status-data.cjs',/ const cond=s=>[^\r\n]+/," const cond=s=>require('./game-condition.cjs')(s,D,p);"],['damage-scaling-data.cjs',/ const condition=c=>[^\r\n]+/," const condition=c=>require('./game-condition.cjs')(c,D,p);"]]){
 const f=path.join(__dirname,file),s=fs.readFileSync(f,'utf8');if(!pattern.test(s))throw Error('Missing renderer anchor '+file);fs.writeFileSync(f,s.replace(pattern,replacement));
}
