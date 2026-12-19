const fs=require('fs'),path=require('path'),vm=require('vm'),crypto=require('crypto');
const root=path.resolve(__dirname,'../../..'),site=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/i18n-20261213');
function read(locale){return require('../split-bootstrap-1191.cjs').readAll(path.join(site,locale));}
const zh=read(''),en=read('en'),issues=[];let numeric=0,arrays=0,ids=0;
function compare(a,b,p=''){if(typeof a==='number'||typeof a==='boolean'||a===null){numeric++;if(a!==b)issues.push({kind:'value',path:p,a,b});return;}if(typeof a==='string'){if(/(?:^|\.)(?:id|key|route|class|cat|group|board|asc)$/.test(p)&&!/[\u3400-\u9fff]/.test(a)&&!a.startsWith('assets/')){ids++;if(a!==b)issues.push({kind:'identity',path:p,a,b});}if(a.startsWith('assets/')&&b!=='../'+a)issues.push({kind:'asset',path:p,a,b});return;}if(Array.isArray(a)){arrays++;if(!Array.isArray(b)||a.length!==b.length)issues.push({kind:'array',path:p});else a.forEach((v,i)=>compare(v,b[i],p+'.'+i));return;}if(a&&typeof a==='object'){for(const [k,v]of Object.entries(a)){if(!Object.hasOwn(b||{},k))issues.push({kind:'key',path:p+'.'+k});else compare(v,b[k],p+'.'+k);}}}
compare(zh.WIKI_DATA,en.WIKI_DATA,'data');compare(zh.WIKI_CHUNKS,en.WIKI_CHUNKS,'chunks');
const dataAssets=new Set(),dataRoutes=new Set();
function resourcesInData(value,locale='',key=''){if(typeof value==='string'){if(/^(?:\.\.\/)?assets\//.test(value)){const file=path.resolve(site,locale,value);dataAssets.add(file);if(!file.startsWith(path.join(site,'assets')+path.sep)||!fs.existsSync(file))issues.push({kind:'data-asset',locale,file});}if(key==='route'&&value&&!['dot','reaction','proc','hit','execute','reflect','dotBurst','stat','naturalThorns','wither','thornsPulse','aura'].includes(value)&&!value.includes('://')){dataRoutes.add(value);if(!fs.existsSync(path.join(site,locale,value,'index.html')))issues.push({kind:'data-route',locale,route:value});}return;}if(value&&typeof value==='object')for(const [k,v]of Object.entries(value))resourcesInData(v,locale,k);}
resourcesInData(zh.WIKI_DATA);resourcesInData(zh.WIKI_CHUNKS);resourcesInData(en.WIKI_DATA,'en');resourcesInData(en.WIKI_CHUNKS,'en');
const entries=Object.values(en.WIKI_DATA.entries),badNames=entries.filter(e=>/[\u3400-\u9fff]/.test(e.name));if(badNames.length)issues.push({kind:'names',ids:badNames.map(e=>e.id)});
let pages=0,resources=0;const version=en.WIKI_DATA.updates[0].siteVersion;
for(const f of fs.readdirSync(site,{recursive:true}).filter(f=>f==='index.html'||f.endsWith(path.sep+'index.html'))){const html=fs.readFileSync(path.join(site,f),'utf8'),eng=f.startsWith('en'+path.sep),route=html.match(/data-route="([^"]*)"/)?.[1];pages++;
 if(!html.includes('lang="'+(eng?'en':'zh-CN')+'"'))issues.push({kind:'lang',file:f});
 const baseHref=html.match(/<base href="([^"]+)"/)?.[1];const base=path.resolve(path.dirname(path.join(site,f)),baseHref||'.');
 if(base!==path.join(site,eng?'en':''))issues.push({kind:'base',file:f,base});
 for(const m of html.matchAll(/(?:src|href)="([^"#?]+)(?:\?([^"]*))?"/g)){const u=m[1];if(u.includes('://')||u.includes('mailto:'))continue;const target=path.resolve(base,u);if(!fs.existsSync(target))issues.push({kind:'resource',file:f,url:u});resources++;if(m[2]?.startsWith('v=')&&m[2]!=='v='+version)issues.push({kind:'version',file:f,url:u,version:m[2]});}
 if(!html.includes('hreflang="en"')||!html.includes('hreflang="zh-CN"'))issues.push({kind:'alternate',file:f});
}
const gd=en.WIKI_DATA.guides;for(const cls of ['knight','monk'])for(const p of gd[cls].phases)if(/[\u3400-\u9fff]/.test([p.title,...p.steps].join('')))issues.push({kind:'guide',cls,phase:p.range});
const report={siteVersion:version,pages,englishPages:pages/2,entryNames:entries.length,untranslatedNames:badNames.length,numericAndBooleanValuesCompared:numeric,arraysCompared:arrays,identitiesCompared:ids,resourceLinksChecked:resources,uniqueDataAssets:dataAssets.size,uniqueDataRoutes:dataRoutes.size,issueCount:issues.length,issues};
fs.writeFileSync(path.join(logs,'integrity.json'),JSON.stringify(report,null,2));console.log(JSON.stringify({...report,issues:issues.slice(0,8)}));if(issues.length)process.exitCode=1;
