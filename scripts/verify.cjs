'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),Module=require('node:module'),{execFileSync}=require('node:child_process'),assert=require('node:assert/strict');
const {setup}=require('./env.cjs'),root=setup(),site=path.join(root,'outputs/攻略站');
function verify(){
 const issues=[],stats={htmlPages:0,htmlReferences:0,javascriptFiles:0,credentialFindings:0};
 const files=execFileSync('git',['ls-files','--cached','--others','--exclude-standard','-z'],{cwd:root,encoding:'utf8',windowsHide:true}).split('\0').filter(Boolean);
 const denied=/(?:^|\/)(?:private|node_modules|\.git)(?:\/|$)|\.(?:mafile|pem|key|pfx|p12|sqlite(?:-\w+)?|db|exe|dll|pck)$/i;
 const secrets=/(?:gh[pousr]_[A-Za-z0-9_]{25,}|github_pat_[A-Za-z0-9_]{25,}|-----BEGIN (?:RSA |OPENSSH |EC )?PRIVATE KEY-----)|(?:password|passwd|shared_secret|identity_secret|api[_-]?key|access[_-]?token|refresh[_-]?token|authorization)["']?\s*[:=]\s*["']([A-Za-z0-9+/_=.!@#$%\-]{8,})["']/;
 for(const rel of files){
  if(denied.test(rel)||/(?:^|\/)\.env(?:\.|$)/.test(rel)&&!rel.endsWith('.example'))issues.push({file:rel,reason:'private file'});
  if(!/\.(?:cjs|js|json|md|sh|ps1|service|example|godot|gd|tsv|html|yml|yaml)$/.test(rel))continue;
  const source=fs.readFileSync(path.join(root,rel),'utf8');
  if(secrets.test(source)){stats.credentialFindings++;issues.push({file:rel,reason:'possible embedded credential; inspect privately'});}
  if(/\.(?:cjs|js)$/.test(rel)){try{new vm.Script(rel.endsWith('.cjs')?Module.wrap(source):rel.endsWith('.fragment.js')?'(async function(){\n'+source+'\n})':source,{filename:rel});stats.javascriptFiles++;}catch(e){issues.push({file:rel,reason:e.message});}}
 }
 for(const rel of fs.readdirSync(site,{recursive:true}).filter(f=>f.endsWith('.html'))){
  stats.htmlPages++;const filename=path.join(site,rel),html=fs.readFileSync(filename,'utf8'),pageURL=new URL(rel.replaceAll('\\','/'),'https://wiki.invalid/');
  const base=new URL(html.match(/<base\b[^>]*href="([^"]+)"/)?.[1]||'./',pageURL);
  for(const m of html.replace(/<base\b[^>]*>/g,'').matchAll(/\b(?:src|href)="([^"]+)"/g)){
   if(/^(?:https?:|data:|mailto:|#|javascript:)/i.test(m[1]))continue;
   const link=new URL(m[1],base);if(link.host!=='wiki.invalid')continue;stats.htmlReferences++;
   let file=path.join(site,decodeURIComponent(link.pathname));
   if(fs.existsSync(file)&&fs.statSync(file).isDirectory())file=path.join(file,'index.html');
   if(!fs.existsSync(file))issues.push({file:rel,reason:'Missing reference '+m[1]});
  }
 }
 const releases=require('../work/portal/updates.json'),pkg=require('../package.json'),backend=require('../outputs/攻略站统计服务/package.json');
 assert.equal(pkg.version,releases[0].siteVersion);assert.equal(backend.version,pkg.version);
 for(const lang of ['zh-CN','en'])assert.equal(JSON.parse(fs.readFileSync(path.join(site,'planner-data.'+lang+'.json'))).build,releases[0].gameVersion);
 const result={passed:issues.length===0,siteVersion:pkg.version,gameVersion:releases[0].gameVersion,trackedCandidates:files.length,...stats,issues};
 fs.writeFileSync(path.join(root,'work/logs/repository-verification.json'),JSON.stringify(result,null,2));
 if(issues.length){console.error(JSON.stringify(issues.slice(0,35),null,2));throw Error(issues.length+' repository verification issues');}
 console.log(JSON.stringify({...result,issues:undefined}));return result;
}
if(require.main===module)verify();module.exports=verify;
