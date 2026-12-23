'use strict';
const fs = require('fs'), path = require('path'), crypto = require('crypto'), {spawnSync} = require('child_process');
const root = path.resolve(__dirname, '../..');
const fixture = path.join(root, 'work/tests/monster-0182');
const logs = path.join(root, 'work/logs/game-update-20261223');
const temp = path.join(root, 'work/tmp');
const proofPath = path.join(logs, 'source-provenance.json');
const proof = JSON.parse(fs.readFileSync(proofPath));
const sha = bytes => crypto.createHash('sha256').update(bytes).digest('hex');
if (proof.gameVersion !== '0.53.182' || proof.verifiedCoreScripts !== proof.verified.length) throw Error('Wrong source proof');
for (const dir of [fixture, logs, temp, path.join(root,'work/cache'), ...['core','game','user'].map(s=>path.join(fixture,s))]) {
  fs.mkdirSync(dir,{recursive:true});
  if (!fs.realpathSync(dir).toLowerCase().startsWith('e:\\codex\\')) throw Error('Physical storage '+dir);
}
for (const entry of proof.verified) {
  const relative = entry.path.replace(/\.gdc$/,'.gd');
  if (!/^core\/[a-z_]+\.gd$/.test(relative)) throw Error('Unexpected source path '+relative);
  const bytes = fs.readFileSync(path.join(root,'outputs/recovered',relative));
  if (sha(bytes) !== entry.recovered) throw Error('Source mismatch '+relative);
  fs.writeFileSync(path.join(fixture,relative),bytes);
}
const locale = fs.readFileSync(path.join(root,'outputs/recovered/game/i18n.gd'));
fs.writeFileSync(path.join(fixture,'game/i18n.gd'),locale);
fs.writeFileSync(path.join(fixture,'project.godot'),'config_version=5\n[application]\nconfig/name="Monster native export 181"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir_name="Monster181"\n[debug]\ngdscript/warnings/treat_warnings_as_errors=false\n[rendering]\nrenderer/rendering_method="gl_compatibility"\n');
fs.copyFileSync(path.join(__dirname,'monster-atlas-export-0182.gd'),path.join(fixture,'export.gd'));
const env = {...process.env,TEMP:temp,TMP:temp,TMPDIR:temp,APPDATA:path.join(fixture,'user'),LOCALAPPDATA:path.join(fixture,'user'),XDG_CACHE_HOME:path.join(root,'work/cache'),npm_config_cache:path.join(root,'work/cache/npm')};
const godot = process.env.DOWIKI_GODOT || 'E:/codex/workspace/地下城/work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe';
if (!fs.existsSync(godot)) throw Error('Godot 4.6.2 unavailable: '+godot);
for (const [name,args] of [['import',['--editor','--import','--quit']],['run',['--script','export.gd']]]) {
  const result = spawnSync(godot,['--headless','--path',fixture,...args,'--log-file',path.join(logs,'monster-'+name+'.log')],{env,windowsHide:true,encoding:'utf8',timeout:120000,maxBuffer:16*1024*1024});
  const output = (result.stdout||'')+'\n'+(result.stderr||'');
  fs.writeFileSync(path.join(logs,'monster-'+name+'-output.log'),output);
  if (result.error || result.status || /SCRIPT ERROR|Parse Error|Compile Error|^ERROR:/m.test(output)) throw Error(name+' failed '+output.slice(-8000));
}
const atlas = JSON.parse(fs.readFileSync(path.join(fixture,'monster-atlas.json')));
const validation = JSON.parse(fs.readFileSync(path.join(fixture,'validation.json')));
const shift = atlas.uber.find(r=>r.id==='shapeshifter');
if (atlas.gameVersion!=='0.53.182' || atlas.endless.length!==12000 || !validation.pass || shift?.forms?.length!==3 || shift.enemies.length!==5) throw Error('Native coverage failed');
for (const record of [...atlas.encounters.flatMap(r=>r.variants),...atlas.endless.flatMap(r=>r.enemies),...atlas.uber.flatMap(r=>[...r.enemies,...(r.forms||[])])]) {
  for (const id of record.ab) if (!atlas.abilities[id]) throw Error('Missing ability '+id);
}
validation.source = {proof:'work/logs/game-update-20261223/source-provenance.json',proofSha256:sha(fs.readFileSync(proofPath)),installedPackageSha256:proof.installedPackageSha256,verifiedCoreScripts:proof.verifiedCoreScripts,localeSha256:sha(locale),exporterSha256:sha(fs.readFileSync(path.join(__dirname,'monster-atlas-export-0182.gd'))),godot};
fs.copyFileSync(path.join(fixture,'monster-atlas.json'),path.join(logs,'monster-atlas.json'));
fs.writeFileSync(path.join(logs,'monster-validation.json'),JSON.stringify(validation,null,2)+'\n');
const omit=(o,keys)=>Object.fromEntries(Object.entries(o).filter(([k])=>!keys.includes(k)));
fs.writeFileSync(path.join(root,'outputs/攻略站/monster-endless.js'),'window.WIKI_MONSTER_ENDLESS='+JSON.stringify(atlas.endless.map(r=>({...omit(r,['hpPct','dmgPct']),enemies:r.enemies.map(v=>omit(v,['hp','sp']))})))+';\n');
console.log(JSON.stringify({pass:validation.pass,checks:validation.checks,layers:atlas.endless.length,encounters:atlas.encounters.length,mobs:Object.keys(atlas.mobs).length,abilities:Object.keys(atlas.abilities).length,uber:atlas.uber.map(r=>({id:r.id,enemies:r.enemies.length,forms:r.forms?.length||0})),boundaries:validation.boundaries}));
