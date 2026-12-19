'use strict';
const fs=require('fs'),assert=require('node:assert/strict'),C=require('./planner-core.js'),d=require('../../outputs/攻略站/planner-data.zh-CN.json');let checks=0;const check=(name,fn)=>{fn();checks++;};
(async()=>{
let s=C.blank('monk');
check('powder hidden for knuckles',()=>assert(!C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id==='p_powder'))));
check('monk weapon shown',()=>assert(C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id==='l_stonefist_wraps'))));
check('cross-build binding remains available',()=>assert(C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id==='p_powder'),true)));
s.w='bow';check('cross-class bow shows powder',()=>assert(C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id==='p_powder'))));
check('knuckle-specific suggestions gone for bow',()=>assert(!C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id==='l_stonefist_wraps'))));
check('class armor still shown with alternate weapon',()=>assert(C.sigilFits(d,s,'helm',d.sigils.find(x=>x.id==='l_topknot_of_stillness'))));
check('weapon-owner armor shown with alternate weapon',()=>assert(C.sigilFits(d,s,'chest',d.sigils.find(x=>x.id==='l_strawmans_coat'))));
check('universal armor shown',()=>assert(C.sigilFits(d,s,'boots',d.sigils.find(x=>x.id==='l_trailblazers'))));
check('second ring uses ring slot',()=>assert(C.sigilFits(d,s,'ring2',d.sigils.find(x=>x.id==='l_loop_of_echoes'))));
s.w='staff';check('shared staff includes mage and elementalist',()=>{for(const id of ['l_prism_of_seasons','l_el_cinderwand'])assert(C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id===id)));});
const owners={sword:['knight'],greatsword:['knight'],mace:['knight'],spear:['knight'],bow:['ranger'],dagger:['assassin'],knuckle:['monk'],staff:['mage','elementalist'],wand:['mage','elementalist']};
for(const w of d.ui.wtypes){s.w=w;check('weapon matrix '+w,()=>assert.deepEqual(d.sigils.filter(x=>C.sigilFits(d,s,'weapon',x)).map(x=>x.id),d.sigils.filter(x=>x.slot==='weapon'&&x.min<=70&&(!x.cls.length||x.cls.some(c=>owners[w].includes(c)))).map(x=>x.id)));}
s=C.blank('monk');s.l=9;check('level filtered',()=>assert(!C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id==='l_stonefist_wraps'))));
s.l=70;s.g.weapon={t:'k'};check('fixed items cannot bind',()=>assert(!C.sigilFits(d,s,'weapon',d.sigils.find(x=>x.id==='p_powder'),true)));
s=C.blank('monk');s.g.weapon={t:'r',p:[],s:[],gm:[],sg:'p_powder'};s=C.normalize(d,s);check('legal cross-class sigil survives normalize',()=>assert.equal(s.g.weapon.sg,'p_powder'));
const imported=await C.decode(d,await C.encode(s));check('legal cross-class sigil survives code import',()=>assert.equal(imported.g.weapon.sg,'p_powder'));
s.g.weapon.sg='l_trailblazers';check('wrong slot rejected on import',()=>assert.equal(C.normalize(d,s).g.weapon.sg,''));
for(const [level,points]of [[1,0],[9,0],[10,0],[19,0],[20,1],[29,1],[30,2],[39,2],[40,3],[54,3],[55,4],[69,4],[70,5]]){s=C.blank('monk');s.l=level;s.a='earthshaker';check('asc points at '+level,()=>assert.equal(C.ascPoints(d,s),points));check('root at '+level,()=>assert.equal(C.normalize(d,s).a,level>=10?'earthshaker':''));}
for(const a of Object.values(d.asc)){
 const id=row=>a.nodes.filter(n=>n.row===row).map(n=>n.id);s=C.blank(a.cls);s.a=a.id;s.an=id(1);
 check(a.id+' row 1 both sides',()=>assert.equal(C.normalize(d,s).an.length,2));
 s.an=[id(1)[1],...id(2)];check(a.id+' row 2 both sides cross-branch',()=>assert.equal(C.normalize(d,s).an.length,3));
 s.an=[id(1)[0],id(2)[1],...id(3)];check(a.id+' row 3 both sides',()=>assert.equal(C.normalize(d,s).an.length,4));
 s.an=[id(1)[0],id(2)[1],id(3)[0],...id(4)];check(a.id+' only final row exclusive',()=>assert.equal(C.normalize(d,s).an.filter(x=>id(4).includes(x)).length,1));
 s.an=[id(1)[0],id(2)[1],...id(3),id(4)[0]];s=C.normalize(d,s);check(a.id+' budget cannot evict allocation',()=>{assert.equal(s.an.length,5);assert(!C.canAscAdd(d,s,id(1)[1]));});
 s.an=s.an.filter(x=>x!==id(2)[1]);check(a.id+' remove only predecessor cascades',()=>assert.deepEqual(C.normalize(d,s).an,[id(1)[0]]));
}
const report={version:'1.14.1',checks,passed:true};fs.writeFileSync('work/logs/planner/fix-rules.json',JSON.stringify(report,null,2));console.log(report);
})().catch(e=>{console.error(e);process.exitCode=1;});
