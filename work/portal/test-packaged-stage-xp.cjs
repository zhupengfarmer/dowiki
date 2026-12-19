'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),fixture=path.join(root,'work/tests/stage-xp-20261212/packaged'),logs=path.join(root,'work/logs/stage-xp-20261212'),{createWikiServer}=require(path.join(fixture,'server.cjs')),checks=[];
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)throw Error(name);}
let server;async function open(){server=createWikiServer({root:path.join(fixture,'public'),dataDir:path.join(fixture,'data'),trustedProxyCidrs:''});await new Promise(r=>server.listen(0,'127.0.0.1',r));return 'http://127.0.0.1:'+server.address().port;}
async function close(){if(server?.listening)await new Promise(r=>server.close(r));server=null;}
async function main(){try{
 let base=await open();
 const r=await fetch(base+'/data.js'),script=await r.text(),b={window:{}};check('Packaged data is served',r.ok);vm.runInNewContext(script,b);const d=b.window.WIKI_DATA,a=d.articles.find(a=>a.id==='combat'),txt=JSON.stringify(a);
 check('Packaged release version',d.updates[0].siteVersion==='1.11.5'&&d.expansion.siteVersion==='1.11.5');check('Packaged current game',d.version==='0.53.172');
 check('All combat chapters',a.chapters.length===15);check('Correct applicability',txt.includes('适用版本：0.53.172')&&!txt.includes('0.53.142'));check('Potion correction packaged',txt.includes('会被覆盖'));check('Control curves packaged',txt.includes('柔性控制曲线'));
 for(const route of ['/','/guide/systems/combat/','/guide/combat/','/updates/']){const resp=await fetch(base+route),html=await resp.text();check('Served static route '+route,resp.ok&&html.includes('stats.js'));}
 const js=await(await fetch(base+'/site.js')).text();check('Calculator defense rounding packaged',js.includes('red=Math.floor(defense*10000/(defense+50*level))/10000'));
 check('Split conditions packaged',js.includes('function combatConditionDefs()')&&!js.includes('read(\'condition\')'));
 check('Thorns detail notes packaged',d.entries['stat:thorns'].mechanicsNotes.length===5&&d.entries['node:sp_artificer_siegewright_1'].mechanicsNotes.length===3);
 check('Split conditions packaged',js.includes('function combatConditionDefs()')&&!js.includes('read(\'condition\')'));
 check('Thorns detail notes packaged',d.entries['stat:thorns'].mechanicsNotes.length===5&&d.entries['node:sp_artificer_siegewright_1'].mechanicsNotes.length===3);
 const effects=Object.values(d.entries).filter(e=>e.cat==='effect');check('All standalone effects packaged',effects.length===212);check('Complete effect graph packaged',d.effectGraph.edges.length===1399);check('332 source pages linked',Object.values(d.entries).filter(e=>e.cat!=='effect'&&e.secondaryEffects?.length).length===332);
 for(const key of ['aftershock','granite-burst','knell-toll','ascnode-as_earthshaker_3-followup-0']){const e=d.entries['effect:'+key],resp=await fetch(base+'/'+e.route+'/'),html=await resp.text();check('New effect static route '+key,resp.ok&&html.includes('<h1>'+e.name+'</h1>')&&html.includes('触发来源与前提'));}
 check('Actual elite scope packaged',d.entries['stat:boss_bp'].mechanicsNotes.some(n=>n[1].includes('Uber')));check('Actual dodge details packaged',d.entries['stat:dodge_bp'].mechanicsNotes.length===6&&d.entries['enemy:keep_banshee'].dodge_bp===3000);check('All monster dodge values packaged',Object.values(d.entries).filter(e=>e.cat==='enemy'&&e.dodge_bp>0).length===7);

 const monsters=Object.values(d.entries).filter(e=>e.cat==='enemy'),abil=Object.values(d.entries).filter(e=>e.cat==='ability');
 check('All 58 monsters have current panel records',monsters.length===58&&monsters.every(e=>e.monsterData.encounters.length));check('All 47 monster skills have params',abil.length===47&&abil.every(e=>e.monsterSkill));
 check('All 675 appearances packaged',monsters.reduce((n,e)=>n+e.monsterData.encounters.length,0)===675);check('All 8921 variants packaged',monsters.reduce((n,e)=>n+e.monsterData.encounters.reduce((n,r)=>n+r.variants.length,0),0)===8921);
 for(const e of [...monsters,...abil]){const r=await fetch(base+'/'+e.route+'/'),h=await r.text();check('Enriched static page served '+e.id,r.ok&&h.includes('data-monster-atlas-static')&&(e.cat==='enemy'?h.includes('面板经验'):h.includes('技能参数与效果')));}
 const lazy=await fetch(base+'/monster-endless.js'),lb={window:{}};vm.runInNewContext(await lazy.text(),lb);check('Packaged lazy file served',lazy.ok);check('All 2000 endless levels packaged',lb.window.WIKI_MONSTER_ENDLESS.length===2000);
 check('Wave gold is distinct from monster XP',js.includes('非单只怪物的固定金币')&&js.includes('面板经验'));check('Raw armor stays zero',monsters.every(e=>e.monsterData.encounters.every(r=>r.variants.every(v=>v.armor===0&&v.mres===0))));
 const hollow=d.entries['enemy:hollow_king'].monsterData.encounters.find(r=>r.diff===2).variants.find(v=>!v.cor);check('Packaged hollow king golden vector',hollow.mhp===1987652103&&hollow.dmg===19151&&hollow.xp===51350);
 check('Actual player calculation is not embedded in monster UI',!js.slice(js.indexOf('/* Monster atlas'),js.indexOf('/* End monster atlas')).includes('data-combat'));
 
 check('All 210 expected XP values packaged',d.stages.length===210&&d.stages.every(s=>s.rewards.expectedXP?.rounded===s.rewards.baseXP));
 for(const s of d.stages){const z=d.zones.find(z=>z.id===s.zone),r=await fetch(base+'/'+z.route+'/'+s.diff+'-'+s.depth+'/'),h=await r.text();check('Expected XP static route '+s.diff+'/'+s.zone+'/'+s.depth,r.ok&&h.includes('data-stage-xp-static')&&h.includes('约 '+s.rewards.baseXP.toLocaleString('zh-CN')));}
 check('Overview XP UI packaged',js.includes('stageXPFact(stage)')&&js.includes('data-stage-xp'));check('No obsolete lower XP result',!js.includes("statTag('基础经验参考'"));
 check('Probability scope packaged',js.includes('随机怪组、怪物等级、精英波及稀有晋升概率')&&js.includes('未计角色经验加成、等级差衰减与低级阶段加速'));
 check('New changelog packaged',d.updates[0].title==='关卡预期平均经验');
 const product=d.shop.products.find(p=>p.key==='market');check('Trading price remains 30',product.price===30);
 const totals=await(await fetch(base+'/api/site-stats')).json();check('New installation starts clean',totals.uniqueIps===0&&totals.pageViews===0);
 const id=crypto.randomUUID(),send=()=>fetch(base+'/api/site-stats',{method:'POST',headers:{'content-type':'application/json'},body:JSON.stringify({id})});
 const posted=await(await send()).json();check('Packaged IP and view counters',posted.uniqueIps===1&&posted.pageViews===1);const repeated=await(await send()).json();check('Packaged retries do not double count',repeated.uniqueIps===1&&repeated.pageViews===1);
 await close();base=await open();const persisted=await(await fetch(base+'/api/site-stats')).json();check('Packaged restart preserves stats',persisted.uniqueIps===1&&persisted.pageViews===1);
 const source=await fetch(base+'/server.cjs');check('Server internals private',source.status===404);
 for(const cls of ['knight','monk','elementalist','assassin','mage','ranger'])check('All eight guide stages packaged '+cls,d.guides[cls].phases.length===8);
 }finally{await close();const result={siteVersion:'1.11.5',gameVersion:'0.53.172',total:checks.length,passed:checks.filter(c=>c.pass).length,checks};fs.writeFileSync(path.join(logs,'packaged-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total}));}}
main().catch(e=>{console.error(e);process.exitCode=1;});
