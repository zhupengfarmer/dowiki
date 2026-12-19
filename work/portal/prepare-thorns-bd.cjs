'use strict';
const fs=require('fs'),path=require('path');
const dir=__dirname,task='thorns-bd-20261212';
for(const [src,dest] of [['prepare-combat-audit.cjs','prepare-thorns-runtime.cjs'],['run-combat-audit.cjs','run-thorns-runtime.cjs'],['check-combat-audit-content.cjs','check-thorns-content.cjs'],['verify-combat-audit-regression.cjs','verify-thorns-regression.cjs'],['test-packaged-combat-audit.cjs','test-packaged-thorns.cjs'],['cleanup-combat-audit.ps1','cleanup-thorns-bd.ps1']]){
 let s=fs.readFileSync(path.join(dir,src),'utf8').replaceAll('combat-audit-20261212',task).replaceAll('1.11.1','1.11.2');
 if(src==='prepare-combat-audit.cjs')s=s.replace('combat-audit-test.gd','thorns-bd-test.gd');
 if(src==='check-combat-audit-content.cjs')s=s.replace("check('All later styles preserved',sha(fs.readFileSync(path.join(baseline,'outputs/攻略站/site.css')))===sha(fs.readFileSync(path.join(site,'site.css'))));","check('All later styles preserved',fs.readFileSync(path.join(site,'site.css'),'utf8').startsWith(fs.readFileSync(path.join(baseline,'outputs/攻略站/site.css'),'utf8')));");
 fs.writeFileSync(path.join(dir,dest),s);
}
let update=fs.readFileSync(path.join(dir,'update-combat-audit.cjs'),'utf8').replaceAll('1.11.1','1.11.2');
const start=update.indexOf('const update='),end=update.indexOf('\nconst updates=',start);
const record={id:'wiki-1.11.2',date:'2026-12-12',siteVersion:'1.11.2',gameVersion:'0.53.172',title:'荆棘说明与条件增伤计算器',summary:'拆分条件增伤输入，按目标血量、距离与状态计算生效词条；补全荆棘与巨像的加成规则。',tags:['荆棘','伤害计算器','巨像'],changes:[{type:'优化',text:'健康、受伤、远距、首领与各状态增伤可逐项输入；自动显示生效条件与同组总值。',route:'guide/systems/combat'},{type:'补充',text:'明确普通荆棘属于物理反伤，列出适用加成、万针暴击、护盾受击与主动周期荆棘的区别。',route:'guide/systems/combat'},{type:'补充',text:'巨像以最大生命为伤害基数，补充独立触发的加成与不适用词条。',route:'guide/systems/combat'}]};
update=update.slice(0,start)+'const update='+JSON.stringify(record)+';'+update.slice(end);
update=update.replace(".replace('Wiki · 1.11.0','Wiki · '+version)",".replace(/Wiki · 1\\.11\\.[01]/g,'Wiki · '+version)");
fs.writeFileSync(path.join(dir,'update-thorns-bd.cjs'),update);
const css=`\n/* Individual combat conditions, desktop layout */
.combat-target,.combat-conditions{min-width:0;margin:24px 0;padding:20px;border:1px solid #bda16b55;border-radius:12px;background:#151b20}.combat-target legend,.combat-conditions legend{padding:0 10px;color:#f3d39a;font-size:19px;font-weight:700}.combat-condition-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}.combat-condition{display:grid;grid-template-columns:minmax(0,1fr) 96px;gap:5px 12px;padding:14px;border:1px solid #ffffff16;border-radius:10px;background:#0c1217}.combat-condition>span{font-size:17px;font-weight:650}.combat-condition>small{grid-column:1;font-size:14px;color:#a6b5bf;line-height:1.5}.combat-condition>input{grid-column:2;grid-row:1/3;width:100%;min-width:0;box-sizing:border-box;background:#19232c;border:1px solid #54616b;color:#fff;border-radius:7px;padding:9px;font:inherit;font-size:18px}.combat-condition>em{grid-column:1/-1;font-size:14px;font-style:normal;color:#a6b5bf}.combat-condition.is-active{border-color:#73c69b77;background:#11251f}.combat-condition.is-active>em{color:#92e5b9}.combat-condition-total{display:flex;justify-content:space-between;align-items:center;gap:12px;margin-top:18px;font-size:18px}.combat-condition-total output{color:#a6edbe;font-size:26px;font-weight:750}.combat-target .combat-checkbox{min-width:0;font-size:16px}.combat-target .combat-checkbox small{display:block;color:#a6b5bf;font-size:14px}.combat-condition input:focus-visible{outline:2px solid #f1c477;outline-offset:2px}
`;
const site=path.resolve(dir,'../../outputs/攻略站'),cssFile=path.join(site,'site.css');
if(!fs.readFileSync(cssFile,'utf8').includes('/* Individual combat conditions, desktop layout */'))fs.appendFileSync(cssFile,css);
console.log('Prepared bounded release, runtime and verification scripts');
