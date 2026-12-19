const fs=require('fs'),path=require('path'),acorn=require('acorn');
const root=path.resolve(__dirname,'../../..'),site=path.join(root,'outputs/攻略站');
const zh=JSON.parse(fs.readFileSync(path.join(root,'work/extracted/lang/zh-CN.json'))),en=JSON.parse(fs.readFileSync(path.join(__dirname,'game-en.json')));
const dictionary={};
function add(c,e){if(c&&e&&/[\u3400-\u9fff]/.test(c)&&!/[\u3400-\u9fff]/.test(e)&&!dictionary[c])dictionary[c]=e;}
for(const [e,c] of Object.entries(zh.src))add(c,e);
for(const [k,c] of Object.entries(zh.ui))add(c,en[k]);
function plain(s){return s.replace(/\[(?:\/?(?:b|i|u|center|right|left)|\/?color(?:=[^\]]*)?)\]/g,'');}
for(const [c,e] of Object.entries(dictionary))add(plain(c),plain(e));
const sentenceParts=s=>s.split(/(?<=[。！？])\s*|(?<=[.!?])\s+(?=[A-Z])/).filter(Boolean);
for(const [c,e]of Object.entries(dictionary)){const cc=sentenceParts(c),ee=sentenceParts(e);if(cc.length===ee.length&&cc.length>1)cc.forEach((part,i)=>{if(JSON.stringify(part.match(/\d+(?:\.\d+)?/g)||[])===JSON.stringify(ee[i].match(/\d+(?:\.\d+)?/g)||[]))add(part,ee[i]);});}
const manual=fs.existsSync(path.join(__dirname,'manual.json'))?JSON.parse(fs.readFileSync(path.join(__dirname,'manual.json'))):{};
Object.assign(dictionary,manual);
if(fs.existsSync(path.join(__dirname,'ui.tsv')))for(const row of fs.readFileSync(path.join(__dirname,'ui.tsv'),'utf8').split(/\r?\n/)){const i=row.indexOf('\t');if(i>0)dictionary[row.slice(0,i)]=row.slice(i+1);}
if(fs.existsSync(path.join(__dirname,'guides.tsv')))for(const row of fs.readFileSync(path.join(__dirname,'guides.tsv'),'utf8').split(/\r?\n/)){const i=row.indexOf('\t');if(i>0)dictionary[row.slice(0,i)]=row.slice(i+1);}
if(fs.existsSync(path.join(__dirname,'mechanics.tsv')))for(const row of fs.readFileSync(path.join(__dirname,'mechanics.tsv'),'utf8').split(/\r?\n/)){const i=row.indexOf('\t');if(i>0)dictionary[row.slice(0,i)]=row.slice(i+1);}
// Only reuse official prose when the current Wiki description exactly matches
// the original template rendered with the current Wiki tokens.
const vm=require('vm'),box={window:require('../split-bootstrap-1191.cjs').readAll(site)};
function renderTemplate(t,tokens,english=false){return t.replace(/\{(\w+)\}/g,(m,k)=>{const a=tokens?.[k];return Array.isArray(a)?Number((a[0]/(a[2]==='%'?100:10000)).toFixed(3))+(a[2]==='%'?'%':a[2]==='s'?(english?' sec':' 秒'):''):m;});}
let renderedDescriptions=0;
for(const entry of Object.values(box.window.WIKI_DATA.entries)){if(entry.template&&dictionary[entry.template]&&renderTemplate(entry.template,entry.tokens)===entry.desc){dictionary[entry.desc]=renderTemplate(dictionary[entry.template],entry.tokens,true);renderedDescriptions++;}}
const texts=JSON.parse(fs.readFileSync(path.join(__dirname,'source-texts.json'))).map(r=>r.text);
const src=fs.readFileSync(path.join(site,'site.js'),'utf8');
const tree=acorn.parse(src,{ecmaVersion:'latest'}),ui=[];
function walk(o){if(!o||typeof o!=='object')return;if(o.type==='Literal'&&typeof o.value==='string'&&/[\u3400-\u9fff]/.test(o.value))ui.push(o.value);if(o.type==='TemplateElement'&&/[\u3400-\u9fff]/.test(o.value.cooked))ui.push(o.value.cooked);for(const v of Object.values(o))if(v&&typeof v==='object')Array.isArray(v)?v.forEach(walk):walk(v);}
walk(tree);
const segment=s=>s.split(/(<[^>]*>|\[[^\]]*\]|https?:\/\/[^\s<>]+|[\r\n]+)/).flatMap((p,i)=>i%2?[p]:p.split(/(?<=[。！？；])\s*|(?<= · )/u)).filter(Boolean);
let sentences=new Map();
for(const s of [...texts,...ui])if(!dictionary[s])for(const p of segment(s)){if(/[\u3400-\u9fff]/.test(p)&&!/^</.test(p)&&!/^\[/.test(p)&&!dictionary[p])sentences.set(p,(sentences.get(p)||0)+1);}
fs.writeFileSync(path.join(__dirname,'official.json'),JSON.stringify(dictionary,null,2));
fs.writeFileSync(path.join(__dirname,'segments.json'),JSON.stringify([...sentences].map(([text,count])=>({text,count})),null,2));
console.log({dictionary:Object.keys(dictionary).length,renderedDescriptions,strings:texts.length,ui:new Set(ui).size,segments:sentences.size,chars:[...sentences.keys()].join('').length});
module.exports={dictionary,segment};
