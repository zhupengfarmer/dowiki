'use strict';
const fs=require('fs'),path=require('path'),assert=require('assert');
const root=fs.realpathSync(path.resolve(__dirname,'..'));assert(root.toLowerCase().startsWith('e:\\codex\\'));process.chdir(root);
const source='work/reproduction';
for(const project of ['knight-runtime','knight-shipped','knight-visual']){
const src=path.join(source,project),dst=path.join('work/tests',project);fs.mkdirSync(dst,{recursive:true});
for(const f of fs.readdirSync(src))if(fs.statSync(path.join(src,f)).isFile())fs.copyFileSync(path.join(src,f),path.join(dst,f));
if(project==='knight-visual')continue;
const core=path.join(dst,'core');fs.mkdirSync(core,{recursive:true});
for(const f of fs.readdirSync('outputs/recovered/core').filter(f=>f.endsWith('.gd'))){
if(project==='knight-runtime')fs.copyFileSync(path.join('outputs/recovered/core',f),path.join(core,f));
else{fs.copyFileSync(path.join('outputs/recovered/.autoconverted/core',f+'c'),path.join(core,f+'c'));fs.writeFileSync(path.join(core,f+'.remap'),'[remap]\npath="res://core/'+f+'c"\n');}
}
let registry=[];for(const f of [...fs.readdirSync('outputs/recovered/core').filter(f=>f.endsWith('.gd')).map(f=>({disk:'outputs/recovered/core/'+f,url:'res://core/'+f})),...fs.readdirSync(dst).filter(f=>f.endsWith('.gd')).map(f=>({disk:path.join(dst,f),url:'res://'+f}))]){
const text=fs.readFileSync(f.disk,'utf8'),name=text.match(/^class_name\s+(\w+)/m)?.[1];if(!name)continue;const base=text.match(/^extends\s+(\w+)/m)?.[1]||'RefCounted';registry.push({name,base,url:f.url});}
registry.sort((a,b)=>a.name.localeCompare(b.name));
const body='list=['+registry.map(x=>'{\n"base": &"'+x.base+'",\n"class": &"'+x.name+'",\n"icon": "",\n"is_abstract": false,\n"is_tool": false,\n"language": &"GDScript",\n"path": "'+x.url+'"\n}').join(', ')+']\n';
fs.mkdirSync(path.join(dst,'.godot'),{recursive:true});fs.writeFileSync(path.join(dst,'.godot/global_script_class_cache.cfg'),body);
}
for(const c of ['knight','monk'])for(const d of ['roaming','local'])fs.mkdirSync('work/cache/'+c+'-godot/'+d,{recursive:true});fs.mkdirSync('work/tmp',{recursive:true});console.log('Restored isolated test projects from retained scripts and original core artifacts.');
