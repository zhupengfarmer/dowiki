'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),runtime=path.join(root,'work/tests/endgame-wiki-20261212'),logs=path.join(root,'work/logs/endgame-wiki-20261212');
for(const dir of [runtime,logs,path.join(runtime,'core'),path.join(runtime,'game'),path.join(runtime,'user')]){fs.mkdirSync(dir,{recursive:true});if(!fs.realpathSync(dir).toLowerCase().startsWith('e:\\codex\\'))throw Error('Unexpected physical destination '+dir);}
const hash=b=>crypto.createHash('sha256').update(b).digest('hex'),proof=require('../logs/game-update-20261212/source-provenance.json'),idx=require('../../outputs/pck-index.json');
if(hash(fs.readFileSync(idx.input))!==proof.installedPackageSha256)throw Error('Installed package changed; fresh recovery required');
for(const e of proof.verified){const name=e.path.replace(/\.gdc$/,'.gd'),data=fs.readFileSync(path.join(root,'outputs/recovered',name));if(hash(data)!==e.recovered)throw Error('Recovered source mismatch '+name);fs.writeFileSync(path.join(runtime,name),data);}
const freshRecovery=path.join(runtime,'recovered-selected'),selected=[];
for(const group of ['core','game'])for(const file of fs.readdirSync(path.join(freshRecovery,group)).filter(x=>x.endsWith('.gd'))){const name=group+'/'+file,data=fs.readFileSync(path.join(freshRecovery,name)),existing=fs.readFileSync(path.join(root,'outputs/recovered',name));if(hash(data)!==hash(existing))throw Error('Fresh recovery differs '+name);selected.push({path:name,sha256:hash(data)});}
fs.writeFileSync(path.join(logs,'fresh-recovery-comparison.json'),JSON.stringify({gameVersion:proof.gameVersion,allMatch:true,files:selected},null,2));
fs.copyFileSync(path.join(root,'outputs/recovered/game/i18n.gd'),path.join(runtime,'game/i18n.gd'));
fs.copyFileSync(path.join(__dirname,'endgame-runtime.gd'),path.join(runtime,'test.gd'));
fs.writeFileSync(path.join(runtime,'project.godot'),'config_version=5\n[application]\nconfig/name="Isolated endgame wiki audit"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="EndgameWiki20261212"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
fs.writeFileSync(path.join(logs,'source-provenance.json'),JSON.stringify({...proof,reaEvidence:'ev_45ee7fae56ddab71c008f4be61ed44285a6f444d449bcfc8be72228bede06f8d',runtime:'unmodified recovered Godot core; synthetic state; no network or player saves'},null,2));
console.log('Prepared '+proof.verified.length+' unmodified core scripts for '+proof.gameVersion);
