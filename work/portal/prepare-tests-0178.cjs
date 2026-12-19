'use strict';
// Generate tests only. Content snapshots must be captured after the final bilingual build.
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..');
const logs=path.join(root,'work/logs/game-update-20261215b');fs.mkdirSync(logs,{recursive:true});
function replaceOnce(s,a,b){if(!s.includes(a))throw Error('Missing test anchor: '+a.slice(0,100));return s.replace(a,b);}
function adapt(from,to,fn){let s=fs.readFileSync(path.join(__dirname,from),'utf8').replaceAll('game-update-20261215','game-update-20261215b').replaceAll('0177','0178').replaceAll('0.53.177','0.53.178').replaceAll('1.20.0','1.21.0');if(fn)s=fn(s);fs.writeFileSync(path.join(__dirname,to),s);}
const core178=String.raw`
 check(d.classes.length===7&&d.classes.some(x=>x.id==='doomcaller'),'All seven classes are available');
 check(d.exclusive.includes('doomcaller'),'Doomcaller exclusive family recorded');
 const auraKeys=['ember','torment','dread','scale','blood','fervor'];check(auraKeys.every(id=>d.auras[id]),'All six Dark Auras available');
 assert.deepEqual(d.auraSlots,[5,10,20]);checks.push('Aura slot unlock levels');
 for(const lvl of [1,4,5,9,10,19,20,70]){
  const raw=C.blank('doomcaller');raw.l=lvl;raw.au=['ember','torment','dread'];const s=C.normalize(d,raw);
  assert.deepEqual(s.au,raw.au.map((id,i)=>lvl>=d.auraSlots[i]?id:''));checks.push('Aura unlock normalization '+lvl);
  assert.deepEqual(await C.decode(d,await C.encode(s)),s);checks.push('Aura export roundtrip '+lvl);
 }
 const duplicateAura=C.blank('doomcaller');duplicateAura.au=['ember','ember','ember'];assert.deepEqual(C.normalize(d,duplicateAura).au,['ember','','']);checks.push('Duplicate auras rejected');
 const other=C.blank('knight');other.au=['ember','torment','dread'];assert.deepEqual(C.normalize(d,other).au,['','','']);checks.push('Other classes have no Dark Auras');
 const doomSkill=Object.values(d.skills).find(a=>a.cls==='doomcaller'&&a.kind==='basic'),oldMace=Object.values(d.skills).find(a=>a.cls!=='doomcaller'&&a.kind==='basic'&&a.wt.includes('mace'));
 check(!!doomSkill&&!!oldMace,'Both exclusive and shared mace families found');
 for(const [cls,id]of [['knight',doomSkill.id],['doomcaller',oldMace.id]]){const s=C.blank(cls);s.w='mace';s.sk[0]={id:d.skills[id].src,v:id,gl:20};check(!C.classSkillFits(d,s,id),'Exclusive skill rejects wrong class '+cls);check(!C.canEquipSkill(d,s,0,id),'Exclusive skill cannot be picked '+cls);check(!C.normalize(d,s).sk[0],'Imported exclusive skill removed '+cls);}
 const allowed=C.blank('doomcaller');allowed.w='mace';check(C.canEquipSkill(d,allowed,0,doomSkill.id),'Doomcaller accepts own mace skill');
 for(const id of ['ult_frost_dragon','ult_skeleton_lord']){const pet=d.pets.find(x=>x.id===id);check(pet?.maxStars===1,'Ultimate pet one-star cap '+id);const s=build('k_hew');s.pet=id;s.ps=5;const normalized=C.normalize(d,s);check(normalized.ps===1,'Imported Ultimate pet clamps stars '+id);const r=await service.calculate(normalized);check(r.version==='1.21.0'&&r.gameVersion==='0.53.178','Ultimate pet native calculation '+id);if(id==='ult_skeleton_lord')check(r.pet.some(p=>p.damage>0),'Ultimate Bone Lord direct damage');vectors.push({name:'ultimate-pet-'+id,input:normalized,expected:r});}
 for(const id of auraKeys){const input=build(doomSkill.id);input.au=[id,'',''];input.calc.buffs.glow=5;const r=await service.calculate(input);check(r.version==='1.21.0'&&r.gameVersion==='0.53.178','Aura native version '+id);check(r.options.buffs.glow>=5,'Zeal condition available '+id);if(['ember','torment','dread'].includes(id)){const a=r.auras.find(x=>x.id===id);check(a?.summary.total>0&&a.zeal===5,'Damage aura native pulse '+id);check(a.summary.groups.every(g=>g.example?.factors),'Aura multiplier breakdown '+id);}else check(!r.auras.some(x=>x.id===id),'Non-damage aura has no invented pulse '+id);vectors.push({name:'aura-'+id,input,expected:r});}
 const auraZero=build(doomSkill.id);auraZero.au=['ember','',''];auraZero.calc.buffs.glow=0;const auraFull=structuredClone(auraZero);auraFull.calc.buffs.glow=5;check((await service.calculate(auraFull)).auras[0].summary.total>(await service.calculate(auraZero)).auras[0].summary.total,'Zeal increases native aura damage');
`;
const browser178=String.raw`
  const doomBasic=Object.values(d.skills).find(a=>a.cls==='doomcaller'&&a.kind==='basic'),doomBuild=build(doomBasic.id);doomBuild.au=['ember','torment','dread'];doomBuild.calc.buffs.glow=5;
  await b.call('Page.navigate',{url:base+'/'+locale+'planner/#build='+await C.encode(doomBuild)});await wait('window.BuildPlanner?.getState()?.c==="doomcaller"&&!!document.querySelector("[data-p-field="+CSS.escape("aura:0")+"]")');await wait('BuildPlannerCalculation.result()?.gameVersion==="0.53.178"&&BuildPlannerCalculation.result()?.auras?.some(x=>x.id==="ember")');
  check(await b.evaluate('document.querySelectorAll("[data-p-field^="+CSS.escape("aura:")+"]").length===3'),'Three aura controls '+locale);
  check(await b.evaluate('document.querySelector("[data-c-auras]").textContent.includes(document.documentElement.lang==="en"?"Pulse damage":"脉冲伤害")'),'Aura result visible '+locale);
  check(await b.evaluate('!Array.from(document.querySelector("[data-p-field="+CSS.escape("aura:1")+"]").options).some(x=>x.value==="ember")'),'Selected auras filtered from other slots '+locale);
  await b.evaluate('var a=document.querySelector("[data-p-field="+CSS.escape("aura:0")+"]");a.value="fervor";a.dispatchEvent(new Event("change",{bubbles:true}));');await wait('BuildPlanner.getState().au[0]==="fervor"');check(await b.evaluate('BuildPlanner.getState().au.join(",")==="fervor,torment,dread"'),'Aura edit preserves other slots '+locale);
  await b.evaluate('var a=document.querySelector("[data-p-field=level]");a.value="9";a.dispatchEvent(new Event("change",{bubbles:true}));');await wait('BuildPlanner.getState().l===9');check(await b.evaluate('BuildPlanner.getState().au[1]===""&&BuildPlanner.getState().au[2]===""'),'Lower level clears locked aura slots '+locale);check(await b.evaluate('document.querySelector("[data-p-field="+CSS.escape("aura:1")+"]").disabled&&document.querySelector("[data-p-field="+CSS.escape("aura:2")+"]").disabled'),'Locked aura controls disabled '+locale);
  await b.evaluate('var a=document.querySelector("[data-p-field=level]");a.value="20";a.dispatchEvent(new Event("change",{bubbles:true}));');await wait('BuildPlanner.getState().l===20');check(await b.evaluate('Array.from(document.querySelectorAll("[data-p-field^="+CSS.escape("aura:")+"]")).every(x=>!x.disabled)'),'Level 20 opens all aura controls '+locale);
  await b.evaluate('var a=document.querySelector("[data-p-field="+CSS.escape("aura:1")+"]");a.value="ember";a.dispatchEvent(new Event("change",{bubbles:true}));');await wait('BuildPlanner.getState().au[1]==="ember"');
  for(const width of [1280,1600,1920]){await b.call('Emulation.setDeviceMetricsOverride',{width,height:1100,deviceScaleFactor:1,mobile:false});check(await b.evaluate('document.documentElement.scrollWidth<=innerWidth+2&&!Array.from(document.querySelectorAll("#plContent img")).some(x=>x.complete&&!x.naturalWidth)'),'Aura desktop '+locale+width);}
  await b.evaluate('document.querySelector("[data-p-action=save]").click();document.querySelector("[data-p-action=share]").click()');const auraCode=await b.evaluate('document.getElementById("plExportCode").value');assert.deepEqual((await C.decode(d,auraCode)).au,['fervor','ember','']);checks.push('Aura UI export '+locale);await b.evaluate('document.getElementById("plPublishName").value="Aura test";document.querySelector("[data-p-action=publish]").click()');await wait('!!document.querySelector(".pl-publish-success")');const auraShared=await b.evaluate('document.querySelector(".pl-publish-success").getAttribute("href")');await b.evaluate('localStorage.removeItem("dungekon-planner.share-token")');await b.call('Page.navigate',{url:base+auraShared});await wait('window.BuildPlanner?.isReadOnly()&&!!document.querySelector("[data-p-field="+CSS.escape("aura:0")+"]")');check(await b.evaluate('Array.from(document.querySelectorAll("[data-p-field^="+CSS.escape("aura:")+"]")).every(x=>x.disabled)&&BuildPlanner.getState().au.join(",")==="fervor,ember,"'),'Shared auras read only '+locale);
`;
adapt('test-planner-update-0177.cjs','test-planner-update-0178.cjs',s=>{
 s=replaceOnce(s," for(const cls of d.classes){let input=build(",core178+"\n for(const cls of d.classes){let input=build(");
 s=replaceOnce(s," for(const locale of ['','en/']){"," for(const locale of ['','en/']){\n"+browser178);
 s=s.replace("['windrunner','venomstalker','beastmaster','earthshaker','stonefist','prismatist']","['windrunner','venomstalker','beastmaster','earthshaker','stonefist','prismatist','emberlord','scaleguard','bloodwyrm']");
 return s;
});
adapt('test-planner-engine-parity-0177.cjs','test-planner-engine-parity-0178.cjs',s=>{
 s=s.replace("s.ps=5;","s.ps=pet.maxStars||5;");
 s=s.replace("['windrunner','venomstalker','beastmaster','earthshaker','stonefist','prismatist']","['windrunner','venomstalker','beastmaster','earthshaker','stonefist','prismatist','emberlord','scaleguard','bloodwyrm']");
 return replaceOnce(s,"fs.writeFileSync(path.join(dir,'vectors.json')",String.raw`
if(d.classes.length!==7||!d.classes.some(c=>c.id==='doomcaller'))throw Error('Expected seven-class planner data');
for(const aura of Object.keys(d.auras))for(const zeal of [0,1,5]){let s=C.blank('doomcaller');s.w='mace';s.au=[aura,'',''];s.calc={buffs:{glow:zeal}};const a=Object.values(d.skills).find(x=>x.cls==='doomcaller'&&x.kind==='basic');s.sk[0]={id:a.src,v:a.id,gl:20,sl:20};s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};vectors.push(C.normalize(d,s));}
for(const lvl of [4,5,9,10,19,20,70]){let s=C.blank('doomcaller');s.l=lvl;s.w='mace';s.au=['ember','torment','dread'];s.calc={buffs:{glow:5}};vectors.push(C.normalize(d,s));}
for(const asc of ['emberlord','scaleguard','bloodwyrm']){let s=C.blank('doomcaller');s.w='mace';s.a=asc;s.au=['ember','torment','dread'];s.calc={buffs:{glow:5,dragonform:1}};s.sk[2]={id:'wb_form',v:'wb_form',gl:20,sl:20};s.g.weapon={t:'r',p:[['main',1]],s:[],gm:[],u:12};vectors.push(C.normalize(d,s));}
`+"\nfs.writeFileSync(path.join(dir,'vectors.json')");
});
adapt('test-planner-fan-pet-0177.cjs','test-planner-fan-pet-0178.cjs');
adapt('test-planner-lifecycle-0177.cjs','test-planner-lifecycle-0178.cjs');
adapt('test-bootstrap-sweep-0177.cjs','test-bootstrap-sweep-0178.cjs');
adapt('test-bootstrap-cache-0177.cjs','test-bootstrap-cache-0178.cjs');
adapt('test-bootstrap-0177.cjs','test-bootstrap-0178.cjs',s=>{
 s=s.replace("let server,browser,c;","const expectedEntryCount=Object.keys(JSON.parse(fs.readFileSync(path.join(logs,'zh-CN-original.json'))).data.entries).length;\nlet server,browser,c;");
 s=s.replaceAll('===3133','===expectedEntryCount').replace('entryRoutes:6266','entryRoutes:expectedEntryCount*2');
 s=s.replace("'classes/paragon'","'classes/paragon','classes/doomcaller','guide/systems/version-0178','guide/systems/doomcaller'");
 return s;
});
const generated=['test-planner-update-0178.cjs','test-planner-engine-parity-0178.cjs','test-planner-fan-pet-0178.cjs','test-planner-lifecycle-0178.cjs','test-bootstrap-0178.cjs','test-bootstrap-sweep-0178.cjs','test-bootstrap-cache-0178.cjs'];
console.log({generated,snapshotsWritten:false,next:'Capture zh-CN-original.json/en-original.json only after final content and i18n build; run tests sequentially.'});
