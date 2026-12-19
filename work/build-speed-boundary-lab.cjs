const fs=require('fs');
let full=fs.readFileSync('work/knight-full-speed.gd','utf8');
let s='extends SceneTree\nconst ROOT="E:/codex/workspace/地下城"\nvar plans: Dictionary\nvar errors: Array=[]\nvar cfg: Dictionary={}\n';
s+='func act(sim: Sim,it: Dictionary,required: bool=true) -> String:\n\tvar e=sim.apply_intent(it)\n\tif required and e!="":\n\t\terrors.append({"intent":it,"error":e,"level":sim.st.hero.lvl})\n\treturn e\n';
s+=full.slice(full.indexOf('func allocate('),full.indexOf('func snap('));
s+=fs.readFileSync('work/speed-boundary-lab-body.gd','utf8');
fs.writeFileSync('work/speed-boundary-lab.gd',s);fs.writeFileSync('work/tests/knight-runtime/speed-boundary-lab.gd',s);
