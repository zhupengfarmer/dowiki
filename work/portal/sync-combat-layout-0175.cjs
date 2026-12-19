'use strict';
const fs=require('fs'),vm=require('vm'),path=require('path'),file=path.join(__dirname,'combat-ui.fragment.js');let s=fs.readFileSync(file,'utf8');
const old="[['1','伤害从哪里来'],['3','词条收益计算'],['7','元素反应'],['11','防御与生存'],['12','药水与回复']].map",next="(a.id==='combat'?[['1','伤害从哪里来'],['3','词条收益计算'],['7','元素反应'],['11','防御与生存'],['12','药水与回复']]:a.chapters.slice(0,5).map((c,i)=>[String(i),c.title])).map";
if(s.includes(old))s=s.replace(old,next);else if(!s.includes(next))throw Error('Unknown quick links');
const a="<h2>'+esc(c.title)+'</h2><p>'+esc(c.summary)+'</p></div></div>",b="<h2>'+esc(c.title)+'</h2>'+((c.blocks||[]).some(b=>b.text===c.summary)?'':'<p>'+esc(c.summary)+'</p>')+'</div></div>";
if(s.includes(a))s=s.replace(a,b);else if(!s.includes(b))throw Error('Unknown summary');new vm.Script(s);fs.writeFileSync(file,s);console.log('Future combat renderer preserves version-page layout');
