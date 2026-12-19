'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs/攻略站'),b={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(out,'data.js'),'utf8'),b);const D=b.window.WIKI_DATA,P=require('../attributes/parsed-tables.json'),checks=[];
function check(name,pass){checks.push({name,pass:!!pass});if(!pass)throw Error(name);}
check('site and game versions',D.updates[0].siteVersion===require('./updates.json')[0].siteVersion&&D.version===require('./game-version.cjs'));
for(const r of D.relations)check('valid relation '+r.from+' '+r.to,!!D.entries[r.from]&&!!D.entries[r.to]);
const has=(from,to,kind)=>D.relations.some(r=>r.from===from&&r.to===to&&(!kind||r.kind===kind));
check('Volley quiver exact relation',has('unique:quiverback_jerkin','skill:r_hail','dedicated'));
check('Volley sigil exact relation',has('sigil:l_quiverback_jerkin','skill:r_hail','dedicated'));
check('No unrelated bow skill on quiver',!has('sigil:l_quiverback_jerkin','skill:r_quick'));
check('Rising tremor',has('skill:mk_rising','status:tremor'));
check('Rising momentum',has('skill:mk_rising','status:momentum'));
for(const e of Object.values(D.entries).filter(e=>e.cat==='skill')){check('ten growth rows '+e.key,e.growth.length===10);check('no unresolved token '+e.key,!e.growth.some(g=>/\{\w+\}/.test(g.text)));}
check('Disabled boss drops excluded',Object.values(D.entries).filter(e=>e.cat==='enemy').every(e=>!e.drop&&!e.related?.includes(e.loreItem)));
check('Enemy generic name fixed',D.entries['ability:AirWarlordDamageUp'].name==='膨胀怒火');
for(const s of D.stages){check('stage rewards '+[s.zone,s.depth,s.diff],s.rewards&&s.rewards.baseXP>0&&s.rewards.baseGold>0&&s.rewards.averageKills>0&&s.rewards.itemLevel[0]<=s.rewards.itemLevel[1]);check('key timing '+[s.zone,s.depth,s.diff],s.rewards.keyCost===(s.depth===7?1:0)&&s.rewards.keyGain===(s.depth===4?1:0));}
for(const r of D.acquisition.recipes){check('recipe output route '+(r.id||r.name),r.id?!!D.entries[r.id]:fs.existsSync(path.join(out,r.route,'index.html')));for(const m of r.materials)check('recipe material '+m.id,!!D.entries[m.id]&&m.count>0);}
for(const f of ['items/gem','guide/systems/crafting','guide/faq','tools/affixes','tools/acquisition'])check('direct route '+f,fs.existsSync(path.join(out,f,'index.html')));
const ctx={D,E:D.entries,document:{addEventListener(){}},window:{}};vm.createContext(ctx);vm.runInContext(fs.readFileSync(path.join(__dirname,'encyclopedia-ui.fragment.js'),'utf8')+';window.query=computeAffixes;',ctx);
const query=ctx.window.query,options={il:700,rar:2,slot:'helm',cls:'knight',mode:'natural',up:0,speed:100};
const rows=query(options);check('normal natural max T2',Math.min(...rows.filter(r=>r.tier>0).map(r=>r.tier))===2);
check('low ilvl max T5',query({...options,il:79}).every(r=>r.tier===5||r.tier===-1));
check('Sturdy tier boundary',query({...options,il:80}).some(r=>r.tier===4));
check('Shiny tier1',query({...options,mode:'shiny'}).some(r=>r.tier===1));
check('No ranger distant rolls on knight',!rows.some(r=>r.key==='vs_distant_bp'));
check('Ranger distant affix available',query({...options,cls:'ranger'}).some(r=>r.key==='vs_distant_bp'));
check('Primary main stat mapped',rows.some(r=>r.key==='str')&&!rows.some(r=>r.key==='dex'));
const top=(q,k)=>Math.max(...query(q).filter(r=>r.key===k).map(r=>r.hi));
check('Crit stat growth stops at1000',top({...options,il:1000},'crit_bp')===top({...options,il:5000},'crit_bp'));
check('HP continues growing after1000',top({...options,il:1000},'hp')<top({...options,il:2000},'hp'));
check('Upgrade increases applicable stats',top({...options,up:6},'str')>top(options,'str'));
check('T0 only primary and unchanged base',query({...options,rar:5,mode:'greater'}).every(r=>r.group!=='secondary'&&(r.tier===0||r.tier===-1)));
check('Ancient values fixed',query({...options,rar:3,mode:'ancient'}).every(r=>r.lo===r.hi));
// Cross-check the JavaScript implementation against Godot executing the recovered arithmetic.
const testRoot=path.join(root,'work/tests/encyclopedia-arithmetic');fs.mkdirSync(testRoot,{recursive:true});
const gdSource=fs.readFileSync(path.join(root,'outputs/recovered/core/items.gd'),'utf8');const extract=name=>{const start=gdSource.indexOf('static func '+name+'('),end=gdSource.indexOf('\nstatic func ',start+12);return gdSource.slice(start,end<0?undefined:end).replaceAll('Defs.','').replace('static func ','func ');};
const cases=[];for(const il of [1,79,80,199,200,349,350,699,700,999,1000,1001,2000])for(const rar of [0,2,3,4,5])for(const key of ['hp','main','crit_bp','cdr_bp','edmg','potions'])for(const spread of [850,909,969,1039,1099,1150])cases.push({key,ilvl:1,rar,spread,q:0,ix:il-10});
fs.writeFileSync(path.join(testRoot,'cases.json'),JSON.stringify(cases));
const gd='extends SceneTree\nconst ITEM_STATS = '+JSON.stringify(P.defs.ITEM_STATS)+'\nconst CAPPED_STAT_KEYS = '+JSON.stringify(P.defs.CAPPED_STAT_KEYS)+'\nconst CAPPED_STAT_IL = 1000\nconst ITEM_LEVELS_PER_LEVEL = 10\nconst RARITY_BONUS_PCT = '+JSON.stringify(P.defs.RARITY_BONUS_PCT)+'\nfunc round_div(num: int, den: int) -> int:\n\treturn (num + den / 2) / den\n'+extract('value_at')+'\nfunc _initialize():\n\tvar rows = JSON.parse_string(FileAccess.get_file_as_string("res://cases.json"))\n\tvar result = []\n\tfor c in rows:\n\t\tresult.append(value_at(c.key, int(c.ilvl), int(c.rar), int(c.spread), int(c.q), int(c.ix)))\n\tvar f = FileAccess.open("res://actual.json", FileAccess.WRITE)\n\tf.store_string(JSON.stringify(result))\n\tf.close()\n\tquit()\n';
fs.writeFileSync(path.join(testRoot,'main.gd'),gd);fs.writeFileSync(path.join(testRoot,'project.godot'),'config_version=5\n[application]\nconfig/name="Wiki arithmetic checks"\nconfig/use_custom_user_dir=true\nconfig/custom_user_dir="E:/codex/workspace/地下城/work/tests/encyclopedia-arithmetic/user"\n');
const {spawnSync}=require('child_process'),tmp=path.join(root,'work/tmp'),r=spawnSync(path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),['--headless','--path',testRoot,'--script',path.join(testRoot,'main.gd'),'--log-file',path.join(root,'work/logs/encyclopedia-godot.log')],{env:{...process.env,TEMP:tmp,TMP:tmp,TMPDIR:tmp,APPDATA:path.join(testRoot,'user'),LOCALAPPDATA:path.join(testRoot,'user')},encoding:'utf8',timeout:45000,windowsHide:true});
fs.writeFileSync(path.join(root,'work/logs/encyclopedia-godot-stdout.log'),r.stdout+'\n'+r.stderr);check('Godot arithmetic run',r.status===0&&fs.existsSync(path.join(testRoot,'actual.json')));
const actual=JSON.parse(fs.readFileSync(path.join(testRoot,'actual.json')));vm.runInContext('window.value=rangeMath.value;',ctx);for(let i=0;i<cases.length;i++){const c=cases[i];check('Godot item range arithmetic '+i,ctx.window.value(c.key,c.ilvl*10+c.ix,c.rar,c.spread)===actual[i]);}
for(const e of Object.values(D.entries)){check('image '+e.id,fs.existsSync(path.join(out,e.image)));check('entry route '+e.id,fs.existsSync(path.join(out,e.route,'index.html')));}
const result={siteVersion:D.updates[0].siteVersion,gameVersion:D.version,total:checks.length,passed:checks.filter(c=>c.pass).length,relations:D.relations.length,godotCases:cases.length};fs.writeFileSync(path.join(root,'work/logs/encyclopedia-content-checks.json'),JSON.stringify(result,null,2));console.log(JSON.stringify(result));
