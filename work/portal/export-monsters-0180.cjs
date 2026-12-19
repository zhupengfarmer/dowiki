'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),{spawnSync}=require('child_process');
const root=path.resolve(__dirname,'../..'),fixture=path.join(root,'work/tests/game-update-20261218/monster-native'),logs=path.join(root,'work/logs/game-update-20261218'),proof=require('../logs/game-update-20261218/source-provenance.json'),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
for(const d of [fixture,path.join(fixture,'core'),path.join(fixture,'game'),path.join(fixture,'user')]){fs.mkdirSync(d,{recursive:true});if(!fs.realpathSync(d).toLowerCase().startsWith('e:\\codex\\'))throw Error('Physical storage '+d);}
for(const p of proof.verified){const rel=p.path.replace(/\.gdc$/,'.gd'),b=fs.readFileSync(path.join(root,'outputs/recovered',rel));if(sha(b)!==p.recovered)throw Error('Source mismatch '+rel);fs.writeFileSync(path.join(fixture,rel),b);}
fs.copyFileSync(path.join(root,'outputs/recovered/game/i18n.gd'),path.join(fixture,'game/i18n.gd'));
fs.writeFileSync(path.join(fixture,'project.godot'),'config_version=5\n[application]\nconfig/name="Monster native export 179"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="Monster179"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
let gd=fs.readFileSync(path.join(__dirname,'monster-atlas-export.gd'),'utf8').replace('check("all 2000 endless layers present",atlas.endless.size(),2000)','check("all 4000 endless layers present",atlas.endless.size(),4000)').replace('[1,50,150,300,700,1400,2000]','[1,50,150,300,700,1400,1999,2000,2001,2050,3000,4000]');
const init=`extends SceneTree
var chapter:int=0
var checks:Array=[]
func check(label:String,actual:Variant,expected:Variant)->void:
\tchecks.append({"label":label,"pass":actual==expected,"actual":actual,"expected":expected})
func _initialize()->void:
\texport_monster_atlas()
\tverify_endless_spawns()
\tvar failures=checks.filter(func(r):return not r["pass"])
\tvar f=FileAccess.open("res://validation.json",FileAccess.WRITE)
\tf.store_string(JSON.stringify({"pass":failures.is_empty(),"checks":checks.size(),"failures":failures,"version":Defs.BUILD}))
\tquit(0 if failures.is_empty() else 1)
func verify_endless_spawns()->void:
\tvar atlas=JSON.parse_string(FileAccess.get_file_as_string("res://monster-atlas.json"))
\tvar prev_champions=Sim.champions
\tSim.champions=false
\tfor layer in [1999,2000,2001,2050,3000,4000]:
\t\tvar expected:Dictionary=atlas.endless[layer-1]
\t\tcheck("boundary map mod count "+str(layer),expected.mods.size(),5 if layer<2000 else 6)
\t\tfor seed_value in range(1,33):
\t\t\tvar sim=Sim.new(Sim.new_state(73117+seed_value*997,"knight"))
\t\t\tsim._endless_set(layer)
\t\t\tsim.st.phase="fight"
\t\t\tsim.st.wave=1 if seed_value%2 else int(Defs.stage(int(sim.st.zone),int(sim.st.depth)).enc)-1
\t\t\tsim._spawn_wave()
\t\t\tfor e:Dictionary in sim.st.enemies:
\t\t\t\tvar trait_id=str(e.get("tr",""))
\t\t\t\tcheck("boundary trait valid "+str(layer),trait_id=="" or trait_id in Defs.ULT_TRAIT_IDS,true)
\t\t\t\tif layer<2000:check("no ultimate trait before threshold",trait_id,"")
\t\t\t\tvar found=false
\t\t\t\tfor v:Dictionary in expected.enemies:
\t\t\t\t\tif str(v.mob)!=str(e.t) or bool(v.elite)!=bool(e.elite):continue
\t\t\t\t\tvar same=true
\t\t\t\t\tfor k:String in ["mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","boss","mini","elite"]:
\t\t\t\t\t\tvar value=v[k]
\t\t\t\t\t\tif k=="mhp" and trait_id=="u_aegis":value=int(value)*160/100
\t\t\t\t\t\tif k=="mvp" and trait_id=="u_rush":value=int(value)*300/100
\t\t\t\t\t\tif value!=e[k]:same=false
\t\t\t\t\tif same:found=true;break
\t\t\t\tcheck("actual endless spawn matches baseline plus ultimate "+str(layer)+"/"+str(seed_value)+"/"+str(e.t),found,true)
\tSim.champions=prev_champions
`;
fs.writeFileSync(path.join(fixture,'export.gd'),init+gd);
const env={...process.env,TEMP:path.join(root,'work/tmp'),TMP:path.join(root,'work/tmp'),TMPDIR:path.join(root,'work/tmp'),APPDATA:path.join(fixture,'user'),LOCALAPPDATA:path.join(fixture,'user')},godot=path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe');
for(const [name,args]of [['import',['--editor','--import','--quit']],['run',['--script','export.gd']]]){const r=spawnSync(godot,['--headless','--path',fixture,...args,'--log-file',path.join(logs,'monster-'+name+'.log')],{env,windowsHide:true,encoding:'utf8',timeout:120000,maxBuffer:16*1024*1024});const output=r.stdout+'\n'+r.stderr;fs.writeFileSync(path.join(logs,'monster-'+name+'-output.log'),output);if(r.error||r.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(output))throw Error(name+' failed '+output.slice(-6500));}
const A=JSON.parse(fs.readFileSync(path.join(fixture,'monster-atlas.json'))),validation=JSON.parse(fs.readFileSync(path.join(fixture,'validation.json')));
if(A.gameVersion!=='0.53.180'||A.endless.length!==4000||!validation.pass)throw Error('Native coverage failed');
fs.copyFileSync(path.join(fixture,'monster-atlas.json'),path.join(logs,'monster-atlas.json'));fs.writeFileSync(path.join(logs,'monster-validation.json'),JSON.stringify(validation,null,2));
const omit=(o,keys)=>Object.fromEntries(Object.entries(o).filter(([k])=>!keys.includes(k))),slim=v=>omit(v,['hp','sp']);
fs.writeFileSync(path.join(root,'outputs/攻略站/monster-endless.js'),'window.WIKI_MONSTER_ENDLESS='+JSON.stringify(A.endless.map(r=>({...omit(r,['hpPct','dmgPct']),enemies:r.enemies.map(slim)})))+';\n');
console.log({pass:validation.pass,checks:validation.checks,layers:A.endless.length,encounters:A.encounters.length,traits:Object.keys(A.traits).length,last:A.endless.at(-1).layer});
