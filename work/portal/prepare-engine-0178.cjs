const fs=require('fs'),path=require('path');
let s=fs.readFileSync('work/portal/build-planner-engine.cjs','utf8').replaceAll('game-update-20261215','game-update-20261215b');
const start=s.indexOf("replace('\\t\\t\\t\\t\\t\\tvar d: int = _proc(i, pmv, str(pulse");
if(start<0)throw Error('Old pulse instrumentation missing');
s=s.slice(0,start)+s.slice(s.indexOf('\n',start)+1);
const anchor="fs.writeFileSync(path.join(dest,'core/sim.gd'),sim);";
const addition=String.raw`// Pulse code moved to a shared function in game 0.53.178.
replace('func _aura_pulse(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void :', 'func _aura_pulse(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void:\n\tvar saved: String = qa_scope\n\tqa_scope = "aura:" + psid\n\t_aura_pulse_impl(psid,pulse,blv,scale)\n\tqa_scope = saved\n\nfunc _aura_pulse_impl(psid: String, pulse: Dictionary, blv: int, scale: int = 10000) -> void :');
replace('func _aura_release(ak: String, g: int, lv: int, boost: int = 10000) -> void :', 'func _aura_release(ak: String, g: int, lv: int, boost: int = 10000) -> void:\n\tvar saved: String = qa_scope\n\tqa_scope = "aura:" + AURA_BUFFS[ak]\n\t_aura_release_impl(ak,g,lv,boost)\n\tqa_scope = saved\n\nfunc _aura_release_impl(ak: String, g: int, lv: int, boost: int = 10000) -> void :');
replace('\tqa_pending.factors.critical = float(10000 + crit_nohit()', '\tif qa_scope.begins_with("aura:"):\n\t\tvar askill: float = float(maxi(0,10000 + int(hs.get("special_bp",0)) + bfv("special_bp") + int(aam.get("dmg",0)))) / 10000.0\n\t\tvar amore: float = float(maxi(0,10000 + int(aam.get("more",0)))) / 10000.0\n\t\tqa_pending.factors.coefficient /= maxf(0.000001,askill * amore)\n\t\tqa_pending.factors.skill = askill\n\t\tqa_pending.factors.skillMore = amore\n\tqa_pending.factors.critical = float(10000 + crit_nohit()');
`;
// Verify actual signature before rewriting, so a game update cannot silently skip it.
const sim=fs.readFileSync('outputs/recovered/core/sim.gd','utf8');
const signature=sim.match(/^func _aura_release.*$/m)?.[0];
if(!signature)throw Error('Release signature missing');
let a=addition.replaceAll('func _aura_release(ak: String, g: int, lv: int, boost: int = 10000) -> void :',signature);
s=s.replace(anchor,a+'\n'+anchor);
fs.writeFileSync('work/portal/build-planner-engine.cjs',s);
let w=fs.readFileSync('work/portal/planner-engine.gd','utf8').replace('"version":"1.20.0"','"version":"1.21.0"');
w=w.replace('\th.an = b.an.duplicate()','\th.an = b.an.duplicate()\n\tif str(b.c) == "doomcaller": h.auras = b.get("au",["ember","",""]).duplicate()');
w=w.replace('\tsim.st.phase = "fight"','\tif sim.is_wyrm(): sim._aura_sync()\n\tsim.st.phase = "fight"');
w=w.replace('\tvar cuts: Array = []','\tif sim.is_wyrm():\n\t\tbuffs.glow = sim.buff_max("glow")\n\t\tlevels.glow = sim.aura_level()\n\tvar cuts: Array = []');
w=w.replace('\tif ab.has("spend"):\n\t\tvar sid:', '\tif ab.has("need") and sim.buff_stacks(str(ab.need[0])) < int(ab.need[1]):\n\t\treasons.append({"kind":"buff","id":str(ab.need[0]),"have":sim.buff_stacks(str(ab.need[0])),"need":int(ab.need[1]),"max":sim.buff_max(str(ab.need[0]))})\n\tif ab.has("spend"):\n\t\tvar sid:');
// Permanent passive auras must not turn each skill preview into an arbitrary 60-second total.
// They are previewed separately over a fixed one-second period below.
w=w.replace('if Defs.BUFFS[buffid].has("pulse") and not str(sim.qa_buffs.get(buffid, "")).begins_with("m:"):', 'if Defs.BUFFS[buffid].has("pulse") and not Defs.BUFFS[buffid].has("aura") and not str(sim.qa_buffs.get(buffid, "")).begins_with("m:"):');
w=w.replace('if str(group.source).begins_with("m:") or str(group.source) == "baseline": continue','if str(group.source).begins_with("m:") or str(group.source) == "baseline": continue');
// Keep passive aura damage out of independent active-skill previews, while Judgment retains its pulses.
w=w.replace('\t\tvar summary = summarize_compact(sim)','\t\tif sim.is_wyrm() and id != "wb_dragon":\n\t\t\tfor ak in sim.qa_aggregates.keys():\n\t\t\t\tif str(sim.qa_aggregates[ak].source).begins_with("aura:"): sim.qa_aggregates.erase(ak)\n\t\tvar summary = summarize_compact(sim)');
// A dedicated aura snapshot has a precise period and includes its native on/off conditions.
w=w.replace('\treturn out\n', '\treturn out\n');
const tail='\t# A pet is evaluated per rule activation.';
w=w.replace(tail,'\tout.auras = []\n\tif sim.is_wyrm():\n\t\tfor ak: String in KitData.WYRM_AURA_ORDER:\n\t\t\tif not sim.aura_on(ak): continue\n\t\t\tvar sid: String = Sim.AURA_BUFFS[ak]\n\t\t\tvar pulse: Dictionary = Defs.BUFFS[sid].get("pulse",{})\n\t\t\tif pulse.is_empty(): continue\n\t\t\tvar probe = fresh(b,73487,true,false)\n\t\t\tfor n in maxi(1,1000 / int(pulse.get("iv",1000))): probe._aura_pulse(sid,pulse,probe.aura_level())\n\t\t\tout.auras.append({"id":ak,"status":sid,"periodMs":1000,"zeal":probe.glow_eff(),"summary":summarize_compact(probe)})\n'+tail);
fs.writeFileSync('work/portal/planner-engine.gd',w);
