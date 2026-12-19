'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),{spawn}=require('child_process'),{pathToFileURL}=require('url');
const root=path.resolve(__dirname,'..'),out=path.join(root,'outputs/武僧图片攻略'),cache=path.join(root,'work/cache/monk-visual-browser'),tmp=path.join(root,'work/tmp'),logs=path.join(root,'work/logs'),shots=path.join(out,'阶段长图');
for(const d of [out,cache,tmp,logs,shots]){
 fs.mkdirSync(d,{recursive:true});
 if(!fs.realpathSync(d).toLowerCase().startsWith(fs.realpathSync(root).toLowerCase()+path.sep))throw Error('Outside workspace');
}
const manifest=JSON.parse(fs.readFileSync(path.join(out,'图片来源.json'),'utf8')),exported=JSON.parse(fs.readFileSync(path.join(logs,'monk-image-export.json'),'utf8'));
const checks=[],errors=[];
function check(name,ok,details){checks.push({name,pass:!!ok,details});if(!ok)throw Error('Failed '+name+': '+JSON.stringify(details));}
const assets=manifest.assets.map(a=>{const file=path.join(out,a.file),buf=fs.readFileSync(file);return {...a,bytes:buf.length,sha256:crypto.createHash('sha256').update(buf).digest('hex')};});
check('所有图片来自原包并成功导出',!manifest.missing.length&&exported.failed===0&&assets.length>=775&&assets.length===exported.total,{total:assets.length,failed:exported.failed,missing:manifest.missing});
check('所有导出文件都是PNG',assets.every(a=>fs.readFileSync(path.join(out,a.file)).subarray(1,4).toString()==='PNG'),assets.length);
fs.writeFileSync(path.join(out,'图片校验.json'),JSON.stringify(assets,null,2));
const env={...process.env,TEMP:tmp,TMP:tmp,TMPDIR:tmp},log=fs.openSync(path.join(logs,'monk-visual-browser.log'),'w'),portFile=path.join(cache,'DevToolsActivePort');
if(fs.existsSync(portFile))fs.unlinkSync(portFile);
const child=spawn('C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe',['--headless=new','--disable-gpu','--no-first-run','--no-default-browser-check','--disable-background-networking','--disable-component-update','--disable-extensions','--remote-debugging-port=0','--window-size=1600,1100','--user-data-dir='+cache,'--disk-cache-dir='+path.join(cache,'disk'),'about:blank'],{env,windowsHide:true,stdio:['ignore',log,log]});
let seq=0,ws,pending=new Map();const delay=ms=>new Promise(r=>setTimeout(r,ms));
function cdp(method,params={}){return new Promise((resolve,reject)=>{const id=++seq,timer=setTimeout(()=>{pending.delete(id);reject(Error('Timeout '+method));},20000);pending.set(id,{resolve:v=>{clearTimeout(timer);resolve(v);},reject});ws.send(JSON.stringify({id,method,params}));});}
async function evaluate(expression){const r=await cdp('Runtime.evaluate',{expression,returnByValue:true,awaitPromise:true});if(r.exceptionDetails)throw Error(JSON.stringify(r.exceptionDetails));return r.result.value;}
async function settle(){await evaluate('Promise.all([...document.images].map(i=>i.complete?Promise.resolve():new Promise(r=>{i.onload=r;i.onerror=r})))');await delay(60);}
async function snap(file,full=false){
 await settle();
 let p={format:'png',captureBeyondViewport:full};
 if(full){const size=await evaluate('({width:innerWidth,height:document.documentElement.scrollHeight})');p.clip={x:0,y:0,...size,scale:1};}
 const r=await cdp('Page.captureScreenshot',p);fs.writeFileSync(file,Buffer.from(r.data,'base64'));
}
async function layout(name){
 await settle();
 const r=await evaluate('({width:document.documentElement.scrollWidth,inner:innerWidth,broken:[...document.images].filter(i=>!i.complete||i.naturalWidth===0).map(i=>i.getAttribute("src")),imageCount:document.images.length,content:document.querySelector("#content").textContent.length})');
 check(name,r.width<=r.inner&&!r.broken.length&&r.imageCount>4,r);
 return r;
}
async function main(){try{
 let port;for(let i=0;i<150;i++){try{port=Number(fs.readFileSync(portFile,'utf8').split('\n')[0]);if(port)break;}catch{}await delay(100);}if(!port)throw Error('No CDP port');
 const targets=await(await fetch('http://127.0.0.1:'+port+'/json')).json(),target=targets.find(t=>t.type==='page');
 ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((res,rej)=>{ws.addEventListener('open',res,{once:true});ws.addEventListener('error',rej,{once:true});});
 ws.addEventListener('message',e=>{const m=JSON.parse(e.data);if(m.id&&pending.has(m.id)){const p=pending.get(m.id);pending.delete(m.id);m.error?p.reject(Error(JSON.stringify(m.error))):p.resolve(m.result);}if(m.method==='Runtime.exceptionThrown')errors.push(m.params.exceptionDetails);});
 await cdp('Runtime.enable');await cdp('Page.enable');
 await cdp('Emulation.setDeviceMetricsOverride',{width:1600,height:1100,deviceScaleFactor:1,mobile:false});
 await cdp('Page.navigate',{url:pathToFileURL(path.join(out,'index.html')).href});
 for(let i=0;i<100;i++){if(await evaluate('!!window.monkGuide'))break;await delay(100);}
 check('离线数据加载',await evaluate('monkGuide.data.stages.length===7&&monkGuide.data.routes.length===4&&Object.keys(monkGuide.data.objects).length>1000'));
 check('默认隐藏名称',await evaluate('!document.body.classList.contains("show-names")&&getComputedStyle(document.querySelector(".icon-name")).display==="none"'));
 check('技能解锁图按等级顺序',await evaluate('monkGuide.data.stages.every(s=>s.unlocks.every((id,i)=>!i||monkGuide.data.objects[id].level>=monkGuide.data.objects[s.unlocks[i-1]].level))'));
 for(let i=0;i<7;i++){
  await evaluate('monkGuide.setStage('+i+');monkGuide.setTab("build")');await layout('1600桌面 第'+(i+1)+'部 配装');
  for(const r of ['rising','fist','hurl','hurl2']){
   await evaluate('monkGuide.state.route="'+r+'";monkGuide.render()');await layout('路线切换 '+i+' '+r);
  }
  await evaluate('monkGuide.state.route="rising";monkGuide.render()');
  await snap(path.join(shots,'0'+(i+1)+'-'+(i*10)+'-'+((i+1)*10)+'级.png'),true);
 }
 for(const lv of [1,5,8,10,16,20,26,30,40,55,69,70]){
  const i=Math.min(6,Math.floor((lv-1)/10));
  await evaluate('monkGuide.setStage('+i+');monkGuide.state.level='+lv+';monkGuide.setTab("build")');
  const r=await evaluate('({level:monkGuide.state.level,skills:monkGuide.currentSkills(),snap:monkGuide.getSnap().level,visible:document.querySelectorAll(".skill-slot").length})');
  check('技能槽等级边界 '+lv,r.visible===4&&(lv>=5?!!r.skills[1]:!r.skills[1])&&(lv>=10?!!r.skills[2]:!r.skills[2])&&(lv>=20?!!r.skills[3]:!r.skills[3]),r);
 }
 for(const i of [0,2,6]){
  for(const tab of ['talent','resources','combat','atlas']){
   await evaluate('monkGuide.setStage('+i+');monkGuide.setTab("'+tab+'")');await layout('1600 '+i+' '+tab);
   if(i===2)await snap(path.join(logs,'图片攻略-'+tab+'.png'));
  }
 }
 await evaluate('monkGuide.setStage(2);monkGuide.setTab("talent");document.querySelector("[data-plan=huntress]").click()');
 check('女猎手备选星盘切换',await evaluate('monkGuide.state.plan==="huntress"&&document.querySelector("#content").textContent.includes("未作为本轮自然全程路线")'));
 await evaluate('document.querySelector("[data-board=conqueror_duelmaster]").click()');
 check('星盘位置标记',await evaluate('monkGuide.state.board==="conqueror_duelmaster"&&document.querySelectorAll(".tree-node .location").length>=24'));
 await evaluate('monkGuide.setTab("build");document.querySelector(".equip-card.weapon [data-equip]").click()');
 check('装备大图与词条',await evaluate('document.querySelector("#detail").open&&document.querySelectorAll("#detailContent .stat-chip").length>=2'));
 await snap(path.join(logs,'图片攻略-装备放大.png'));
 await evaluate('document.querySelector(".close-dialog").click();document.querySelector("#toggleNames").click()');
 check('显示名称开关',await evaluate('document.body.classList.contains("show-names")'));
 await layout('名称显示布局');
 await evaluate('document.querySelector("#toggleNames").click();monkGuide.setTab("atlas");document.querySelector("#category").value="sigil";document.querySelector("#category").dispatchEvent(new Event("change",{bubbles:true}));document.querySelector("#atlasSearch").value="噬岩者";document.querySelector("#atlasSearch").dispatchEvent(new Event("input",{bubbles:true}))');
 check('图鉴搜索纹章',await evaluate('document.querySelectorAll(".atlas-card").length===1&&document.querySelector(".atlas-card").textContent.includes("噬岩者")'));
 await evaluate('document.querySelector(".atlas-card [data-object]").click()');
 check('共用纹章图有身份提示',await evaluate('document.querySelector("#detailContent").textContent.includes("共用")&&document.querySelector("#detailContent [data-object=mk_fist]")!==null'));
 await evaluate('document.querySelector(".close-dialog").click()');
 await evaluate('monkGuide.details("mk_skin")');
 let tooltip=await evaluate('document.querySelector("#detailContent").textContent');
 check('技能持续时间单位与原游戏一致',tooltip.includes('6秒')&&!tooltip.includes('60秒'),tooltip.slice(0,220));
 await evaluate('document.querySelector(".close-dialog").click();monkGuide.setStage(6);monkGuide.details("mob:void_devourer")');
 tooltip=await evaluate('document.querySelector("#detailContent").textContent');
 check('终Boss阶段技能与血量阈值',tooltip.includes('100→70%')&&tooltip.includes('70→35%')&&tooltip.includes('35→0%')&&tooltip.includes('160%'),tooltip.slice(0,750));
 await evaluate('document.querySelector(".close-dialog").click()');
 // Every category must be browsable, including all shared-icon entities.
 const cats=['skill','support','talent','ascnode','sigil','gear','pet','bless','life','gem','elixir','material','stat','mob','status'];
 for(const cat of cats){
  await evaluate('monkGuide.state.category="'+cat+'";monkGuide.state.query="";monkGuide.render()');await layout('完整图鉴 '+cat);
 }
 await evaluate('monkGuide.setStage(2)');
 await cdp('Emulation.setDeviceMetricsOverride',{width:1280,height:960,deviceScaleFactor:1,mobile:false});
 await evaluate('monkGuide.state.plan="titan";monkGuide.state.level=30;monkGuide.setTab("build")');
 await layout('1280桌面 配装');
 await snap(path.join(logs,'图片攻略-1280配装.png'));
 for(const tab of ['talent','resources','combat','atlas']){await evaluate('monkGuide.setTab("'+tab+'")');await layout('1280桌面 '+tab);}
 await evaluate('monkGuide.setTab("build");document.querySelector("#scale").value=125;document.querySelector("#scale").dispatchEvent(new Event("input"))');
 await layout('1280桌面 125%原图');
 await evaluate('document.querySelector("#scale").value=100;document.querySelector("#scale").dispatchEvent(new Event("input"));monkGuide.setStage(6);monkGuide.setTab("combat")');
 const truth=await evaluate('document.querySelector("#content").textContent');
 check('结论没有误报血月通关',truth.includes('血月全通未验证')&&truth.includes('131.42')&&truth.includes('102.96'));
 check('无浏览器脚本异常',errors.length===0,errors);
}finally{
 if(ws?.readyState===1){try{await cdp('Browser.close');}catch{}ws.close();}
 for(let i=0;i<80&&child.exitCode===null;i++)await delay(100);
 fs.closeSync(log);
 const result={date:'2026-12-11',checks,errors,passed:checks.filter(c=>c.pass).length,total:checks.length,assetCount:assets.length,ownedBrowserPid:child.pid,ownedBrowserExited:child.exitCode!==null,profileCache:cache};
 fs.writeFileSync(path.join(out,'验证结果.json'),JSON.stringify(result,null,2));
 fs.writeFileSync(path.join(logs,'monk-visual-validation.json'),JSON.stringify(result,null,2));
 console.log(JSON.stringify({passed:result.passed,total:result.total,errors,ownedBrowserExited:result.ownedBrowserExited},null,2));
 if(child.exitCode===null)throw Error('Owned browser still running');
}}
main().catch(e=>{console.error(e);process.exitCode=1;});
