'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm'),acorn=require('acorn');
const root=path.resolve(__dirname,'../../..'),site=path.join(root,'outputs/攻略站'),enSite=path.join(site,'en');
const version=JSON.parse(fs.readFileSync(path.join(__dirname,'../updates.json')))[0].siteVersion;
fs.mkdirSync(enSite,{recursive:true});
const {dictionary,segment}=require('./prepare.cjs');
const cacheFile=path.join(__dirname,'reviewed-translations.json'),translations=fs.existsSync(cacheFile)?JSON.parse(fs.readFileSync(cacheFile)):{};
const manual=JSON.parse(fs.readFileSync(path.join(__dirname,'manual.json')));
const translateRule=require('./rules.cjs');
const numericToken=/(?:\{[\w.]+\}|\d+(?:\.\d+)?)/g,templates=new Map();
for(const [source,target]of [...Object.entries(translations),...Object.entries(dictionary)]){const c=source.trim(),e=target.trim(),cn=c.match(numericToken)||[],en=e.match(numericToken)||[];if(cn.length&&JSON.stringify([...cn].sort())===JSON.stringify([...en].sort())){let i=0;const key=c.replace(numericToken,()=>'{N'+(i++)+'}');const positions=new Map();cn.forEach((v,n)=>{const a=positions.get(v)||[];a.push(n);positions.set(v,a);});templates.set(key,e.replace(numericToken,v=>'{N'+positions.get(v).shift()+'}'));}}
const terms=Object.entries(dictionary).filter(([c,e])=>c.length>=2&&c.length<=20&&!/[\n\[{}%<>]/.test(c)&&!/[{}<>\n]/.test(e)).sort((a,b)=>b[0].length-a[0].length);
const termMap=new Map(terms),termPattern=new RegExp(terms.map(([c])=>c.replace(/[.*+?^${}()|[\]\\]/g,'\\$&')).join('|'),'g');
const missing=new Map(),compositions=new Map();
function text(s){if(!/[\u3400-\u9fff]/.test(s))return s;if(manual[s])return manual[s];if(dictionary[s])return dictionary[s];if(translations[s])return translations[s];const lead=s.match(/^\s*/)[0],trail=s.match(/\s*$/)[0],t=s.trim();if(dictionary[t]||manual[t]||translations[t])return lead+(manual[t]||dictionary[t]||translations[t])+trail;
 let i=0;const nums=t.match(numericToken)||[],template=templates.get(t.replace(numericToken,()=>'{N'+(i++)+'}'));if(template)return lead+template.replace(/\{N(\d+)\}/g,(_,n)=>nums[n])+trail;
 const rule=translateRule(s,k=>manual[k]||dictionary[k]||translations[k]);if(rule)return rule;
 if(/^\d+阶$/.test(t))return lead+'Tier '+t.slice(0,-1)+trail;
 const p=segment(s);if(p.length>1)return p.map(x=>/^<|^\[/.test(x)?x:text(x)).join(' ');
 const result=s.replace(termPattern,c=>' '+termMap.get(c)+' ');if(/[\u3400-\u9fff]/.test(result)){missing.set(s,(missing.get(s)||0)+1);return s;}const out=result.replace(/ +/g,' ').replace(/。/g,'.').replace(/[，、]/g,', ').replace(/；/g,'; ').replace(/：/g,': ').replace(/（/g,'(').replace(/）/g,')').replace(/\s+([.,;:)])/g,'$1').replace(/\(\s+/g,'(').trim();compositions.set(s,out);return lead+out+trail;
}
function translate(s){if(!/[\u3400-\u9fff]/.test(s))return s;if(manual[s]||dictionary[s])return manual[s]||dictionary[s];return s.split(/(<[^>]*>)/g).map(p=>p.startsWith('<')?p.replace(/([\w-]+)=("([^"]*)"|'([^']*)')/g,(m,k,q,a,b)=>/[\u3400-\u9fff]/.test(a??b)?k+'='+JSON.stringify(text(a??b)):m):text(p)).join('');}
function deep(v,key=''){if(typeof v==='string'){if(v.startsWith('assets/'))return '../'+v;if(['id','key','route','class','cat','group','kind','type','code','source','target','path'].includes(key)&&!/[\u3400-\u9fff]/.test(v))return v;return translate(v);}if(Array.isArray(v))return v.map(x=>deep(x));if(v&&typeof v==='object'){const o={};for(const [k,x]of Object.entries(v))o[k]=deep(x,k);return o;}return v;}
let src=fs.readFileSync(path.join(site,'site.js'),'utf8');
if(!src.includes('function languageSwitch()')){
 const fn=`function languageSwitch(){const english=document.documentElement.lang==='en',root=new URL(english?'../':'en/',base),target=new URL((route?route+'/':'./')+(base.protocol==='file:'?'index.html':''),root);target.search=location.search;target.hash=location.hash;return '<div class="language-switch" aria-label="Language">'+(english?'<a href="'+esc(target.href)+'" lang="zh-CN" hreflang="zh-CN" title="简体中文">中文</a><b aria-current="true">EN</b>':'<b aria-current="true">中文</b><a href="'+esc(target.href)+'" lang="en" hreflang="en" title="English">EN</a>')+'</div>';}
`;
 src=src.replace('function header(){',fn+'function header(){').replace('<div class="header-meta"><span class="version-dot">','<div class="header-meta">\'+languageSwitch()+\'<span class="version-dot">');
 fs.writeFileSync(path.join(site,'site.js'),src);
}
if(!src.includes('function refreshLanguageSwitch()')){
 const fn=`function refreshLanguageSwitch(){for(const a of document.querySelectorAll('.language-switch a')){const target=new URL(a.href);target.search=location.search;target.hash=location.hash;a.href=target.href;}}
document.addEventListener('click',e=>{if(e.target.closest('.language-switch a'))refreshLanguageSwitch();},true);
document.addEventListener('pointerover',e=>{if(e.target.closest('.language-switch a'))refreshLanguageSwitch();},true);
document.addEventListener('focusin',e=>{if(e.target.closest('.language-switch a'))refreshLanguageSwitch();},true);
window.addEventListener('hashchange',refreshLanguageSwitch);
`;
 src=src.replace('function header(){',fn+'function header(){');
 fs.writeFileSync(path.join(site,'site.js'),src);
}
const tree=acorn.parse(src,{ecmaVersion:'latest'}),edits=[];
function scan(o){if(!o||typeof o!=='object')return;if(o.type==='Literal'&&typeof o.value==='string'&&/[\u3400-\u9fff]/.test(o.value)){const v=translate(o.value);if(v!==o.value)edits.push({start:o.start,end:o.end,value:JSON.stringify(v)});}if(o.type==='TemplateElement'&&/[\u3400-\u9fff]/.test(o.value.cooked)){const v=translate(o.value.cooked);if(v!==o.value.cooked)edits.push({start:o.start,end:o.end,value:v.replace(/`/g,'\\`').replace(/\$\{/g,'\\${')});}for(const v of Object.values(o))if(v&&typeof v==='object')Array.isArray(v)?v.forEach(scan):scan(v);}
scan(tree);let english=src;for(const e of edits.sort((a,b)=>b.start-a.start))english=english.slice(0,e.start)+e.value+english.slice(e.end);
english=english.replaceAll("toLocaleString('zh-CN')","toLocaleString('en-US')").replace(/short=v=>[^;]+?,tag=\(text,cl=''/,"short=v=>v>=1e9?(v/1e9).toFixed(2)+'B':v>=1e6?(v/1e6).toFixed(2)+'M':v>=1e3?(v/1e3).toFixed(2)+'K':n(v),tag=(text,cl=''");
english=english.replace("new URL('monster-endless.js',base)","new URL('../monster-endless.js',base)");
english=english.replaceAll('placeholder="搜索','placeholder="Search ');
english=english.replaceAll('g.name+"Leveling guide"','g.name+" leveling guide"').replaceAll('Leveling guide</h3><p>',' leveling guide</h3><p>');
english=english.replaceAll('g.name+"Leveling guide</h1>','g.name+" leveling guide</h1>').replaceAll('g.name+"Leveling"','g.name+" leveling"').replaceAll('"Open"+c.name+"Leveling guide →"','"Open "+c.name+" leveling guide →"');
english=english.replace(/function statusSearchIntent\(q\)\{[\s\S]*?\nfunction statusSearchResults/,`function statusSearchIntent(q){const w=q.toLowerCase().replace(/[\\s"'()]/g,'');const aliases={vs_slowed_bp:['slowed','slow','slowdamage','damagetoslowed','damagevsslowed'],vs_stunned_bp:['stunned','stun','hardcc','crowdcontrol','damagetostunned'],vs_bleed_bp:['bleeding','bleed'],vs_poison_bp:['poisoned'],vs_burn_bp:['burning','burn'],vs_static_bp:['static'],vuln_bp:['vulnerable','vulnerability']};for(const [key,words]of Object.entries(aliases))if(words.includes(w))return {key,ids:new Set(D.conditions.find(c=>c.key===key).statuses),hint:'Statuses that satisfy '+E['stat:'+key].name+'. Check each source for application conditions.'};if(w==='root'||w==='rooted')return {ids:new Set(Object.values(E).filter(e=>e.cat==='status'&&e.statusKind==='root').map(e=>e.id)),hint:'Snared and Shackled count as Slowed.'};return null;}\nfunction statusSearchResults`);
new vm.Script(english);fs.writeFileSync(path.join(enSite,'site.js'),english);
const bootstrapBox={window:{}};vm.runInNewContext(fs.readFileSync(path.join(site,'data.js'),'utf8'),bootstrapBox);
const files=['data.js',...(bootstrapBox.window.WIKI_CHUNK_NAMES||[]).map(n=>'data-'+n+'.js')];let entries=0;
for(const file of files){const source=fs.readFileSync(path.join(site,file),'utf8');if(file==='data.js'){const m=source.match(/^window\.WIKI_DATA=(\{[\s\S]*?\});\nwindow\.WIKI_CHUNKS/m);if(!m)throw Error('Bootstrap not found');const data=JSON.parse(m[1]);entries=Object.keys(require('../split-bootstrap-1191.cjs').readAll(site).WIKI_DATA.entries).length;let result=source.replace(m[1],JSON.stringify(deep(data)));fs.writeFileSync(path.join(enSite,file),result);}else{const box={window:{WIKI_CHUNKS:{},WIKI_DATA:bootstrapBox.window.WIKI_DATA}};vm.runInNewContext(source,box);const key=Object.keys(box.window.WIKI_CHUNKS)[0];fs.writeFileSync(path.join(enSite,file),'window.WIKI_CHUNKS['+JSON.stringify(key)+']='+JSON.stringify(deep(box.window.WIKI_CHUNKS[key]))+';\n');}}
const cssName='locale.css';fs.copyFileSync(path.join(__dirname,cssName),path.join(site,cssName));
const pages=fs.readdirSync(site,{recursive:true}).filter(f=>!f.startsWith('en'+path.sep)&&(f==='index.html'||f.endsWith(path.sep+'index.html')));
for(const file of pages){const target=path.join(site,file);let html=fs.readFileSync(target,'utf8');const r=html.match(/data-route="([^"]*)"/)[1];
 if(!html.includes('locale.css'))html=html.replace('</head>','<link rel="stylesheet" href="locale.css?v='+version+'"></head>');
 html=html.replace(/((?:site\.css|site\.js|data\.js|stats\.js|locale\.css)\?v=)[^"&]+/g,'$1'+version);
 html=html.replace(/<link rel="alternate"[^>]*>/g,'').replace('</head>','<link rel="alternate" hreflang="zh-CN" href="'+(r?r+'/':'./')+'"><link rel="alternate" hreflang="en" href="en/'+(r?r+'/':'')+'"></head>');
 fs.writeFileSync(target,html);
 let e=html.replace('lang="zh-CN"','lang="en"').replace(/data-route="/,'data-locale="en" data-route="').replace(/href="assets\//g,'href="../assets/').replace(/href="(site\.css|locale\.css)/g,'href="../$1').replace(/src="stats\.js/g,'src="../stats.js');
 e=e.replace(/href="(planner(?:-core|-calculation|-gallery)?\.js)/g,'href="../$1');
 e=e.replace(/src="wiki-boot-guard\.js/g,'src="../wiki-boot-guard.js');
 e=e.replace(/<title>([^<]+)<\/title>/,(m,t)=>'<title>'+translate(t)+'</title>').replace(/(<meta name="description" content=")([^"]*)(")/,(m,a,t,z)=>a+translate(t)+z);
 e=e.replace(/<div id="site">[\s\S]*?<\/body>/,'<div id="site"><main class="boot"><h1>Dungekon Adventurer’s Codex</h1><p>Loading the English Wiki…</p></main></div><div id="overlay"></div><div id="toast" role="status"></div></body>');
 e=e.replace(/<link rel="alternate"[^>]*>/g,'').replace('</head>','<link rel="alternate" hreflang="en" href="'+(r?r+'/':'./')+'"><link rel="alternate" hreflang="zh-CN" href="../'+(r?r+'/':'')+'"></head>');
 const out=path.join(enSite,file);fs.mkdirSync(path.dirname(out),{recursive:true});fs.writeFileSync(out,e);
}
const log=path.join(root,'work/logs/i18n-20261213');fs.mkdirSync(log,{recursive:true});fs.writeFileSync(path.join(log,'missing.json'),JSON.stringify([...missing].map(([text,count])=>({text,count})),null,2));
fs.writeFileSync(path.join(log,'compositions.json'),JSON.stringify(Object.fromEntries(compositions),null,2));
fs.writeFileSync(path.join(enSite,'404.html'),'<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Page not found · Dungekon Wiki</title><style>body{background:#101713;color:#e8e4d9;font:18px/1.8 system-ui;margin:10vh auto;max-width:760px;padding:32px}a{color:#e4c48c}</style><h1>Page not found</h1><p>This page may have moved or the address may be incorrect.</p><p><a href="/en/">Return to the English Wiki</a> · <a href="/">中文</a></p></html>');
fs.writeFileSync(path.join(log,'build.json'),JSON.stringify({englishPages:pages.length,entries,chunks:files.length-1,missingStrings:missing.size,translatedStrings:Object.keys(translations).length,officialTerms:Object.keys(dictionary).length},null,2));
console.log(fs.readFileSync(path.join(log,'build.json'),'utf8'));
