'use strict';
const fs=require('fs'),path=require('path');const root=path.resolve(__dirname,'../..');
const server=require('./stats-server.cjs').createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(root,'work/tests/stats-0172/browser'),trustedProxyCidrs:''});
server.listen(4178,'127.0.0.1',()=>{
 let source=fs.readFileSync(path.join(__dirname,'verify-damage.cjs'),'utf8');
 const anchor="new Function('require','__dirname',prefix+main)(require,__dirname);";
 const extra=String.raw`
 await navigate('http://127.0.0.1:4178/updates/','updates');
 for(let i=0;i<80;i++){if(await ev('document.querySelector("[data-stat-ips]").textContent!=="—"'))break;await delay(100);}
 check('Real visitor IP count visible',await ev('document.querySelector("[data-stat-ips]").textContent==="1"'));
 check('Real page views visible',await ev('/^[0-9,]+$/.test(document.querySelector("[data-stat-views]").textContent)'));
 for(const width of [1280,1600,1920]){await cdp('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});await layout('Statistics banner '+width);check('Both statistics metrics visible '+width,await ev('[...document.querySelectorAll(".stats-metric")].every(e=>e.getBoundingClientRect().width>80)'));if(width===1600)await shot('site-statistics');}
 const countBefore=(await(await fetch('http://127.0.0.1:4178/api/site-stats')).json()).pageViews;
 await go('shop/product/market');await delay(250);
 check('Trading license price 30',await ev('wiki.data.shop.products.find(p=>p.key==="market").price===30&&document.querySelector("#page").textContent.includes("30")'));
 const afterNavigation=(await(await fetch('http://127.0.0.1:4178/api/site-stats')).json()).pageViews;
 check('One SPA navigation counts one page view',afterNavigation===countBefore+1);
 await go('shop/product/market');await delay(150);check('Same route rerender does not count again',(await(await fetch('http://127.0.0.1:4178/api/site-stats')).json()).pageViews===afterNavigation);
 await go('guide/systems/version-0172');await layout('New game release article');check('New trading rules readable',await ev('document.querySelector("#page").textContent.includes("72 小时")&&document.querySelector("#page").textContent.includes("重复交易")'));
 await navigate(require('url').pathToFileURL(path.join(out,'updates/index.html')).href,'updates');
 check('Offline statistics have honest placeholder',await ev('document.querySelector("[data-stat-ips]").textContent==="—"&&document.querySelector("[data-stat-note]").textContent==="尚未启用"'));
 await navigate('http://127.0.0.1:4178/updates/','updates');
 await cdp('Network.enable');await cdp('Network.setBlockedURLs',{urls:['*api/site-stats*']});await cdp('Page.reload');await ready('updates');
 for(let i=0;i<80;i++){if(await ev('document.querySelector("[data-stat-note]").textContent==="统计服务暂不可用"'))break;await delay(100);}
 check('API outage leaves Wiki and status readable',await ev('document.querySelector("[data-stat-note]").textContent==="统计服务暂不可用"&&document.querySelector("#page h1").textContent==="更新记录"'));
 await cdp('Network.setBlockedURLs',{urls:[]});await cdp('Page.reload');await ready('updates');
 for(let i=0;i<80;i++){if(await ev('document.querySelector("[data-stat-ips]").textContent==="1"'))break;await delay(100);}
 check('Statistics recover after service is available',await ev('document.querySelector("[data-stat-ips]").textContent==="1"'));await shot('site-statistics-final');
 `;
 const patch="main=main.replaceAll('1.10.0','1.11.0').replaceAll('0.53.171','0.53.172');\nmain=main.replace(\" check('No browser exceptions'\", "+JSON.stringify(extra)+"+\" check('No browser exceptions'\");\nmain=main.replace('main().catch(e=>{console.error(e);process.exitCode=1;});','main().catch(e=>{console.error(e);process.exitCode=1;}).finally(()=>globalThis.__wikiStatsPreview.close());');\nconst adjustedPrefix=prefix.replaceAll('damage-scaling-20261212','game-update-20261212');\nnew Function('require','__dirname',adjustedPrefix+main)(require,__dirname);";
 if(!source.includes(anchor))throw Error('Browser wrapper anchor missing');source=source.replace(anchor,patch);globalThis.__wikiStatsPreview=server;new Function('require','__dirname',source)(require,__dirname);
});
