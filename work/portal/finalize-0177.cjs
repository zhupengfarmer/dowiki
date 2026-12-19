'use strict';
const fs=require('fs'),path=require('path'),zlib=require('zlib'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),version='1.20.0';
const manualPath=path.join(__dirname,'i18n/manual.json'),manual=JSON.parse(fs.readFileSync(manualPath));
const {readAll}=require('./split-bootstrap-1191.cjs');
const zh=readAll(path.join(root,'work/reproduction/baseline-0.53.176/outputs/攻略站')).WIKI_DATA;
const en=readAll(path.join(root,'work/reproduction/baseline-0.53.176/outputs/攻略站/en')).WIKI_DATA;
function map(a,b){if(typeof a==='string'&&typeof b==='string'&&/[\u3400-\u9fff]/.test(a)&&!/[\u3400-\u9fff]/.test(b))manual[a]=b;else if(a&&typeof a==='object')for(const [k,v]of Object.entries(a))map(v,b?.[k]);}
map(zh.updates,en.updates);
manual['0.53.177：立方体重置与交易保存修复 · ']='0.53.177: Cube resets and trading persistence fixes · ';
fs.writeFileSync(manualPath,JSON.stringify(manual,null,2));
if(process.argv.includes('--translations-only'))process.exit(0);
for(const rel of fs.readdirSync(site,{recursive:true}).filter(f=>f.endsWith('.html'))){const p=path.join(site,rel),html=fs.readFileSync(p,'utf8');fs.writeFileSync(p,html.replace(/\?v=1\.[\d.]+/g,'?v='+version));}
for(const locale of ['','en']){const dir=path.join(site,locale),D=readAll(dir).WIKI_DATA;for(const a of D.articles.filter(a=>['cube','version-0177'].includes(a.id))){const p=path.join(dir,a.route,'index.html'),html=fs.readFileSync(p,'utf8'),desc=a.lead.replaceAll('&','&amp;').replaceAll('"','&quot;');fs.writeFileSync(p,html.replace(/<meta name="description" content="[^"]*">/,'<meta name="description" content="'+desc+'">'));}}
const sitemap=path.join(site,'sitemap.xml');if(fs.existsSync(sitemap)){let s=fs.readFileSync(sitemap,'utf8');for(const locale of ['','en/']){const url='https://dungekon.baizhigame.cn/'+locale+'guide/systems/version-0177/';if(!s.includes(url))s=s.replace('</urlset>','<url><loc>'+url+'</loc></url></urlset>');}fs.writeFileSync(sitemap,s);}
const p=path.join(root,'outputs/攻略站统计服务/package.json'),pkg=JSON.parse(fs.readFileSync(p));pkg.version=version;fs.writeFileSync(p,JSON.stringify(pkg,null,2));
let files=0;for(const rel of fs.readdirSync(site,{recursive:true}).filter(f=>/\.(js|css|json)$/.test(f))){const p=path.join(site,rel),bytes=fs.readFileSync(p);if(bytes.length<1024)continue;fs.writeFileSync(p+'.gz',zlib.gzipSync(bytes,{level:9}));fs.writeFileSync(p+'.br',zlib.brotliCompressSync(bytes,{params:{[zlib.constants.BROTLI_PARAM_QUALITY]:6}}));files++;}console.log({version,compressedFiles:files});
