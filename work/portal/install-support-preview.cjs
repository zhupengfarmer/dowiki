'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),sharp=require('sharp');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),site=path.join(root,'outputs/攻略站'),log=path.join(root,'work/logs/coffee-preview-20261218'),source='C:/Users/000/AppData/Local/Temp/codex-clipboard-56d30e48-4781-41db-a2c9-08d77e0cb333.png';
if(!root.toLowerCase().startsWith('e:\\codex\\'))throw Error('Destination must be under E:/codex');
fs.mkdirSync(log,{recursive:true});
function backup(file,label){const out=path.join(log,label+'.before');if(!fs.existsSync(out))fs.copyFileSync(file,out);}
(async()=>{
 for(const name of ['support-widget.js','support-widget.css'])fs.copyFileSync(path.join(__dirname,name),path.join(site,name));
 const hook='\n/* COFFEE_SUPPORT_PREVIEW */\n(()=>{const s=document.createElement("script");s.src=new URL((document.documentElement.lang==="en"?"../":"")+"support-widget.js?v=coffee-preview-2",document.baseURI).href;s.async=true;document.head.append(s);})();\n';
 for(const locale of ['','en/']){const p=path.join(site,locale,'site.js');backup(p,locale?'en-site.js':'zh-site.js');let s=fs.readFileSync(p,'utf8');if(!s.includes('/* COFFEE_SUPPORT_PREVIEW */'))s+=hook;new vm.Script(s);fs.writeFileSync(p,s);}
 for(const file of ['work/portal/stats-server.cjs','outputs/攻略站统计服务/server.cjs']){
  const p=path.join(root,file);backup(p,file.startsWith('work')?'source-server.cjs':'output-server.cjs');let s=fs.readFileSync(p,'utf8');
  if(!s.includes("url.pathname==='/api/creator-live'")){
   s=s.replace('let planner,gallery;','let planner,gallery;\n const liveRoom=require(\'./live-room-service.cjs\').createLiveRoomService(options.liveRoom);');
   const marker="  if(url.pathname==='/api/planner/builds'";if(!s.includes(marker))throw Error('Missing endpoint anchor');
   s=s.replace(marker,"  if(url.pathname==='/api/creator-live'){\n   if(req.method!=='GET'){res.setHeader('Allow','GET');return json(res,405,{error:'method_not_allowed'});}\n   return json(res,200,await liveRoom.get());\n  }\n"+marker);
  }
  new vm.Script(s);fs.writeFileSync(p,s);
 }
 fs.copyFileSync(path.join(__dirname,'live-room-service.cjs'),path.join(root,'outputs/攻略站统计服务/live-room-service.cjs'));
 await sharp(source).extract({left:158,top:213,width:512,height:545}).png().toFile(path.join(site,'assets/creator-coffee-qr.png'));
 fs.writeFileSync(path.join(log,'preview-manifest.json'),JSON.stringify({published:false,baseSiteVersion:'1.22.0',date:'2026-12-18',roomId:'545791874204',onlyShowConfirmedLive:true,files:['support-widget.js','support-widget.css','assets/creator-coffee-qr.png','site.js','en/site.js'],serverFiles:['server.cjs','live-room-service.cjs']},null,2));
 console.log('Local preview installed. No deployment performed.');
})().catch(e=>{console.error(e);process.exitCode=1;});
