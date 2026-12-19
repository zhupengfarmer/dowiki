'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),fixture=path.join(root,'work/tests/thorns-bd-20261212/packaged'),logs=path.join(root,'work/logs/thorns-bd-20261212'),{createWikiServer}=require(path.join(fixture,'server.cjs')),checks=[];
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)throw Error(name);}
let server;async function open(){server=createWikiServer({root:path.join(fixture,'public'),dataDir:path.join(fixture,'data'),trustedProxyCidrs:''});await new Promise(r=>server.listen(0,'127.0.0.1',r));return 'http://127.0.0.1:'+server.address().port;}
async function close(){if(server?.listening)await new Promise(r=>server.close(r));server=null;}
async function main(){try{
 let base=await open();
 const r=await fetch(base+'/data.js'),script=await r.text(),b={window:{}};check('Packaged data is served',r.ok);vm.runInNewContext(script,b);const d=b.window.WIKI_DATA,a=d.articles.find(a=>a.id==='combat'),txt=JSON.stringify(a);
 check('Packaged release version',d.updates[0].siteVersion==='1.11.2'&&d.expansion.siteVersion==='1.11.2');check('Packaged current game',d.version==='0.53.172');
 check('All combat chapters',a.chapters.length===15);check('Correct applicability',txt.includes('适用版本：0.53.172')&&!txt.includes('0.53.142'));check('Potion correction packaged',txt.includes('会被覆盖'));check('Control curves packaged',txt.includes('柔性控制曲线'));
 for(const route of ['/','/guide/systems/combat/','/guide/combat/','/updates/']){const resp=await fetch(base+route),html=await resp.text();check('Served static route '+route,resp.ok&&html.includes('stats.js'));}
 const js=await(await fetch(base+'/site.js')).text();check('Calculator defense rounding packaged',js.includes('red=Math.floor(defense*10000/(defense+50*level))/10000'));
 check('Split conditions packaged',js.includes('function combatConditionDefs()')&&!js.includes('read(\'condition\')'));
 check('Thorns detail notes packaged',d.entries['stat:thorns'].mechanicsNotes.length===5&&d.entries['node:sp_artificer_siegewright_1'].mechanicsNotes.length===3);
 check('Split conditions packaged',js.includes('function combatConditionDefs()')&&!js.includes('read(\'condition\')'));
 check('Thorns detail notes packaged',d.entries['stat:thorns'].mechanicsNotes.length===5&&d.entries['node:sp_artificer_siegewright_1'].mechanicsNotes.length===3);
 const product=d.shop.products.find(p=>p.key==='market');check('Trading price remains 30',product.price===30);
 const totals=await(await fetch(base+'/api/site-stats')).json();check('New installation starts clean',totals.uniqueIps===0&&totals.pageViews===0);
 const id=crypto.randomUUID(),send=()=>fetch(base+'/api/site-stats',{method:'POST',headers:{'content-type':'application/json'},body:JSON.stringify({id})});
 const posted=await(await send()).json();check('Packaged IP and view counters',posted.uniqueIps===1&&posted.pageViews===1);const repeated=await(await send()).json();check('Packaged retries do not double count',repeated.uniqueIps===1&&repeated.pageViews===1);
 await close();base=await open();const persisted=await(await fetch(base+'/api/site-stats')).json();check('Packaged restart preserves stats',persisted.uniqueIps===1&&persisted.pageViews===1);
 const source=await fetch(base+'/server.cjs');check('Server internals private',source.status===404);
 for(const cls of ['knight','monk','elementalist','assassin','mage','ranger'])check('All eight guide stages packaged '+cls,d.guides[cls].phases.length===8);
 }finally{await close();const result={siteVersion:'1.11.2',gameVersion:'0.53.172',total:checks.length,passed:checks.filter(c=>c.pass).length,checks};fs.writeFileSync(path.join(logs,'packaged-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify({passed:result.passed,total:result.total}));}}
main().catch(e=>{console.error(e);process.exitCode=1;});
