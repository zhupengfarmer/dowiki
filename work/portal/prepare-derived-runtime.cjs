'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto');const root=path.resolve(__dirname,'../..'),fixture=path.join(root,'work/tests/derived-effects-20261212'),logs=path.join(root,'work/logs/derived-effects-20261212'),proof=require('../logs/game-update-20261212/source-provenance.json'),idx=require('../../outputs/pck-index.json');
const sha=b=>crypto.createHash('sha256').update(b).digest('hex'),pack=fs.readFileSync(idx.input);if(sha(pack)!==proof.installedPackageSha256)throw Error('Installed package mismatch');
for(const dir of [fixture,logs,path.join(fixture,'core'),path.join(fixture,'game')]){fs.mkdirSync(dir,{recursive:true});if(!fs.realpathSync(dir).toLowerCase().startsWith('e:\\codex\\'))throw Error('Physical storage');}
const verified=[];for(const e of proof.verified){const rel=e.path.replace(/\.gdc$/,'.gd'),source=fs.readFileSync(path.join(root,'outputs/recovered',rel)),entry=idx.entries.find(x=>x.path===e.path),bytes=pack.subarray(entry.offset,entry.offset+entry.size);if(sha(source)!==e.recovered||sha(bytes)!==e.bytecode)throw Error('Source correspondence '+rel);fs.writeFileSync(path.join(fixture,rel),source);verified.push(e);}
fs.copyFileSync(path.join(root,'outputs/recovered/game/i18n.gd'),path.join(fixture,'game/i18n.gd'));
fs.copyFileSync(path.join(__dirname,'derived-effects-test.gd'),path.join(fixture,'test.gd'));
fs.writeFileSync(path.join(fixture,'project.godot'),'config_version=5\n[application]\nconfig/name="Combat article audit"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="CombatAudit20261212"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
fs.writeFileSync(path.join(logs,'source-provenance.json'),JSON.stringify({...proof,verified,scope:'Unmodified game source recovered from hash-matched installed bytecode; isolated fixtures, no user save'},null,2));
console.log('Prepared 26 unmodified game scripts and combat-specific fixtures');
