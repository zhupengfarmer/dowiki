const fs=require("fs"),path=require("path"),vm=require("vm");
const root=path.resolve(__dirname,"../..");
const out=path.join(root,"work/logs/reference-audit-20261211");
fs.mkdirSync(out,{recursive:true});
const clean=s=>s.replace(/<script\b[^>]*>[\s\S]*?<\/script>/gi," ").replace(/<style\b[^>]*>[\s\S]*?<\/style>/gi," ").replace(/<[^>]+>/g," ").replace(/&nbsp;/g," ").replace(/&amp;/g,"&").replace(/&lt;/g,"<").replace(/&gt;/g,">").replace(/&#39;|&apos;/g,"'").replace(/&quot;/g,'"').replace(/\s+/g," ").trim();
const base="https://x1x.tw/deskrawl/zh-CN/";
const mode=process.argv[2]||"local";
if(mode==="local"){
 const context={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,"outputs/攻略站/data.js"),"utf8"),context);const d=context.window.WIKI_DATA;
 const old=JSON.parse(fs.readFileSync(path.join(root,"work/logs/portal-reference-structure.json"),"utf8"));
 const summary={version:d.version,siteVersion:d.updates[0].siteVersion,keys:Object.keys(d),categories:d.cats,articles:d.articles.map(a=>({id:a.id,title:a.title,sections:a.sections?.map(s=>Array.isArray(s)?s[0]:s.title)})),guides:Object.keys(d.guides),zones:d.zones.map(z=>({key:z.key,name:z.name,keys:Object.keys(z)})),entryKeys:Object.fromEntries(Object.keys(d.cats).map(cat=>{const entries=Object.values(d.entries).filter(e=>e.cat===cat);return [cat,{count:entries.length,fields:[...new Set(entries.flatMap(Object.keys))],samples:entries.slice(0,1)}]})),oldReference:{pages:old.pages,pending:old.pending,errors:old.pagesRead.filter(p=>p.error).length,ok:old.pagesRead.filter(p=>p.status===200).map(p=>({route:p.route,title:p.title,headings:p.headings}))}};
 fs.writeFileSync(path.join(out,"local-inventory.json"),JSON.stringify(summary,null,2));
 console.log(JSON.stringify({version:summary.version,siteVersion:summary.siteVersion,categories:Object.fromEntries(Object.entries(summary.entryKeys).map(([k,v])=>[k,v.count])),articles:summary.articles,oldReference:summary.oldReference},null,2));
}else if(mode==="read"){
 for(const route of process.argv.slice(3)){
  const name=route.replace(/\//g,"__")||"home",p=path.join(out,name+".json");
  if(!fs.existsSync(p)){console.log(JSON.stringify({route,missing:true}));continue;}
  const d=JSON.parse(fs.readFileSync(p,"utf8"));console.log(JSON.stringify({route,status:d.status,title:d.title,headings:d.headings,text:d.text.slice(0,5200),childLinks:d.links.filter(x=>x.startsWith(base+route+"/")&&!x.includes("#")),scripts:d.scripts},null,2));
 }
}else if(mode==='curl'){
 const {spawn}=require('child_process');
 const targets=process.argv.slice(3);
 (async()=>{for(let i=0;i<targets.length;i+=2){await Promise.allSettled(targets.slice(i,i+2).map(async route=>{
 const url=new URL(route?route+'/':'',base).href,name=route.replaceAll('/','__')||'home',htmlPath=path.join(out,name+'.html');
 const result=await new Promise(resolve=>{const proc=spawn('curl.exe',['-L','--http1.1','--compressed','--max-time','55','--connect-timeout','15','--silent','--show-error',url,'-o',htmlPath,'-w','%{http_code}'],{env:process.env,windowsHide:true});let stdout='',stderr='';proc.stdout.on('data',b=>stdout+=b);proc.stderr.on('data',b=>stderr+=b);proc.on('close',code=>resolve({code,stdout,stderr}));});
 if(result.code!==0){console.log(JSON.stringify({route,...result}));return;}
 const html=fs.readFileSync(htmlPath,'utf8'),main=html.match(/<main[^>]*>([\s\S]*?)<\/main>/i)?.[1]||html;
 const headings=[...main.matchAll(/<h[1-4][^>]*>([\s\S]*?)<\/h[1-4]>/gi)].map(m=>clean(m[1]));
 const links=[...new Set([...html.matchAll(/href="([^"]+)"/g)].map(m=>{try{return new URL(m[1],url).href}catch{return m[1]}}))];
 const d={url,status:+result.stdout,bytes:Buffer.byteLength(html),title:clean(html.match(/<title>([\s\S]*?)<\/title>/i)?.[1]||''),headings,links,text:clean(main)};
 fs.writeFileSync(path.join(out,name+'.json'),JSON.stringify(d,null,2));console.log(JSON.stringify({route,status:d.status,title:d.title,headings}));
 }));}})().catch(e=>{console.error(e);process.exitCode=1});
}else if(mode==="fetch"){
 const targets=process.argv.slice(3);
 (async()=>{for(let i=0;i<targets.length;i+=4){await Promise.allSettled(targets.slice(i,i+4).map(async route=>{const url=new URL(route?route+"/":"",base);const name=route.replace(/\//g,"__")||"home";try{const res=await fetch(url,{signal:AbortSignal.timeout(25000)});const html=await res.text();fs.writeFileSync(path.join(out,name+".html"),html);const main=html.match(/<main\b[^>]*>([\s\S]*?)<\/main>/i)?.[1]||html;const data={url:url.href,status:res.status,bytes:Buffer.byteLength(html),title:clean(html.match(/<title>([\s\S]*?)<\/title>/i)?.[1]||""),headings:[...main.matchAll(/<h[1-4]\b[^>]*>([\s\S]*?)<\/h[1-4]>/gi)].map(m=>clean(m[1])),links:[...new Set([...html.matchAll(/href=["']([^"']+)["']/g)].map(m=>{try{return new URL(m[1],url).href}catch{return m[1]}}))],scripts:[...html.matchAll(/<script\b[^>]*src=["']([^"']+)["']/g)].map(m=>new URL(m[1],url).href),text:clean(main)};fs.writeFileSync(path.join(out,name+".json"),JSON.stringify(data,null,2));console.log(JSON.stringify({route,status:data.status,bytes:data.bytes,title:data.title,headings:data.headings,links:data.links.filter(l=>l.startsWith(base))}));}catch(e){fs.writeFileSync(path.join(out,name+".error.json"),JSON.stringify({url:url.href,error:e.message}));console.log(JSON.stringify({route,error:e.message}));}}));}})().catch(e=>{console.error(e);process.exitCode=1});
}
