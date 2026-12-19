'use strict';
const fs=require('fs'),path=require('path');
let s=fs.readFileSync(path.join(__dirname,'test-planner-engine-parity-0178.cjs'),'utf8').replaceAll('game-update-0178-parity','game-update-0179-parity').replaceAll('game-update-20261215b','game-update-20261217');
s=s.replace("fs.writeFileSync(path.join(dir,'vectors.json')",`// Every new ultimate effect is tested with its own class and all compatible base skills.
for(const ch of d.charms.filter(x=>x.ult)){let s=C.blank(ch.cls||'knight');s.w=d.classes.find(c=>c.id===s.c).weapons[0];for(const a of Object.values(d.skills).filter(x=>x.cls===s.c&&x.id===x.src&&x.wt.includes(s.w))){const i=C.kinds.indexOf(a.kind);if(!s.sk[i])s.sk[i]={id:a.src,v:a.id,gl:20,sl:20};}s.ch[0]=ch.id;s.pet='ult_colossus';s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};s.calc={status:{tremor:11,burn:1,chill:1,poison:5},buffs:s.c==='assassin'?{combo:5}:s.c==='knight'?{resolve:5}:{}};vectors.push(C.normalize(d,s));}
for(const cls of d.classes){let s=C.blank(cls.id);s.w=cls.weapons[0];for(let n=1;n<=60;n++)s.cube.push(C.cubeDefault(d,s,n));const u=d.charms.find(x=>x.ult&&C.cubeCharmFits(d,s,60,x));s.cube[59]=C.cubeCharmRow(u);for(const a of Object.values(d.skills).filter(x=>x.cls===s.c&&x.id===x.src&&x.wt.includes(s.w))){const i=C.kinds.indexOf(a.kind);if(!s.sk[i])s.sk[i]={id:a.src,v:a.id,gl:20,sl:20};}s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};vectors.push(C.normalize(d,s));}
fs.writeFileSync(path.join(dir,'vectors.json')`);
fs.writeFileSync(path.join(__dirname,'test-planner-engine-parity-0179.cjs'),s);
let gd=fs.readFileSync(path.join(__dirname,'planner-engine-parity.gd'),'utf8');
gd=gd.replace('\t\t\to.recompute()','\t\t\to.recompute()\n\t\t\t# Native recompute drops skill-less form buffs; encounter tick restores them.\n\t\t\t# Match the planner fight snapshot before comparing casts.\n\t\t\to._ult_perma()\n\t\t\to.events.clear()');
fs.writeFileSync(path.join(__dirname,'planner-engine-parity-0179.gd'),gd);
s=s.replace("path.join(__dirname,'planner-engine-parity.gd')","path.join(__dirname,'planner-engine-parity-0179.gd')");
fs.writeFileSync(path.join(__dirname,'test-planner-engine-parity-0179.cjs'),s);
console.log('Prepared full native parity 179 suite');
