'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),p=require('../attributes/parsed-tables.json'),b={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
const tables=[['skill',p.skill_data.SKILLS],['support',p.skill_data.SUPPORTS],['class',p.kit_data.CLASS_KIT],['node',p.kit_data.TALENTS],['status',p.kit_data.STATUS],['buff',p.kit_data.BUFFS],['reaction',p.kit_data.REACTIONS],['unique',p.wiki_data.UNIQUES],['mythic',p.kon_data.ITEMS],['primal',p.divine_data.WEAPON],['bless',p.bless_data.BLESSINGS],['minion',p.minion_data.MINIONS],['sigil',p.sigil_data.SIGILS]];
const rows=[],ops={},fx={},keys={};
for(const [cat,tab]of tables){if(!tab)throw Error(cat);for(const [id,d]of Object.entries(tab)){
 for(const k of Object.keys(d))keys[cat+':'+k]=(keys[cat+':'+k]||0)+1;
 for(const a of Array.isArray(d.fx)?d.fx:[]) (fx[a[0]]??=[]).push({source:cat+':'+id,a});
 for(const [ri,r]of (d.rules||[]).entries())for(const [ai,a]of r.do.entries())(ops[a[0]]??=[]).push({source:cat+':'+id,ri,ai,a});
 rows.push({id:cat+':'+id,name:D.entries[cat+':'+id]?.name||D.classes[id]?.name||d.name,definition:d});
}}
const logs=path.join(root,'work/logs/damage-scaling-20261212');fs.mkdirSync(logs,{recursive:true});
fs.writeFileSync(path.join(logs,'inventory.json'),JSON.stringify({tables:tables.map(([cat,t])=>({cat,count:Object.keys(t).length})),rows,ops,fx,keys},null,2));
console.log(JSON.stringify({tables:tables.map(([cat,t])=>({cat,count:Object.keys(t).length})),ops:Object.fromEntries(Object.entries(ops).map(([k,v])=>[k,v.length])),fx:Object.fromEntries(Object.entries(fx).map(([k,v])=>[k,v.length])),classKit:p.kit_data.CLASS_KIT,reactions:p.kit_data.REACTIONS},null,2));
