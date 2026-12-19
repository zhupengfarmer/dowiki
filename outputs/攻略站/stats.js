(()=>{'use strict';
 const english=document.documentElement.lang==='en',locale=english?'en-US':'zh-CN';
 let stats=null,state=location.protocol==='file:'?(english?'Not enabled':'尚未启用'):(english?'Connecting':'正在连接'),current=null,sequence=0;
 const uuid=()=>crypto.randomUUID?.()||'10000000-1000-4000-8000-100000000000'.replace(/[018]/g,c=>(c^crypto.getRandomValues(new Uint8Array(1))[0]&15>>c/4).toString(16));
 function paint(){for(const el of document.querySelectorAll('[data-site-stats]')){
  const ips=el.querySelector('[data-stat-ips]'),views=el.querySelector('[data-stat-views]'),note=el.querySelector('[data-stat-note]');
  if(ips)ips.textContent=stats?stats.uniqueIps.toLocaleString(locale):'—';
  if(views)views.textContent=stats?stats.pageViews.toLocaleString(locale):'—';
  if(note)note.textContent=stats?(english?'Cumulative totals · Each IP counts as one unique visitor':'累计统计 · 同一 IP 只计 1 位独立访客'):state;
 }}
 async function request(id,ticket){
  try{
   const response=await fetch(new URL(english?'../api/site-stats':'api/site-stats',document.baseURI),{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({id}),cache:'no-store',signal:AbortSignal.timeout(7000)});
   if(!response.ok)throw Error();const value=await response.json();
   if(value.enabled!==true||!Number.isSafeInteger(value.uniqueIps)||!Number.isSafeInteger(value.pageViews)||value.uniqueIps<0||value.pageViews<value.uniqueIps)throw Error();
   if(ticket===sequence){stats=value;state='';paint();}
  }catch{if(ticket===sequence){state=english?'Statistics temporarily unavailable':'统计服务暂不可用';paint();}}
 }
 function routeChanged(){if(!window.wiki)return;const route=window.wiki.route;if(route===current){paint();return;}current=route;const ticket=++sequence;if(location.protocol==='file:'){paint();return;}paint();request(uuid(),ticket);}
 const site=document.getElementById('site');if(site)new MutationObserver(routeChanged).observe(site,{childList:true});
 routeChanged();
})();
