'use strict';
const fs=require('fs'),path=require('path');
const root='E:/codex/Projects/dungekon-assassin-guide',source='E:/codex/Projects/dungekon-elementalist-guide',wiki=path.resolve(__dirname,'../..');
for(const dir of ['work/tmp','work/cache','work/logs','work/src','work/tests/runtime/core','outputs'])fs.mkdirSync(path.join(root,dir),{recursive:true});
if(!fs.realpathSync(root).replaceAll('\\','/').toLowerCase().startsWith('e:/codex/'))throw Error('Destination');
const p=JSON.parse(fs.readFileSync(path.join(wiki,'work/attributes/parsed-tables.json'))),T=p.kit_data.TALENTS;
fs.cpSync(path.join(source,'work/tests/runtime/core'),path.join(root,'work/tests/runtime/core'),{recursive:true});
fs.copyFileSync(path.join(source,'work/tests/runtime/localization.gd'),path.join(root,'work/tests/runtime/localization.gd'));
fs.writeFileSync(path.join(root,'work/tests/runtime/project.godot'),fs.readFileSync(path.join(source,'work/tests/runtime/project.godot'),'utf8').replaceAll('Elementalist','Assassin'));
fs.writeFileSync(path.join(root,'work/env.ps1'),fs.readFileSync(path.join(source,'work/env.ps1'),'utf8').replaceAll('dungekon-elementalist-guide','dungekon-assassin-guide'));
const oldPlans=JSON.parse(fs.readFileSync(path.join(source,'work/plans.json')));
const monk=JSON.parse(fs.readFileSync(path.join(wiki,'work/monk-plans.json')));
const plans={titan:oldPlans.plans.titan_ward,huntress:monk.plans.huntress};
const weights={critdmg_bp:.8,crit_bp:1.6,aspd_bp:1.6,basic_bp:.5,dmg_bp:1,dmg_all_bp:1.5,dr_bp:1,hp_bp:.3,dodge_bp:.7,dot_bp:1,vs_poison_bp:.7,dmg_poison_bp:.7};
function order(board,n){const a=[],r={};for(let i=0;i<n;i++){const candidates=Object.entries(T).filter(([id,d])=>new RegExp('^st_'+board+'_\\d+_\\d+$').test(id)&&d.req<=i&&(r[id]||0)<d.max);candidates.sort((a,b)=>{const score=([id,d])=>d.mods.reduce((s,m)=>s+(weights[m[0]]||0)*m[2],0)+(d.rules.length||d.fx.length?1100:0);return score(b)-score(a)||a[0].localeCompare(b[0]);});if(!candidates.length)throw Error(board+' '+i);const id=candidates[0][0];r[id]=(r[id]||0)+1;a.push(id);}return a;}
function plan(main,subs,specials){const a=order(main,30);return {boards:[main,...subs],order:[...a.slice(0,15),...order(subs[0],15),...order(subs[1],15),...a.slice(15),...order(subs[2],10)],specials};}
plans.trickster=plan('trickster',['trickster_nightblade','huntress_windrunner','titan_ironhide'],['sp_trickster_2','sp_trickster_nightblade_0','sp_huntress_windrunner_1','sp_trickster_1']);
plans.conqueror=plan('conqueror',['conqueror_duelmaster','huntress_windrunner','titan_ironhide'],['sp_conqueror_1','sp_conqueror_duelmaster_0','sp_huntress_windrunner_1','sp_conqueror_2']);
const asc={shadowblade:[1,3,5,7,4],bloodletter:[1,3,5,8,6],bladedancer:[1,4,5,7,2]};
fs.writeFileSync(path.join(root,'work/plans.json'),JSON.stringify({plans,asc},null,2));
const routes={};for(const [id,ascId]of Object.entries({shadow:'shadowblade',blood:'bloodletter',dance:'bladedancer'}))routes[id]={asc:ascId,plan:'huntress',weapon:'',basic:'a_flurry',strong:'a_fan',specials:['a_step','a_echo'],mode:id};
routes.hemo={...routes.blood,weapon:'dagger',strong:'a_hemo',mode:'hemo'};routes.sword={...routes.dance,weapon:'sword',mode:'sword'};
fs.writeFileSync(path.join(root,'work/routes.json'),JSON.stringify(routes,null,2));
let gd=fs.readFileSync(path.join(source,'work/src/natural-v2.gd'),'utf8').replaceAll('dungekon-elementalist-guide','dungekon-assassin-guide').replaceAll('elementalist','assassin').replaceAll('["staff","wand"]','["dagger","sword"]').replaceAll('Defs.CLASSES.assassin.hp','Defs.CLASSES.assassin.hp');
function replaceFunc(name,body){const re=new RegExp('func '+name+'\\([^]*?(?=\\nfunc |$)');if(!re.test(gd))throw Error(name);gd=gd.replace(re,body.trim()+'\n');}
replaceFunc('set_skills',`func set_skills(sim: Sim) -> void:
 var lv=int(sim.st.hero.lvl)
 var b="a_fang"
 var st="a_evis"
 if lv>=18:
  st="a_fan"
 if lv>=42:
  b="a_flurry"
 if str(cfg.get("mode",""))=="hemo" and lv>=20:
  st="a_hemo"
 var a="a_step" if lv>=10 else ""
 var z="a_smoke"
 if str(cfg.get("mode",""))=="sword" and lv>=20:
  z="a_dance"
 elif lv>=30:
  z="a_echo"
 skills(sim,b,st if lv>=5 else "",[a,z if lv>=20 else ""])` .replace(/^ /gm,'\t').replace(/^\t /gm,'\t\t'));
