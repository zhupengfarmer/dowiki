const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'..'),out=path.join(root,'work/tests/knight-shipped');
let cache=fs.readFileSync(path.join(root,'work/tests/knight-runtime/.godot/global_script_class_cache.cfg'),'utf8');
fs.writeFileSync(path.join(out,'.godot/global_script_class_cache.cfg'),cache);
for(const n of fs.readdirSync(path.join(root,'outputs/recovered/core')).filter(n=>n.endsWith('.gd'))){
 fs.writeFileSync(path.join(out,'core',n+'.remap'),'[remap]\npath="res://core/'+n+'c"\n');
}
