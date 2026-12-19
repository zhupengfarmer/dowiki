'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),assert=require('assert');
const root=path.resolve(__dirname,'..'),runtime=path.join(root,'work/tests/knight-runtime');
fs.mkdirSync(runtime,{recursive:true});assert(fs.realpathSync(runtime).toLowerCase().startsWith('e:\\codex\\'));
for(const d of ['core','work'])fs.mkdirSync(path.join(runtime,d),{recursive:true});
for(const d of ['work/tmp','work/logs','work/cache/knight-godot/roaming','work/cache/knight-godot/local'])fs.mkdirSync(path.join(root,d),{recursive:true});
const hashes={};
for(const name of fs.readdirSync(path.join(root,'outputs/recovered/core')).filter(n=>n.endsWith('.gd'))){
 const b=fs.readFileSync(path.join(root,'outputs/recovered/core',name));fs.writeFileSync(path.join(runtime,'core',name),b);hashes[name]=crypto.createHash('sha256').update(b).digest('hex');
}
fs.writeFileSync(path.join(root,'work/knight-core-hashes.json'),JSON.stringify(hashes,null,2));
fs.copyFileSync(path.join(__dirname,'monk-localization-stub.gd'),path.join(runtime,'localization.gd'));
fs.writeFileSync(path.join(runtime,'project.godot'),'config_version=5\n[application]\nconfig/name="Knight Isolated Mechanics Tests"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="KnightIsolatedMechanicsTests"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
const p=JSON.parse(fs.readFileSync(path.join(root,'work/attributes/parsed-tables.json'))),T=p.kit_data.TALENTS;
const pref={
 titan:['0_0','0_1','1_1','1_2','2_0','4_1','5_1','6_1','7_1'],
 conqueror:['0_1','0_0','1_1','1_0','2_0','3_1','4_1','5_1','6_1'],
 artificer:['0_2','0_1','1_1','1_0','2_1','3_1','3_2','4_0','5_1','7_1'],
 huntress:['0_1','0_0','1_1','1_2','2_1','3_1','3_0','4_1','5_1','6_1'],
 conqueror_duelmaster:['0_0','0_1','1_1','1_0','2_1','3_1','3_0','4_1'],
 huntress_windrunner:['0_1','0_0','1_1','1_0','2_1','3_1','3_2','4_1'],
 titan_juggernaut:['0_1','0_0','1_1','1_0','2_0','2_2','3_2','4_1'],
 artificer_siegewright:['0_1','0_0','1_1','1_0','2_1','3_1','3_2','4_1'],
 artificer_clockmaster:['0_1','0_0','1_1','1_0','2_1','3_1','3_2','4_1'],
 conqueror_warcaller:['0_1','0_0','1_1','1_0','2_1','3_1','3_0','4_1'],
 titan_earthshaker:['0_1','0_0','1_1','1_0','2_1','3_1','3_0','4_1']
};
function order(b,n){const ids=[...new Set([...(pref[b]||[]).map(x=>'st_'+b+'_'+x),...p.star_data.BOARDS[b].nodes])],r={},out=[];for(let i=0;i<n;i++){let id=ids.find(id=>i>=T[id].req&&(r[id]||0)<T[id].max);assert(id,b+i);r[id]=(r[id]||0)+1;out.push(id);}return out;}
const definitions={
 titan_speed:{boards:['titan','conqueror_duelmaster','huntress_windrunner','titan_juggernaut'],specials:['sp_titan_0','sp_conqueror_duelmaster_2','sp_huntress_windrunner_1','sp_titan_3']},
 titan_fortress:{boards:['titan','artificer_siegewright','conqueror_duelmaster','huntress_windrunner'],specials:['sp_titan_0','sp_artificer_siegewright_1','sp_conqueror_duelmaster_0','sp_titan_3']},
 titan_thorns:{boards:['titan','artificer_siegewright','titan_juggernaut','huntress_windrunner'],specials:['sp_titan_0','sp_artificer_siegewright_1','sp_titan_juggernaut_0','sp_titan_3']},
 titan_war:{boards:['titan','conqueror_warcaller','conqueror_duelmaster','huntress_windrunner'],specials:['sp_titan_0','sp_conqueror_warcaller_1','sp_conqueror_duelmaster_0','sp_titan_3']},
 conqueror:{boards:['conqueror','conqueror_duelmaster','huntress_windrunner','titan_juggernaut'],specials:['sp_conqueror_0','sp_conqueror_duelmaster_0','sp_huntress_windrunner_1','sp_conqueror_2']},
 artificer:{boards:['artificer','artificer_clockmaster','conqueror_duelmaster','huntress_windrunner'],specials:['sp_artificer_0','sp_artificer_clockmaster_1','sp_conqueror_duelmaster_0','sp_artificer_3']},
 huntress:{boards:['huntress','conqueror_duelmaster','huntress_windrunner','titan_juggernaut'],specials:['sp_huntress_2','sp_conqueror_duelmaster_2','sp_huntress_windrunner_1','sp_huntress_1']}
};
for(const d of Object.values(definitions)){let pool=d.boards.map((b,i)=>order(b,i?15:30));d.order=[...pool[0].slice(0,15),...pool[1],...pool[2],...pool[0].slice(15),...pool[3].slice(0,10)];}
const plans={plans:definitions,asc:{ironclad:[1,4,6,7,2],ironclad_safe:[1,4,5,7,6],warlord:[1,3,6,8,2],warlord_safe:[2,3,6,7,1],pyreknight:[1,3,5,7,2]}};
fs.writeFileSync(path.join(__dirname,'knight-plans.json'),JSON.stringify(plans,null,2));
let src=fs.readFileSync(path.join(__dirname,'monk-full.gd'),'utf8').replaceAll('"monk"','"knight"').replaceAll('work/monk-plans.json','work/knight-plans.json').replaceAll('/outputs/武僧全系统-','/outputs/骑士全系统-');
src=src.replace('var goal_diff = 0','var goal_diff = 0\nvar cfg: Dictionary = {}\nvar configs: Dictionary = {}');
src=src.replace('route = args[0] if args.size() else "fist"','route = args[0] if args.size() else "knell"\n\tconfigs = JSON.parse_string(FileAccess.get_file_as_string(ROOT+"/work/knight-routes.json"))\n\tcfg = configs[route]');
src=src.replace('allocate(sim,"titan","stoneguard" if int(sim.st.hero.lvl)>=30 else "stonefist")','allocate(sim,str(cfg.plan),str(cfg.asc))');
const replaceFunc=(name,body)=>{let a=src.indexOf('func '+name+'(');assert(a>=0,name);let b=src.indexOf('\nfunc ',a+1);if(b<0)b=src.length;src=src.slice(0,a)+body.trim()+'\n'+src.slice(b);};
replaceFunc('set_skills',fs.readFileSync(path.join(__dirname,'knight-set-skills.gd'),'utf8'));
src=src.replace('if str(item.get("slot",""))=="weapon" and str(item.get("wtype",""))!="knuckle":','if str(item.get("slot",""))=="weapon" and str(cfg.get("weapon",""))!="" and str(item.get("wtype",""))!=str(cfg.weapon):');
src=src.replace('if str(item.slot)=="weapon" and str(item.get("wtype",""))!="knuckle":','if str(item.slot)=="weapon" and str(cfg.get("weapon",""))!="" and str(item.get("wtype",""))!=str(cfg.weapon):');
src=src.replace('var seq: Array = plans.asc[asc]','var seq: Array = plans.asc[str(cfg.get("asc_order",asc))]');
src=src.replace('if str(sim.star_slots()[0]) != main:\n\t\tact(sim,{"a":"star_slot","idx":0,"to":main})','if str(sim.star_slots()[0]) != str(p.boards[0]):\n\t\tact(sim,{"a":"star_slot","idx":0,"to":p.boards[0]})');
src=src.replace('d.bless=sim.st.hero.bless.duplicate(true)','d.configuration=cfg.duplicate(true)\n\td.bless=sim.st.hero.bless.duplicate(true)');
src=src.replace('if item in sim.st.loot:\n\t\t\t\t\tact(sim,{"a":"take","id":item.id},false)\n\t\t\t\tact(sim,{"a":"equip","id":item.id,"to":to},false)','if item in sim.st.loot:\n\t\t\t\t\tact(sim,{"a":"take","id":item.id},false)\n\t\t\t\tact(sim,{"a":"equip","id":item.id,"to":to},false)\n\t\t\t\tif str(item.slot)=="weapon":\n\t\t\t\t\tset_skills(sim)');
src=src.replace('if "mk_" in text and not basic in text and not "mk_skin" in text and not "mk_spirits" in text:','if "k_" in text and not basic in text and not str(cfg.strong) in text and not str(cfg.specials[0]) in text and not str(cfg.specials[1]) in text:');
src=src.replace('if sid in ["l_stonefist_wraps","l_cloudstep_sandals","l_topknot_of_stillness"]:', 'if sid in ["l_gravemaul","l_banner_chain","l_warcallers_crest","l_aegisplate"]:');
src=src.replace('if sg=="mk_skin":','if sg in ["k_banner","k_aegis","k_guard"]:');
src=src.replace('d.star_slots=sim.star_slots().duplicate()','d.star_slots=sim.star_slots().duplicate()\n\td.stone_bag=sim.stone_bag().duplicate(true)');
fs.writeFileSync(path.join(__dirname,'knight-full.gd'),src);
fs.writeFileSync(path.join(runtime,'full.gd'),src);
for(const file of ['matrix.gd'])if(fs.existsSync(path.join(__dirname,'knight-'+file)))fs.copyFileSync(path.join(__dirname,'knight-'+file),path.join(runtime,file));
console.log(JSON.stringify({runtime,coreFiles:Object.keys(hashes).length,plans:Object.keys(definitions),bytes:src.length}));
