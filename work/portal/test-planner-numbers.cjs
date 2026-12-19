'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert/strict'),{connect}=require('./cdp-audit-client.cjs'),C=require('./planner-core.js');
const root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/planner-numbers'),base=process.env.PLANNER_TEST_BASE||'http://127.0.0.1:4184',local=base.includes('127.0.0.1'),rows=[];fs.mkdirSync(logs,{recursive:true});let checks=0;
const check=(v,m)=>{assert(v,m);checks++;};
const src=fs.readFileSync(path.join(root,'outputs/攻略站/planner-calculation.js'),'utf8');
const cases=[[0,'0'],[999,'999'],[999.99,'999.99'],[999.999,'1K'],[1000,'1K'],[1234.56,'1.23K'],[999994,'999.99K'],[999999,'1M'],[1000000,'1M'],[39476628.41,'39.48M'],[258760607.31,'258.76M'],[999999999,'1B'],[1000000000,'1B'],[1e12,'1T'],[-39476628.41,'-39.48M'],[null,'0'],[Infinity,'—'],[NaN,'—']];
for(const lang of ['zh-CN','en']){const sandbox={window:{},document:{documentElement:{lang},baseURI:base+'/'},URL,Map};vm.runInNewContext(src.replace('window.BuildPlannerCalculation={','window.__formatDamage=damage;window.__formatMultiplier=mult;window.BuildPlannerCalculation={'),sandbox);for(const [value,expected]of cases){const html=sandbox.window.__formatDamage(value);check(html.replace(/<[^>]*>/g,'')===expected,lang+' '+value);if(Number.isFinite(Number(value)))check(html.includes('title="'+Number(value??0).toLocaleString(lang,{maximumFractionDigits:2})+'"'),lang+' full value');}check(sandbox.window.__formatMultiplier(1.234567)==='1.234567','multiplier precision unchanged');}
const example={base:39476628.41,damage:258760607.31,factors:{typed:1.234567,critical:2.5,defense:.875}};
const skill=(id,total)=>({id,total,primary:total,baseMs:15700,cdMs:12300,level:20,stoneLevel:20,cost:15,globalCdr:2000,skillCdr:150,intervalMs:700,types:['physical'],elements:{physical:total},groups:[{source:'skill',path:'direct',type:'physical',total,count:3.25,example}],durationMs:2500});
const fixture={gameVersion:'0.53.174',version:'1.17.0',options:{buffs:{},cuts:[]},skills:[skill('k_hew',39476628.41),skill('k_pulverize',258760607.31),skill('k_verdict',999994000)],pet:[{event:'hit',chance:2500,damage:258760607.31,icdMs:1500,petBonus:2500,elements:{physical:258760607.31},conditions:[],active:true,rows:[example]}]};
async function wait(b,expr){for(let i=0;i<240;i++){if(await b.evaluate(expr))return;await new Promise(r=>setTimeout(r,100));}throw Error('Wait '+expr);}
(async()=>{const b=await connect();try{
 await b.call('Page.addScriptToEvaluateOnNewDocument',{source:`(()=>{const original=window.fetch;window.fetch=function(input,init){if(String(input).includes('/api/planner/calculate'))return Promise.resolve(new Response(JSON.stringify(${JSON.stringify(fixture)}),{status:200,headers:{'Content-Type':'application/json'}}));return original.call(this,input,init);};})()`});
 for(const locale of ['','en/']){
  const d=await(await fetch(base+'/planner-data.'+(locale?'en':'zh-CN')+'.json')).json(),s=C.blank('knight');
  const skills=Object.values(d.skills);s.sk=Object.keys(s.sk).map((_,i)=>{const v=skills.find(x=>x.cls==='knight'&&x.kind===['basic','strong','special'][i]);return v?{id:v.id,v:v.id,gl:20}:s.sk[i];});s.pet='ice_hound';s.l=70;
  const code=await C.encode(C.normalize(d,s));await b.call('Page.navigate',{url:base+'/'+locale+'planner/?numbers-test='+Date.now()+'#build='+code});await wait(b,'!!window.BuildPlannerCalculation?.result()&&!!document.querySelector(".pl-calc-metrics .pl-number")');
  for(const tab of ['skills','companions','overview']){
   await b.evaluate('document.querySelector('+JSON.stringify('[role=tab][data-tab='+tab+']')+').click()');await wait(b,'!!document.querySelector(".pl-number")');
   await b.evaluate('document.querySelectorAll("#buildPlanner details").forEach(e=>e.open=true)');
   check(await b.evaluate('[...document.querySelectorAll(".pl-number")].every(e=>e.title&&e.getAttribute("aria-label")===e.title&&!e.textContent.includes(","))'),'tooltips and accessible full values '+locale+tab);
   check(await b.evaluate('document.querySelector("#buildPlanner").textContent.includes("1.234567")'),'multipliers keep six decimals '+locale+tab);
   check(await b.evaluate('!![...document.querySelectorAll(".pl-number")].find(e=>e.textContent==="258.76M"&&e.title==="258,760,607.31")'),'screenshot damage fixture '+locale+tab);
   for(const width of [1280,1600,1920]){
    await b.call('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});
    const row=await b.evaluate(`(()=>({width:innerWidth,body:document.documentElement.scrollWidth,numbers:[...document.querySelectorAll('.pl-number')].filter(e=>e.getClientRects().length).map(e=>{const r=e.getBoundingClientRect(),p=e.closest('.pl-calc-metrics>div,.pl-element,.pl-factor-chain>span')?.getBoundingClientRect();return {text:e.textContent,width:r.width,height:r.height,lineHeight:parseFloat(getComputedStyle(e).lineHeight),overflow:!!p&&(r.right>p.right+1||r.left<p.left-1)};})}))()`);
    check(row.body<=width+2,'page width '+locale+tab+width);check(row.numbers.length>0,'numbers rendered');check(row.numbers.every(x=>!x.overflow&&x.height<=x.lineHeight+1),'single line inside cards '+locale+tab+width+' '+JSON.stringify(row.numbers.filter(x=>x.overflow)));rows.push({locale:locale||'zh-CN',tab,...row});
    if(width===1600){await b.evaluate('(document.querySelector(".pl-skill-calculation,.pl-pet-damage-grid")||document.querySelector("#buildPlanner")).scrollIntoView({block:"start",behavior:"instant"})');const shot=await b.call('Page.captureScreenshot',{format:'png'});fs.writeFileSync(path.join(logs,(local?'local':'live')+'-'+(locale?'en':'zh')+'-'+tab+'.png'),Buffer.from(shot.data,'base64'));}
   }
  }
 }
 check(b.events.exceptions.length===0,'no browser errors');check(b.events.network.length===0,'no failed requests');
 const report={pass:true,checks,siteVersion:JSON.parse(fs.readFileSync(path.join(__dirname,'updates.json')))[0].siteVersion,base,note:'Deterministic display fixtures; numeric formatting only.',layouts:rows};fs.writeFileSync(path.join(logs,local?'local.json':'live.json'),JSON.stringify(report,null,2));console.log(JSON.stringify({pass:true,checks,layouts:rows.length,base}));
 }finally{await b.close();}})().catch(e=>{console.error(e);process.exitCode=1;});
