'use strict';
// Private runtime. Never copy this directory into the public Wiki.
const fs=require('fs'),path=require('path'),crypto=require('crypto'),{spawnSync}=require('child_process');
const root=path.resolve(__dirname,'../..'),dest=path.join(root,'work/deps/planner-engine'),proof=require('../logs/game-update-current/source-provenance.json');
if(proof.gameVersion!=='0.53.181')throw Error('Expected verified game 0.53.181');
const godot=process.env.PLANNER_GODOT||'E:/codex/workspace/地下城/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe';
for(const sub of ['work/tmp','work/logs/planner'])fs.mkdirSync(path.join(root,sub),{recursive:true});
for(const sub of ['','core','game','user'])fs.mkdirSync(path.join(dest,sub),{recursive:true});
if(!fs.realpathSync(dest).toLowerCase().startsWith('e:\\codex\\'))throw Error('Unsafe destination');
let sim='';
for(const p of proof.verified){const rel=p.path.replace(/\.gdc$/,'.gd'),b=fs.readFileSync(path.join(root,'outputs/recovered',rel));if(crypto.createHash('sha256').update(b).digest('hex')!==p.recovered)throw Error('Unverified source: '+rel);if(rel==='core/sim.gd')sim=b.toString();else fs.writeFileSync(path.join(dest,rel),b);}
function replace(a,b){if(!sim.includes(a))throw Error('Instrumentation anchor missing: '+a);sim=sim.replace(a,b);}
// Observations only: game operations and their order are preserved.
replace('var st: Dictionary = {}','var qa_aura_path: bool = false\nvar qa_rows: Array = []\nvar qa_pending: Dictionary = {}\nvar qa_scope: String = "skill"\nvar qa_dot: Dictionary = {}\nvar qa_buffs: Dictionary = {}\nvar qa_on: bool = true\nvar qa_compact: bool = false\nvar qa_aggregates: Dictionary = {}\n\nvar st: Dictionary = {}');
replace('func _rdo(a: Array, r: Dictionary, id: String, ctx: Dictionary) -> void :',`func _rdo(a: Array, r: Dictionary, id: String, ctx: Dictionary) -> void:
\tvar saved: String = qa_scope
\tqa_scope = str(r.get("from", "")) + ":" + str(r.get("src", ""))
\t_rdo_impl(a, r, id, ctx)
\tqa_scope = saved

func _rdo_impl(a: Array, r: Dictionary, id: String, ctx: Dictionary) -> void :`);
replace('func _proc(idx: int, pmv: int, type: String) -> int:',`func _proc(idx: int, pmv: int, type: String) -> int:
\tvar saved: Dictionary = qa_pending
\tqa_pending = qa_packet("proc", type, float(hs["hit"]), float(pmv) / 1000.0)
\tqa_pending.factors.critical = float(10000 + crit_nohit() * (int(hs["critdmg_bp"]) + bfv("critdmg_bp")) / 10000) / 10000.0
\tif idx >= 0:
\t\tqa_pending.factors.condition = 1.0 + float(maxi(0, _cond_bp(st["enemies"][idx], ""))) / 10000.0
\tvar result: int = _proc_impl(idx, pmv, type)
\tqa_pending = saved
\treturn result

func _proc_impl(idx: int, pmv: int, type: String) -> int:`);
replace('func _proc_flat(idx: int, d: int, type: String) -> int:',`func _proc_flat(idx: int, d: int, type: String) -> int:
\tvar saved: Dictionary = qa_pending
\tif qa_pending.is_empty():
\t\tqa_pending = {"path":"flat", "type":type, "source":qa_scope, "base":d, "factors":{}}
\tvar result: int = _proc_flat_impl(idx, d, type)
\tqa_pending = saved
\treturn result

func _proc_flat_impl(idx: int, d: int, type: String) -> int:`);
replace('func _apply_status(e: Dictionary, sid: String, stacks: int, lv: int) -> void :',`func _apply_status(e: Dictionary, sid: String, stacks: int, lv: int) -> void:
\tqa_dot[str(st["enemies"].find(e)) + ":" + sid] = qa_scope
\t_apply_status_impl(e, sid, stacks, lv)

func _apply_status_impl(e: Dictionary, sid: String, stacks: int, lv: int) -> void :`);
replace('func _buff(sid: String, lv: int, stacks: int = 1) -> void :',`func _buff(sid: String, lv: int, stacks: int = 1) -> void:
\tqa_buffs[sid] = qa_scope
\t_buff_impl(sid, lv, stacks)

func _buff_impl(sid: String, lv: int, stacks: int = 1) -> void :`);
replace('\tvar d: int = _typed(Sim.mulq(int(hs["hit"]), pmv, 1000), type)','\tqa_pending = qa_packet("direct", type, float(hs["hit"]), float(pmv) / 1000.0)\n\tqa_pending.skill = id\n\tvar d: int = _typed(Sim.mulq(int(hs["hit"]), pmv, 1000), type)');
replace('\td = Sim.mulq(d, _spread(), 1000)','\tqa_pending.factors.critical = 1.0 + (float(critdmg_bp) / 10000.0 if crit else 0.0)\n\tqa_pending.critChance = crit_bp\n\tqa_pending.critBonus = critdmg_bp\n\td = Sim.mulq(d, _spread(), 1000)');
replace('\tvar kind_key: String = "%s_bp" % kind','\tqa_pending.factors.condition = 1.0 + float(maxi(0, cond)) / 10000.0\n\tvar kind_key: String = "%s_bp" % kind');
replace('\tvar own: int = int(ctx["extra"])','\tqa_pending.factors.skill = 1.0 + float(bonus) / 10000.0\n\tvar own: int = int(ctx["extra"])');
replace('\tvar more: int = amv(id, "more")','\tqa_pending.factors.own = 1.0 + float(own) / 10000.0\n\tvar more: int = amv(id, "more")');
replace('\tif ctx.has("mult"):\n\t\td = Sim.mulq(d, int(ctx["mult"]), 10000)','\tqa_pending.factors.skillMore = float(maxi(0, 10000 + more)) / 10000.0\n\tqa_pending.factors.repeat = float(ctx.get("mult", 10000)) / 10000.0\n\tif ctx.has("mult"):\n\t\td = Sim.mulq(d, int(ctx["mult"]), 10000)');
replace('\tif int(hs.get("minion_more_bp", 0)) > 0 and _is_summon(id):','\tqa_pending.factors.summonMore = 1.0 + (float(int(hs.get("minion_more_bp",0))) / 10000.0 if _is_summon(id) else 0.0)\n\tif int(hs.get("minion_more_bp", 0)) > 0 and _is_summon(id):');
replace('\tvar fx: Dictionary = e["fx"]\n\tfor sid: String in fx.keys():\n\t\tvar cur: Array = fx[sid]', '\tvar fx: Dictionary = e["fx"]\n\tfor sid: String in fx.keys():\n\t\tvar cur: Array = fx[sid]');
replace('\t\t\t\tvar d: int = _enemy_take(e, tick_d, str(s["type"]))',`\t\t\t\tqa_pending = {"path":"dot", "type":str(s["type"]), "source":qa_dot.get(str(idx) + ":" + sid, "baseline"), "status":sid, "base":int(cur[2]) * int(cur[1]), "factors":{"condition":1.0 + float(maxi(0, cond)) / 10000.0, "critical":1.0 + (float(int(hs["critdmg_bp"]) + bfv("critdmg_bp")) / 10000.0 if dot_crit else 0.0)}}
\t\t\t\tvar d: int = _enemy_take(e, tick_d, str(s["type"]))`);
replace('\treturn d\n\n\n\n\nstatic var det_hits:',`\tif qa_on and not qa_pending.is_empty() and (qa_compact or qa_rows.size() < 12000):
\t\tvar group_key: String = str([qa_pending.source,qa_pending.path,qa_pending.type,qa_pending.get("status",""),qa_pending.get("skill","")])
\t\tif qa_compact and qa_aggregates.has(group_key):
\t\t\tqa_aggregates[group_key].total += d
\t\t\tqa_aggregates[group_key].count += 1
\t\t\tif st["enemies"].find(e) == 0: qa_aggregates[group_key].primary += d
\t\t\tqa_pending = {}
\t\t\treturn d
\t\tvar row: Dictionary = qa_pending.duplicate(true)
\t\trow.damage = d
\t\trow.target = st["enemies"].find(e)
\t\trow.at = int(st["tick"]) * Defs.TICK_MS
\t\trow.factors.hound = 2.0 if hound_x2() else 1.0
\t\trow.factors.vulnerable = 1.3 if e.get("fx", {}).has("vulnerable") else 1.0
\t\trow.factors.defense = 1.0 - float(_enemy_reduction_bp(e, type)) / 10000.0
\t\tvar amp: float = 1.0
\t\tfor sid: String in e.get("fx", {}):
\t\t\tvar sd: Dictionary = Defs.STATUS[sid]
\t\t\tif str(sd["kind"]) == "amp" and (str(sd.get("type", "")) == "" or str(sd["type"]) == type):
\t\t\t\tamp *= float(100 + int(sd["pct"]) * int(e["fx"][sid][1])) / 100.0
\t\trow.factors.status = amp
\t\tif qa_compact:
\t\t\tqa_aggregates[group_key] = {"source":row.source,"path":row.path,"type":row.type,"status":row.get("status",""),"skill":row.get("skill",""),"total":d,"primary":d if row.target==0 else 0,"count":1,"example":row}
\t\telse:
\t\t\tqa_rows.append(row)
\tqa_pending = {}
\treturn d

func qa_packet(path: String, type: String, base_value: float, coefficient: float) -> Dictionary:
\tvar key: String = "dmg_%s_bp" % type
\treturn {"path":path, "type":type, "source":qa_scope, "base":base_value, "factors":{"coefficient":coefficient, "typed":1.0 + float(int(hs["dmg_bp"]) + int(hs.get(key, 0)) + bfv(key) + cond_stat(key)) / 10000.0, "allMore":1.0 + float(more_bp()) / 10000.0}}

static var det_hits:`);
// Include native map-trait mitigation in the displayed damage factors.
replace('\t\td = maxi(1, Sim.mulq(d, (100 - int(wtr["ward_pct"])), 100))', '\t\tif not qa_pending.is_empty(): qa_pending.factors.ward = float(100 - int(wtr["ward_pct"])) / 100.0\n\t\td = maxi(1, Sim.mulq(d, (100 - int(wtr["ward_pct"])), 100))');
// Mark reactions and secondary procs with their actual origin.
replace('\t\t\tvar d: int = _proc(i, pmv, str(rd["type"]))','\t\t\tvar scope_before: String = qa_scope\n\t\t\tqa_scope = scope_before + ":reaction:" + rid if scope_before.begins_with("aura:") else "reaction:" + rid\n\t\t\tvar d: int = _proc(i, pmv, str(rd["type"]))\n\t\t\tqa_scope = scope_before');
replace('\t\tvar d: int = _proc(i, int(full["pm"]), str(full["type"]))','\t\tvar scope_before: String = qa_scope\n\t\tqa_scope = scope_before + ":aftershock:" + sid if scope_before.begins_with("aura:") else "aftershock:" + sid\n\t\tvar d: int = _proc(i, int(full["pm"]), str(full["type"]))\n\t\tqa_scope = scope_before');
// Pulse code moved to a shared function in game 0.53.178.
replace('func _aura_next(list: Array) -> void :', 'func _aura_next(list: Array) -> void:\n\tvar saved: String = qa_scope\n\tqa_scope = "aura:handover"\n\t_aura_next_impl(list)\n\tqa_scope = saved\n\nfunc _aura_next_impl(list: Array) -> void :');
replace('func _aura_pulse(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void :', 'func _aura_pulse(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void:\n\tvar saved: String = qa_scope\n\tvar saved_aura: bool = qa_aura_path\n\tqa_aura_path = true\n\tqa_scope = "aura:" + psid if Defs.BUFFS[psid].has("aura") else str(qa_buffs.get(psid,"buff:" + psid))\n\t_aura_pulse_impl(psid,pulse,blv,scale)\n\tqa_aura_path = saved_aura\n\tqa_scope = saved\n\nfunc _aura_pulse_impl(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void :');
replace('func _aura_release(ak: String, g: int, lv: int, scale: int = 10000) -> void :', 'func _aura_release(ak: String, g: int, lv: int, scale: int = 10000) -> void:\n\tvar saved: String = qa_scope\n\tvar saved_aura: bool = qa_aura_path\n\tqa_aura_path = true\n\tqa_scope = "aura:auto-release:" + AURA_BUFFS[ak] if saved == "aura:handover" else "release:" + AURA_BUFFS[ak]\n\t_aura_release_impl(ak,g,lv,scale)\n\tqa_aura_path = saved_aura\n\tqa_scope = saved\n\nfunc _aura_release_impl(ak: String, g: int, lv: int, scale: int = 10000) -> void :');
replace('\tqa_pending.factors.critical = float(10000 + crit_nohit()', '\tif qa_aura_path:\n\t\tvar askill: float = float(maxi(0,10000 + int(hs.get("special_bp",0)) + bfv("special_bp") + int(aam.get("dmg",0)))) / 10000.0\n\t\tvar amore: float = float(maxi(0,10000 + int(aam.get("more",0)))) / 10000.0\n\t\tqa_pending.factors.coefficient /= maxf(0.000001,askill * amore)\n\t\tqa_pending.factors.skill = askill\n\t\tqa_pending.factors.skillMore = amore\n\tqa_pending.factors.critical = float(10000 + crit_nohit()');

