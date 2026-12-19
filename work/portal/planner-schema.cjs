const fs=require('fs'),d=JSON.parse(fs.readFileSync('work/downloads/planner/zh-CN.json'));
for(const k of ['classes','boards','gear','gems','gt','ui','vals'])console.log(k,JSON.stringify(k==='boards'?Object.entries(d[k]).slice(0,2):d[k],null,2).slice(0,k==='ui'?6500:3500));
for(const k of ['asc','charms','kon','talents'])console.log(k,JSON.stringify(Array.isArray(d[k])?d[k].slice(0,2):Object.entries(d[k]).slice(0,2),null,2));
