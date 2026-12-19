'use strict';
const fs=require('fs'),path=require('path');
let s=fs.readFileSync(path.join(__dirname,'verify-endgame-browser.cjs'),'utf8').replaceAll('endgame-wiki-20261212','defense-order-20261212').replaceAll("'1.12.0'","'1.12.1'");
const a=s.indexOf("await cdp('Page.navigate'"),b=s.indexOf("check('No JS exceptions'",a);
const cases=[['Default',{rawDamage:10000,defense:3500,enemyLevel:70,resist:0,generalDR:20},4000],['Three layers',{rawDamage:1000,defense:3500,enemyLevel:70,resist:20,generalDR:25},300],['Sequential floor',{rawDamage:7,defense:3500,enemyLevel:70,resist:33.33,generalDR:33.33},1],['Full resistance',{rawDamage:1000,defense:0,enemyLevel:70,resist:100,generalDR:0},1],['DR cap',{rawDamage:1000,defense:0,enemyLevel:70,resist:0,generalDR:100},150],['Attacker level',{rawDamage:1000,defense:3500,enemyLevel:140,resist:0,generalDR:0},666],['Large integer products',{rawDamage:1000000000000,defense:3500,enemyLevel:70,resist:0,generalDR:0},500000000000],['Zero input minimum',{rawDamage:0,defense:0,enemyLevel:70,resist:0,generalDR:0},1]];
const main=String.raw`
await cdp('Page.navigate',{url:address+'/tools/defense/'});await until('!!window.wiki&&!!document.querySelector("#defenseDamage")');
for(const width of [1280,1600,1920]){await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});for(const route of ['tools/defense','guide/systems/combat','updates']){await go(route);await layout(route+' '+width);}}
await go('tools/defense');
for(const [name,inputs,expected] of CASES){await ev('('+function(values){for(const [id,value] of Object.entries(values)){const el=document.getElementById(id);el.value=value;el.dispatchEvent(new Event('input',{bubbles:true}));}return true;}.toString()+')('+JSON.stringify(inputs)+')');const actual=await ev('Number(document.querySelector("#defenseDamage").textContent.replaceAll(",",""))');check(name,actual===expected,{actual,expected});if(name==='Sequential floor'){check('Stages show 3,2,1',await ev('[...document.querySelectorAll(".defense-stages b")].map(e=>e.textContent).join(",")==="3,2,1"'));await shot('defense-rounding',true);}}
await go('tools/enhance');check('Enhancement still works',await ev('document.querySelector("#toolResult tbody").rows.length===6'));
await go('tools/level');check('Level tool still works',await ev('!!document.querySelector("#toolResult .progress-track")'));
await go('guide/systems/combat');check('Combat order and rounding explained',await ev('document.querySelector("#page").textContent.includes("每层伤害再分别向下取整")'));
await go('updates');check('Version1.12.1 displayed',await ev('document.querySelector(".update-entry").textContent.includes("1.12.1")'));check('No queue panel on updates',await ev('!document.querySelector("#page [data-queue-status]")'));check('Statistics retained',await ev('!!document.querySelector("#page [data-site-stats]")'));
await go('');check('Home queue link retained',await ev('!!document.querySelector(".home-rail .queue-open")'));
for(const route of ['world/endless','world/uber','guide/monk/7','guide/knight/7','queue-monitor']){await go(route);await layout('Regression '+route);}
`;
s=s.slice(0,a)+main.replace('CASES',JSON.stringify(cases))+s.slice(b);
fs.writeFileSync(path.join(__dirname,'verify-defense-browser.cjs'),s);
