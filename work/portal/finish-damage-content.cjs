'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),root=path.resolve(__dirname,'../..'),out=path.join(root,'outputs/攻略站'),b={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),b);const D=b.window.WIKI_DATA;
const report=require('./damage-scaling-data.cjs')(D,require('../attributes/parsed-tables.json'));
fs.writeFileSync(path.join(out,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';\n');
fs.writeFileSync(path.join(root,'work/logs/damage-scaling-20261212/scaling-coverage.json'),JSON.stringify({sourceCount:report.sourceCount,coverage:report.coverage,unknown:report.unknown,...D.damageScaling},null,2));
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;').replaceAll('"','&quot;'),routesPath=path.join(__dirname,'routes.json'),routes=JSON.parse(fs.readFileSync(routesPath));
const section=p=>'<section data-damage-static><h2>伤害组成与实际加成</h2><p>'+esc(p.summary)+'</p>'+(p.note?'<p>'+esc(p.note)+'</p>':'')+p.components.map(c=>{const r=D.damageScaling.routes[c.route];return '<h3>'+esc(c.title)+'</h3><p>'+esc(c.base)+'</p>'+(c.trigger?'<p>触发条件：'+esc(c.trigger)+'</p>':'')+'<p>有效加成：'+esc(r.yes)+'</p><p>不适用加成：'+esc(r.no)+'</p><p>暴击：'+esc(r.crit)+'</p><p>结算：'+esc(r.condition)+'</p>'+(c.notes||[]).filter(Boolean).map(n=>'<p>'+esc(n)+'</p>').join('');}).join('')+p.modifiers.map(m=>'<h3>'+esc(m.label)+'</h3><p>'+esc(m.text)+'</p>').join('')+'</section>';
for(const e of Object.values(D.entries).filter(e=>e.damageScaling)){
 const f=path.join(out,e.route,'index.html');let html=fs.readFileSync(f,'utf8').replace(/<section data-damage-static>[\s\S]*?<\/section>/g,'');
 html=html.replace('</article>',section(e.damageScaling)+'</article>');fs.writeFileSync(f,html);routes[e.route]={title:e.name,desc:e.desc};
}
const reactionRoute='enemies/reaction',f=path.join(out,reactionRoute,'index.html');fs.mkdirSync(path.dirname(f),{recursive:true});const html=fs.readFileSync(path.join(out,'enemies/status/burn/index.html'),'utf8').replace('<base href="../../../">','<base href="../../">').replaceAll('enemies/status/burn',reactionRoute).replaceAll('燃烧','元素反应');fs.writeFileSync(f,html);routes[reactionRoute]={title:'元素反应',desc:D.cats.reaction.intro};
fs.writeFileSync(routesPath,JSON.stringify(routes,null,2));
console.log(JSON.stringify({entries:D.damageScaling.entryCount,profiles:D.damageScaling.sourceCount,components:D.damageScaling.componentCount,statusLinks:D.statusLinks.length,reactions:Object.keys(D.reactions).length,unknown:report.unknown}));
