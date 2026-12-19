(()=>{'use strict';
 if(window.wikiCoffeeLoaded)return;window.wikiCoffeeLoaded=true;
 const en=document.documentElement.lang==='en',assetBase=new URL(en?'../':'./',document.baseURI),t=(zh,eng)=>en?eng:zh;
 const css=document.createElement('link');css.rel='stylesheet';css.href=new URL('support-widget.css?v=1.23.0',assetBase).href;document.head.append(css);
 const ROOM_URL='https://live.douyin.com/545791874204';
 let widget=null,opened=false,pinned=false,suppressed=false,hovered=false,timer=null,closeTimer=null,inflight=null,value=null,nextCheck=0;
 const icon='<svg viewBox="0 0 28 28" fill="none" aria-hidden="true"><path d="M6 10h14v7a6 6 0 0 1-6 6h-2a6 6 0 0 1-6-6v-7Z" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/><path d="M20 11h2a3 3 0 1 1 0 6h-2M4 25h19M10 3c-3 2 3 2 0 5M15 2c-3 2 3 3 0 5" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg>';
 function paint(){
  if(!widget)return;
  const status=widget.querySelector('[data-coffee-status]'),title=widget.querySelector('[data-coffee-title]'),viewers=widget.querySelector('[data-coffee-viewers]'),updated=widget.querySelector('[data-coffee-updated]'),name=widget.querySelector('[data-coffee-name]');
  const live=value?.status==='live'&&value?.isLive===true&&value?.available===true&&Date.now()<Date.parse(value.nextCheckAt);
  widget.querySelector('.coffee-live').hidden=!live;
  status.dataset.state='live';status.textContent=t('正在直播','LIVE');
  name.textContent=value?.name||(en?'Baizhi':'白纸游戏');
  title.textContent=!value?t('正在获取直播间信息…','Checking the stream…'):value.status==='live'?(value.title||t('白纸的直播间','Baizhi’s livestream')):value.status==='offline'?t('还没开播，稍后来直播间看看。','Not live right now. Check back later.'):t('暂时无法获取直播状态，可以直接进入直播间查看。','Stream status is unavailable. Open the live room to check.');
  viewers.hidden=value?.status!=='live';viewers.replaceChildren();
  if(value?.status==='live'){
   if(Number.isSafeInteger(value.viewers)&&value.viewers>=0){const count=document.createElement('b');count.textContent=value.viewers.toLocaleString(en?'en-US':'zh-CN');viewers.append(count,document.createTextNode(t('人在线','watching')));}
   else viewers.textContent=t('在线人数未公开','Viewer count not public');
  }
  widget.querySelector('.coffee-live-dot').hidden=!live;
  const checked=value?.checkedAt?new Date(value.checkedAt):null;
  updated.textContent=checked&&!Number.isNaN(+checked)?t('更新于 ','Updated ')+checked.toLocaleTimeString(en?'en-GB':'zh-CN',{hour:'2-digit',minute:'2-digit',second:'2-digit'})+t(' · 展开时每分钟刷新',' · Refreshes every minute while open'):t('仅展开时检测直播状态','Checks the stream while this card is open');
 }
 async function refresh(){
  if(document.hidden||!opened)return;
  clearTimeout(timer);
  if(Date.now()<nextCheck){timer=setTimeout(refresh,Math.max(1000,nextCheck-Date.now()));return;}
  if(inflight)return inflight;
  inflight=(async()=>{try{
   const response=await fetch(new URL('api/creator-live',assetBase),{cache:'no-store',signal:AbortSignal.timeout(12000)});if(!response.ok)throw Error('unavailable');
   const data=await response.json();if(data.roomId!=='545791874204'||!['live','offline','unknown'].includes(data.status))throw Error('invalid');value=data;
   const expiry=Date.parse(data.nextCheckAt);nextCheck=Date.now()+Math.max(1000,Math.min(60000,Number.isFinite(expiry)?expiry-Date.now():60000));
  }catch{value={status:'unknown',checkedAt:new Date().toISOString()};nextCheck=Date.now()+60000;}finally{inflight=null;paint();if(opened&&!document.hidden)timer=setTimeout(refresh,Math.max(1000,nextCheck-Date.now()));}})();return inflight;
 }
 function setOpen(show){opened=show;widget.classList.toggle('is-open',show);widget.querySelector('.coffee-toggle').setAttribute('aria-expanded',String(show));const pop=widget.querySelector('.coffee-popover');pop.setAttribute('aria-hidden',String(!show));pop.inert=!show;if(show){paint();refresh();}else{clearTimeout(timer);}}
 function sync(){if(widget)setOpen(!suppressed&&(pinned||hovered||widget.contains(document.activeElement)));}
 function mount(){
  const host=document.querySelector('.header-meta');if(!host||host.querySelector('.coffee-support'))return;
  clearTimeout(timer);clearTimeout(closeTimer);opened=pinned=suppressed=hovered=false;
  widget=document.createElement('div');widget.className='coffee-support';
  widget.innerHTML='<button type="button" class="coffee-toggle" aria-label="'+t('请白纸喝杯咖啡吧~','Buy Baizhi a coffee~')+'" aria-expanded="false" aria-controls="coffeePopover"><span class="coffee-toggle-label" id="coffeeTitle">'+t('请白纸喝杯咖啡吧~','Buy Baizhi a coffee~')+'</span><span class="coffee-cup">'+icon+'<span class="coffee-live-dot" hidden></span></span></button><section class="coffee-popover" id="coffeePopover" role="region" aria-labelledby="coffeeTitle" aria-hidden="true" inert><figure class="coffee-pay"><img src="'+new URL('assets/creator-coffee-qr.png',assetBase).href+'" width="279" height="278" alt="'+t('白纸的微信收款码','Baizhi’s WeChat Pay QR code')+'" decoding="async"></figure><p class="coffee-thanks">'+t('感谢捐赠，用于提升服务器品质，创建更多攻略站','Thank you for your donation. It helps improve our servers and build more guide sites.')+'</p><div class="coffee-live" hidden><div class="coffee-live-heading"><span class="coffee-live-name"><span class="coffee-avatar" aria-hidden="true">'+t('纸','B')+'</span><span data-coffee-name>'+t('白纸游戏','Baizhi')+'</span></span><span class="coffee-status" data-coffee-status aria-live="polite"></span></div><p class="coffee-room-title" data-coffee-title></p><p class="coffee-viewers" data-coffee-viewers hidden></p><a class="coffee-room-link" href="'+ROOM_URL+'" target="_blank" rel="noopener noreferrer"><span>'+t('去抖音直播间坐坐','Visit the Douyin live room')+'</span><span aria-hidden="true">↗</span></a><small class="coffee-updated" data-coffee-updated></small></div></section>';
  host.append(widget);paint();
  widget.addEventListener('pointerenter',()=>{clearTimeout(closeTimer);hovered=true;suppressed=false;sync();});
  widget.addEventListener('pointerleave',()=>{hovered=false;closeTimer=setTimeout(()=>{if(!pinned&&widget.contains(document.activeElement))document.activeElement.blur();suppressed=false;sync();},130);});
  widget.addEventListener('focusin',()=>{suppressed=false;sync();});
  widget.addEventListener('focusout',()=>setTimeout(sync,0));
  widget.querySelector('.coffee-toggle').addEventListener('click',()=>{pinned=!pinned;suppressed=!pinned;sync();});
 }
 document.addEventListener('pointerdown',event=>{if(widget&&!widget.contains(event.target)){pinned=false;suppressed=true;setOpen(false);}});
 document.addEventListener('keydown',event=>{if(event.key==='Escape'&&opened){event.preventDefault();pinned=false;suppressed=true;setOpen(false);if(widget.contains(document.activeElement))widget.querySelector('.coffee-toggle').focus();suppressed=true;setOpen(false);}});
 document.addEventListener('visibilitychange',()=>{clearTimeout(timer);if(!document.hidden&&opened)refresh();});
 new MutationObserver(mount).observe(document.getElementById('site')||document.body,{childList:true,subtree:true});mount();
})();
