'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert/strict'),crypto=require('crypto'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),log=path.join(root,'work/logs/game-update-20261214');
function load(dir){const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(dir,'data.js'),'utf8'),b);for(const n of b.window.WIKI_CHUNK_NAMES)vm.runInNewContext(fs.readFileSync(path.join(dir,'data-'+n+'.js'),'utf8'),b);return b.window;}
const w=load(site),old=load(path.join(root,'work/reproduction/baseline-0.53.174/outputs/攻略站')),D=w.WIKI_DATA,E=D.entries,C=w.WIKI_CHUNKS,P=require('../attributes/parsed-tables.json');let checks=0;function check(v,s){assert(v,s);checks++;}
check(D.version==='0.53.175'&&D.updates[0].siteVersion==='1.18.0','Versions');
for(const e of Object.values(old.WIKI_DATA.entries)){check(E[e.id]?.route===e.route,'Entry preserved '+e.id);check(fs.existsSync(path.join(site,e.route,'index.html')),'Page exists '+e.id);}
for(const u of old.WIKI_DATA.updates)check(JSON.stringify(D.updates.find(x=>x.id===u.id))===JSON.stringify(u),'Historical log preserved '+u.id);
check(E['stat:dr_bp'].cap===65,'DR cap');for(const type of P.defs.DMG_TYPES)check(E['stat:res_'+type+'_bp'].cap===70,'Resistance cap '+type);
check(E['mythic:first_step'].desc.includes('20 秒'),'First Step');for(const id of ['m_blink','m_blink_fir','m_blink_poi','k_stand'])check(E['skill:'+id].mechanicsNotes.some(x=>x[1].includes('40%')),'Protective skill '+id);
check(E['skill:el_orbs'].mechanicsNotes.some(x=>x[1].includes('八颗')),'Orbit');for(const g of Object.values(C.guides.guides)){check(g.gameVersion===D.version,'Guide version');for(const p of g.phases)check(p.steps.some(x=>x.includes('65%')),'Guide survival advice');}
check(!JSON.stringify(C.guides).includes('一般减伤上限 85%'),'No obsolete DR guide advice');
const core=fs.readFileSync(path.join(site,'site.js'),'utf8'),a=core.indexOf('function calculateDefenseDamage('),z=core.indexOf('function defenseResultHtml(',a),ctx={};vm.runInNewContext(core.slice(a,z),ctx);
for(const [res,dr,expected]of [[2000,2500,3000],[5000,5000,1366],[7000,6500,980],[6500,8500,1026],[7000,8500,980],[10000,10000,980]])check(ctx.calculateDefenseDamage({rawDamage:10000,defense:3500,attackerLevel:70,resistanceBp:res,generalDrBp:dr}).damage===expected,'Defense tool '+res+'/'+dr);
check(ctx.calculateDefenseDamage({rawDamage:3000,preBp:3000,defense:3500,attackerLevel:70,resistanceBp:7000,generalDrBp:6500}).damage===783,'Defense pre-mitigation rounding');
for(const locale of ['zh-CN','en']){const p=JSON.parse(fs.readFileSync(path.join(site,'planner-data.'+locale+'.json')));check(p.build===D.version,'Planner version');check(p.skills.el_orbs.strikes_all===true,'Planner Orbit');}
const proof=require('../logs/game-update-20261214/source-provenance.json');check(proof.verified.length===27,'Verified 27 scripts');check(crypto.createHash('sha256').update(fs.readFileSync('F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck')).digest('hex')===proof.installedPackageSha256,'Installed PCK proof');
const summary={pass:true,checks,gameVersion:D.version,siteVersion:D.updates[0].siteVersion};fs.writeFileSync(path.join(log,'content-validation.json'),JSON.stringify(summary,null,2));console.log(summary);
