'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=path.resolve(__dirname,'..'),out=path.join(root,'outputs/武僧图片攻略');
for(const d of [out,path.join(out,'assets'),path.join(root,'work/tmp'),path.join(root,'work/logs'),path.join(root,'work/tests/monk-visual')]){
 fs.mkdirSync(d,{recursive:true});
 if(!fs.realpathSync(d).toLowerCase().startsWith(fs.realpathSync(root).toLowerCase()+path.sep))throw Error('Destination outside workspace');
}
const read=f=>JSON.parse(fs.readFileSync(path.join(root,f),'utf8'));
const p=read('work/attributes/parsed-tables.json'),loc=read('work/extracted/lang/zh-CN.json'),plans=read('work/monk-plans.json').plans;
const idx=read('outputs/pck-index.json'),paths=new Set(idx.entries.map(e=>e.path)),objects={},assets={},missing=[];
const zh=s=>loc.src[s]||loc.ui[s]||s||'';
function asset(key){
 if(assets[key])return assets[key].file;
 const candidates=['assets/hd/'+key+'.png','assets/'+key+'.png'];
 const source=candidates.find(x=>paths.has(x+'.import'));
 if(!source){missing.push(key);return '';}
 const file='assets/'+crypto.createHash('sha256').update(key).digest('hex').slice(0,16)+'.png';
 assets[key]={key,source:'res://'+source,file};
 return file;
}
function obj(id,name,key,extra={}){
 objects[id]={id,name:zh(name),image:asset(key),key,...extra};return id;
}
const clean=s=>zh(s).replace(/\[[^\]]*\]/g,'');
function describe(d){return clean(d.desc||'');}
function skill(id){
 const d=p.skill_data.SKILLS[id]||p.skill_data.SUPPORTS[id];
 if(!d)throw Error('Unknown skill '+id);
 return obj(id,d.name,'icons/k/'+d.icon,{kind:p.skill_data.SUPPORTS[id]?'support':'skill',level:d.lvl,desc:describe(d),tokens:d.tok||{},slot:d.kind,for:d.for,stats:d.mods||[],cd:d.cd,cost:d.cost,gain:d.gain,weapon:d.wt||[],tags:d.tags||[]});
}
Object.entries(p.skill_data.SKILLS).filter(([id,d])=>d.cls==='monk').forEach(([id,d])=>{
 skill(id);for(const s of d.sups||[])skill(s);
});
const boardIds=new Set([...plans.titan.boards,...plans.huntress.boards]);
const boards={};
for(const bid of boardIds){
 const b=p.star_data.BOARDS[bid];
 boards[bid]={...b,name:zh(b.name)};
 for(const id of [...b.nodes,...b.specials]){
  const t=p.kit_data.TALENTS[id],m=id.match(/_(\d+)_(\d+)$/);
  obj(id,t.name,t.icon_path||'icons/k/'+t.icon,{kind:'talent',board:bid,req:t.req,max:t.max,x:t.x,row:m?+m[1]:null,col:m?+m[2]:null,special:!!t.special,desc:describe(t),mods:t.mods,fx:t.fx,rules:t.rules,tokens:t.tok});
 }
}
const asc={};
for(const [id,d] of Object.entries(p.kit_data.ASCENDANCIES).filter(([id,d])=>d.cls==='monk')){
 obj('asc:'+id,d.name,'icons/k/'+d.icon,{kind:'asc',desc:describe(d)});
 asc[id]=d.nodes;
 for(const nid of d.nodes){
  const t=p.kit_data.TALENTS[nid];
  obj(nid,t.name,t.icon_path||'icons/k/'+t.icon,{kind:'ascnode',asc:id,row:t.row,col:t.col,desc:describe(t),tokens:t.tok,mods:t.mods,fx:t.fx,rules:t.rules});
 }
}
for(const [id,d] of Object.entries(p.bless_data.BLESSINGS))
 obj('bless:'+id,d.name,'icons/bless/'+id,{kind:'bless',desc:describe(d),data:d});
