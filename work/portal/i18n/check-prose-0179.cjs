'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=path.resolve(__dirname,'../../..'),site=path.join(root,'outputs/攻略站'),logs=path.join(root,'work/logs/i18n-20261213');
function read(locale){return require("../split-bootstrap-1191.cjs").readAll(path.join(site,locale));}
function nums(s){const chinese={一:1,二:2,三:3,四:4,五:5,六:6,七:7,八:8,九:9};s=s.replace(/第([一二三四五六七八九])区(?!域)/g,(_,n)=>'zone '+chinese[n]).replace(/(?<![同高升])([一二三四五六七八九])阶(?!段)/g,(_,n)=>'tier-'+chinese[n]);return (s.replace(/(\d[\d,]*(?:\.\d+)?)\s*(万亿|亿|万|(?:trillion|billion|million|thousand|[KMB])(?![a-zA-Z]))/g,(_,n,u)=>String(Number(n.replaceAll(',',''))*({万亿:1e12,亿:1e8,万:1e4,trillion:1e12,billion:1e9,million:1e6,thousand:1e3,K:1e3,M:1e6,B:1e9}[u]))).match(/\d[\d,]*(?:\.\d+)?/g)||[]).map(n=>Number(n.replaceAll(',',''))).sort((a,b)=>a-b);}
const a=read(''),b=read('en'),issues=new Map();let strings=0;
function scan(x,y,p){if(typeof x==='string'&&typeof y==='string'){strings++;if(!/[\u3400-\u9fff]/.test(x))return;const cn=nums(x),en=nums(y);if(JSON.stringify(cn)!==JSON.stringify(en)){const key=x+'\n'+y;if(!issues.has(key))issues.set(key,{source:x,english:y,sourceNumbers:cn,englishNumbers:en,paths:[]});if(issues.get(key).paths.length<4)issues.get(key).paths.push(p);}return;}if(x&&typeof x==='object')for(const [k,v]of Object.entries(x))scan(v,y?.[k],p+'.'+k);}
scan(a.WIKI_DATA,b.WIKI_DATA,'data');scan(a.WIKI_CHUNKS,b.WIKI_CHUNKS,'chunks');
const report={stringsCompared:strings,distinctMismatches:issues.size,issues:[...issues.values()]};fs.writeFileSync(path.join(logs,'prose-numbers.json'),JSON.stringify(report,null,2));console.log(JSON.stringify({...report,issues:report.issues.slice(0,10)}));if(issues.size)process.exitCode=1;
