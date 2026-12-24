'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const root=require('../scripts/env.cjs').setup();
const fixture=path.join(root,'work/tests/strike-0182');
for(const sub of ['','core','game','user','cache']){const dir=path.join(fixture,sub);fs.mkdirSync(dir,{recursive:true});if(!fs.realpathSync(dir).toLowerCase().startsWith('e:\\codex\\'))throw Error(dir);}
const proof=require('./logs/game-update-20261223/source-provenance.json');
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
if(sha(fs.readFileSync('F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck'))!==proof.installedPackageSha256)throw Error('Installed game changed');
for(const p of proof.verified){const rel=p.path.slice(0,-1),buf=fs.readFileSync(path.join(root,'outputs/recovered',rel));if(sha(buf)!==p.recovered)throw Error(rel);fs.writeFileSync(path.join(fixture,rel),buf);}
fs.copyFileSync(path.join(root,'outputs/recovered/game/i18n.gd'),path.join(fixture,'game/i18n.gd'));
fs.writeFileSync(path.join(fixture,'project.godot'),'config_version=5\n[application]\nconfig/name="Strike 182 offline"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="Strike182"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
fs.mkdirSync(path.join(root,'work/logs/strike-0182'),{recursive:true});
fs.writeFileSync(path.join(root,'work/logs/strike-0182/provenance.json'),JSON.stringify({game:proof.gameVersion,package:proof.installedPackageSha256,verifiedCoreScripts:proof.verified.length,scope:'Unmodified recovered game rules in isolated offline fixture; no player save or online game process.'},null,2));
console.log(fixture);
