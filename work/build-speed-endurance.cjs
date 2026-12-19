const fs=require('fs');
let s=fs.readFileSync('work/speed-boundary-lab.gd','utf8')
.replace('for plan_id in ["titan_speed","titan_ward","titan_siege_ward"]:','for plan_id in ["titan_ward"]:')
.replace('var ascs=["ironclad","warlord","pyreknight"] if cls=="knight" else ["stoneguard","stonefist","earthshaker"]','var ascs=["pyreknight","ironclad"] if cls=="knight" else ["stonefist"]')
.replace('for map_id in [[4,7],[10,7]]:','for map_id in [[10,7]]:')
.replace('for i in 18000:','for i in 72000:')
.replace('rows.append(row)','row.enemies=sim.st.enemies.duplicate(true)\n\t\t\t\t\tprint("ENDURANCE ROW ",plan_id," ",asc," ",seed_value," ",row.status," ",row.seconds)\n\t\t\t\t\trows.append(row)')
.replace('-速度生存边界复核.json','-血月终图长战复核.json');
fs.writeFileSync('work/speed-endurance.gd',s);fs.writeFileSync('work/tests/knight-runtime/speed-endurance.gd',s);
