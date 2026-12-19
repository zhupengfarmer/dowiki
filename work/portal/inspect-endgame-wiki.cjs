'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),root=path.resolve(__dirname,'../..'),b={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
const source=fs.readFileSync(path.join(root,'outputs/攻略站/site.js'),'utf8');
console.log(JSON.stringify({keys:Object.keys(D),article:D.articles[0],paragonCat:D.cats.paragon,paragons:Object.values(D.entries).filter(e=>e.cat==='paragon'),zones:D.zones.map(z=>({id:z.id,key:z.key,name:z.name,route:z.route})),monsterAtlasKeys:Object.keys(D.monsterAtlas||{}),stage:D.stages[209],functions:['worldIndex','articlePage','advancedZone','monsterPanel','monsterEndless','subNav'].map(name=>{const p=source.indexOf('function '+name+'('),next=source.indexOf('\nfunction ',p+1);return{name,code:p<0?null:source.slice(p,next<0?p+1000:next).slice(0,name==='worldIndex'||name==='articlePage'?8000:500)}})},null,2));
