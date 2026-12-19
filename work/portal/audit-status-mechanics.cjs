'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/status-audit-20261212');fs.mkdirSync(logs,{recursive:true});
const idx=require('../../outputs/pck-index.json'),pack=fs.readFileSync(idx.input),hash=(b,alg='sha256')=>crypto.createHash(alg).update(b).digest('hex');
const recovered=path.join(root,'work/reproduction/status-audit-0171');
const verified=[],differences=[];for(const e of idx.entries.filter(e=>/^core\/.*\.gdc$/.test(e.path))){const current=pack.subarray(e.offset,e.offset+e.size),original=fs.readFileSync(path.join(recovered,'.autoconverted',e.path)),name=e.path.replace(/\.gdc$/,'.gd'),fresh=fs.readFileSync(path.join(recovered,name)),canonical=fs.readFileSync(path.join(root,'outputs/recovered',name));if(hash(current,'md5')!==e.md5||hash(original,'md5')!==e.md5)throw Error('Installed source correspondence failed: '+e.path);if(hash(fresh)!==hash(canonical))differences.push({path:name,fresh:hash(fresh),canonical:hash(canonical),sameNonWhitespace:fresh.toString().replace(/\s/g,'')===canonical.toString().replace(/\s/g,'')});verified.push({path:e.path,bytecode:hash(current),recovered:hash(fresh)});}
fs.writeFileSync(path.join(logs,'recovery-correspondence.json'),JSON.stringify({verified,differences},null,2));
if(differences.some(d=>!d.sameNonWhitespace))throw Error('Freshly recovered code differs: '+JSON.stringify(differences));
const P=require('../attributes/parsed-tables.json'),b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),b);const D=b.window.WIKI_DATA,E=D.entries;
const expected=new Map(),details=[];function add(source,sid,path,kind){if(!E[source]&&!source.startsWith('class:'))return;const key=source+'|status:'+sid;if(!expected.has(key))expected.set(key,[]);expected.get(key).push({path,kind});}
const tabs=[['skill',P.skill_data.SKILLS],['node',P.kit_data.TALENTS],['ascnode',P.kit_data.TALENTS],['asc',P.kit_data.ASCENDANCIES],['unique',P.wiki_data.UNIQUES],['mythic',P.kon_data.ITEMS],['primal',P.divine_data.WEAPON],['bless',P.bless_data.BLESSINGS],['minion',P.minion_data.MINIONS],['status',P.kit_data.BUFFS],['class',P.kit_data.CLASS_KIT],['support',P.skill_data.SUPPORTS]];
const actions=[];for(const [cat,tab]of tabs)for(const [id,d]of Object.entries(tab)){const source=cat+':'+id;if(!E[source]&&cat!=='class')continue;
 for(const [ri,r]of (d.rules||[]).entries())for(const [ai,a]of r.do.entries())if(['st','st_near','st_all','st_around','st_rand','buff','buff_rand'].includes(a[0])){
  for(const sid of a[0]==='buff_rand'?a.slice(1):[a[1]])add(source,sid,'rules.'+ri+'.do.'+ai,'action');
  if(a[0].startsWith('st'))actions.push({source,cat,id,ri,ai,action:a,tok:d.tok||{},rule:r});
 }
 if(cat==='skill'){
  for(const [hi,h]of (d.hits||[]).entries()){
   for(const st of h.st||[])add(source,st[0],'hits.'+hi+'.st','hit');
   for(const [type,sid]of Object.entries(h.st_type||{}))add(source,sid,'hits.'+hi+'.st_type.'+type,'element');
   if(h.gen)add(source,h.gen[0],'hits.'+hi+'.gen','gain');
  }
  for(const buff of d.buffs||[])add(source,Array.isArray(buff)?buff[0]:buff,'buffs','cast');
 }
 if(cat==='status')for(const k of ['pulse','burst'])if(d[k]?.st)add(source,d[k].st,k+'.st',k);
 if(cat==='status'&&d.st)add(source,d.st,'st','counter');
}
for(const [sid,d]of Object.entries(P.kit_data.STATUS)){
 for(const [type,rid]of Object.entries(d.react||{})){const r=P.kit_data.REACTIONS[rid];if(r?.st)add('status:'+sid,r.st,'react.'+type,'reaction');}
 if(d.full?.st)add('status:'+sid,d.full.st,'full.st','full');
}
for(const [id,d]of Object.entries(P.desk_data.EABIL)){for(const a of d.fx||[])if(a[0]==='st')add('ability:'+id,a[1],'fx','enemy');if(d.self)add('ability:'+id,d.self,'self','enemy-self');}
// Follow explicit buff acquisition -> burst/pulse, without treating unrelated prose as an application.
const acquired=[...expected.keys()];for(const key of acquired){const [source,target]=key.split('|'),d=P.kit_data.BUFFS[target.slice(7)];if(!d)continue;for(const k of ['pulse','burst'])if(d[k]?.st)add(source,d[k].st,'via '+target+'.'+k,'indirect');}
for(const [id,d]of Object.entries(P.sigil_data.SIGILS)){const [cat,key]=d.fx.split(':'),target=({u:'unique',k:'mythic',w:'primal',d:'primal'}[cat]||'primal')+':'+key;for(const pair of [...expected.keys()].filter(k=>k.startsWith(target+'|')))add('sigil:'+id,pair.split('|')[1].slice(7),'fx '+d.fx,'inherited');}
const indexed=new Set(D.statusLinks.filter(r=>r.role==='apply').map(r=>r.source+'|'+r.status));const missing=[...expected.keys()].filter(k=>!indexed.has(k)),extra=[...indexed].filter(k=>!expected.has(k));
const conditionStates=Object.fromEntries(D.conditions.filter(c=>c.statuses).map(c=>[c.key,c.statuses.map(id=>({id,name:E[id].name,kind:P.kit_data.STATUS[id.slice(7)]?.kind,sources:[...expected.keys()].filter(k=>k.endsWith('|'+id)).map(k=>k.split('|')[0])}))]));
const report={gameVersion:D.version,siteVersion:D.updates[0].siteVersion,installedPackageSha256:hash(pack),verifiedCoreScripts:verified.length,verified,expectedApplyPairs:expected.size,indexedApplyPairs:indexed.size,missing,extra,conditionStates,limitations:['Static source pairs establish available mechanisms, not guaranteed uptime or a valid equipped combination. Chance, event, selector, range, nth/per counters, equipment requirements and boss tenacity still apply.']};
fs.writeFileSync(path.join(logs,'source-audit.json'),JSON.stringify(report,null,2));fs.writeFileSync(path.join(logs,'runtime-source-actions.json'),JSON.stringify(actions));
const runtime=path.join(root,'work/tests/status-audit-20261212');fs.mkdirSync(path.join(runtime,'core'),{recursive:true});for(const name of fs.readdirSync(path.join(root,'outputs/recovered/core')).filter(n=>n.endsWith('.gd')))fs.copyFileSync(path.join(root,'outputs/recovered/core',name),path.join(runtime,'core',name));
fs.mkdirSync(path.join(runtime,'game'),{recursive:true});fs.copyFileSync(path.join(root,'outputs/recovered/game/i18n.gd'),path.join(runtime,'game/i18n.gd'));
fs.copyFileSync(path.join(__dirname,'status-runtime-test.gd'),path.join(runtime,'test.gd'));fs.copyFileSync(path.join(logs,'runtime-source-actions.json'),path.join(runtime,'actions.json'));
fs.writeFileSync(path.join(runtime,'project.godot'),'config_version=5\n[application]\nconfig/name="Isolated status audit"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="StatusAudit20261212"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
console.log(JSON.stringify({verifiedCoreScripts:verified.length,expected:expected.size,indexed:indexed.size,missing,extra,runtimeActions:actions.length}));if(missing.length||extra.length)process.exitCode=1;
