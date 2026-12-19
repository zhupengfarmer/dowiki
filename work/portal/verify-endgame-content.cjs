'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm'),assert=require('node:assert/strict'),root=path.resolve(__dirname,'../..'),out=path.join(root,'outputs/攻略站'),log=path.join(root,'work/logs/endgame-wiki-20261212');
const sandbox={window:{}};for(const f of ['data.js','monster-endless.js'])vm.runInNewContext(fs.readFileSync(path.join(out,f),'utf8'),sandbox);const D=sandbox.window.WIKI_DATA,rt=JSON.parse(fs.readFileSync(path.join(log,'runtime-data.json'))),old={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,'work/tests/endgame-wiki-20261212/previous-site/data.js'),'utf8'),old);
const checks=[];function check(name,pass){checks.push({name,pass:!!pass});assert.ok(pass,name);}
check('Website 1.12.0 with game 0.53.172',D.updates[0].siteVersion==='1.12.0'&&D.version==='0.53.172');
check('All existing entries preserved',Object.keys(old.window.WIKI_DATA.entries).every(id=>D.entries[id]));
check('All previous guides preserved',JSON.stringify(D.guides)===JSON.stringify(old.window.WIKI_DATA.guides));
check('All previous update history preserved',old.window.WIKI_DATA.updates.every(u=>D.updates.some(x=>x.id===u.id)));
check('13 Zenith attributes',D.endgame.zenith.nodes.length===13);
for(const x of D.endgame.zenith.nodes){const d=rt.paragon.definitions[x.id];check('Zenith node cap '+x.id,(x.pointCap||0)===d.max);}
for(const x of D.endgame.zenith.experience){const t=rt.paragon.xpSamples.find(s=>s.nextLevel===x.targetLevel);if(t)check('Zenith experience '+x.targetLevel,x.requiredXp===t.xp);}
check('2000 layers available',D.endgame.endless.layers.length===2000);
for(const r of D.endgame.endless.layers){const actual=rt.endless.layers[r.layer-1],legacy=sandbox.window.WIKI_MONSTER_ENDLESS[r.layer-1];check('Layer '+r.layer+' current runtime matches map panel',r.zone===actual.zone&&r.depth===actual.depth&&r.ilMin===actual.itemLevelMin&&r.ilMax===actual.itemLevelMax&&r.hpPct===actual.hpPct&&r.dmgPct===actual.dmgPct&&JSON.stringify(r.mods)===JSON.stringify(actual.mods)&&legacy.zone===r.zone&&legacy.depth===r.depth&&JSON.stringify(legacy.mods)===JSON.stringify(r.mods));}
for(const s of rt.endless.samples){const row=sandbox.window.WIKI_MONSTER_ENDLESS[s.layer-1].enemies.find(v=>!v.elite&&!v.last&&v.mob===s.sampleMob.t);if(row)for(const k of ['mhp','dmg','xp','lvl'])check('Existing panel equals fresh runtime '+s.layer+' '+k,row[k]===s.sampleMob[k]);}
check('Uber Boss initial HP',D.endgame.uber.enemies[0].mhp===12203582556);
check('Uber Boss initial damage',D.endgame.uber.enemies[0].dmg===27138);
for(const route of ['guide/systems/zenith','world/uber','world/endless']){const html=fs.readFileSync(path.join(out,route,'index.html'),'utf8');check('Deep link '+route,html.includes('data-route="'+route+'"')&&html.includes('<base href="'+'../'.repeat(route.split('/').length)+'">'));}
check('No evidence in published data',!JSON.stringify(D.endgame).match(/ev_[a-f0-9]{30}|outputs\/recovered|\.gd:\d|sourceFiles|parentEvidenceId/));
new vm.Script(fs.readFileSync(path.join(out,'site.js'),'utf8'));check('Website script parses',true);
fs.writeFileSync(path.join(log,'content-validation.json'),JSON.stringify({siteVersion:'1.12.0',total:checks.length,passed:checks.filter(x=>x.pass).length,checks},null,2));console.log(JSON.stringify({total:checks.length,passed:checks.length}));
