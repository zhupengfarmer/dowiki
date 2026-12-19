'use strict';
const fs=require('fs'),src=fs.readFileSync('work/knight-matrix.gd','utf8');
function func(name){const a=src.indexOf('func '+name+'(');let b=src.indexOf('\nfunc ',a+1);if(b<0)b=src.length;return src.slice(a,b);}
const setSkills=func('skills').replace('\t\tif sim.ability_slots()[i]==id','\t\tvar from=sim.stone_slot_of(id)\n\t\tif from>=0 and from!=i:\n\t\t\tact(sim,{"a":"stone_move","slot":from,"idx":i})\n\t\tif sim.ability_slots()[i]==id');
const gd='extends SceneTree\nconst ROOT="E:/codex/workspace/地下城"\nvar plans: Dictionary\nvar errors: Array=[]\n'+func('act')+'\n'+setSkills+'\n'+fs.readFileSync('work/knight-late-lab-body.gd','utf8');
fs.writeFileSync('work/knight-late-lab.gd',gd);fs.writeFileSync('work/tests/knight-runtime/late-lab.gd',gd);
