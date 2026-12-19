'use strict';
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站');
function edit(file,fn){const p=path.join(root,file),s=fs.readFileSync(p,'utf8'),t=fn(s);fs.writeFileSync(p,t);}
function replace(s,a,b){if(!s.includes(a))throw Error('Missing anchor: '+a);return s.replace(a,b);}
edit('work/portal/planner.js',s=>{
 s=replace(s,"out+='<div class=\"pl-inline-fields\"><label>'+L('强化等级'","if(!['ring','necklace'].includes(b))out+='<label>'+L('装备原职业','Original item class')+select('gear-origin',d.classes.map(c=>[c.id,c.name]),g.oc||s.c)+'</label>'+note(L('打造元素池合并当前角色与装备原职业；主属性按当前角色生成。','Crafted damage types combine your class and the original item class. Crafted primary attributes use your current class.'));\n out+='<div class=\"pl-inline-fields\"><label>'+L('强化等级'");
 s=s.replaceAll("cls().dmg.map(t=>[t,d.ui.elem[t]]),a[2]","C.gearDamageTypes(d,s,g).map(t=>[t,d.ui.elem[t]]),a[2]");
 s=replace(s,"key==='edmg'?cls().dmg.some(t=>","key==='edmg'?C.gearDamageTypes(d,s,g).some(t=>");
 s=replace(s,"['gear-type','upgrade','add-affix','tier','element','gem']","['gear-type','gear-origin','upgrade','add-affix','tier','element','gem']");
 s=replace(s,"if(key==='upgrade')g.u=+value;","if(key==='gear-origin'){if(value===s.c)delete g.oc;else g.oc=value;}\n  if(key==='upgrade')g.u=+value;");
 s=replace(s,"affix.push(cls().dmg.find(t=>!arr.some(a=>a[0]===value&&a[2]===t))||cls().dmg[0])","affix.push(C.gearDamageTypes(d,s,g).find(t=>!arr.some(a=>a[0]===value&&a[2]===t))||cls().dmg[0])");
 return s;
});
edit('work/portal/planner-engine.gd',s=>replace(s,'"cls":str(b.c),"q":0','"cls":str(g.get("oc",b.c)),"q":0'));
for(const name of ['planner.js','planner-core.js','support-widget.js','support-widget.css']){
 if(name==='support-widget.js')edit('work/portal/'+name,s=>s.replaceAll('1.22.1','1.23.0').replace('width="512" height="545"','width="279" height="278"'));
 for(const locale of ['','en'])fs.copyFileSync(path.join(__dirname,name),path.join(site,locale,name));
}
for(const locale of ['','en'])edit(path.relative(root,path.join(site,locale,'site.js')),s=>s.replaceAll('support-widget.js?v=1.22.1','support-widget.js?v=1.23.0'));
// Keep the checked source in sync with the shipped hook.
const source=path.join(__dirname,'site.js');if(fs.existsSync(source))edit('work/portal/site.js',s=>s.replaceAll('support-widget.js?v=1.22.1','support-widget.js?v=1.23.0'));
for(const name of ['check-update','test-bootstrap','test-bootstrap-sweep','test-planner-update','finalize']){
 let s=fs.readFileSync(path.join(__dirname,name+'-0179.cjs'),'utf8').replaceAll('game-update-20261217','game-update-20261218').replaceAll('0.53.178','__BASE__').replaceAll('0.53.179','0.53.180').replaceAll('__BASE__','0.53.179').replaceAll('1.22.0','1.23.0').replaceAll('0179','0180').replaceAll('planner179','planner180');
 fs.writeFileSync(path.join(__dirname,name+'-0180.cjs'),s);
}
for(const locale of ['','en']){
 const p=path.join(site,locale,'guide/systems/version-0180/index.html');
 edit(path.relative(root,p),s=>s.replace(/<meta name="description" content="[^"]*"/, '<meta name="description" content="'+(locale?'Dungekon 0.53.180: Endless damage, barriers, leech, Doomcaller auras and crafting changes.':'Dungekon 0.53.180 更新：无尽伤害、护盾、吸血、唤灾者光环与打造元素池调整。')+'"'));
}
console.log('Prepared planner crafting, donation note and release checks for 1.23.0');
