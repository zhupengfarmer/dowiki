'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),version='1.14.1';
const update={id:'wiki-'+version,date:'2026-12-13',siteVersion:version,gameVersion:'0.53.172',title:'配装筛选与升华规则修正',summary:'纹章默认按当前装备与流派筛选，修正升华点数并明确左右节点选择规则。',tags:['配装','修复'],changes:[{type:'修复',text:'纹章按部位、等级、武器流派和职业筛选并保留通用项，支持切换查看全部同部位纹章，跨流派已选方案保留。',route:'planner'},{type:'修复',text:'升华前三层左右可同时选择与交叉连接，仅最终层二选一；10 级获得根节点，20／30／40／55／70 级各得 1 点，满级共 5 点。',route:'planner'},{type:'优化',text:'显示升华剩余点数与未解锁原因，禁止点数不足时挤掉已选节点，重复点击当前升华方向保留分配。',route:'planner'}]};
const updatesFile=path.join(__dirname,'updates.json'),updates=JSON.parse(fs.readFileSync(updatesFile));if(!updates.some(x=>x.id===update.id))updates.unshift(update);fs.writeFileSync(updatesFile,JSON.stringify(updates,null,2)+'\n');
const file=path.join(site,'data.js');let src=fs.readFileSync(file,'utf8');const box={window:{}};vm.runInNewContext(src,box);box.window.WIKI_DATA.updates=updates;box.window.WIKI_DATA.updated=update.date;box.window.WIKI_DATA.expansion.siteVersion=version;src=src.replace(/window\.WIKI_DATA=\{[\s\S]*?\};\r?\nwindow\.WIKI_CHUNKS/,()=> 'window.WIKI_DATA='+JSON.stringify(box.window.WIKI_DATA)+';\nwindow.WIKI_CHUNKS').replace(/const loaded=new Map\(\),version="[^"]+"/,'const loaded=new Map(),version="'+version+'"');fs.writeFileSync(file,src);
const mf=path.join(__dirname,'i18n/manual.json'),manual=JSON.parse(fs.readFileSync(mf));Object.assign(manual,{
 [update.title]:'Build filters and ascendancy corrections',
 [update.summary]:'Sigils are filtered by gear and build by default. Corrected ascendancy point counts and clarified branch choices.',
 [update.changes[0].text]:'Filter sigils by slot, level, weapon build and class while keeping universal options. An optional same-slot view supports cross-build choices and preserves existing selections.',
 [update.changes[1].text]:'Both sides of the first three ascendancy rows can be selected, including cross-branch paths; only the final row is mutually exclusive. Gain the root at level 10 and 1 point at levels 20/30/40/55/70, for 5 points at max level.',
 [update.changes[2].text]:'Show remaining ascendancy points and unlock requirements. Adding a node cannot displace selected nodes when points run out. Selecting the current ascendancy again preserves its allocation.'
});fs.writeFileSync(mf,JSON.stringify(manual,null,2)+'\n');
let js=fs.readFileSync(path.join(__dirname,'planner.js'),'utf8');js=js.replace("s.an.length+'/'+d.ui.asc_lvl.filter(l=>s.l>=l).length","s.an.length+'/'+C.ascPoints(d,s)");fs.writeFileSync(path.join(__dirname,'planner.js'),js);
const pkg=path.join(root,'outputs/攻略站统计服务/package.json'),p=JSON.parse(fs.readFileSync(pkg));p.version=version;fs.writeFileSync(pkg,JSON.stringify(p,null,2)+'\n');
for(const name of ['statistics-deploy.md']){const f=path.join(__dirname,name),txt=fs.readFileSync(f,'utf8').replaceAll('1.14.0',version);fs.writeFileSync(f,txt);fs.writeFileSync(path.join(root,'outputs/攻略站统计服务/README.md'),txt);}
fs.writeFileSync(path.join(__dirname,'package-planner-fix.ps1'),'\uFEFF'+fs.readFileSync(path.join(__dirname,'package-planner.ps1'),'utf8').replace(/^\uFEFF/,'').replaceAll('1.14.0',version));
let ssh=fs.readFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),'utf8');if(!ssh.includes('/opt/dungekon-wiki/wiki-v1.14.1-upload.tar.gz'))ssh=ssh.replace("'/opt/dungekon-wiki/wiki-v1.14.0-upload.tar.gz'","'/opt/dungekon-wiki/wiki-v1.14.0-upload.tar.gz','/opt/dungekon-wiki/wiki-v1.14.1-upload.tar.gz'");fs.writeFileSync(path.join(__dirname,'queue-repair-ssh.cjs'),ssh);
console.log('Prepared '+version);
