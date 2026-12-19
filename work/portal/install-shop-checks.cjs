const fs=require('fs'),path=require('path');const file=path.join(__dirname,'verify.cjs');let s=fs.readFileSync(file,'utf8');
if(!s.includes('PORTAL_FOCUS')){
  s=s.replace("await layout('首页 1600');","if(!process.env.PORTAL_FOCUS){await layout('首页 1600');");
  s=s.replace('}finally{if(ws?.readyState===1)',()=>'}\n'+fs.readFileSync(path.join(__dirname,'verify-shop-style.fragment.js'),'utf8')+'\n}finally{if(ws?.readyState===1)');
  s=s.replace("'portal-validation.json'","process.env.PORTAL_FOCUS?'portal-shop-style-validation.json':'portal-validation.json'");
  fs.writeFileSync(file,s);
}
console.log('Shop and typography checks installed');
