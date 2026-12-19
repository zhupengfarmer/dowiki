'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');const root=path.resolve(__dirname,'../..'),box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),box);const D=box.window.WIKI_DATA,checks=[];
const c={D,E:D.entries,window:{},document:{addEventListener(){}}};vm.createContext(c);vm.runInContext(fs.readFileSync(path.join(__dirname,'status-ui.fragment.js'),'utf8')+';window.search=statusSearchResults;',c);
const query=(text,opts)=>c.window.search(text,opts),ids=(text,opts)=>Array.from(query(text,opts).list,e=>e.id).sort();
function check(name,ok){checks.push({name,pass:!!ok});if(!ok)throw Error(name);}
const slow=['chill','dazed','snare','shackle'].map(s=>'status:'+s).sort(),cc=['stun','stagger','frozen'].map(s=>'status:'+s).sort();
check('all statuses retained',ids('').length===144);
for(const text of ['减速','减速状态','对减速','减速增伤','减速伤害','对减速敌人伤害','对减速目标伤害'])check('exact slow enemy condition '+text,JSON.stringify(ids(text,{group:'enemy'}))===JSON.stringify(slow));
check('generic slow includes both incoming slow types',JSON.stringify(ids('减速'))===JSON.stringify(slow.concat('status:e_slow','status:e_chill').sort()));
check('conditional query excludes incoming',ids('对减速',{group:'incoming'}).length===0);
check('general slow ranks enemy slow first',query('减速').list[0].statusKind==='slow'&&query('减速').list[0].statusGroup==='enemy');
for(const text of ['对眩晕','眩晕增伤','眩晕伤害','对眩晕伤害','硬控','硬控制','对眩晕伤害（硬控制判定）'])check('exact cc enemy condition '+text,JSON.stringify(ids(text,{group:'enemy'}))===JSON.stringify(cc));
check('hard control query labels incoming separately',JSON.stringify(ids('硬控制',{group:'incoming'}))===JSON.stringify(['status:e_stun']));
check('root query exact',JSON.stringify(ids('定身'))===JSON.stringify(['status:shackle','status:snare']));
check('unknown query empty',ids('never-existing-search-982174').length===0);
for(const e of Object.values(D.entries).filter(e=>e.cat==='status')){
 for(const key of e.conditionKeys||[])check('positive stat relationship '+e.id+' '+key,D.conditions.find(c=>c.key===key).statuses.includes(e.id));
 check('no incoming condition attached '+e.id,e.statusGroup!=='incoming'||e.conditionKeys.length===0);
}
for(const r of D.statusLinks){const src=D.statusSources[r.source];if(!src.name||['减速','硬控','硬控制','定身'].includes(src.name))continue;const result=ids(src.name,{role:r.role,type:src.cat,cls:src.class&&src.class!=='*'?src.class:''});check('source-name search preserves relation '+r.source+' '+r.status+' '+r.role,result.includes(r.status));}
for(const q of ['减速','对眩晕','硬控制','定身'])for(const opts of [{cls:'mage',type:'skill',role:'apply'},{cls:'monk',role:'enhance'},{type:'minion',role:'apply'},{role:'consume'}])for(const e of query(q,opts).list)check('combined filter '+q+' '+e.id,D.statusLinks.some(r=>r.status===e.id&&r.role===(opts.role||r.role)&&(!opts.type||D.statusSources[r.source].cat===opts.type)&&(!opts.cls||!D.statusSources[r.source].class||D.statusSources[r.source].class==='*'||D.statusSources[r.source].class===opts.cls)));
const giant=D.statusLinks.find(r=>r.source==='mythic:giant_stompers'&&r.status==='status:stagger'&&r.role==='apply');check('fifth-strike trigger explicit',giant.note.includes('每第 5 次')&&giant.note.includes('3 米'));
check('canonical control terminology',D.articles.find(a=>a.id==='conditions').sections.some(s=>s[0]==='对眩晕伤害（硬控制判定）'&&s[1].includes('韧性计数')));
check('colossus scaling documented',D.entries['node:sp_titan_0'].mechanicsNotes.some(s=>s[1].includes('不受')&&s[1].includes('范围伤害')));
const result={siteVersion:D.updates[0].siteVersion,gameVersion:D.version,total:checks.length,passed:checks.filter(c=>c.pass).length,slowEnemyIds:slow,ccEnemyIds:cc,genericSlowCount:ids('减速').length};fs.writeFileSync(path.join(root,'work/logs/status-audit-20261212/search-validation.json'),JSON.stringify(result,null,2));console.log(JSON.stringify(result));
