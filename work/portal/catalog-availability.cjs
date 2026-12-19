'use strict';
module.exports=function patchCatalog(js){
const marker='/* Class availability · includes universal entries */';
if(!js.includes(marker))js=js.replace('function updateCatalog(){',marker+String.raw`
function catalogClass(e,cls){if(!cls)return true;const classes=e.classes?.length?e.classes:e.class&&e.class!=='*'?[e.class]:[];return !classes.length||classes.includes(cls);}
function catalogQuery(e,q){q=q.trim().toLowerCase();const cls=Object.values(D.classes).find(c=>[c.id,c.name,...(c.id==='elementalist'?['元素师','元素使']:[])].includes(q));return cls?catalogClass(e,cls.id):(e.name+' '+e.desc+' '+e.key).toLowerCase().includes(q);}
function updateCatalog(){`);
js=js.replace("(!filter.q||(e.name+' '+e.desc+' '+e.key).toLowerCase().includes(filter.q.toLowerCase()))&&(!filter.cls||e.class===filter.cls||e.classes?.includes(filter.cls))",'(!filter.q||catalogQuery(e,filter.q))&&catalogClass(e,filter.cls)');
js=js.replace('<select id="classFilter" aria-label="职业筛选">','<select id="classFilter" aria-label="职业筛选（含通用）">');
js=js.replace('点击词条查看完整说明与关联内容</span>','职业筛选包含通用内容 · 点击词条查看效果适配</span>');
return js;
};
