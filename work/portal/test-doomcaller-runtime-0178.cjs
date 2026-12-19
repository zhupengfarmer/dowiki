'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),{spawnSync}=require('child_process');
const root=path.resolve(__dirname,'../..'),dir=path.join(root,'work/tests/doomcaller-runtime-0178'),log=path.join(root,'work/logs/game-update-20261215b');
fs.mkdirSync(dir,{recursive:true});
for(const folder of ['core','game']){
 const source=path.join(root,'work/deps/planner-engine',folder),target=path.join(dir,folder);fs.mkdirSync(target,{recursive:true});
 for(const f of fs.readdirSync(source).filter(x=>x.endsWith('.gd')&&x!=='sim.gd')){const original=path.join(root,'outputs/recovered',folder,f);fs.copyFileSync(fs.existsSync(original)?original:path.join(source,f),path.join(target,f));}
}
const sim=path.join(root,'outputs/recovered/core/sim.gd');
fs.copyFileSync(sim,path.join(dir,'core/sim.gd'));fs.copyFileSync(path.join(__dirname,'test-doomcaller-runtime-0178.gd'),path.join(dir,'test.gd'));
fs.writeFileSync(path.join(dir,'project.godot'),'config_version=5\n[application]\nconfig/name="Doomcaller original runtime regression"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="DoomcallerNativeTests"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
const env={...process.env,TEMP:path.join(root,'work/tmp'),TMP:path.join(root,'work/tmp'),TMPDIR:path.join(root,'work/tmp'),APPDATA:path.join(dir,'user'),LOCALAPPDATA:path.join(dir,'user')};
for(const[name,args]of [['import',['--editor','--import','--quit']],['run',['--script','test.gd']]]){const r=spawnSync(path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),['--headless','--path',dir,...args,'--log-file',path.join(log,'doomcaller-native-'+name+'.log')],{env,windowsHide:true,encoding:'utf8',timeout:60000,maxBuffer:4e6});fs.writeFileSync(path.join(log,'doomcaller-native-'+name+'-output.log'),r.stdout+'\n'+r.stderr);if(r.error||r.status||/SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(r.stdout+r.stderr))throw Error((r.stdout+r.stderr).slice(-7000));}
const data=JSON.parse(fs.readFileSync(path.join(dir,'validation.json')));data.originalSimSha256=crypto.createHash('sha256').update(fs.readFileSync(sim)).digest('hex');fs.writeFileSync(path.join(log,'doomcaller-native-validation.json'),JSON.stringify(data,null,2));console.log({pass:data.pass,total:data.total,failures:data.failures});
