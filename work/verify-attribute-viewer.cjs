const fs=require('fs'),path=require('path'),{spawn}=require('child_process'),{pathToFileURL}=require('url');
const root=path.resolve(__dirname,'..'),cache=path.join(root,'work/cache/attribute-browser'),tmp=path.join(root,'work/tmp'),logs=path.join(root,'work/logs');
for(const p of [cache,tmp,logs]){fs.mkdirSync(p,{recursive:true});if(!fs.realpathSync(p).toLowerCase().startsWith(fs.realpathSync(root).toLowerCase()+path.sep))throw Error('Physical path outside workspace '+p);}
const env={...process.env,TEMP:tmp,TMP:tmp,TMPDIR:tmp};
const portFile=path.join(cache,'DevToolsActivePort');if(fs.existsSync(portFile))fs.unlinkSync(portFile);
const browser='C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe';
const log=fs.openSync(path.join(logs,'attribute-browser.log'),'w');
const child=spawn(browser,['--headless=new','--disable-gpu','--no-first-run','--no-default-browser-check','--disable-background-networking','--disable-component-update','--disable-extensions','--remote-debugging-port=0','--window-size=1600,1000','--user-data-dir='+cache,'--disk-cache-dir='+path.join(cache,'disk'),'about:blank'],{env,windowsHide:true,stdio:['ignore',log,log]});
fs.writeFileSync(path.join(logs,'attribute-browser.pid'),String(child.pid));
let seq=0,ws,errors=[],pending=new Map();
const delay=ms=>new Promise(r=>setTimeout(r,ms));
const checks=[];
function check(name,ok,details){checks.push({name,pass:!!ok,details});if(!ok)throw Error('Failed '+name+': '+JSON.stringify(details));}
function cdp(method,params={}){return new Promise((resolve,reject)=>{const id=++seq;const timer=setTimeout(()=>{pending.delete(id);reject(Error('CDP timeout '+method));},12000);pending.set(id,{resolve:v=>{clearTimeout(timer);resolve(v);},reject});ws.send(JSON.stringify({id,method,params}));});}
async function evaluate(expression){const r=await cdp('Runtime.evaluate',{expression,returnByValue:true,awaitPromise:true});if(r.exceptionDetails)throw Error(JSON.stringify(r.exceptionDetails));return r.result.value;}
async function waitPage(){for(let i=0;i<100;i++){try{if(await evaluate('!!window.attributeViewer'))return;}catch{}await delay(100);}throw Error('Page did not initialize');}
async function snap(name){const r=await cdp('Page.captureScreenshot',{format:'png',captureBeyondViewport:false});fs.writeFileSync(path.join(logs,name+'.png'),Buffer.from(r.data,'base64'));}
async function main(){try{
 let port;for(let i=0;i<150;i++){try{port=Number(fs.readFileSync(path.join(cache,'DevToolsActivePort'),'utf8').split('\n')[0]);if(port)break;}catch{}await delay(100);}if(!port)throw Error('Browser did not expose CDP');
 const targets=await (await fetch('http://127.0.0.1:'+port+'/json')).json();const target=targets.find(t=>t.type==='page');ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((res,rej)=>{ws.addEventListener('open',res,{once:true});ws.addEventListener('error',rej,{once:true});});
 ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&pending.has(m.id)){const p=pending.get(m.id);pending.delete(m.id);if(m.error)p.reject(Error(JSON.stringify(m.error)));else p.resolve(m.result);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails);});
 await cdp('Runtime.enable');await cdp('Page.enable');await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1000,deviceScaleFactor:1,mobile:false});
 const url=pathToFileURL(path.join(root,'outputs/属性百科.html')).href;await cdp('Page.navigate',{url});await waitPage();
 let state=await evaluate('({count:document.querySelectorAll(".result").length,rows:attributeViewer.rows.length,width:document.documentElement.scrollWidth,inner:innerWidth,heading:document.querySelector("#detail h2").textContent})');check('initial overview and complete list',state.count===181&&state.rows===181&&state.width<=state.inner,state);await snap('属性百科-总览');
 await evaluate('document.querySelector("#search").value="cdr_bp";document.querySelector("#search").dispatchEvent(new Event("input"));document.querySelector(".result[data-key=cdr_bp]").click()');
 state=await evaluate('({name:document.querySelector("#detail h2").textContent,cards:[...document.querySelectorAll(".card .value")].map(e=>e.textContent),sources:document.querySelectorAll("#sourceBody tr").length})');check('search and actual CDR details',state.name.includes('冷却')&&state.cards[0].includes('85%')&&state.cards[1]==='24%'&&state.sources>0,state);await snap('属性百科-冷却缩减');
 await evaluate('document.querySelector("#search").value="Shield Wall";document.querySelector("#search").dispatchEvent(new Event("input"))');state=await evaluate('[...document.querySelectorAll(".result")].map(e=>e.dataset.key)');check('search indexes source names',state.includes('armor_bp'),state);
 await evaluate('attributeViewer.openRow("armor_bp");document.querySelector("#sourceSearch").value="kt_wall";document.querySelector("#sourceSearch").dispatchEvent(new Event("input"))');state=await evaluate('({count:document.querySelectorAll("#sourceBody tr").length,text:document.querySelector("#sourceBody").textContent})');check('source filter preserves unconsumed conditional marker',state.count===1&&state.text.includes('未发现匹配消费路径'),{count:state.count,text:state.text.slice(0,180)});
 await evaluate('document.querySelector("#search").value="";document.querySelector("#search").dispatchEvent(new Event("input"));document.querySelector("#filter").value="special";document.querySelector("#filter").dispatchEvent(new Event("change"))');state=await evaluate('[...document.querySelectorAll(".result")].map(e=>e.dataset.key)');check('unconsumed and life namespace remain separate',state.includes('elite_bp')&&state.includes('life:elite_bp')&&state.includes('skill_bp'),state);
 await evaluate('document.querySelector("#filter").value="all";document.querySelector("#search").value="no-such-stat-92837";document.querySelector("#search").dispatchEvent(new Event("input"))');state=await evaluate('document.querySelector("#results").textContent');check('empty search result handled',state.includes('没有匹配项'),state);
 await cdp('Page.navigate',{url:url+'#ability_mod%3Acd'});await waitPage();for(let i=0;i<30;i++){if(await evaluate('document.querySelector(".key")?.textContent.includes("ability_mod:cd")'))break;await delay(100);}state=await evaluate('({heading:document.querySelector("#detail h2").textContent,key:document.querySelector(".key").textContent})');check('deep link opens namespaced skill modifier',state.key.includes('ability_mod:cd'),state);
 await cdp('Emulation.setDeviceMetricsOverride',{width:1280,height:900,deviceScaleFactor:1,mobile:false});await evaluate('attributeViewer.openRow("crit_bp")');state=await evaluate('({scroll:document.documentElement.scrollWidth,inner:innerWidth,detail:document.querySelector("#detail").getBoundingClientRect().width})');check('desktop 1280 width has no page overflow',state.scroll<=state.inner&&state.detail>=480,state);await snap('属性百科-1280桌面');
 check('no runtime exceptions',errors.length===0,errors);
}finally{
 if(ws?.readyState===1){try{await cdp('Browser.close');}catch{}ws.close();}
 for(let i=0;i<50&&child.exitCode===null;i++)await delay(100);
 const record={date:'2026-12-10',checks,errors,ownedBrowserPid:child.pid,ownedBrowserExited:child.exitCode!==null,profileCache:cache};fs.writeFileSync(path.join(logs,'attribute-viewer-validation.json'),JSON.stringify(record,null,2));fs.closeSync(log);console.log(JSON.stringify(record,null,2));
 if(child.exitCode===null)throw Error('Owned browser did not stop');
}}
main().catch(e=>{console.error(e);process.exitCode=1;});
