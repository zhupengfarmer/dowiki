'use strict';
const fs=require('fs'),assert=require('node:assert/strict'),C=require('./planner-core.js'),d=JSON.parse(fs.readFileSync('outputs/攻略站/planner-data.zh-CN.json')),en=JSON.parse(fs.readFileSync('outputs/攻略站/planner-data.en.json'));let tests=0;const check=(name,fn)=>{fn();tests++;};
(async()=>{
check('current version',()=>assert.equal(d.build,require('./game-version.cjs')));
for(const cls of d.classes)for(const lvl of [1,9,10,20,30,40,55,70])for(const w of d.ui.wtypes){const o=C.blank(cls.id);o.l=lvl;o.w=w;const bases=Object.values(d.skills).filter(x=>x.src===x.id&&x.wt.includes(w)&&x.lvl<=lvl);C.kinds.forEach((k,i)=>{const b=bases.find(x=>x.kind===k&&!o.sk.some(s=>s?.id===x.id));if(b)o.sk[i]={id:b.id,v:b.id,s:Object.values(d.supports).find(x=>x.for===b.id)?.id||''};});const s=C.normalize(d,o);check('valid skill slots',()=>s.sk.forEach((k,i)=>{if(!k)return;const b=d.skills[k.id];assert.equal(b.kind,C.kinds[i]);assert(b.lvl<=lvl);assert(b.wt.includes(w));if(k.s){assert.equal(d.supports[k.s].for,k.id);assert(d.supports[k.s].lvl<=lvl);}}));}
let s=C.blank();s.st=['titan','titan_juggernaut','huntress_deadeye','sage_arcanist'];
check('board slot gating',()=>assert.deepEqual(C.normalize(d,s).st,['titan','','','']));
for(const id of d.boards.titan.nodes.slice(0,6))for(let n=0;n<3;n++)s=C.changeNode(d,s,id,1);
check('main points open side slot',()=>{assert.equal(C.boardPoints(d,s,'titan'),15);assert(C.boardOpen(d,s,1));});
s.st[1]='titan_juggernaut';s=C.normalize(d,s);s.sp=['sp_titan_0','sp_titan_1'];s=C.normalize(d,s);
check('special points limit',()=>assert.equal(s.sp.length,1));
for(const id of d.boards.titan.nodes.slice(0,3))for(let n=0;n<3;n++)s=C.changeNode(d,s,id,-1);
check('remove prerequisites cascades',()=>{assert(C.spent(s)<15);assert.equal(s.st[1],'');assert.equal(s.sp.length,0);});
for(const cls of d.classes){let o=C.blank(cls.id);o.tp=Object.fromEntries(Object.values(d.talents).filter(t=>!t.special).map(t=>[t.id,9999]));o.st=['titan','titan_juggernaut','huntress_deadeye','sage_arcanist'];o.sp=Object.keys(d.talents);o.a=cls.asc[0];o.an=d.asc[o.a].nodes.map(n=>n.id);for(const lvl of [1,10,20,40,70]){o.l=lvl;let s=C.normalize(d,o);check('overspend normalization',()=>{assert(C.spent(s)<=lvl);assert(s.an.length<=d.ui.asc_lvl.filter(l=>lvl>=l).length);for(const id of s.an){const n=d.asc[s.a].nodes.find(n=>n.id===id);if(n.row>1)assert(d.asc[s.a].nodes.some(p=>p.row===n.row-1&&s.an.includes(p.id)));}assert(d.asc[s.a]?.nodes.filter(n=>n.row===4&&s.an.includes(n.id)).length<=1||!s.a);});}}
check('flat affix arithmetic',()=>assert.equal(C.rawValue(d,'main',70,1150),60));
check('percent affix arithmetic',()=>assert.equal(C.rawValue(d,'crit_bp',70,1150),500));
s=C.blank();check('enhancement whole-percent rounding',()=>assert.deepEqual(C.affixRange(d,s,['crit_bp',1],12),[800,800]));
check('potion excludes scaling',()=>{assert.deepEqual(C.affixRange(d,s,['potions',1],12),[1,1]);assert.deepEqual(C.affixRange(d,s,['potions',0],12),[2,2]);});
check('greater elemental rounding',()=>assert.deepEqual(C.affixRange(d,s,['edmg',0,'physical']),[14600,14600]));
s.g.weapon={t:'r',p:[['main',1],['critdmg_bp',0],['edmg',1,'physical']],s:[['xp_bp',5]],sg:'l_emberwake',gm:['ruby6','ruby6','ruby6','ruby6'],u:12,sh:1,k:''};s=C.normalize(d,s);
check('socket cap',()=>assert.equal(s.g.weapon.gm.length,3));
check('sum includes enhancement',()=>assert.deepEqual(C.totals(d,s).str,[93,96]));
const hostile=structuredClone(s);hostile.g.weapon.p=Array(30).fill(['main',0]);hostile.g.weapon.s=[['main',1],['not-real',0]];hostile.sk=[{id:'k_hew',v:'r_split',s:'sp_a_coup_ruin'},null,{id:'k_banner',v:'k_banner',s:''},{id:'k_banner',v:'k_banner',s:''}];const clean=C.normalize(d,hostile);
check('hostile duplicate affixes rejected',()=>{assert.equal(clean.g.weapon.p.length,1);assert.equal(clean.g.weapon.s.length,0);});
check('invalid variants and supports removed',()=>{assert.equal(clean.sk[0].v,'k_hew');assert.equal(clean.sk[0].s,'');assert.equal(clean.sk[3],null);});
const code=await C.encode(s),roundTrip=await C.decode(d,code);
check('DK1 round trip',()=>assert.deepEqual(roundTrip,s));
check('share URL accepted',async()=>{});assert.deepEqual(await C.decode(d,'https://example.test/planner/#build='+code),s);
check('cross language code parity',()=>assert.deepEqual(C.normalize(en,s),s));
for(const invalid of ['bogus','DK1-','DK1-!@#','DK1-'+ 'a'.repeat(31000)]){let ok=false;try{await C.decode(d,invalid);}catch{ok=true;}check('invalid import',()=>assert(ok));}
function parity(a,b,p=''){if(typeof a==='number'||typeof a==='boolean'||a===null){assert.equal(a,b,p);return;}if(Array.isArray(a)){assert.equal(a.length,b.length,p);a.forEach((x,i)=>parity(x,b[i],p+'.'+i));}else if(a&&typeof a==='object')for(const [k,v]of Object.entries(a)){assert(Object.hasOwn(b,k),p+'.'+k);parity(v,b[k],p+'.'+k);}}
check('bilingual numeric parity',()=>parity(d,en));
check('all images and wiki links resolve',()=>{const visit=v=>{if(!v||typeof v!=='object')return;if(v.image)assert(fs.existsSync('outputs/攻略站/'+v.image),v.image);if(v.route)assert(fs.existsSync('outputs/攻略站/'+v.route+'/index.html'),v.route);Object.values(v).forEach(visit);};visit(d);});
const report={tests,passed:true,version:d.build,codeCharacters:code.length};fs.writeFileSync('work/logs/planner/core-tests.json',JSON.stringify(report,null,2));console.log(report);
})().catch(e=>{console.error(e);process.exitCode=1;});
