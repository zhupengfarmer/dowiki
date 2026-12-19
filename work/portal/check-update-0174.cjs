'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('assert/strict'),crypto=require('crypto'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),base=path.join(root,'work/reproduction/baseline-0.53.172'),log=path.join(root,'work/logs/game-update-20261213');
function load(dir){const b={window:{}};for(const f of fs.readdirSync(dir).filter(f=>/^data.*\.js$/.test(f)))vm.runInNewContext(fs.readFileSync(path.join(dir,f),'utf8'),b);return b.window;}
const W=load(site),B=load(path.join(base,'outputs/攻略站')),D=W.WIKI_DATA,E=D.entries,C=W.WIKI_CHUNKS,P=require('../attributes/parsed-tables.json'),old=require('../reproduction/baseline-0.53.172/work/attributes/parsed-tables.json');let checks=0;
const check=(v,label)=>{assert(v,label);checks++;},same=(a,b,label)=>{assert.equal(JSON.stringify(a),JSON.stringify(b),label);checks++;};
check(D.version==='0.53.174'&&D.expansion.siteVersion==='1.17.0','Current release versions');
for(const key of Object.keys(B.WIKI_DATA.entries)){check(!!E[key],'Entry preserved '+key);check(E[key].route===B.WIKI_DATA.entries[key].route,'Entry URL preserved '+key);check(fs.existsSync(path.join(site,E[key].route,'index.html')),'Page exists '+key);check(!E[key].image||fs.existsSync(path.join(site,E[key].image)),'Image exists '+key);}
for(const key of ['desk_data','skill_data','items','gem_data','star_data','kon_data','bless_data','life_data','sigil_data','comp_data'])same(P[key],old[key],'Unchanged tables '+key);
check(E['status:veil'].desc.includes('下一次攻击')&&!E['status:veil'].desc.includes('所有攻击都是暴击'),'Veil description updated');
check(E['minion:void_bat'].desc.includes('500'),'Bat cap updated');
for(const id of ['unique:mantle_of_the_unseen_hand','sigil:m_mantle_of_the_unseen_hand'])check(E[id].desc.includes('10%')&&E[id].desc.includes('5%')&&!E[id].desc.includes('20%'),'Mantle updated '+id);
for(const id of ['primal:dv_night','sigil:p_night'])check(E[id].desc.includes('7 秒')&&!E[id].desc.includes('2 秒'),'Night Ballad updated '+id);
for(const g of Object.values(C.guides.guides)){check(g.gameVersion==='0.53.174'&&g.phases.length===8,'Guide version and seven stages plus Bloodmoon');for(const p of g.phases){check((p.adjust===undefined||Array.isArray(p.adjust)&&p.adjust.every(a=>a&&typeof a==='object'&&typeof a.text==='string')),'Structured guide adjustment cards');check((p.budget?.[0]?.notes||p.steps).some(x=>x.includes('不再分解返还')),'Guide salvage correction');}}
for(const cls of ['elementalist','assassin','mage'])check(C.guides.guides[cls].phases[7].adjust.some(a=>a.text.includes('第 8 区')),'Elemental defense guidance '+cls);
check(C.world.monsterAtlas.gameVersion==='0.53.174'&&C.endgame.endgame.gameVersion==='0.53.174','World catalog versions');
same(C.endgame.endgame.endless.layers,B.WIKI_CHUNKS.endgame.endgame.endless.layers,'Existing 2000 layers preserved');
check(C.endgame.endgame.endless.rewardFacts.some(x=>x.includes('0.75%')&&x.includes('3%')),'Endless bonus facts');
const supporter=D.shop.products.find(p=>p.key==='supporter');check(supporter.minPrice===400&&supporter.notes.some(x=>x.includes('1600')),'Supporter credit documented');
check(D.shop.products.find(p=>p.key==='market').notes.some(x=>x.includes('最多 1 小时')),'Market hold updated');
for(const id of ['loot-filter','trading','version-0174'])check(D.articles.some(a=>a.id===id)&&fs.existsSync(path.join(site,'guide/systems',id,'index.html')),'New system guide '+id);
for(const u of B.WIKI_DATA.updates)check(D.updates.some(n=>n.id===u.id&&JSON.stringify(n)===JSON.stringify(u)),'Historical update preserved '+u.id);
const proof=require('../logs/game-update-20261213/source-provenance.json');check(proof.verified.length===27,'All 27 core scripts verified');check(crypto.createHash('sha256').update(fs.readFileSync('F:/steam/steamapps/common/Dungekon Online/DungekonOnline.pck')).digest('hex')===proof.installedPackageSha256,'Installed PCK matches proof');
for(const locale of ['zh-CN','en']){const d=JSON.parse(fs.readFileSync(path.join(site,'planner-data.'+locale+'.json')));check(d.build===D.version,'Planner version '+locale);check(d.pets.find(x=>x.id==='void_bat').stars.every(x=>x.includes('500')),'Planner bat cap '+locale);}
fs.writeFileSync(path.join(log,'content-validation.json'),JSON.stringify({pass:true,checks,gameVersion:D.version,siteVersion:D.expansion.siteVersion},null,2));console.log({pass:true,checks});
