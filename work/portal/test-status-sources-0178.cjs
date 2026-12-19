const fs=require('fs'),path=require('path'),assert=require('assert');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261215b');
const p=JSON.parse(fs.readFileSync(path.join(root,'work/attributes/parsed-tables.json')));
const D=JSON.parse(JSON.stringify(require('./split-bootstrap-1191.cjs').readAll(path.join(root,'outputs/攻略站')).WIKI_DATA));
D.classes.doomcaller={name:'Doomcaller',image:'assets/test.png'};
const groups={skill:p.skill_data.SKILLS,support:p.skill_data.SUPPORTS,node:p.kit_data.TALENTS,ascnode:p.kit_data.TALENTS,asc:p.kit_data.ASCENDANCIES,unique:p.wiki_data.UNIQUES,mythic:p.kon_data.ITEMS,primal:p.divine_data.WEAPON,bless:p.bless_data.BLESSINGS,minion:p.minion_data.MINIONS,sigil:p.sigil_data.SIGILS,status:{...p.kit_data.STATUS,...p.kit_data.BUFFS,...p.desk_data.ESTATUS}};
for(const [cat,tab]of Object.entries(groups))for(const[k,d]of Object.entries(tab)){const id=cat+':'+k;if(!D.entries[id])D.entries[id]={id,key:k,cat,name:d.name||k,class:d.cls||d.fam||'',route:cat+'/'+k,image:'assets/test.png'};}
for(const[k,a]of Object.entries(p.kit_data.WYRM_AURAS))D.entries['aura:'+k]={id:'aura:'+k,key:k,cat:'aura',name:a.name,class:'doomcaller',route:'aura/'+k,image:'assets/test.png'};
require('./status-data.cjs')(D,p,root);
let checks=0;const results=[];
function check(name,ok){checks++;results.push({name,pass:!!ok});assert(ok,name);}
const has=(source,status,role)=>D.statusLinks.some(r=>r.source===source&&r.status==='status:'+status&&r.role===role);
const newer=Object.keys(p.kit_data.BUFFS).filter(k=>k.startsWith('aura_')||k.startsWith('wb_')||['glow','dragonform','dc_torc'].includes(k));
for(const sid of newer){check('New state has actual source '+sid,D.statusLinks.some(r=>r.status==='status:'+sid&&r.role==='apply'));check('No unknown-source fallback '+sid,!D.entries['status:'+sid].statusFacts.some(t=>t.includes('尚未列出独立施加方式')));}
check('Class creates actual Zeal',has('class:doomcaller','glow','apply'));
check('Class consumes Zeal on switch',has('class:doomcaller','glow','consume'));
for(const [ak,a]of Object.entries(p.kit_data.WYRM_AURAS)){
 check('Aura activation '+ak,has('aura:'+ak,a.buff,'apply'));
 check('Class activation '+ak,has('class:doomcaller',a.buff,'apply'));
 check('Judgment activates equipped aura '+ak,has('status:dragonform',a.buff,'benefit'));
}
for(const s of ['burn','bleed','dazed','wb_scaleguard']){
 check('Echo releases '+s,has('unique:dc_doombringer',s,'apply'));
 check('Unleash releases '+s,has('skill:wb_vow',s,'apply'));
}
check('Echo preserves Zeal',!has('unique:dc_doombringer','glow','consume'));
check('Echo needs actual Zeal',has('unique:dc_doombringer','glow','benefit'));
check('Unleash consumes actual Zeal',has('skill:wb_vow','glow','consume'));
check('Unleash grants Vow',has('skill:wb_vow','wb_vow','apply'));
check('Unleash has real3Zeal gate',D.statusLinks.some(r=>r.source==='skill:wb_vow'&&r.status==='status:glow'&&r.role==='benefit'&&r.note.includes('至少 3 层实际资源')));
check('Retort applies Dread Sunder',has('ascnode:as_emberlord_0','sunder','apply'));
for(const sid of ['burn','bleed','dazed'])check('Retort cannot copy release '+sid,!has('ascnode:as_emberlord_0',sid,'apply'));
check('Judgment skill burns via buff',has('skill:wb_form','burn','apply'));
check('Judgment buff supports full effective Zeal',has('status:dragonform','glow','benefit'));
check('Judgment does not create actual Zeal',!has('status:dragonform','glow','apply'));
for(const id of ['wt_twin','as_bloodwyrm_3'])check('Switch-start Zeal '+id,has('node:'+id,'glow','apply'));
check('Charm switch retention',has('bless:dc_rite_charm','glow','apply'));
check('Fast Zeal enhancement',has('ascnode:as_emberlord_5','glow','enhance'));
check('Shed shield',has('ascnode:as_scaleguard_3','wb_scaleguard','apply'));
check('Eternal Judgment duration',has('primal:dv_dc_eternal','dragonform','enhance'));
check('Unequipped choir Dread pulse',has('bless:dc_choir_charm','sunder','apply'));
check('Inactive equipped pulse',has('primal:dv_dc_six','sunder','apply'));
check('Vigil double pulse',has('unique:dc_vigil_robe','sunder','apply'));
check('Gravebell actual triggered skill Daze',has('unique:dc_gravebell','dazed','apply'));
check('Ashwalkers actual triggered ground Burns',has('unique:dc_ashwalkers','burn','apply'));
check('Chain Girdle triggered Chains Daze',has('unique:dc_chain_girdle','dazed','apply'));
for(const[id,d]of Object.entries(p.skill_data.SUPPORTS))for(const m of d.mods||[]){if(m[0]==='glowcast')check('Support generates Zeal '+id,has('support:'+id,'glow','apply'));if(m[0]==='castguard')check('Support generates shield '+id,has('support:'+id,'wb_castguard','apply'));}
for(const[id,d]of Object.entries(p.sigil_data.SIGILS)){const [cat,key]=d.fx.split(':'),target=({u:'unique',k:'mythic',w:'primal',d:'primal'}[cat]||'primal')+':'+key;if(!key.startsWith('dc_')&&!key.startsWith('dv_dc_'))continue;for(const r of D.statusLinks.filter(r=>r.source===target))check('Sigil inherits '+id+'/'+r.status+'/'+r.role,has('sigil:'+id,r.status.slice(7),r.role));}
// Exercise the runtime's separately gated pulse.st5 field without inventing it on live data.
const q=JSON.parse(JSON.stringify(p)),F=JSON.parse(JSON.stringify(D));q.kit_data.BUFFS.aura_dread.pulse.st5='dazed';require('./status-data.cjs')(F,q,root);
check('st5 direct pulse source',F.statusLinks.some(r=>r.source==='status:aura_dread'&&r.status==='status:dazed'&&r.role==='apply'&&r.note.includes('至少 5')));
check('st5 propagated aura source',F.statusLinks.some(r=>r.source==='aura:dread'&&r.status==='status:dazed'&&r.role==='apply'&&r.note.includes('至少 5')));
check('st5 not added to retort path',!F.statusLinks.some(r=>r.source==='ascnode:as_emberlord_0'&&r.status==='status:dazed'&&r.role==='apply'));
const report={pass:true,checks,results,newStatuses:newer,newSourceCount:new Set(D.statusLinks.filter(r=>/aura_|glow|dragonform|wb_|dc_torc/.test(r.status)).map(r=>r.source)).size,totalLinks:D.statusLinks.length};
fs.writeFileSync(path.join(log,'status-sources-validation.json'),JSON.stringify(report,null,2));
fs.writeFileSync(path.join(log,'status-sources-new-notes.json'),JSON.stringify([...new Set(D.statusLinks.filter(r=>/aura_|glow|dragonform|wb_|dc_torc/.test(r.status)||/glow|狂热|光环|审判/.test(r.note)).map(r=>r.note))],null,2));
console.log({pass:true,checks,totalLinks:D.statusLinks.length,newStatuses:newer.length});
