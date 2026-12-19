'use strict';
const fs=require('fs'),path=require('path');const base=__dirname;
let js=fs.readFileSync(path.join(base,'planner.js'),'utf8');
if(!js.includes('const Calc=')){
js=js.replace('const labels=', 'const Calc=window.BuildPlannerCalculation;\nconst labels=');
js=js.replace("function skillPanel(){return note(","function skillPanel(){return Calc.panel(s,d)+note(");
js=js.replace("+(sup?'<div class=\"pl-effect\">'", "+'<div class=\"pl-inline-fields pl-stone-fields\"><label>'+L('技能石等级','Skill stone level')+'<input type=\"number\" data-p-field=\"stone-level:'+i+'\" min=\"1\" max=\"20\" value=\"'+k.gl+'\"></label><label>'+L('辅助石等级','Support stone level')+'<input type=\"number\" data-p-field=\"support-level:'+i+'\" min=\"1\" max=\"20\" value=\"'+k.sl+'\"></label><label>'+L('技能石品质增幅 %','Skill stone quality bonus %')+'<input type=\"number\" data-p-field=\"stone-quality:'+i+'\" min=\"0\" max=\"20\" value=\"'+k.q/100+'\"></label></div>'+Calc.skill(i)+(sup?'<div class=\"pl-effect\">'");
js=js.replace("+'</section>';}).join('')+'</div>';}\nfunction boardPanel", "+'</section>';}).join('')+'</div><div data-c-cuts>'+Calc.cuts()+'</div>'+Calc.pets();}\nfunction boardPanel");
js=js.replace("function overviewPanel(){const totals=C.totals(d,s);let out=", "function overviewPanel(){const totals=C.totals(d,s);let out=Calc.panel(s,d)+");
js=js.replace("return v?tile(v,'<small>'+esc(kindName(C.kinds[i])+' · '+(sup?.name||L('无辅助','No support')))+'</small><p>'+esc(v.desc)+'</p>'):'';", "return v?'<article class=\"pl-overview-skill\">'+tile(v,'<small>'+esc(kindName(C.kinds[i])+' · '+(sup?.name||L('无辅助','No support')))+'</small><p>'+esc(v.desc)+'</p>')+Calc.skill(i)+'</article>':'';");
js=js.replace("+'</div></section>';return out;\n}\nfunction summary", "+'</div></section>';return out+'<div data-c-cuts>'+Calc.cuts()+'</div>'+Calc.pets();\n}\nfunction summary");
js=js.replace("labelledby','plDialogTitle');}","labelledby','plDialogTitle');Calc.attach(host,d,s,changed);}");
// Exact anchor, independent of spacing.
js=js.replace("dialog.setAttribute('aria-labelledby','plDialogTitle');}","dialog.setAttribute('aria-labelledby','plDialogTitle');Calc.attach(host,d,s,changed);}");
js=js.replace("if(key==='pet-stars')s.ps=+value;","if(key==='pet-stars')s.ps=+value;\n if(key==='stone-level'&&s.sk[arg])s.sk[arg].gl=+value;\n if(key==='support-level'&&s.sk[arg])s.sk[arg].sl=+value;\n if(key==='stone-quality'&&s.sk[arg])s.sk[arg].q=Math.round(+value*100);");
js=js.replace("'20 级技能效果','Skill level 20 effect'","'20 级技能石效果','Level 20 skill stone effect'");
fs.writeFileSync(path.join(base,'planner.js'),js);
}
let builder=fs.readFileSync(path.join(base,'build-planner.cjs'),'utf8');
builder=builder.replace("['planner.js','planner-core.js','planner.css']","['planner.js','planner-core.js','planner-calculation.js','planner.css']");
builder=builder.replace("['planner-core.js','planner.js']","['planner-core.js','planner-calculation.js','planner.js']");
// Use the official dictionary and reviewed translations for compact status metadata.
builder=builder.replace("(manual[text]||translation[text]||text)","(manual[text]||require('./i18n/prepare.cjs').dictionary[text]||require('./i18n/reviewed-translations.json')[text]||translation[text]||text)");
fs.writeFileSync(path.join(base,'build-planner.cjs'),builder);
// The existing public loader must load the new shared calculation module as well.
const site=path.resolve(base,'../../outputs/攻略站/site.js');let source=fs.readFileSync(site,'utf8').replace("['planner-core.js','planner.js']","['planner-core.js','planner-calculation.js','planner.js']");fs.writeFileSync(site,source);
console.log('Planner calculation integrated');
