'use strict';
const fs=require('node:fs'),path=require('node:path');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站');
const version=JSON.parse(fs.readFileSync(path.join(__dirname,'updates.json'),'utf8'))[0].siteVersion;
function syncSharedAssets(){
fs.copyFileSync(path.join(__dirname,'stats-client.js'),path.join(site,'stats.js'));
fs.copyFileSync(path.join(__dirname,'stats.css'),path.join(site,'stats.css'));
let count=0;
for(const file of fs.readdirSync(site,{recursive:true}).filter(f=>f==='index.html'||f.endsWith(path.sep+'index.html'))){
 const target=path.join(site,file);let html=fs.readFileSync(target,'utf8');
 const english=/<html\b[^>]*\blang="en"/.test(html);
 html=html.replace(/((?:src|href)="(?:site\.css|site\.js|data\.js))(?:\?[^\"]*)?"/g,'$1?v='+version+'"');
 html=html.replace(/<link\b[^>]*href="(?:\.\.\/)?stats\.css(?:\?[^\"]*)?"[^>]*>/g,'').replace(/<script\b[^>]*src="(?:\.\.\/)?stats\.js(?:\?[^\"]*)?"[^>]*><\/script>/g,'');
 html=html.replace('</head>','<script defer src="'+(english?'../':'')+'stats.js?v='+version+'"></script></head>');
 fs.writeFileSync(target,html);count++;
}
console.log(JSON.stringify({sharedAssetsPages:count,version}));
return count;
}
module.exports=syncSharedAssets;
if(require.main===module)syncSharedAssets();