gd=gd.replace(/\tvar elem=0\.0[\s\S]*?(?=\tif sim.skill_rank)/,`\tvar elem=float(o.get("dmg_physical_bp",0))*.6+float(o.get("dmg_poison_bp",0))*.4\n\tdamage*=maxf(.1,1+elem/10000)*maxf(.1,1+float(o.get("strong_bp",0))/16000)\n`);
gd=gd.replace('["str","dex","dmg_physical_bp","dmg_arcane_bp","thorns","gf_bp","mf_bp"]','["str","int","dmg_arcane_bp","thorns","gf_bp","mf_bp"]');
gd=gd.replace('else "amethyst")','else "emerald")');
gd=gd.replace('if "el_" in text','if "a_" in text');
gd=gd.replace('["l_prism_of_seasons","l_cinderbloom","l_zenith","l_el_eclipse","l_el_stormroot","l_el_cinderwand"]','["l_a_dagger","l_a_sword"]');
gd=gd.replace('if sim.st.minions.is_empty() and int(sim.st.hero.lvl)>=40 and int(sim.st.hero.gold)>=1200000','if sim.st.minions.is_empty() and int(sim.st.hero.lvl)>=70 and int(sim.st.hero.gold)>=3000000');
fs.writeFileSync(path.join(root,'work/src/natural.gd'),gd);fs.writeFileSync(path.join(root,'work/tests/runtime/natural.gd'),gd);
const screen=fs.readFileSync(path.join(source,'work/src/screen2.gd'),'utf8').replace('\t\t\t\tset_skills(sim)','\t\t\t\tskills(sim,str(c.basic),str(c.strong),c.specials)');
for(const folder of ['work/src','work/tests/runtime'])fs.writeFileSync(path.join(root,folder,'screen2.gd'),screen);
fs.writeFileSync(path.join(root,'outputs/research-scope.json'),JSON.stringify({game:'0.53.142',date:'2026-12-11',coreSource:source+'/work/tests/runtime/core',natural:'fresh assassin states; legal resource intents; class-specific equipment scoring and skills',screen:'controlled copies of assassin checkpoints; weapon type and stone levels normalized; never natural acquisition evidence',goal:'time to70; survival sufficient then damage; blood moon subject to full-map evidence'},null,2));
console.log(root,Object.keys(plans));