fs.writeFileSync(path.join(dest,'core/sim.gd'),sim);
fs.copyFileSync(path.join(root,'outputs/recovered/game/i18n.gd'),path.join(dest,'game/i18n.gd'));
fs.copyFileSync(path.join(__dirname,'planner-engine.gd'),path.join(dest,'worker.gd'));
fs.writeFileSync(path.join(dest,'project.godot'),'config_version=5\n[application]\nconfig/name="Dungekon planner"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="DungekonPlanner"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
const env={...process.env,TEMP:path.join(root,'work/tmp'),TMP:path.join(root,'work/tmp'),TMPDIR:path.join(root,'work/tmp'),APPDATA:path.join(dest,'user'),LOCALAPPDATA:path.join(dest,'user')};
const r=spawnSync(godot,['--headless','--path',dest,'--editor','--import','--quit','--log-file',path.join(root,'work/logs/planner/engine-import.log')],{env,windowsHide:true,encoding:'utf8',timeout:120000,maxBuffer:8e6});
fs.writeFileSync(path.join(root,'work/logs/planner/engine-import-output.log'),r.stdout+'\n'+r.stderr);
if(r.error||r.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(r.stdout+r.stderr))throw Error(r.error?.message||(r.stdout+r.stderr).slice(-5000));
fs.writeFileSync(path.join(dest,'provenance.json'),JSON.stringify({gameVersion:proof.gameVersion,installedPCK:proof.installedPackageSha256,verified:proof.verified,observationSourceHash:crypto.createHash('sha256').update(sim).digest('hex')},null,2));
console.log('Private planner engine built');
const meta=spawnSync(godot,['--headless','--path',dest,'--script','worker.gd','--log-file',path.join(root,'work/logs/planner/engine-metadata.log'),'--','metadata',path.join(root,'work/logs/planner/engine-metadata.json')],{env,windowsHide:true,encoding:'utf8',timeout:30000,maxBuffer:2e6});
if(meta.error||meta.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(meta.stdout+meta.stderr))throw Error(meta.stdout+meta.stderr);
