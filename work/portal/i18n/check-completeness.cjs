'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),acorn=require('acorn');
const root=path.resolve(__dirname,'../../..'),site=path.join(root,'outputs/攻略站/en'),logs=path.join(root,'work/logs/i18n-20261213'),issues=[],cn=/[\u3400-\u9fff]/;
let strings=0,values=0;
function scan(v,p){if(typeof v==='string'){strings++;if(cn.test(v)&&v!=='中文')issues.push({kind:'data',path:p,text:v.slice(0,300)});return;}if(v&&typeof v==='object')for(const [k,x]of Object.entries(v)){values++;if(cn.test(k))issues.push({kind:'key',path:p,key:k});scan(x,p+'.'+k);}}
for(const file of fs.readdirSync(site).filter(f=>/^data(?:-[\w-]+)?\.js$/.test(f))){const b={window:{WIKI_CHUNKS:{}}};vm.runInNewContext(fs.readFileSync(path.join(site,file),'utf8'),b);scan(b.window,file);}
const js=fs.readFileSync(path.join(site,'site.js'),'utf8'),tree=acorn.parse(js,{ecmaVersion:'latest'});
function ast(v){if(!v||typeof v!=='object')return;if(v.type==='Literal'&&typeof v.value==='string'&&cn.test(v.value)){const clean=v.value.replaceAll('中文','').replaceAll('简体中文','');if(cn.test(clean))issues.push({kind:'javascript',text:v.value.slice(0,300)});}if(v.type==='TemplateElement'&&cn.test(v.value.cooked))issues.push({kind:'template',text:v.value.cooked.slice(0,300)});for(const x of Object.values(v))if(x&&typeof x==='object')Array.isArray(x)?x.forEach(ast):ast(x);}
ast(tree);
let pages=0;for(const file of fs.readdirSync(site,{recursive:true}).filter(f=>f==='index.html'||f.endsWith(path.sep+'index.html'))){const html=fs.readFileSync(path.join(site,file),'utf8');pages++;for(const [kind,rx]of [['title',/<title>([^<]+)<\/title>/],['description',/<meta name="description" content="([^"]*)"/]]){const t=html.match(rx)?.[1];if(t&&cn.test(t))issues.push({kind,file,text:t});}}
if(/English preview|translation-pending|translation pending/i.test(js))issues.push({kind:'preview-marker'});
const report={englishPages:pages,dataStrings:strings,dataValues:values,issueCount:issues.length,issues};fs.mkdirSync(logs,{recursive:true});fs.writeFileSync(path.join(logs,'completeness.json'),JSON.stringify(report,null,2));console.log(JSON.stringify({...report,issues:issues.slice(0,8)}));if(issues.length)process.exitCode=1;
