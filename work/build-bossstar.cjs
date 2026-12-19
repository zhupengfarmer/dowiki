const fs=require('fs');let s=fs.readFileSync('work/monk-full-boss.gd','utf8');
s=s.replace('allocate(sim,"titan_siege_ward","stonefist")','allocate(sim,"artificer","stonefist")');
const init='\tif not rec.policy_changes.any(func(c):return str(c.id)=="measured_boss_stars_v10"):\n\t\trec.policy_changes.append({"id":"measured_boss_stars_v10","tick":sim.st.tick,"level":sim.st.hero.lvl,"change":"Switch to legally allocated artificer main/clockmaster/duelmaster/windrunner after same-earned-gear boss matrix cleared2/2. Preserve all prior time, failures and resources; natural full-map validation follows."})\n\t\tfor idx in range(3,-1,-1):\n\t\t\tact(sim,{"a":"star_slot","idx":idx,"to":""})\n\t\tblocked={}\n\t\tfarm_left=0\n';
s=s.replace('\tact(sim,{"a":"adv","on":false})',init+'\tact(sim,{"a":"adv","on":false})');
fs.writeFileSync('work/monk-full-bossstar.gd',s);fs.writeFileSync('work/tests/knight-runtime/full-bossstar-monk.gd',s);
