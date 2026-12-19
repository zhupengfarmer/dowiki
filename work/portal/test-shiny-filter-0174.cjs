'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),{spawnSync}=require('child_process');
const root=path.resolve(__dirname,'../..'),dir=path.join(root,'work/tests/shiny-filter-0174'),logs=path.join(root,'work/logs/shiny-filter-0174'),engine=path.join(root,'work/deps/planner-engine');
for(const d of [dir,logs]){fs.mkdirSync(d,{recursive:true});if(!fs.realpathSync(d).toLowerCase().startsWith('e:\\codex\\'))throw Error('Storage destination');}
for(const d of ['core','game'])fs.cpSync(path.join(engine,d),path.join(dir,d),{recursive:true});
const prov=JSON.parse(fs.readFileSync(path.join(root,'work/logs/game-update-20261213/source-provenance.json'),'utf8'));
const verified=[];
for(const v of prov.verified){const rel=v.path.replace(/\.gdc$/,'.gd'),src=path.join(root,'outputs/recovered',rel);const hash=crypto.createHash('sha256').update(fs.readFileSync(src)).digest('hex');if(hash!==v.recovered)throw Error('Source mismatch '+rel);verified.push({path:rel,sha256:hash});fs.copyFileSync(src,path.join(dir,rel));}
fs.copyFileSync(path.join(engine,'project.godot'),path.join(dir,'project.godot'));
fs.copyFileSync(path.join(__dirname,'test-shiny-filter-0174.gd'),path.join(dir,'test.gd'));
fs.writeFileSync(path.join(logs,'source-verification.json'),JSON.stringify({installedPackageSha256:prov.installedPackageSha256,verified},null,2));
const env={...process.env,TEMP:path.join(root,'work/tmp'),TMP:path.join(root,'work/tmp'),TMPDIR:path.join(root,'work/tmp'),APPDATA:path.join(dir,'user'),LOCALAPPDATA:path.join(dir,'user')};
for(const [name,args]of [['import',['--editor','--import','--quit']],['run',['--script','test.gd']]]){const r=spawnSync(path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),['--headless','--path',dir,...args,'--log-file',path.join(logs,name+'.log')],{env,windowsHide:true,encoding:'utf8',timeout:120000,maxBuffer:5e6});fs.writeFileSync(path.join(logs,name+'-output.log'),(r.stdout||'')+'\n'+(r.stderr||''));if(r.error||r.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(r.stdout+r.stderr)){if(fs.existsSync(path.join(dir,'result.json')))fs.copyFileSync(path.join(dir,'result.json'),path.join(logs,'result.json'));throw Error((r.stdout+r.stderr).slice(-7000));}}
fs.copyFileSync(path.join(dir,'result.json'),path.join(logs,'result.json'));
const result=JSON.parse(fs.readFileSync(path.join(logs,'result.json')));console.log(JSON.stringify(result,null,2));
