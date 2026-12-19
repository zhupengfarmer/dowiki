'use strict';
const fs=require('fs'),crypto=require('crypto');let s=fs.readFileSync('work/knight-full-adaptive.gd','utf8');
s=s.replace('["ward","ward2"]','["ward","ward2","spin"]');
s=s.replace('\t\tcfg.plan="titan_ward"','\t\tcfg.plan="titan_ward"\n\tif args.size()>5 and str(args[5])=="spin":\n\t\tcfg.strong="k_tempest"\n\t\tcfg.specials=["k_banner","k_leash"]');
const a=s.indexOf('\tledger = FileAccess.open(base+"-ledger.jsonl",');
s=s.slice(0,a)+'\tif not rec.policy_changes.any(func(c):return str(c.id)=="bloodmoon_tempest_v5"):\n\t\trec.policy_changes.append({"id":"bloodmoon_tempest_v5","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Natural continuation after GL20 laboratory comparison: acquire untrained tempest and leash legally; preserve actual GL and train by combat, no injected skill XP. Move existing banner between special slots."})\n'+s.slice(a);
s=s.replace('\t\tvar old = sim.stone_at(i)','\t\tvar from=sim.stone_slot_of(id)\n\t\tif from>=0 and from!=i:\n\t\t\tact(sim,{"a":"stone_move","slot":from,"idx":i})\n\t\tvar old = sim.stone_at(i)');
fs.writeFileSync('work/knight-full-spin.gd',s);fs.writeFileSync('work/tests/knight-runtime/full-spin.gd',s);console.log(JSON.stringify({bytes:s.length,sha256:crypto.createHash('sha256').update(s).digest('hex')}));
