const fs=require('fs'),path=require('path');
const original=fs.readFileSync(path.join(__dirname,'verify.cjs'),'utf8');
const prefix=original.slice(0,original.indexOf('async function main(){')).replaceAll('portal-browser','portal-reference-audit-browser').replaceAll('portal-screenshots','portal-reference-audit-screenshots');
async function main(){const observations=[];try{
 let port;for(let i=0;i<150;i++){try{port=+fs.readFileSync(portFile,'utf8').split(String.fromCharCode(10))[0];if(port)break;}catch{}await delay(100);}if(!port)throw Error('No browser port');
 const target=(await(await fetch('http://127.0.0.1:'+port+'/json')).json()).find(x=>x.type==='page');ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((r,j)=>{ws.addEventListener('open',r,{once:true});ws.addEventListener('error',j,{once:true});});
 ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&pending.has(m.id)){const p=pending.get(m.id);pending.delete(m.id);m.error?p.reject(Error(JSON.stringify(m.error))):p.resolve(m.result);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails);});
 await cdp('Runtime.enable');await cdp('Page.enable');await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 async function record(name){const v=await ev('({url:location.href,title:document.title,headings:[...document.querySelectorAll("main h1,main h2,main h3")].map(e=>e.textContent.trim()),text:(document.querySelector("main")||document.body).innerText,controls:[...document.querySelectorAll("main input,main select,main button")].map(e=>({tag:e.tagName,type:e.type,id:e.id,label:e.textContent.trim().slice(0,90),value:e.value,disabled:e.disabled})),links:[...document.querySelectorAll("main a")].map(e=>({text:e.textContent.trim(),href:e.href}))})');observations.push({name,...v});console.log(JSON.stringify({name,title:v.title,headings:v.headings,controls:v.controls.length}));const png=await cdp('Page.captureScreenshot',{format:'png'});fs.writeFileSync(path.join(shots,name+'.png'),Buffer.from(png.data,'base64'));}
 async function navigate(url){await cdp('Page.navigate',{url});for(let i=0;i<80;i++){try{if(await ev('document.readyState==="complete"'))break;}catch{}await delay(200);}await delay(1500);}
 if(!process.env.AUDIT_LOCAL_ONLY)for(const r of ['tools/build','talents/warrior','lifeskills','tools/collection','tools/enemy']){await navigate('https://x1x.tw/deskrawl/zh-CN/'+r+'/');await record('ref-'+r.replaceAll('/','-'));}
 for(const r of ['classes/skill/r_hail','items/material/ash','enemies/stat/crit_bp','classes/life/ls0','classes/board/titan','guide/knight/3']){await navigate(require('url').pathToFileURL(path.join(out,r,'index.html')).href);await record('ours-'+r.replaceAll('/','-'));}
}catch(e){observations.push({error:e.stack});process.exitCode=1;}finally{
 fs.writeFileSync(path.join(logs,'reference-audit-20261211',process.env.AUDIT_LOCAL_ONLY?'browser-local-observations.json':'browser-observations.json'),JSON.stringify({date:'2026-12-11',observations,errors},null,2));
 try{await cdp('Browser.close');}catch{}if(ws)ws.close();await delay(300);if(browser.exitCode===null)browser.kill();fs.closeSync(log);
}}
eval(prefix+'('+main.toString()+')()');
