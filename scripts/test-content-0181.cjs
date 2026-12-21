'use strict';
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict');
const root=require('./env.cjs').setup(),site=path.join(root,'outputs/攻略站'),{readAll}=require('../work/portal/split-bootstrap-1191.cjs');
const A=JSON.parse(fs.readFileSync(path.join(root,'work/logs/game-update-current/monster-atlas.json'))),ids=require('../work/logs/game-update-current/new-entry-ids.json'),manifest=require('../work/logs/game-update-current/new-assets.json');
let checks=0;const eq=(a,b)=>{assert.deepEqual(a,b);checks++;},ok=(a,m)=>{assert(a,m);checks++;};
const results=[];
for(const lang of ['','en']){
 const dir=path.join(site,lang),w=JSON.parse(JSON.stringify(readAll(dir))),D=w.WIKI_DATA,C=w.WIKI_CHUNKS,all=Object.values(D.entries);eq(D.version,'0.53.181');eq(D.expansion.siteVersion,'1.24.0');eq(all.length,3534);eq(ids.length,68);
 for(const id of ids){const e=D.entries[id];ok(e,id);ok(fs.existsSync(path.join(dir,e.route,'index.html')),e.route);ok(fs.existsSync(path.resolve(dir,e.image)),e.image);if(lang==='en')ok(!/[\u4e00-\u9fff]/.test(e.name+e.desc),id);}
 const layers=C.endgame.endgame.endless.layers;eq(layers.length,6000);
 for(let i=0;i<6000;i++){const expected=A.endless[i],actual=layers[i];for(const k of ['layer','zone','depth','waves','ilMin','ilMax','ilBonus','hpPct','dmgPct','dqBp','ultOdds','sigilPpm','mods'])eq(actual[k],expected[k]);}
 eq([layers[3999].hpPct,layers[4000].hpPct,layers[5999].hpPct],[655980761,754377875,3731083912]);eq([layers[3999].dmgPct,layers[4000].dmgPct,layers[5999].dmgPct],[30417,33459,90883]);
 eq(C.world.monsterAtlas.counts.monsters,61);eq(C.world.monsterAtlas.counts.abilities,58);
 for(const key of ['ss_knight','ss_mage','ss_assassin']){const e=D.entries['enemy:'+key],u=e.monsterData.uber.find(x=>x.id==='shapeshifter');ok(u.forms.some(x=>x.mob===key));eq(e.monsterData.encounters.length,0);}
 eq(C.acquisition.acquisition.ultimate.pets.length,4);ok(C.acquisition.acquisition.ultimate.pets.includes('minion:ult_thunderhound'));
 for(const [source,status]of [['enemy:ss_mage','status:ss_aegis'],['ability:SsCleave','status:e_bleed'],['ability:SsLeap','status:e_stun'],['ability:SsWarcry','status:frenzy'],['ability:SsFrozenOrb','status:e_chill'],['ability:SsShadowStep','status:e_vuln'],['ability:SsVenomFan','status:e_poison'],['ability:SsMirrorDance','status:immune']]){
  ok(C.statuses.statusLinks.some(x=>x.source===source&&x.status===status),source+' -> '+status);ok(C.statuses.statusSources[source]);
 }
 const blood=D.entries['aura:blood'];ok(blood.desc.includes('1000'));ok(!blood.mechanicsNotes.some(n=>/0\.5%/.test(n[1])));
 for(const id of ['mythic:leechfinger','sigil:pk_leechfinger']){const e=D.entries[id];ok(!e.damageScaling.modifiers.some(m=>m.targets?.includes('stat:potheal_bp')));ok(!/50%/.test(e.desc));}
 const history=D.updates.find(x=>x.siteVersion==='1.23.0');ok(JSON.stringify(history).includes('500'));ok(!JSON.stringify(history).includes('1000'));
 const combat=D.articles.find(x=>x.id==='combat');ok(!JSON.stringify(combat).includes('0.53.180'));
 const planner=JSON.parse(fs.readFileSync(path.join(site,'planner-data.'+(lang?'en':'zh-CN')+'.json')));eq(planner.build,D.version);ok(planner.pets.some(p=>p.id==='ult_thunderhound'));ok(planner.auras.blood.desc.includes('1000'));
 results.push({locale:lang||'zh-CN',entries:all.length,newEntries:ids.length,endlessLayers:layers.length});
}
for(const asset of manifest.files)ok(fs.existsSync(path.join(site,asset.file)),asset.file);
const report={pass:true,checks,gameVersion:'0.53.181',siteVersion:'1.24.0',results};fs.writeFileSync(path.join(root,'work/logs/game-update-current/content-validation.json'),JSON.stringify(report,null,2));console.log(report);
