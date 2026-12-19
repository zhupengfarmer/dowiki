'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),{spawnSync}=require('child_process'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),stage=path.join(root,'work/build/wiki-v1.20.0'),archive=path.join(root,'outputs/攻略站-v1.20.0-game0.53.177-patch.tar.gz'),logs=path.join(root,'work/logs/game-update-20261215');
for(const n of ['native-validation.json','content-validation.json','engine-parity.json','planner-update-validation.json','fan-validation.json','validation.json','sweep-validation.json','cache-validation.json','lifecycle-validation.json'])if(!JSON.parse(fs.readFileSync(path.join(logs,n))).pass)throw Error('Validation missing '+n);
if(JSON.parse(fs.readFileSync(path.join(root,'work/logs/i18n-20261213/integrity.json'))).issueCount)throw Error('Translation validation failed');
if((fs.existsSync(stage)||fs.existsSync(archive))&&!process.argv.includes('--refresh'))throw Error('Release already exists');fs.mkdirSync(stage,{recursive:true});if(!fs.realpathSync(stage).toLowerCase().startsWith('e:\\codex\\'))throw Error('Unexpected physical destination');
const sha=b=>crypto.createHash('sha256').update(b).digest('hex'),baseline=new Map(JSON.parse(fs.readFileSync(path.join(logs,'release-baseline-hashes.json'))).map(x=>[x.path,x.sha256])),files=[];
function copy(src,rel){rel=rel.split(path.sep).join('/');const b=fs.readFileSync(src),hash=sha(b);if(baseline.get(rel)===hash)return;const dest=path.join(stage,rel);fs.mkdirSync(path.dirname(dest),{recursive:true});fs.writeFileSync(dest,b);fs.utimesSync(dest,fs.statSync(src).atime,fs.statSync(src).mtime);files.push({path:rel,sha256:hash,bytes:b.length});}
for(const rel of fs.readdirSync(site,{recursive:true})){const p=path.join(site,rel);if(fs.statSync(p).isFile()&&/\.(html|js|css|json|xml|webp)(\.(gz|br))?$/.test(rel))copy(p,path.join('public',rel));}
for(const n of ['server.cjs','package.json','planner-service.cjs','planner-gallery-service.cjs'])copy(path.join(root,'outputs/攻略站统计服务',n),n);
const engine=path.join(root,'work/deps/planner-engine');for(const n of ['project.godot','worker.gd','worker.gd.uid','provenance.json','check.json','check-large.json','check-fan-pet.json','check-update-0177.json','.godot/global_script_class_cache.cfg'])copy(path.join(engine,n),path.join('planner-engine',n));
for(const sub of ['core','game'])for(const f of fs.readdirSync(path.join(engine,sub)).filter(x=>x.endsWith('.gd')))copy(path.join(engine,sub,f),path.join('planner-engine',sub,f));
for(const f of files)if(!f.path.startsWith('planner-engine/')&&/\.(gd|gdc|sqlite|key|log)$/.test(f.path))throw Error('Private file in public package '+f.path);
fs.writeFileSync(path.join(stage,'bootstrap-manifest.json'),JSON.stringify({version:'1.20.0',gameVersion:'0.53.177',baseRelease:'1.19.2',files},null,2));
const r=spawnSync('tar',['-czf',archive,'-C',stage,'.'],{windowsHide:true,encoding:'utf8',timeout:120000});if(r.error||r.status)throw Error(r.error||r.stderr);
const digest=sha(fs.readFileSync(archive)),manifest={siteVersion:'1.20.0',gameVersion:'0.53.177',engineVersion:'1.20.0',baseRelease:'1.19.2',file:path.basename(archive),sha256:digest,bytes:fs.statSync(archive).size,files:files.length};fs.writeFileSync(path.join(root,'outputs/攻略站-v1.20.0-交付清单.json'),JSON.stringify(manifest,null,2));
let deploy=fs.readFileSync(path.join(__dirname,'deploy-bootstrap-1192.template.sh'),'utf8').replaceAll('1.19.2','1.20.0').replaceAll('1.19.1','1.19.2').replaceAll('20261214','20261215').replaceAll('0.53.176','0.53.177').replaceAll('check-update-0176','check-update-0177').replace('__SHA256__',digest);
deploy=deploy.replace("'guide/systems/cube/','updates/'","'guide/systems/cube/','guide/systems/version-0177/','items/material/cube_taz/','guide/assassin/7/','guide/mage/7/','guide/ranger/7/','updates/'");
const preflight=`test -x "$release/planner-engine/godot"
preflight=/var/lib/dungekon-wiki/preflight-v1.20.0
install -d -m 755 -o dungekon -g dungekon "$preflight"
timeout 90s runuser -u dungekon -- env PLANNER_RUNTIME="$preflight" "$nodebin" - "$release" <<'PREFLIGHT'
const fs=require('fs'),path=require('path'),assert=require('assert/strict'),release=process.argv[2],{createPlannerService}=require(path.join(release,'planner-service.cjs')),service=createPlannerService({root:path.join(release,'public'),engine:path.join(release,'planner-engine')});
(async()=>{try{const reports=[];for(const v of JSON.parse(fs.readFileSync(path.join(release,'planner-engine/check-update-0177.json')))){const r=await service.calculate(v.input);assert.deepEqual(r,v.expected,v.name);reports.push({name:v.name,pass:true,version:r.version,gameVersion:r.gameVersion});}fs.writeFileSync(path.join(process.env.PLANNER_RUNTIME,'preflight.json'),JSON.stringify(reports,null,2));console.log('Linux engine: all 20 complete Windows result vectors matched');}finally{service.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
PREFLIGHT
cp "$preflight/preflight.json" "$backup/engine-preflight.json"
`;
deploy=deploy.replace('rollback(){',preflight+'rollback(){').replace("Website v1.20.0 deployed; game 0.53.177 and engine v1.19.0 retained","Website and engine v1.20.0 deployed; game 0.53.177");
deploy=deploy.replace('test ! -e "$release"','if [ -e "$release" ]; then test -f "$release/bootstrap-manifest.json";grep -q \'"version": "1.20.0"\' "$release/bootstrap-manifest.json";fi');
deploy=deploy.replace('systemctl cat dungekon-wiki > "$backup/previous-unit.txt"','if [ ! -f "$backup/stats-before.json" ]; then\nsystemctl cat dungekon-wiki > "$backup/previous-unit.txt"').replace('DB\ncp -al "$base" "$release"','DB\nfi\nif [ ! -d "$release" ]; then cp -al "$base" "$release";fi');
deploy+=`python3 - "$preflight" <<'CLEANUP'
import pathlib,sys,shutil
p=pathlib.Path(sys.argv[1]);assert str(p)=='/var/lib/dungekon-wiki/preflight-v1.20.0' and p.resolve()==p and not p.is_symlink()
shutil.rmtree(p)
CLEANUP
rm -f "$archive"
`;
fs.writeFileSync(path.join(__dirname,'deploy-update-0177.sh'),deploy);
let ssh=fs.readFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),'utf8');if(!ssh.includes("'/opt/dungekon-wiki/wiki-v1.20.0-upload.tar.gz'"))ssh=ssh.replace("'/opt/dungekon-wiki/wiki-v1.19.2-upload.tar.gz'","'/opt/dungekon-wiki/wiki-v1.19.2-upload.tar.gz','/opt/dungekon-wiki/wiki-v1.20.0-upload.tar.gz'");fs.writeFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),ssh);
fs.writeFileSync(path.join(root,'outputs/攻略站-v1.20.0-更新说明.md'),'# 攻略站 v1.20.0\n\n适配游戏 0.53.177（Steam 构建 27385341），基于服务器 v1.19.2 的增量部署包。\n\n- 增加立方体整体重置的门槛、成本、效果移除和重建建议。\n- 明确重掷会同时更换属性种类与数值；同步材料、六职业开荒资源建议及配装提示。\n- 增加 0.53.177 更新页，说明交易数据保存修复。\n- 更新配装原生引擎与版本；保留现有职业路线与战斗数值。\n- 中英文同步，修复英文页面的加载失败恢复脚本路径。\n- 保留分块加载、WebP 图片、访问统计和共享配装。\n\n私人验证与代码比对记录保留在 work/logs/game-update-20261215，不包含在公开网站中。\n');
console.log(manifest);
