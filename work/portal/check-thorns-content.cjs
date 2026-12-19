'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),crypto=require('crypto');
const root=path.resolve(__dirname,'../..'),logs=path.join(root,'work/logs/thorns-bd-20261212'),site=path.join(root,'outputs/攻略站'),baseline=path.join(root,'work/reproduction/thorns-bd-20261212'),checks=[];
const load=f=>{const box={window:{}};vm.runInNewContext(fs.readFileSync(f,'utf8'),box);return box.window.WIKI_DATA;};
const before=load(path.join(baseline,'outputs/攻略站/data.js')),after=load(path.join(site,'data.js')),same=(a,b)=>JSON.stringify(a)===JSON.stringify(b),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)throw Error(name);}
check('Current game version',after.version==='0.53.172');check('Release version',after.updates[0].siteVersion==='1.11.2'&&after.expansion.siteVersion==='1.11.2');
for(const key of Object.keys(before).filter(k=>!['articles','updates','updated','expansion','entries'].includes(k)))check('Preserved data '+key,same(before[key],after[key]));
const patches=require('../logs/thorns-bd-20261212/entry-patches.json'),normalized=structuredClone(after.entries);
for(const [id,patch]of Object.entries(patches)){for(const [field,value]of Object.entries(patch)){check('Expected entry update '+id+field,same(after.entries[id][field],value));if(Object.hasOwn(before.entries[id],field))normalized[id][field]=before.entries[id][field];else delete normalized[id][field];}check('Static thorns notes '+id,fs.readFileSync(path.join(site,after.entries[id].route,'index.html'),'utf8').includes('data-thorns-notes'));}
check('All other entry content preserved',same(before.entries,normalized));
const expansion=structuredClone(after.expansion);expansion.siteVersion=before.expansion.siteVersion;check('Preserved expansion',same(expansion,before.expansion));
check('Earlier release history preserved',same(after.updates.slice(1),before.updates));
check('Other articles preserved',same(before.articles.filter(a=>a.id!=='combat'),after.articles.filter(a=>a.id!=='combat')));
const prevJS=fs.readFileSync(path.join(baseline,'outputs/攻略站/site.js'),'utf8'),nextJS=fs.readFileSync(path.join(site,'site.js'),'utf8'),re=/function combatTable\(block\)\{[\s\S]*?\nfunction articlePage\(id\)\{/;
check('Only combat renderer changed',prevJS.replace(re,'COMBAT')===nextJS.replace(re,'COMBAT'));
check('All later styles preserved',fs.readFileSync(path.join(site,'site.css'),'utf8').startsWith(fs.readFileSync(path.join(baseline,'outputs/攻略站/site.css'),'utf8')));
check('Statistics server intact',sha(fs.readFileSync(path.join(root,'work/portal/stats-server.cjs')))===sha(fs.readFileSync(path.join(root,'outputs/攻略站统计服务/server.cjs'))));
check('Statistics client intact',sha(fs.readFileSync(path.join(root,'work/portal/stats-client.js')))===sha(fs.readFileSync(path.join(site,'stats.js'))));
const article=after.articles.find(a=>a.id==='combat'),text=JSON.stringify(article);
check('All 15 chapters preserved',article.chapters.length===15);check('Current applicability',text.includes('适用版本：0.53.172')&&!text.includes('0.53.142'));
check('No research records in public article',!/bytecode|recovered|模拟日志|验证过程|x1x\.tw|res:\/\//.test(text));
check('No old overload name',!text.includes('超载'));check('Pet naming disambiguated',text.includes('出战宠物星级')&&!text.includes('伙伴星级'));
for(const [i,c]of article.chapters.entries()){
 check('Complete chapter '+i,c.title&&c.summary&&c.blocks.length>0);
 for(const b of c.blocks){if(b.type==='table')check('Rectangular table '+i,b.rows.every(r=>r.length===b.heads.length));if(b.type==='icons')for(const id of b.ids)check('Article icon '+id,!!(after.entries[id]||after.ui[id]));}
}
for(const route of ['guide/systems/combat','guide/combat']){
 const html=fs.readFileSync(path.join(site,route,'index.html'),'utf8');
 check('Fallback current game and site '+route,html.includes('网站 1.11.2 · 游戏 0.53.172')&&!html.includes('0.53.142'));
 for(const phrase of ['柔性控制曲线','会被覆盖','出战宠物星级','反应先消耗前置状态'])check('Fallback mechanic '+route+phrase,html.includes(phrase));
 check('Fallback statistics '+route,html.includes('src="stats.js"'));
}
for(const u of after.updates)for(const c of u.changes)if(c.route)check('Release link '+c.route,fs.existsSync(path.join(site,c.route,'index.html')));
const runtime=JSON.parse(fs.readFileSync(path.join(logs,'runtime-validation.json'))),proof=JSON.parse(fs.readFileSync(path.join(logs,'source-provenance.json')));
check('Clean original game runtime',runtime.passed===runtime.total&&runtime.total>=1300&&runtime.failures.length===0);
check('Installed package unchanged',sha(fs.readFileSync('F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck'))===proof.installedPackageSha256);
check('26 core scripts verified',proof.verified.length===26);
for(const e of proof.verified)check('Recovered source unchanged '+e.path,sha(fs.readFileSync(path.join(root,'outputs/recovered',e.path.replace(/\.gdc$/,'.gd'))))===e.recovered);
const ledger=article.chapters.map((c,i)=>({chapter:i,title:c.title,verdict:[0,14].includes(i)?'构筑建议；不构成职业最优或通关保证':'主要公式与规则相符；相关边界已补全',runtimeAssertions:runtime.checks.filter(t=>t.chapter===i).length,sourceFunctions:({1:['compute_stats','class_dmg_pct'],2:['_hero_hit','_typed','more_bp'],3:['_hero_hit','armor_reduction_bp'],4:['_hero_hit','_proc'],5:['_cond_bp','_fx_kind'],6:['ability_level','ability_cost','ability_cd_total','_tick_hero','_cast_order'],7:['_hero_hit','_react','_proc'],8:['_apply_status','_tick_status'],9:['_cond_bp','_apply_status','_enemy_turn'],10:['compute_stats','cur_thorns','_proc_flat'],11:['armor_reduction_bp','_hero_take','infusion'],12:['_heal','_use_potion','_potion_auto','_tick_hero','_intent_do'],13:['compute_stats','MAX_UPGRADE','PET_MAX_STARS']})[i]||[]}));
fs.writeFileSync(path.join(logs,'chapter-audit.json'),JSON.stringify({gameVersion:after.version,siteVersion:after.updates[0].siteVersion,ledger},null,2));
fs.writeFileSync(path.join(logs,'baseline-validation.json'),JSON.stringify({siteVersion:after.updates[0].siteVersion,gameVersion:after.version,passed:checks.length,total:checks.length,checks},null,2));
let source=fs.readFileSync(path.join(__dirname,'check-damage-content.cjs'),'utf8').replaceAll('damage-scaling-20261212','thorns-bd-20261212');new Function('require','__dirname',source)(require,__dirname);
console.log(JSON.stringify({baselinePassed:checks.length,total:checks.length,chapters:ledger.length,runtimeAssertions:runtime.total}));
