set -eu
nodebin=/opt/nodejs/node-v22.24.0-linux-x64/bin/node
test "$(systemctl show dungekon-wiki -p WorkingDirectory --value)" = /opt/dungekon-wiki/releases/v1.17.5
for prefix in '' /en; do
 curl --resolve dungekon.baizhigame.cn:443:127.0.0.1 -fsS --compressed "https://dungekon.baizhigame.cn$prefix/enemies/stat/mcr_bp/" | grep -q 'v=1.17.5'
 curl --resolve dungekon.baizhigame.cn:443:127.0.0.1 -fsS -I -H 'Accept-Encoding: gzip' "https://dungekon.baizhigame.cn$prefix/data-detail-a2.js?v=1.17.5" | grep -iE 'HTTP/|content-length|content-encoding|vary'
done
"$nodebin" <<'NODE'
const https=require('https'),zlib=require('zlib'),fs=require('fs'),vm=require('vm'),assert=require('assert/strict');
const get=p=>new Promise((resolve,reject)=>{https.get({hostname:'127.0.0.1',servername:'dungekon.baizhigame.cn',path:p,headers:{host:'dungekon.baizhigame.cn','accept-encoding':'gzip'}},r=>{const chunks=[];r.on('data',x=>chunks.push(x));r.on('end',()=>resolve({status:r.statusCode,headers:r.headers,body:Buffer.concat(chunks)}));}).on('error',reject);});
(async()=>{const results=[];for(const locale of ['','en/']){const response=await get('/'+locale+'data.js?v=1.17.5');assert.equal(response.status,200);assert.equal(response.headers['content-encoding'],'gzip');const box={window:{}};vm.runInNewContext(zlib.gunzipSync(response.body).toString(),box);assert.equal(box.window.WIKI_DATA.updates[0].siteVersion,'1.17.5');const chunk=await get('/'+locale+'data-detail-'+box.window.wikiDataShard('stat:mcr_bp')+'.js?v=1.17.5');assert.equal(chunk.headers['content-encoding'],'gzip');assert(chunk.body.length<10000);results.push({locale:locale||'zh-CN',version:'1.17.5',coreTransferBytes:response.body.length,entryTransferBytes:chunk.body.length});}console.log(JSON.stringify({publicNginxTLS:true,pass:true,results}));})().catch(e=>{console.error(e);process.exitCode=1;});
NODE