for(const [id,d] of Object.entries(p.minion_data.MINIONS))
 obj('pet:'+id,d.name,'icons/minion/'+id,{kind:'pet',desc:describe(d),data:d});
for(const [id,d] of Object.entries(p.life_data.NODES))
 obj('life:'+id,d.name,'icons/ls/'+d.icon,{kind:'life',desc:describe(d),cost:d.cost,pre:d.pre?('life:'+d.pre):'',data:d});
for(const [id,d] of Object.entries(p.defs.ELIXIRS))
 obj('elixir:'+id,loc.ui['elixir_'+id]||id,'icons/elixir/'+id,{kind:'elixir',desc:describe(d),data:d});
for(const [id,d] of Object.entries(p.gem_data.GEMS))
 obj('gem:'+id,(loc.ui['gem_'+d.type]||d.type)+' '+d.tier,'icons/gems/'+id,{kind:'gem',data:d});
for(const [id,d] of Object.entries({...p.kit_data.STATUS,...p.desk_data.ESTATUS}))
 if(d.icon)obj('status:'+id,d.name,'icons/k/'+d.icon,{kind:'status',desc:describe(d),tokens:d.tok||{},data:d});
for(const [id,d] of Object.entries(p.kon_data.ITEMS))
 if(paths.has('assets/icons/kon/'+id+'.png.import'))obj('kon:'+id,d.name,'icons/kon/'+id,{kind:'kon',desc:describe(d),data:d});
