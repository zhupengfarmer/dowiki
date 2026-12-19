'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert'),root=path.resolve(__dirname,'../..'),out=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/damage-scaling-20261212'),b={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),b);const D=b.window.WIKI_DATA,P=require('../attributes/parsed-tables.json'),checks=[];
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)throw Error(name);}
const has=(source,sid,role='apply')=>D.statusLinks.some(r=>r.source===source&&r.status==='status:'+sid&&r.role===role);
for(const [rid,r]of Object.entries(D.reactions)){
 check('reaction output '+rid,!r.result||has(r.id,r.result));check('reaction consumes '+rid,has(r.id,r.precursor,'consume'));
 check('reaction page '+rid,fs.existsSync(path.join(out,D.entries[r.id].route,'index.html')));
 for(const [id,s]of Object.entries(P.skill_data.SKILLS))for(const field of ['hits','end','zend'])for(const h of s[field]||[])if(h.pm>0&&(s.cycle||[h.type||s.type]).some(t=>r.hitTypes.includes(t))&&r.result)check('conditional reaction source '+id+rid,has('skill:'+id,r.result)&&D.statusLinks.some(l=>l.source==='skill:'+id&&l.via===r.id&&l.requires==='status:'+r.precursor));
}
const groups=[['skill',P.skill_data.SKILLS],['support',P.skill_data.SUPPORTS],['node',P.kit_data.TALENTS],['status',P.kit_data.BUFFS],['unique',P.wiki_data.UNIQUES],['mythic',P.kon_data.ITEMS],['primal',P.divine_data.WEAPON],['bless',P.bless_data.BLESSINGS],['minion',P.minion_data.MINIONS]];
for(const [cat,tab]of groups)for(const [id,d]of Object.entries(tab)){
 const source=cat==='node'&&!D.entries[cat+':'+id]?'ascnode:'+id:cat+':'+id;if(!D.entries[source])continue;
 check('scaling profile '+source,!!D.entries[source].damageScaling);
 for(const r of d.rules||[])for(const a of r.do||[])if(['st','st_near','st_all','st_around','st_rand','buff'].includes(a[0]))check('rule state coverage '+source+a[1],has(source,a[1]));
 if(cat==='skill')for(const field of ['hits','end','zend'])for(const [i,h]of (d[field]||[]).entries()){
  for(const st of h.st||[])check('skill state coverage '+source+field+i+st[0],has(source,st[0]));
  for(const sid of Object.values(h.st_type||{}))check('skill elemental state '+source+sid,has(source,sid));
  if(h.gen)check('skill generated buff '+source+h.gen[0],has(source,h.gen[0]));
  check('hit damage component '+source+field+i,h.pm<=0||D.entries[source].damageScaling.components.some(c=>c.part===field+'.'+i&&c.route==='hit'));
 }
}
for(const cls of Object.keys(D.classes))check('class passive scaling '+cls,!!D.classes[cls].damageScaling);
const foreign=[];
for(const e of Object.values(D.entries)){
 check('entry file '+e.id,fs.existsSync(path.join(out,e.route,'index.html')));check('entry icon '+e.id,fs.existsSync(path.join(out,e.image)));
 if(!e.damageScaling)continue;
 const p=e.damageScaling;check('clean text '+e.id,!/undefined|NaN|\$\w|res:\/\//.test(JSON.stringify(p)));
 for(const c of p.components){check('known route '+e.id+c.route,!!D.damageScaling.routes[c.route]);for(const id of c.refs||[])check('component ref '+e.id+id,!!D.entries[id]);}
 for(const m of p.modifiers)for(const id of m.targets||[])check('modifier ref '+e.id+id,!!D.entries[id]);
 for(const text of [p.summary,p.note,...p.components.flatMap(c=>[c.title,c.base,c.trigger,...c.notes||[]]),...p.modifiers.flatMap(m=>[m.label,m.text])].filter(Boolean))for(const token of text.match(/[a-z][a-z0-9_]+/g)||[])foreign.push({token,source:e.id});
}
const js=fs.readFileSync(path.join(out,'site.js'),'utf8'),start=js.indexOf('function catalogClass('),end=js.indexOf('function updateCatalog(',start),ctx={D};vm.createContext(ctx);vm.runInContext(js.slice(start,end)+';this.matches=catalogClass;this.query=catalogQuery;',ctx);
const sigils=Object.values(D.entries).filter(e=>e.cat==='sigil');
for(const cls of Object.keys(D.classes))for(const slot of ['',...Object.keys(D.slots)])for(const rar of [0,3,4,5]){
 const scope=sigils.filter(e=>(!slot||e.slot===slot)&&(!rar||e.rar===rar)),expected=scope.filter(e=>!(e.classes?.length||e.class&&e.class!=='*')||(e.classes?.length?e.classes:[e.class]).includes(cls));
 check('profession universal slot quality '+cls+slot+rar,JSON.stringify(scope.filter(e=>ctx.matches(e,cls)).map(e=>e.id))===JSON.stringify(expected.map(e=>e.id)));
 check('profession exact text '+cls+slot+rar,scope.every(e=>ctx.query(e,D.classes[cls].name)===ctx.matches(e,cls)));
}
for(const id of ['l_mirrorplate','l_heartstone_cuirass','l_bramblehide','pk_heart_of_the_colossus'])check('monk universal chest '+id,ctx.matches(D.entries['sigil:'+id],'monk')&&D.entries['sigil:'+id].slot==='chest');
const canon=v=>Array.isArray(v)?v.map(canon):v&&typeof v==='object'?Object.fromEntries(Object.keys(v).sort().map(k=>[k,canon(v[k])])):v,rt=JSON.parse(fs.readFileSync(path.join(logs,'runtime-tables.json')));
for(const [key,expected]of [['skills',P.skill_data.SKILLS],['supports',P.skill_data.SUPPORTS],['talents',P.kit_data.TALENTS],['statuses',P.kit_data.STATUS],['buffs',P.kit_data.BUFFS],['reactions',P.kit_data.REACTIONS],['classKit',P.kit_data.CLASS_KIT],['uniques',P.wiki_data.UNIQUES],['mythics',P.kon_data.ITEMS],['primals',P.divine_data.WEAPON],['minions',P.minion_data.MINIONS],['blessings',P.bless_data.BLESSINGS]])check('original runtime data table '+key,JSON.stringify(canon(rt[key]))===JSON.stringify(canon(expected)));
fs.writeFileSync(path.join(logs,'text-review.json'),JSON.stringify(Object.entries(Object.groupBy(foreign,x=>x.token)).map(([token,rows])=>({token,count:rows.length,source:rows[0].source})),null,2));
const result={siteVersion:D.updates[0].siteVersion,gameVersion:D.version,total:checks.length,passed:checks.filter(c=>c.pass).length,entries:D.damageScaling.entryCount,components:D.damageScaling.componentCount,statusLinks:D.statusLinks.length,checks};fs.writeFileSync(path.join(logs,'content-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({...result,checks:undefined}));
