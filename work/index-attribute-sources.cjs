const fs=require('fs'),path=require('path');
const {parseFile}=require('./gd-literals.cjs');
const root=path.resolve(__dirname,'..'),src=path.join(root,'outputs/recovered');
const names=['defs','items','desk_data','forge_data','gem_data','star_data','kon_data','bless_data','life_data','minion_data','divine_data','sigil_data','kit_data','skill_data','wiki_data','shop_data','comp_data'];
const tables={},issues=[],sources=[],effects=[],parsedFiles={};
for(const name of names){const parsed=parseFile(path.join(src,'core/'+name+'.gd'));tables[name]=parsed.constants;parsedFiles[name]=parsed;issues.push(...parsed.errors.map(x=>({file:'core/'+name+'.gd',...x})));}
const referencedEffects={};for(const [id,s]of Object.entries(tables.sigil_data.SIGILS)){(referencedEffects[s.fx]??=[]).push(id);}
const conditionalConsumers=new Set(['dmg_all_bp','aspd_bp','dodge_bp','manaregen','crit_bp','critdmg_bp','dr_bp',...['physical','fire','cold','lightning','poison','arcane'].map(t=>'dmg_'+t+'_bp')]);
for(const name of names){const p='core/'+name+'.gd',parsed=parsedFiles[name];
 function reach(subpath,kind){const [table,id]=subpath;
  if(name==='kon_data')return kind==='sec'?{status:'legacy-body-only',note:'旧Kon本体sec；纹章特效不继承sec'}:{status:referencedEffects['k:'+id]?'referenced-by-current-sigil':'data-defined',sigils:referencedEffects['k:'+id]||[]};
  if(name==='wiki_data'&&table==='UNIQUES')return {status:referencedEffects['u:'+id]?'referenced-by-current-sigil':'data-defined',sigils:referencedEffects['u:'+id]||[]};
  if(name==='divine_data'&&table==='WEAPON')return {status:referencedEffects['w:'+id]?'referenced-by-current-sigil':'data-defined',sigils:referencedEffects['w:'+id]||[]};
  if(name==='star_data')return {status:'legacy-system-needs-active-path'};
  if(name==='sigil_data')return {status:'current-sigil-data'};
  if(name==='kit_data'&&table==='BUFFS')return {status:'temporary-buff-requires-trigger'};
  return {status:'data-defined-see-system-rules'};
 }
 function source(key,value,kind,entity,object,subpath,extra={}){if(typeof key!=='string')return;
  let namespace=name==='skill_data'&&subpath[0]==='SUPPORTS'?'ability':'character';
  if(name==='life_data'&&subpath[0]==='NODES'&&!['gf_bp','mf_bp','xp_bp','potion_bp'].includes(key))namespace='life';
  if(extra.namespace)namespace=extra.namespace;
  const tok=typeof value==='string'&&value.startsWith('$')?entity?.tokens?.[value.slice(1)]:null;
  const record={key,value,namespace,kind,file:p,line:parsed.positions.get(object)||1,entity,entityName:entity?.name||entity?.id||'',path:subpath,reachability:reach(subpath,kind),...extra};
  if(tok)record.token={name:value.slice(1),raw:tok,formula:'base + perRank*(rank-1)',base:tok[0],perRank:tok[1],unit:tok[2],rank1:tok[0]};
  if(kind==='conditional-stat')record.consumerStatus=conditionalConsumers.has(key)?'consumer-found':'no-matching-cond_stat-consumer';
  if(name==='kit_data'&&key==='elite_bp'&&namespace==='character')record.consumerStatus='no-character-tot-consumer; distinct-from-life-elite-chance';
  sources.push(record);
 }
 function walk(v,subpath,entity){if(!v||typeof v!=='object')return;
  if(!Array.isArray(v)){
   if(subpath.length===2||v.name||v.desc||(v.stat&&v.per!==undefined))entity={id:subpath.at(-1),name:v.name||subpath.at(-1),desc:v.desc||'',class:v.cls||'',rankMax:v.max??null,kind:v.kind||'',stat:v.stat||null,per:v.per??null,tokens:v.tok||{}};
   if(v.stat&&v.per!==undefined)source(v.stat,v.per,'node-stat',entity,v,subpath,{rankFormula:'per * allocatedRank'});
   if(name==='kit_data'&&subpath[0]==='BUFFS')for(const flag of ['invuln','nodeath'])if(v[flag]===true)source(flag,1,'buff-flag',entity,v,subpath,{rankFormula:'active buff sets flag to 1'});
   if(name==='kit_data'&&typeof v.leech==='number')source('leech',v.leech,'skill-hit-intrinsic',entity,v,subpath,{unit:'BP fraction of this skill hit damage'});
   for(const [k,a]of Object.entries(v)){
    if(['mods','sec'].includes(k)&&Array.isArray(a)){for(const m of a){if(Array.isArray(m)&&typeof m[0]==='string'){
     if(m.length===4&&['int','bp'].includes(m[1]))source(m[0],m[1]==='int'?m[2]/10000:m[2],'talent-stat',entity,m,[...subpath,k],{raw:m,unit:m[1],rankFormula:'sum(base+perRank*(rank-1)) / (unit==int ? 10000 : 1); int stats truncate after aggregation',base:m[2],perRank:m[3],maxAtEntityRank:entity?.rankMax?(m[2]+m[3]*(entity.rankMax-1))/(m[1]==='int'?10000:1):null});
     else if(name==='kit_data'&&subpath[0]==='BUFFS')source(m[0],m[1],'buff-stat',entity,m,[...subpath,k],{raw:m,perLevel:m[2]||0,rankFormula:'(base+perLevel*(buffLevel-1)) * (use1?1:stacks) * (10000+potencyBP)/10000; truncate',maximumBaseStacks:v.max??1,useOneStack:!!v.use1});
     else source(m[0],m[1],k,entity,m,[...subpath,k],{raw:m,...(name==='minion_data'?{starFormula:'base*(10000+1000*(stars-1))/10000, stars=1..5; truncate'}:{})});
    }}}
    if(['weapon','armor','acc'].includes(k)&&Array.isArray(a)&&a.length===2&&typeof a[0]==='string')source(a[0],a[1],'gem-'+k,entity,a,[...subpath,k]);
    walk(a,[...subpath,k],entity);
   }
  }else{
   if(typeof v[0]==='string'&&['cstat','amod','conv','stat','cdmg','ccrit','pot','stmax','bmax'].includes(v[0])){effects.push({kind:v[0],value:v,file:p,line:parsed.positions.get(v)||1,entity,path:subpath});if(v[0]==='cstat'&&Array.isArray(v[2]))for(const m of v[2])if(Array.isArray(m))source(m[0],m[1],'conditional-stat',entity,m,subpath,{condition:v[1]});if(v[0]==='amod')source(v[2],v[3],'ability-effect',entity,v,subpath,{namespace:'ability',selector:v[1]});if(v[0]==='conv')source(v[2],v[3],'conversion',entity,v,subpath,{from:v[1],unit:'BP ratio'});
    if(['cdmg','ccrit'].includes(v[0]))source(v[0]==='cdmg'?'conditional_damage':'conditional_crit',v[2],v[0],entity,v,subpath,{condition:v[1],raw:v});
    if(v[0]==='pot')source('status_potency',v.slice(2),'status-potency',entity,v,subpath,{status:v[1],raw:v});
    if(['stmax','bmax'].includes(v[0]))source(v[0]==='stmax'?'status_max_stacks':'buff_max_stacks',v[2],v[0],entity,v,subpath,{status:v[1],raw:v});
   }
   if(name==='defs'&&subpath[0]==='BEST_MODS'&&v.length===2&&typeof v[0]==='string')source(v[0],v[1],'bestiary',entity,v,subpath);
   v.forEach((a,i)=>walk(a,[...subpath,i],entity));
  }
 }
 for(const [k,v]of Object.entries(parsed.constants))walk(v,[k],null);
}
const output={tables,issues,sources,effects};
fs.mkdirSync(path.join(root,'work/attributes'),{recursive:true});
fs.writeFileSync(path.join(root,'work/attributes/parsed-tables.json'),JSON.stringify(tables,null,2));
fs.writeFileSync(path.join(root,'outputs/attribute-source-index.json'),JSON.stringify({issues,sources,effects},null,2));
const keys=[...new Set(sources.map(x=>x.key))].sort();
console.log(JSON.stringify({issues,sourceCount:sources.length,effectCount:effects.length,keys,amodKeys:[...new Set(effects.filter(x=>x.kind==='amod').map(x=>x.value[2]))].sort(),tables:Object.fromEntries(Object.entries(tables).map(([k,v])=>[k,Object.keys(v)]))},null,2));
