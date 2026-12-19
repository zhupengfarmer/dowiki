const fs=require('fs'),path=require('path'),{spawnSync}=require('child_process');
const root=path.resolve(__dirname,'../..'),dir=path.join(root,'work/tests/systems-0178'),log=path.join(root,'work/logs/game-update-20261215b');
fs.mkdirSync(dir,{recursive:true});
for(const p of ['core','game'])fs.cpSync(path.join(root,'work/deps/planner-engine',p),path.join(dir,p),{recursive:true});
for(const p of ['core','game'])for(const f of fs.readdirSync(path.join(root,'work/reproduction/game-update-20261215b',p))){if(f.endsWith('.gd'))fs.copyFileSync(path.join(root,'work/reproduction/game-update-20261215b',p,f),path.join(dir,p,f));}
// Keep the test game tree restricted to the planner's UI-free stubs.
for(const f of fs.readdirSync(path.join(dir,'game')))if(!fs.existsSync(path.join(root,'work/deps/planner-engine/game',f)))fs.rmSync(path.join(dir,'game',f));
fs.copyFileSync(path.join(root,'work/deps/planner-engine/project.godot'),path.join(dir,'project.godot'));
fs.copyFileSync(path.join(__dirname,'test-systems-0178.gd'),path.join(dir,'test.gd'));
const env={...process.env,TEMP:path.join(root,'work/tmp'),TMP:path.join(root,'work/tmp'),TMPDIR:path.join(root,'work/tmp'),APPDATA:path.join(dir,'user'),LOCALAPPDATA:path.join(dir,'user')};
for(const [name,args]of [['import',['--editor','--import','--quit']],['run',['--script','test.gd']]]){
 const r=spawnSync(path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),['--headless','--path',dir,...args,'--log-file',path.join(log,'systems-'+name+'.log')],{env,windowsHide:true,encoding:'utf8',timeout:90000,maxBuffer:4e6});
 fs.writeFileSync(path.join(log,'systems-'+name+'-output.log'),r.stdout+'\n'+r.stderr);
 if(r.error||r.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(r.stdout+r.stderr))throw Error((r.stdout+r.stderr).slice(-6000));
}
fs.copyFileSync(path.join(dir,'systems-native-validation.json'),path.join(log,'systems-native-validation.json'));
const r=JSON.parse(fs.readFileSync(path.join(log,'systems-native-validation.json')));console.log({pass:r.pass,checks:r.checks});
