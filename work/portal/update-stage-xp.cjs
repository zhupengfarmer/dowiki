'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),task='stage-xp-20261212',site=path.join(root,'outputs/攻略站'),base=path.join(root,'work/reproduction',task),logs=path.join(root,'work/logs',task),version='1.11.5';
if(!fs.realpathSync(site).toLowerCase().startsWith('e:\\codex\\'))throw Error('Physical destination');
const b={window:{}};vm.runInNewContext(fs.readFileSync(path.join(base,'data.js'),'utf8'),b);const D=b.window.WIKI_DATA,P=require('../attributes/parsed-tables.json');
const oldXP=new Map(D.stages.map(s=>[[s.diff,s.zone,s.depth].join('/'),s.rewards.baseXP]));
const audits=require('./stage-xp-data.cjs')(D,P);for(const a of audits)a.oldBaseXP=oldXP.get([a.diff,a.zone,a.depth].join('/'));
const note='完整通关一趟的基础经验期望，已计入难度倍率、随机怪组、怪物等级、精英波及稀有晋升概率。未计角色经验加成、等级差衰减与低级阶段加速；按常规非腐化地图计算，复活后的重复击杀不重复计经验。';
let js=fs.readFileSync(path.join(base,'site.js'),'utf8');
const marker="+statTag('难度',diffNames[diff])+'</div>')+panel('怪物与首领'";
const replacement="+statTag('难度',diffNames[diff])+stageXPFact(stage)+'</div><p class=\"stage-xp-note\">'+esc(stageXPNote)+'</p>')+panel('怪物与首领'";
if(!js.includes(marker))throw Error('Stage overview anchor');js=js.replace(marker,replacement);
js=js.replace("+statTag('基础经验参考',short(r.baseXP))","+statTag('每趟预期平均经验','约 '+n(r.expectedXP.rounded))");
js=js.replace('经验为敌人基础经验叠加难度倍率的地图参考值；角色等级差、升级阶段经验倍率、经验词条和复活不奖励规则会改变到账。', '经验口径同上方关卡概览，已计难度与随机怪组、精英及稀有怪的出现概率；单趟实际收益会波动。');
const fragment=`\n/* Stage expected XP · player-facing result */
const stageXPNote=${JSON.stringify(note)};
function stageXPFact(s){return '<div class="fact stage-xp-fact" data-stage-xp data-stage="'+s.diff+'-'+s.zone+'-'+s.depth+'"><small>每趟预期平均经验</small><b>约 '+n(s.rewards.expectedXP.rounded)+'</b><span>已计难度 '+s.rewards.expectedXP.difficultyPct+'% 经验倍率</span></div>';}
/* End stage expected XP */\n`;
js=js.replace('window.wiki={go,route,data:D,filter,render};',fragment+'window.wiki={go,route,data:D,filter,render};');new vm.Script(js);fs.writeFileSync(path.join(site,'site.js'),js);
let css=fs.readFileSync(path.join(base,'site.css'),'utf8');css+=`\n/* Stage expected XP · desktop overview */
.stage-xp-fact{padding:14px 18px;border:1px solid #ac985a66;border-radius:7px;background:linear-gradient(115deg,#74602933,#21343277);align-self:start;margin-top:-8px}.stage-xp-fact small{font-size:15px;color:#c8c5a0}.stage-xp-fact b{font-size:24px;color:#f0d291;font-weight:600;line-height:1.5;font-variant-numeric:tabular-nums}.stage-xp-fact>span{display:block;color:#a4b7aa;font-size:13px;margin-top:4px;line-height:1.6}.stage-xp-note{font-size:14px;line-height:1.9;color:#9eafa4;margin:20px 0 0;padding-top:15px;border-top:1px solid #70794544}
`;fs.writeFileSync(path.join(site,'site.css'),css);
const update={id:'wiki-'+version,date:'2026-12-12',siteVersion:version,gameVersion:D.version,title:'关卡预期平均经验',summary:'全部三种难度、210个关卡页面增加每趟预期平均经验。',tags:['关卡经验','世界地图'],changes:[{type:'新增',text:'在关卡概览中展示每趟预期平均经验，随普通、黄昏、血月与关卡切换。',route:'world/cemetery/0-7'},{type:'修正',text:'经验计入随机怪组权重、随机等级、精英波、稀有晋升和固定首领波，按每只怪应用难度倍率与取整。',route:'world/void/2-7'},{type:'统一',text:'下方进入与奖励使用同一经验结果；说明未计角色加成、等级差衰减与低级阶段加速。',route:'world/cemetery/1-7'}]};
// The final zone route is data-owned rather than assumed from the theme name.
update.changes[1].route=D.zones.find(z=>z.id===10).route+'/2-7';D.updates=[update,...D.updates];D.updated=update.date;D.expansion.siteVersion=version;
const esc=s=>String(s??'').replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c])),fmt=x=>Number(x).toLocaleString('zh-CN');
for(const s of D.stages){const z=D.zones.find(z=>z.id===s.zone),routes=[z.route+'/'+s.diff+'-'+s.depth,...(s.diff===0&&s.depth===1?[z.route]:[])];
 for(const route of routes){const file=path.join(site,route,'index.html');let html=fs.readFileSync(file,'utf8').replace(/<section data-stage-xp-static>[\s\S]*?<\/section>/g,'');const section='<section data-stage-xp-static><h2>每趟预期平均经验</h2><p>约 '+fmt(s.rewards.expectedXP.rounded)+' · 已计难度 '+s.rewards.expectedXP.difficultyPct+'% 经验倍率</p><p>'+esc(note)+'</p></section>';html=html.replace('</main>',section+'</main>');fs.writeFileSync(file,html);}
}
function walk(dir){for(const f of fs.readdirSync(dir,{withFileTypes:true})){const p=path.join(dir,f.name);if(f.isDirectory())walk(p);else if(f.name.endsWith('.html')){let html=fs.readFileSync(p,'utf8').replace(/网站 1\.11\.4 · 游戏/g,'网站 '+version+' · 游戏');if(p===path.join(site,'updates/index.html')){html=html.replace(/<section data-stage-xp-update>[\s\S]*?<\/section>/g,'').replace('</main>','<section data-stage-xp-update><h2>网站 '+version+' · '+update.title+'</h2><p>2026-12-12 · 游戏 '+D.version+'</p><ul>'+update.changes.map(c=>'<li><a href="'+c.route+'/">'+esc(c.text)+'</a></li>').join('')+'</ul></section></main>');}fs.writeFileSync(p,html);}}}walk(site);
fs.writeFileSync(path.join(site,'data.js'),'window.WIKI_DATA='+JSON.stringify(D)+';\n');fs.writeFileSync(path.join(__dirname,'updates.json'),JSON.stringify(D.updates,null,2)+'\n');
const pkgPath=path.join(root,'outputs/攻略站统计服务/package.json'),pkg=JSON.parse(fs.readFileSync(pkgPath));pkg.version=version;fs.writeFileSync(pkgPath,JSON.stringify(pkg,null,2)+'\n');const docPath=path.join(__dirname,'statistics-deploy.md');let doc=fs.readFileSync(docPath,'utf8').replace(/Wiki · 1\.11\.[0-9]+/,'Wiki · '+version).replace(/本次网站更新：[^\n]*/,'本次网站更新：全部三种难度、210个关卡页面在概览处展示每趟预期平均经验，包含难度倍率、随机怪组和精英／稀有概率；同步统一下方经验奖励数值。替换网站文件后保留原统计数据目录。');fs.writeFileSync(docPath,doc);
fs.writeFileSync(path.join(logs,'expected-xp-audit.json'),JSON.stringify({siteVersion:version,gameVersion:D.version,scope:note,maps:audits},null,2));console.log(JSON.stringify({siteVersion:version,maps:audits.length,examples:audits.filter(a=>a.zone===1&&a.depth===7).map(a=>({diff:a.diff,mean:a.mean,rounded:a.rounded,rareBonus:a.rareBonus}))}));

// Preserve every active feature style when this update runs independently.
require('./assemble-styles.cjs')();
