'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');
const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/game-update-20261215b');
const {readAll}=require('./split-bootstrap-1191.cjs'),apply=require('./damage-scaling-data.cjs');
const base=path.join(root,'work/reproduction/baseline-0.53.177');
const w=readAll(path.join(base,'outputs/攻略站')),D=w.WIKI_DATA;
const old=JSON.parse(fs.readFileSync(path.join(base,'work/attributes/parsed-tables.json'))),fresh=JSON.parse(fs.readFileSync(path.join(log,'doomcaller-parsed.json'))),M=JSON.parse(fs.readFileSync(path.join(log,'bilingual-content-0178.json'))),checks=[];
const check=(name,pass)=>{checks.push({name,pass:!!pass});assert(pass,name);};
// Keep a bounded old-data regression before materialising all new tables in the fixture.
const before=apply(structuredClone(D),old);check('previous game operations remain fully classified',before.unknown.length===0);
const P={...old,...fresh};
for(const [cat,table]of [['skill',P.skill_data.SKILLS],['support',P.skill_data.SUPPORTS],['status',{...P.kit_data.STATUS,...P.kit_data.BUFFS}],['node',P.kit_data.TALENTS],['asc',P.kit_data.ASCENDANCIES],['unique',P.wiki_data.UNIQUES],['primal',P.divine_data.WEAPON],['bless',P.bless_data.BLESSINGS],['sigil',P.sigil_data.SIGILS]])for(const [key,d]of Object.entries(table)){const category=cat==='node'&&key.startsWith('as_')?'ascnode':cat,id=category+':'+key;if(!D.entries[id])D.entries[id]={id,key,cat:category,name:M[d.name]||d.name||key,related:[]};}
D.classes.doomcaller={id:'doomcaller',name:'末日唤者（Doomcaller）'};
const result=apply(D,P);check('all new and old operations classified',result.unknown.length===0);
for(const [id,c]of Object.entries(result.compiled)){
 check('clean profile '+id,!/undefined|NaN|待核对|\$\w/.test(JSON.stringify(c)));
 for(const comp of c.components){check('known route '+id+' '+comp.route,!!D.damageScaling.routes[comp.route]);for(const ref of comp.refs||[])check('component ref '+id+' '+ref,!!D.entries[ref]);}
 for(const mod of c.modifiers)for(const ref of mod.targets||[])check('modifier ref '+id+' '+ref,!!D.entries[ref]);
}
for(const id of ['status:aura_ember','status:aura_torment','status:aura_dread']){check('aura pulse '+id,result.compiled[id].components.some(c=>c.route==='aura'&&c.title.endsWith('周期伤害')));check('aura release '+id,result.compiled[id].components.some(c=>c.route==='aura'&&c.title.endsWith('狂热释放')));}
check('judgment pulse',result.compiled['status:dragonform'].components.some(c=>c.route==='aura'));
check('retort stays proc',result.compiled['ascnode:as_emberlord_0'].components.every(c=>c.route==='proc'));
check('bulwark retaliation stays proc',result.compiled['class:doomcaller'].components.some(c=>c.route==='proc'&&c.title.includes('近战反击')));
check('iron penance missing damage field explained',/尚无对应实装/.test(result.compiled['primal:dv_dc_iron'].note));
check('aura conditions render',/光环/.test(require('./game-condition.cjs')('h:aura:ember',D,P)));
const report={gameVersion:'0.53.178',passed:checks.length,total:checks.length,unknown:result.unknown,sourceCount:result.sourceCount,componentCount:D.damageScaling.componentCount,checks};
fs.writeFileSync(path.join(log,'doomcaller-content-validation.json'),JSON.stringify(report,null,2));
console.log({passed:checks.length,sourceCount:result.sourceCount,componentCount:D.damageScaling.componentCount});
