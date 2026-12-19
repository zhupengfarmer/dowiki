'use strict';
const fs=require('fs'),crypto=require('crypto'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'..'));if(!root.replaceAll(String.fromCharCode(92),'/').toLowerCase().startsWith('e:/codex/'))throw Error('Workspace');
const f=path.join(root,'work/knight-full.gd');let s=fs.readFileSync(f,'utf8');
if(!fs.existsSync(path.join(root,'work/knight-full-v2.gd')))fs.writeFileSync(path.join(root,'work/knight-full-v2.gd'),s);
const old='if str(key) in ["int","dmg_fire_bp","dmg_cold_bp","dmg_poison_bp","dmg_lightning_bp","dmg_arcane_bp","thorns","mana"] and Items.craft_error(item,"reroll",str(key),"knight")=="" and sim.has_mats(ForgeData.craft_cost(item,"reroll")):';
const replacement='var protected=(str(key)=="thorns" and str(cfg.asc)=="ironclad") or (str(key)=="dmg_fire_bp" and (str(cfg.asc)=="pyreknight" or str(cfg.basic).begins_with("k_kindle")))\n\t\t\t\tif not protected and str(key) in ["int","dmg_fire_bp","dmg_cold_bp","dmg_poison_bp","dmg_lightning_bp","dmg_arcane_bp","thorns","mana"] and Items.craft_error(item,"reroll",str(key),"knight")=="" and sim.has_mats(ForgeData.craft_cost(item,"reroll")):';
if(s.includes(old))s=s.replace(old,replacement);else if(!s.includes('var protected='))throw Error('Missing reroll rule');
const marker='\tledger = FileAccess.open(base+"-ledger.jsonl",';
if(!s.includes('affix_protection_v3')){const at=s.indexOf(marker);s=s.slice(0,at)+'\tif not rec.has("policy_changes"):\n\t\trec.policy_changes=[]\n\tif not rec.policy_changes.any(func(c):return str(c.id)=="affix_protection_v3"):\n\t\trec.policy_changes.append({"id":"affix_protection_v3","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Preserve ironclad thorns and pyreknight/kindle fire damage during bottleneck rerolls. No resource or equipment injection; natural prefix retained."})\n'+s.slice(at);}
fs.writeFileSync(f,s);fs.writeFileSync(path.join(root,'work/tests/knight-runtime/full.gd'),s);
const transitions=[];
for(const name of fs.readdirSync(path.join(root,'outputs')).filter(f=>/^骑士全系统-[a-z]+-\d+\.json$/.test(f))){const r=JSON.parse(fs.readFileSync(path.join(root,'outputs',name)));if(r.status!=='checkpoint_stop'&&r.status!=='time_limit'&&r.status!=='bloodmoon_cleared')throw Error('Still running '+name);const log=path.join(root,'work/logs/knight-full-'+r.route+'-'+r.seed+'-.log'),prefix=path.join(root,'work/logs/knight-full-'+r.route+'-'+r.seed+'-v2-prefix.log');if(fs.existsSync(log)&&!fs.existsSync(prefix))fs.copyFileSync(log,prefix);transitions.push({file:name,status:r.status,seconds:r.final.seconds,level:r.final.level,difficulty:r.final.difficulty,deaths:r.deaths.length});}
fs.writeFileSync(path.join(root,'work/logs/knight-policy-changes.json'),JSON.stringify({date:'2026-12-11',oldSHA256:crypto.createHash('sha256').update(fs.readFileSync(path.join(root,'work/knight-full-v2.gd'))).digest('hex'),newSHA256:crypto.createHash('sha256').update(s).digest('hex'),transitions},null,2));
for(const r of transitions){const p=path.join(root,'work/tmp/stop-'+r.file.match(/骑士全系统-(.+)\.json/)[1]);if(fs.existsSync(p))fs.unlinkSync(p);}
console.log(JSON.stringify({transitions,bytes:s.length}));
