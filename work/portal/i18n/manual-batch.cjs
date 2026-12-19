'use strict';
const fs=require('fs'),path=require('path'),dir=__dirname,logs=path.resolve(dir,'../../logs/i18n-20261213'),batches=path.join(dir,'review');fs.mkdirSync(batches,{recursive:true});
const reviewedFile=path.join(dir,'reviewed-translations.json'),reviewed=fs.existsSync(reviewedFile)?JSON.parse(fs.readFileSync(reviewedFile)):{};
const name=process.argv[3]||'001',file=path.join(batches,'batch-'+name+'.json');
if(process.argv[2]==='next'){
 const missing=JSON.parse(fs.readFileSync(path.join(logs,'missing.json'))),unique=new Map();
 for(const row of missing.sort((a,b)=>b.count-a.count)){const key=row.text.replace(/(?:\{[\w.]+\}|\d+(?:\.\d+)?)/g,'#');if(!unique.has(key))unique.set(key,row.text);}
 const source=[...unique.values()].filter(s=>!reviewed[s]).slice(0,Number(process.argv[4]||160));fs.writeFileSync(file,JSON.stringify(source,null,2));source.forEach((s,i)=>console.log(i+' '+s));console.log('COUNT '+source.length);
}else if(process.argv[2]==='apply'){
 const source=JSON.parse(fs.readFileSync(file)),en=JSON.parse(fs.readFileSync(path.join(batches,'batch-'+name+'.en.json')));if(source.length!==en.length)throw Error('Length mismatch '+source.length+' / '+en.length);
 source.forEach((s,i)=>{if(typeof en[i]!=='string'||!en[i].trim()||/[\u3400-\u9fff]/.test(en[i]))throw Error('Invalid English '+i);reviewed[s]=en[i];});fs.writeFileSync(reviewedFile,JSON.stringify(reviewed,null,2));console.log({added:source.length,total:Object.keys(reviewed).length});
}else throw Error('Use next/apply and batch number');
