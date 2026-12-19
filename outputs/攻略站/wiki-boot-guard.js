(function(){
 const timer=setTimeout(show,45000);window.addEventListener('load',()=>{if(window.WIKI_DATA)clearTimeout(timer);});
 function show(){if(window.wiki)return;const host=document.getElementById('site');if(!host||host.querySelector('#wikiBootRetry'))return;const english=document.documentElement.lang==='en';host.innerHTML='<main class="boot" role="alert"><h1>'+(english?'Loading took too long':'载入等待时间过长')+'</h1><p>'+(english?'The connection was interrupted or is slow. Please retry.':'连接较慢或已中断，请重试打开本页。')+'</p><button class="button" id="wikiBootRetry">'+(english?'Retry':'重新载入')+'</button></main>';document.getElementById('wikiBootRetry').onclick=()=>location.reload();}
})();
