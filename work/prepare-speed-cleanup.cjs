'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert'),crypto=require('crypto');
const root=fs.realpathSync(path.resolve(__dirname,'..'));assert(root.toLowerCase().startsWith('e:\\codex\\'));process.chdir(root);
const report={root,retained:[],targets:[]};
for(const project of ['knight-runtime','knight-shipped','knight-visual']){
const src='work/tests/'+project,dst='work/reproduction/'+project;fs.mkdirSync(dst,{recursive:true});
for(const f of fs.readdirSync(src))if(fs.statSync(path.join(src,f)).isFile()&&(f.endsWith('.gd')||f==='project.godot'||(project==='knight-visual'&&f.endsWith('.json')))){
fs.copyFileSync(path.join(src,f),path.join(dst,f));assert.equal(fs.readFileSync(path.join(src,f)).compare(fs.readFileSync(path.join(dst,f))),0);report.retained.push(path.join(dst,f));}
}
const old='work/tests/knight-runtime/bench-commander-state.json',to='work/logs/knight-bench-inputs/bench-commander-state.json';fs.copyFileSync(old,to);assert.deepStrictEqual(JSON.parse(fs.readFileSync(old)),JSON.parse(fs.readFileSync(to)));report.retained.push(to);
const lab='outputs/骑士自然装备星盘复核-commander.json';let r=JSON.parse(fs.readFileSync(lab));r.source=path.join(root,to).replaceAll('\\','/');r.inputRelocation={original:'E:/codex/workspace/地下城/'+old,retained:r.source,sha256:crypto.createHash('sha256').update(fs.readFileSync(to)).digest('hex')};fs.writeFileSync(lab,JSON.stringify(r,null,2));
const dirs=['work/tests/knight-runtime','work/tests/knight-shipped','work/tests/knight-visual','work/cache/knight-godot','work/cache/monk-godot','work/cache/knight-visual-browser','work/cache/speed-guide-browser'];
function inventory(dir){let n=0,bytes=0;for(let e of fs.readdirSync(dir,{withFileTypes:true})){let p=path.join(dir,e.name);assert(!fs.lstatSync(p).isSymbolicLink(),'Preserve link '+p);if(e.isDirectory()){let x=inventory(p);n+=x.files;bytes+=x.bytes;}else{n++;bytes+=fs.statSync(p).size;}}return{files:n,bytes};}
for(const d of dirs){let absolute=fs.realpathSync(d);assert(absolute.toLowerCase().startsWith(root.toLowerCase()+'\\work\\'));assert(!fs.lstatSync(d).isSymbolicLink());report.targets.push({path:absolute,...inventory(d)});}
for(const e of fs.readdirSync('work/tmp',{withFileTypes:true}))if(e.isFile()&&e.name.startsWith('stop-'))report.targets.push({path:fs.realpathSync(path.join('work/tmp',e.name)),files:1,bytes:fs.statSync(path.join('work/tmp',e.name)).size});
fs.writeFileSync('work/logs/speed-cleanup-plan.json',JSON.stringify(report,null,2));console.log(JSON.stringify({retained:report.retained.length,targets:report.targets,bytes:report.targets.reduce((a,b)=>a+b.bytes,0)}));
