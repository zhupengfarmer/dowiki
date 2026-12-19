'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),vm=require('vm');const root=path.resolve(__dirname,'../..'),log=path.join(root,'work/logs/combat-audit-20261212'),baseline=path.join(root,'work/reproduction/combat-audit-20261212');
for(const dir of [log,baseline]){fs.mkdirSync(dir,{recursive:true});if(!fs.realpathSync(dir).toLowerCase().startsWith('e:\\codex\\'))throw Error('Storage');}
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
async function main(){
 const records=[];for(const [url,name]of [['https://dungekon.baizhigame.cn/guide/systems/combat/','online-combat.html'],['https://dungekon.baizhigame.cn/data.js','online-data.js'],['https://dungekon.baizhigame.cn/site.js','online-site.js']]){
  const r=await fetch(url,{signal:AbortSignal.timeout(30000),cache:'no-store'});if(!r.ok)throw Error('HTTP '+r.status+' '+url);const b=Buffer.from(await r.arrayBuffer());fs.writeFileSync(path.join(log,name),b);records.push({url,status:r.status,headers:Object.fromEntries(r.headers),bytes:b.length,sha256:sha(b)});
 }
 const load=f=>{const b={window:{}};vm.runInNewContext(fs.readFileSync(f,'utf8'),b);return b.window.WIKI_DATA;},online=load(path.join(log,'online-data.js')),local=load(path.join(root,'outputs/攻略站/data.js'));
 const a=online.articles.find(a=>a.id==='combat'),b=local.articles.find(a=>a.id==='combat');
 fs.writeFileSync(path.join(log,'online-article.json'),JSON.stringify(a,null,2));
 for(const rel of ['outputs/攻略站/data.js','outputs/攻略站/site.js','outputs/攻略站/site.css','work/portal/updates.json','work/portal/combat-content.cjs','work/portal/combat-ui.fragment.js']){const dest=path.join(baseline,rel);fs.mkdirSync(path.dirname(dest),{recursive:true});if(!fs.existsSync(dest))fs.copyFileSync(path.join(root,rel),dest);}
 const pck='F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck',proof=require('../logs/game-update-20261212/source-provenance.json');if(sha(fs.readFileSync(pck))!==proof.installedPackageSha256)throw Error('Installed game changed; new extraction required');
 for(const v of proof.verified)if(sha(fs.readFileSync(path.join(root,'outputs/recovered',v.path.replace(/\.gdc$/,'.gd'))))!==v.recovered)throw Error('Source changed '+v.path);
 const report={date:'2026-12-12',onlineGame:online.version,onlineSite:online.updates[0].siteVersion,localGame:local.version,localSite:local.updates[0].siteVersion,articleIdentical:JSON.stringify(a)===JSON.stringify(b),onlineChapters:a.chapters.length,installedPackageSha256:proof.installedPackageSha256,verifiedCore:proof.verifiedCoreScripts,reaEvidence:'ev_950cecdff379d8bcc96edaf93a78b58d7d01e847cdbcd7dfa8817b13e35f628a',records};
 fs.writeFileSync(path.join(log,'capture.json'),JSON.stringify(report,null,2));console.log(JSON.stringify({...report,records:undefined}));
}
main().catch(e=>{console.error(e);process.exitCode=1;});