const ui=['anvil','bench_cut','bench_exchange','bench_remove','bench_sigil','bench_socket','bench_trade','dock_abil','dock_bestiary','dock_inv','dock_life','dock_log','dock_loot','dock_minion','dock_npc','dock_paragon','dock_rank','dock_shop','dock_skills','dock_stash','dock_world','gold','potion','star','sigil_legendary','sigil_mythic','sigil_primal','chest','key','loot','seal','attr_str','attr_dex','attr_int','charm_art_1','charm_art_2','charm_art_3'];
for(const id of ui)obj('ui:'+id,id,'icons/ui/'+id,{kind:'ui'});
for(let i=1;i<=8;i++)obj('potion:'+i,zh(p.desk_data.POTIONS[i-1][6]),'icons/ui/potion_'+i,{kind:'potion',data:p.desk_data.POTIONS[i-1]});
for(const e of idx.entries.filter(e=>/^assets\/icons\/ui\/mat_.*\.png\.import$/.test(e.path))){
 const id=e.path.match(/mat_(.*)\.png/)[1];obj('mat:'+id,loc.ui['mat_'+id]||id,'icons/ui/mat_'+id,{kind:'material'});
}
obj('hero','Monk','ui/hero_bust/monk',{kind:'hero'});
obj('portrait','Monk','chars/monk/portrait',{kind:'hero'});
asset('ui/talent_bg/monk');
const statNative={
 str:'icons/ui/attr_str',dex:'icons/ui/attr_dex',int:'icons/ui/attr_int',wdmg:'icons/life/dmg_bp',wspd:'icons/life/aspd_bp',
 hp:'icons/life/hp_bp',max_hp:'icons/life/hp_bp',hp_bp:'icons/life/hp_bp',armor:'icons/life/armor_pct',armor_bp:'icons/life/armor_pct',
 mres:'icons/k/S_Buff06',mres_bp:'icons/k/S_Buff06',dmg_flat:'icons/life/dmg_bp',dmg_bp:'icons/life/dmg_bp',
 dmg_physical_bp:'icons/k/S_Earth01',basic_bp:'icons/k/'+p.skill_data.SKILLS.mk_fist.icon,
 strong_bp:'icons/k/'+p.skill_data.SKILLS.mk_spirits.icon,special_bp:'icons/k/'+p.skill_data.SKILLS.mk_golem.icon,
 loh:'icons/life/loh_bp',lok:'icons/life/bloodthirst_bp',regen:'icons/life/regen_pct',manaregen:'icons/k/P_Blue01',mana_regen:'icons/k/P_Blue01',
 dr_bp:'icons/life/block_bp',bigdr_bp:'icons/life/block_bp',mcr_bp:'icons/k/P_Blue02',shield_bp:'icons/k/'+p.skill_data.SKILLS.mk_skin.icon,
 moc:'icons/k/P_Blue05',mok:'icons/k/P_Blue05',move_bp:'icons/life/travel_pct',potions:'icons/ui/potion',potheal_bp:'icons/ls/potion_combat',potcd_bp:'icons/ls/potion_combat',potion_bp:'icons/ls/heart',
 heal_bp:'icons/ls/heart',lodge:'icons/ls/heart',xp_bp:'icons/life/xp_bp',gf_bp:'icons/life/gf_bp',mf_bp:'icons/life/mf_bp',drop_bp:'icons/life/drop_bp',revive_bp:'icons/ls/revive',thorns_bp:'icons/life/thorns_pct',thorns:'icons/life/thorns_pct',
 vs_healthy_bp:'icons/life/opening_pct',vs_injured_bp:'icons/life/exec_pct',vs_stunned_bp:'icons/life/overwhelm_pct',vs_slowed_bp:'icons/life/overwhelm_pct',
 critres_bp:'icons/life/laststand_pct',max_mana:'icons/k/P_Blue01',minion_bp:'icons/ui/dock_minion',
};
for(const type of p.defs.DMG_TYPES){
 statNative['res_'+type+'_bp']='icons/elixir/ward_'+type;
 if(type!=='physical')statNative['dmg_'+type+'_bp']='icons/elixir/ward_'+type;
}
const statKeys=new Set([...Object.keys(p.defs.ITEM_STATS),...Object.keys(statNative)]);
for(const k of statKeys){
 const exact='icons/life/'+k;
 const key=paths.has('assets/'+exact+'.png.import')?exact:statNative[k];
 if(key)obj('stat:'+k,loc.ui['a_'+k]||k,key,{kind:'stat',stat:k,desc:'属性示意图；以旁边的小标签区分。',nativeExact:paths.has('assets/'+exact+'.png.import')||['str','dex','int'].includes(k)});
}
const sigilLinks={
 l_stonefist_wraps:'mk_fist',l_tigers_claw:'mk_fist',l_topknot_of_stillness:'mk_skin',l_quarry_breakers:'mk_hurl',l_robe_of_living_stone:'mk_skin',l_faultmaker:'mk_rising',
 l_dragonbone_knuckles:'mk_shatter',l_windcutter:'mk_charge',m_hundred_hands:'mk_fist',
 l_iron_lotus:'mk_stomp',l_tectonic_gauntlets:'mk_fissure',l_saffron_robe:'mk_skin',l_prayer_beads:'mk_stomp'
};
for(const [id,d] of Object.entries(p.sigil_data.SIGILS)){
 const effect=d.fx?.slice(2),data=d.fx?.startsWith('u:')?p.wiki_data.UNIQUES[effect]:d.fx?.startsWith('k:')?p.kon_data.ITEMS[effect]:p.divine_data.WEAPON[effect];
 obj('sigil:'+id,data?.name||id,'icons/ui/sigil_'+({3:'legendary',4:'mythic',5:'primal'}[d.t]||'legendary'),{kind:'sigil',tier:d.t,level:d.min,slot:d.slot,classes:d.cls||[],related:sigilLinks[id]||'',desc:data?describe(data):'',data:{...d,effect:data}});
}
function equipment(e){
 if(!e)return null;
 let base=e.base;if(e.slot==='necklace'&&base.endsWith('Ac_Medal01'))base=base.replace('Ac_Medal01','Ac_Pendant01');
 const id='gear:'+base;
 if(!objects[id])obj(id,loc.ui['slot_'+e.slot]||e.slot,'icons/'+base,{kind:'gear',base,slot:e.slot});
 return {...e,object:id};
}
function snapshot(s){
 const keys=['level','seconds','gold','hp','deaths','zone','depth','difficulty','income','sold_income','stats','mats','sk','an','asc','life','life_effects','minion','minions','bless','stones','skill_configuration','elixir','pot_tier','bestiary','paragon'];
 const r=Object.fromEntries(keys.filter(k=>s[k]!==undefined).map(k=>[k,s[k]]));
 r.equipment=Object.fromEntries(Object.entries(s.equipment).map(([slot,e])=>[slot,equipment(e)]));
 return r;
}
const routeFiles=[['rising','1103'],['fist','1103'],['hurl','1103'],['hurl','2707-verified']];
const routes=routeFiles.map(([id,seed])=>{
 const d=read('outputs/武僧全系统-'+id+'-'+seed+'.json');
 return {id:id+(seed.startsWith('2707')?'2':''),basic:{rising:'mk_rising',fist:'mk_fist',hurl:'mk_hurl'}[id],seed:d.seed,
  snapshots:d.snapshots.map(snapshot),final:snapshot(d.final),clears:(d.difficulty_clears||[]).map(c=>({at:c.at,diff:c.diff,snapshot:snapshot(c.snapshot)})),
  firstClears:d.first_clears.map(c=>({zone:c.zone,depth:c.depth,at:c.at,seconds:c.seconds,diff:c.diff,difficulty:c.difficulty,level:c.level,telemetry:c.telemetry})),deaths:d.deaths.length};
});
const stageRanges=[[0,10],[10,20],[20,30],[30,40],[40,50],[50,60],[60,70]];
const guideDir=path.join(root,'outputs/武僧开荒攻略'),stageFiles=fs.readdirSync(guideDir).filter(f=>/^0[1-7]-/.test(f)).sort();
const mechanisms=read('outputs/武僧开荒-机制核对.json'),summary=read('outputs/武僧测试汇总.json'),dungeons=read('outputs/副本与BD数据.json');
const animations=require('./gd-literals.cjs').parseFile(path.join(root,'outputs/recovered/game/anim_db.gd')).constants.ACTORS;
for(const group of [...mechanisms.bosses,...dungeons.stages.filter(s=>s.diff===0&&mechanisms.bosses.some(b=>b.zone===s.zone&&b.depth===s.depth))])for(const m of group.mobs){
 const d=p.desk_data.MOBS[m.id];
 if(d){
  const key=d.sprite+'/idle',hd=d.sprite+'/hd/idle',a=animations[d.sprite]?.idle;
  obj('mob:'+m.id,d.name,paths.has('assets/'+hd+'.png.import')?hd:key,{kind:'mob',data:d});
  const chosen=assets[objects['mob:'+m.id].key];
  if(chosen&&a)chosen.frame={count:a[0],width:a[1],height:a[2]};
 }
}
const stages=stageRanges.map(([lo,hi],i)=>{
 const md=fs.readFileSync(path.join(guideDir,stageFiles[i]),'utf8');
 const section=md.split('## 地图、怪物血量与承伤')[1]?.split('\n## ')[0]||'';
 const rows=section.split('\n').filter(l=>/^\| \d+-\d+ /.test(l));
 const mapIds=[...new Set(rows.map(l=>l.split('|')[1].trim().split(' ')[0]))];
 return {i,lo,hi,file:stageFiles[i],unlocks:Object.keys(p.skill_data.SKILLS).filter(id=>p.skill_data.SKILLS[id].cls==='monk'&&id.split('_').length===2&&p.skill_data.SKILLS[id].lvl>(lo||-1)&&p.skill_data.SKILLS[id].lvl<=hi).sort((a,b)=>p.skill_data.SKILLS[a].lvl-p.skill_data.SKILLS[b].lvl),
  enemies:mechanisms.bosses.filter(b=>mapIds.includes(b.zone+'-'+b.depth)),
  pools:dungeons.stages.filter(s=>s.diff===0&&mapIds.includes(s.zone+'-'+s.depth)).map(s=>({...s,mobs:s.mobs.filter(m=>m.kind==='pool').map(m=>({...m,abilities:m.abilities.map(id=>typeof id==='string'?{id,...p.desk_data.EABIL[id]}:id)}))})),
  comparisons:summary.rows.filter(r=>r.level===hi)};
});
// The complete natural route used these specials; their budgets were audited separately.
const specials=[{level:15,id:'sp_titan_0'},{level:30,id:'sp_conqueror_duelmaster_2'},{level:45,id:'sp_huntress_windrunner_1'},{level:60,id:'sp_titan_3'}];
const recommended={
 sigils:['l_stonefist_wraps','l_tigers_claw','l_topknot_of_stillness','l_iron_lotus','l_quarry_breakers','l_saffron_robe','l_tectonic_gauntlets','l_dragonbone_knuckles','l_windcutter','l_prayer_beads'],
 bless:['leech','draught','clarity','tempo','stalker','soulcatch','vigor'],
 pets:['treant','cave_bat','slime','fungal_colossus','stone_golem','gilded_treant','seraph','skeleton_lord'],
 statGroups:[
  {name:'武器',keys:['wdmg','dmg_flat','dmg_physical_bp','str','aspd_bp','strong_bp']},
  {name:'保命',keys:['hp','hp_bp','loh','regen','armor','mres','dr_bp']},
  {name:'首饰',keys:['dmg_physical_bp','dmg_flat','str','hp','res_fire_bp','res_cold_bp','res_lightning_bp','res_poison_bp','res_arcane_bp']},
  {name:'清图',keys:['move_bp','xp_bp','loh','lok','boss_bp']}
 ]
};
recommended.pets=recommended.pets.filter(id=>objects['pet:'+id]);
recommended.bless=recommended.bless.filter(id=>objects['bless:'+id]);
const data={version:'0.53.142',date:'2026-12-11',pckSHA256:'5a6928abe18fa4a66ca18baa17b6b4baea3eb8b352b8c04a8b1b22194c2cfaf1',objects,boards,asc,plans,specials,routes,stages,recommended,potions:p.desk_data.POTIONS,potionHerbs:p.defs.POTION_HERBS,abilities:p.desk_data.EABIL,upgrade:{flame:p.defs.UPG_FLAME,chance:p.defs.UPG_CHANCE_PCT},systems:require('./monk-stage-systems.cjs'),assetCount:Object.keys(assets).length};
fs.writeFileSync(path.join(out,'data.js'),'window.MONK_DATA='+JSON.stringify(data,(k,v)=>['name','desc','note','trick'].includes(k)&&typeof v==='string'?zh(v):v)+';\n');
fs.writeFileSync(path.join(out,'图片来源.json'),JSON.stringify({game:idx.input,pckSHA256:data.pckSHA256,assets:Object.values(assets),mappingNotes:['技能与辅助：SkillData icon；普通星盘优先 icon_path；升华：KitData TALENTS icon。','装备：Art.icon 的实际 base；项链 Ac_Medal01 按原游戏替换 Ac_Pendant01。','纹章按 Items.make_sigil 共用稀有度图；不同效果靠小标签和关联技能图区分。','部分词条没有独立原图，使用原资源示意并始终保留短属性标签；未伪造专属资源。','图片从原 PCK 只读加载 Texture2D 并导出，优先 assets/hd。'],missing:[...new Set(missing)]},null,2));
const requests=Object.values(assets).map(a=>({...a,destination:path.join(out,a.file).replaceAll('\\','/')}));
fs.writeFileSync(path.join(root,'work/tests/monk-visual/requests.json'),JSON.stringify({pck:idx.input,requests,log:path.join(root,'work/logs/monk-image-export.json').replaceAll('\\','/')}));
console.log(JSON.stringify({objects:Object.keys(objects).length,assets:requests.length,missing:[...new Set(missing)],output:out}));
