const fs=require('fs'),path=require('path'),crypto=require('crypto');
const root=fs.realpathSync(path.resolve(__dirname,'../..'));
const evidence=path.join(root,'work/logs/reference-audit-20261211');
const reportFile=path.join(root,'outputs/攻略站差距清单-2026-12-11.md');
const report=fs.readFileSync(reportFile,'utf8');
const pages=[];
for(const file of fs.readdirSync(evidence).filter(n=>n.endsWith('.json')&&!n.endsWith('.error.json'))){
 let d;try{d=JSON.parse(fs.readFileSync(path.join(evidence,file),'utf8'));}catch{continue;}
 if(!d.url||!d.status)continue;
 const html=path.join(evidence,file.replace(/\.json$/,'.html'));
 pages.push({route:new URL(d.url).pathname.replace('/deskrawl/zh-CN/','').replace(/\/$/,''),url:d.url,status:d.status,title:d.title,headings:d.headings,evidence:path.relative(root,path.join(evidence,file)),htmlSha256:fs.existsSync(html)?crypto.createHash('sha256').update(fs.readFileSync(html)).digest('hex'):null});
}
const failures=new Map();
for(const file of fs.readdirSync(evidence).filter(n=>n.endsWith('.error.json'))){const d=JSON.parse(fs.readFileSync(path.join(evidence,file),'utf8'));failures.set(d.url,d.error);}
for(const file of fs.readdirSync(evidence).filter(n=>n.endsWith('.ndjson'))){for(const line of fs.readFileSync(path.join(evidence,file),'utf8').split(/\r?\n/).filter(Boolean)){let d;try{d=JSON.parse(line);}catch{continue;}if(d.error||d.code){const url='https://x1x.tw/deskrawl/zh-CN/'+d.route+'/';failures.set(url,d.error||d.stderr);}}}
const unresolved=[...failures].filter(([url])=>!pages.some(p=>p.url===url&&p.status===200)).map(([url,error])=>({url,error}));
const dimensions=report.split(/\r?\n/).filter(l=>/^\| [AG]\d{2} \|/.test(l)).map(l=>{const a=l.split('|').slice(1,-1).map(s=>s.trim());return {id:a[0],priority:a[1],status:a[2],dimension:a[3],findings:a[4],referenceRoutes:a[5].split('、')};});
const counts={dimensions:dimensions.length,referenceComplete200:pages.filter(p=>p.status===200).length,referenceOtherStatus:pages.filter(p=>p.status!==200).length,unresolved:unresolved.length,localRendered:6,referenceRendered:1};
const record={date:'2026-12-11',siteVersion:'1.7.0',gameVersion:'0.53.170',scope:'资料结构和网站功能复核，未重新模拟职业战斗',counts,dimensions,pages,unresolved,implementationSources:['outputs/攻略站/site.js','outputs/攻略站/data.js','work/portal/build.cjs','work/portal/domain.cjs'],browserEvidence:['work/logs/reference-audit-20261211/browser-observations.json','work/logs/reference-audit-20261211/browser-local-observations.json']};
fs.writeFileSync(path.join(root,'outputs/攻略站差距清单-2026-12-11.json'),JSON.stringify(record,null,2));
const index=['## 本轮完成抓取的参考页','', '| 路径 | HTTP | 标题 |','| --- | --- | --- |',...pages.sort((a,b)=>a.route.localeCompare(b.route)).map(p=>'| '+(p.route||'首页')+' | '+p.status+' | '+p.title+' |')].join('\n');
let text=report.replace('@@CURRENT_SUCCESS@@',String(counts.referenceComplete200)).replace('@@UNRESOLVED@@',String(counts.unresolved));
if(text.includes('@@PAGE_INDEX@@'))text=text.replace('@@PAGE_INDEX@@',index);else text=text.split('## 本轮完成抓取的参考页')[0]+index+'\n';
if(counts.dimensions!==33)throw Error('Unexpected checklist size '+counts.dimensions);
if(/@@[A-Z_]+@@/.test(text))throw Error('Unresolved placeholders');
fs.writeFileSync(reportFile,text);
console.log(JSON.stringify(counts));
