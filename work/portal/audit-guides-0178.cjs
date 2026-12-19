'use strict';
// Read-only audit: public files are never written by this script.
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..');
const logs=path.join(root,'work/logs/game-update-20261215b');
const {readAll}=require('./split-bootstrap-1191.cjs');
const site=path.join(root,'outputs/攻略站');
const Z=readAll(site),E=readAll(path.join(site,'en'));
const D=Z.WIKI_DATA,EN=E.WIKI_DATA;
const balance=JSON.parse(fs.readFileSync(path.join(logs,'balance-analysis.json'),'utf8'));
const routes=JSON.parse(fs.readFileSync(path.join(__dirname,'routes.json'),'utf8'));
function strings(value,p='$',out=[]){
  if(typeof value==='string')out.push({path:p,text:value});
  else if(value&&typeof value==='object')for(const [k,v]of Object.entries(value))strings(v,p+'['+JSON.stringify(k)+']',out);
  return out;
}
const all={zh:strings(Z),en:strings(E)};
const historic=p=>/\["(?:version-0\d+|article-version-0\d+)"\]/.test(p)||p.includes('["updates"]');
const currentGuides=Object.fromEntries(['knight','monk','assassin','ranger','mage','elementalist'].map(id=>[id,strings(D.guides[id],'$.WIKI_DATA.guides.'+id)]));
const currentArticles=D.articles.filter(a=>!a.id.startsWith('version-'));
const common=strings(currentArticles,'$.WIKI_DATA.currentArticles');
const nodeFindings=[];
for(const n of balance.nodes){
  const id='ascnode:'+n.id,route='classes/ascnode/'+n.id;
  const z=D.entries[id],e=EN.entries[id],old=routes[route]?.desc;
  const snapshots={};
  for(const [locale,rows]of Object.entries(all)){
    const needle=locale==='zh'?old:n.oldDescription;
    // Broad hits are diagnostic only: identical generic descriptions on a different
    // node can still be valid. Never blindly replace a shared text by value.
    snapshots[locale]=rows.filter(r=>needle&&r.text.includes(needle)).map(r=>({...r,historical:historic(r.path),sameNode:r.path.includes(n.id),exactOld:r.text===needle}));
  }
  const html=[];
  for(const [locale,prefix,desired]of [['zh','',z.desc],['en','en/',e.desc]]){
    const file=path.join(site,prefix,route,'index.html');
    if(!fs.existsSync(file)){html.push({locale,file,missing:true});continue;}
    const source=fs.readFileSync(file,'utf8');
    const meta=source.match(/<meta\s+name="description"\s+content="([^"]*)"/i)?.[1];
    const expected=desired.replaceAll('"','&quot;');
    html.push({locale,file,meta,expected,stale:meta!==expected});
  }
  nodeFindings.push({id:n.id,class:n.class,name:n.name,actualChanged:n.actualChanged,
    actualDiscrepancy:n.discrepancy,
    routeJsonPath:'$['+JSON.stringify(route)+'].desc',
    routeCurrent:old,routeReplacement:z.desc,englishReplacement:e.desc,
    routeStale:old!==z.desc,
    selectedGuideOccurrences:currentGuides[n.class].filter(r=>r.text==='ascnode:'+n.id).map(r=>r.path),
    snapshots,html});
}
const replacementPairs=nodeFindings.map(n=>({id:n.id,
  source:{file:'work/portal/routes.json',jsonPath:n.routeJsonPath,before:n.routeCurrent},
  zh:n.routeReplacement,en:n.englishReplacement,
  html:n.html.filter(x=>x.stale).map(x=>({file:x.file,meta:x.expected}))}));
const shopProducts=D.shop.products.map(p=>{
  const e=EN.shop.products.find(x=>x.key===p.key);
  const enChinese=e?strings(e).filter(r=>!r.path.endsWith('["image"]')&&/[\u3400-\u9fff]/.test(r.text)):[];
  return {key:p.key,nameZh:p.name,nameEn:e?.name,priceZh:p.price,priceEn:e?.price,
    pass:!!e&&!!p.name&&!!e.name&&p.price===e.price&&enChinese.length===0,enChinese};
});
const petIds=['ult_frost_dragon','ult_skeleton_lord'];
const pets=petIds.map(key=>({id:'minion:'+key,nameZh:D.entries['minion:'+key]?.name,nameEn:EN.entries['minion:'+key]?.name,
  intentionallyAbsentFromShop:!D.shop.products.some(p=>p.key===key||p.key==='pet-'+key)}));
