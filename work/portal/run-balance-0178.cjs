'use strict';
const fs=require('fs'),path=require('path'),{spawnSync}=require('child_process');
const root=path.resolve(__dirname,'../..'),dir=path.join(root,'work/tests/balance-0178'),logs=path.join(root,'work/logs/game-update-20261215b');
fs.mkdirSync(dir,{recursive:true});
for(const p of ['core','game'])fs.cpSync(path.join(root,'work/deps/planner-engine',p),path.join(dir,p),{recursive:true});
for(const f of fs.readdirSync(path.join(root,'work/reproduction/game-update-20261215b/core')))if(f.endsWith('.gd'))fs.copyFileSync(path.join(root,'work/reproduction/game-update-20261215b/core',f),path.join(dir,'core',f));
fs.copyFileSync(path.join(root,'work/deps/planner-engine/project.godot'),path.join(dir,'project.godot'));
fs.copyFileSync(path.join(__dirname,'test-balance-0178.gd'),path.join(dir,'test.gd'));
const env={...process.env,TEMP:path.join(root,'work/tmp'),TMP:path.join(root,'work/tmp'),TMPDIR:path.join(root,'work/tmp'),APPDATA:path.join(dir,'user'),LOCALAPPDATA:path.join(dir,'user')};
for(const [name,args]of [['import',['--editor','--import','--quit']],['run',['--script','test.gd']]]){
 const r=spawnSync(path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),['--headless','--path',dir,...args,'--log-file',path.join(logs,'balance-'+name+'.log')],{env,windowsHide:true,encoding:'utf8',timeout:60000,maxBuffer:4e6});
 fs.writeFileSync(path.join(logs,'balance-'+name+'-output.log'),r.stdout+'\n'+r.stderr);
 if(r.error||r.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(r.stdout+r.stderr))throw Error((r.stdout+r.stderr).slice(-6000));
}
fs.copyFileSync(path.join(dir,'validation.json'),path.join(logs,'balance-native-validation.json'));
console.log(JSON.parse(fs.readFileSync(path.join(dir,'validation.json'))));