const guideCorpus=[...Object.values(currentGuides).flat(),...common];
const oldExactGuideHits=nodeFindings.flatMap(n=>guideCorpus.filter(r=>r.text===n.routeCurrent&&n.routeCurrent!==n.routeReplacement).map(r=>({id:n.id,...r})));
const optionalClarifications=[{
  reason:'Guide version wording: the route is unchanged, but the old warning names 175 rather than the currently verified version.',
  jsonPath:'$.WIKI_DATA.guides.elementalist.phases[7].verdict',
  before:D.guides.elementalist.phases[7].verdict,
  zh:'70 级继续以棱彩师、元素轨道和熔岩爆发为输出路线，轨道额外打击覆盖四元素。先补实际承伤、药水与回复，再换输出盘；旧版本的血月承伤与通关耗时不能直接当作当前版本的保证。',
  en:'At level 70, continue with Prismancer, Elemental Orbit and Lava Burst; the extra Orbit hits cover all four elements. First secure survival, potions and recovery, then switch to offensive boards. Blood Moon damage taken and clear times from older versions are not guarantees for the current version.'
},{
  reason:'Explicit cast-event wording avoids treating each multi-hit as a separate pet trigger.',
  jsonPath:'$.WIKI_DATA.entries["minion:ult_skeleton_lord"].mechanicsNotes[0][1]',
  before:D.entries['minion:ult_skeleton_lord']?.mechanicsNotes?.[0]?.[1],
  zh:'每施放一次打击触发一次 50% 物理武器追伤；每第 5 次打击施放再追加一次。按施放计数，不是按多段命中计数。五次施放共六次追伤，长期均值为每次施放 60% 基础武器系数，再按宠物与追伤有效加成结算；不等于总伤害直接提高 60%。',
  en:'Each Strike cast triggers one hit for 50% physical weapon damage; every fifth Strike cast adds a second hit. The counter tracks casts, not individual hits of a multi-hit skill. Five casts produce six pet hits, averaging a 60% base weapon coefficient per cast before applicable pet and triggered-damage modifiers. This does not mean 60% more total damage.'
}];
const report={gameVersion:'0.53.178',readonly:true,
  scope:{allHydratedZhStrings:all.zh.length,allHydratedEnStrings:all.en.length,
    sixGuideStrings:Object.fromEntries(Object.entries(currentGuides).map(([k,v])=>[k,v.length])),
    currentArticles:currentArticles.map(a=>a.id),currentCommonArticleStrings:common.length,changedNodes:nodeFindings.length},
  summary:{staleRoutes:nodeFindings.filter(n=>n.routeStale).length,
    staleHtml:nodeFindings.flatMap(n=>n.html).filter(x=>x.stale).length,
    oldExactGuideHits:oldExactGuideHits.length,
    sameNodeStaleHydratedSnapshots:nodeFindings.flatMap(n=>Object.entries(n.snapshots).flatMap(([locale,a])=>a.filter(r=>r.sameNode&&r.exactOld&&!r.historical).map(r=>({id:n.id,locale,path:r.path})))).length,
    shopProducts:shopProducts.length,shopChecksPass:shopProducts.filter(p=>p.pass).length,
    newPetNamesPresent:pets.filter(p=>p.nameZh&&p.nameEn).length},
  findings:nodeFindings,oldExactGuideHits,replacementPairs,optionalClarifications,
  shop:{categories:D.shop.categories.length,products:shopProducts,pets,
    newProducts:['class-doomcaller','doomcaller-pack','veterans-tome','skin-doomcaller-gilded'].map(id=>shopProducts.find(p=>p.key===id)),
    note:'Ultimate pets are earned as Endless drops, not sold as shop companions; their absence among the 45 shop products is correct.'},
  preservedDistinctMechanics:[
    {node:'as_stonefist_0',statement:'Core third Strike +70% remains correct; do not change it to the fourth-Strike Final Strike rule of as_stonefist_7.'},
    {node:'as_windrunner_0',statement:'Core extra projectiles remain 45% weapon damage; the 35% change concerns the repeat chance of as_windrunner_7.'},
    {node:'as_beastmaster_0',statement:'Core pet/summon bonus remains 50%; Alpha as_beastmaster_7 is a separate 70% pet bonus.'}
  ],
  recommendation:'Refresh route metadata from current localized entries before rebuilding HTML and i18n extraction. Do not translate stale source snapshots merely to clear a missing-translation report. Never global-replace generic shared old descriptions on unrelated unchanged entries.'};
fs.writeFileSync(path.join(logs,'guides-and-shop-audit.json'),JSON.stringify(report,null,2));
fs.writeFileSync(path.join(logs,'guide-metadata-replacements.json'),JSON.stringify(replacementPairs,null,2));
fs.writeFileSync(path.join(logs,'guide-optional-clarifications.json'),JSON.stringify(optionalClarifications,null,2));
console.log(JSON.stringify(report.summary,null,2));
