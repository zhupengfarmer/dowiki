'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),box={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(site,'data.js'),'utf8'),box);const d=box.window.WIKI_DATA;
const patches={
 'stat:thorns':{desc:'敌人直接命中你后，以当前荆棘值造成物理反伤。荆棘面板已计入常驻物理、通用与荆棘增伤；不吃健康、受伤、首领等条件增伤。',mechanicsNotes:[['数值来源','平直荆棘先乘适用主属性与职业系数，再加护甲转荆棘等转化值；合计乘同组的常驻荆棘、通用、物理增伤。临时荆棘增幅再单独乘算。'],['哪些加成无效','普通荆棘不吃武器底伤、技能系数、范围、近战、主打击、强技、绝技、持续伤害、反应与目标条件增伤。面板值不要重复乘物理增伤。'],['目标承伤与暴击','目标已有易伤状态时另乘 ×1.30；目标护甲、免疫与护卫减伤仍参与。破甲、震颤、静电的额外承伤放大不作用于此路径。默认不暴击；万针允许普通反伤按暴击率随机判定，上限 70%。'],['什么受击能触发','直接命中可触发，护盾全额吸收也可以；闪避、免疫挡掉的攻击不触发。非直接命中的持续伤害或地面掉血不触发普通反伤。'],['主动荆棘另算','刃片腿甲等周期荆棘与技能脉冲附加荆棘按各自效果触发；万针不让这类伤害自动暴击。']]},
 'node:sp_titan_ironhide_0':{mechanicsNotes:[['暴击的适用范围','万针允许普通直接受击荆棘反伤随机暴击，暴击率上限 70%；暴击伤害使用全局与增益提供的额外暴伤。'],['主动荆棘区别','刃片腿甲等以荆棘数值造成的周期伤害、技能脉冲的额外荆棘，不因万针而自动暴击。'],['增伤分组','本节点的荆棘增伤与常驻物理、通用增伤同组相加，不是额外独立乘算；减少最大生命也会影响巨像、生命护盾与生存。']]},
 'node:sp_artificer_siegewright_0':{mechanicsNotes:[['溅射的范围中心','普通反伤后，对攻击者周围 3 米内其他存活敌人再结算荆棘；范围以攻击者为中心。'],['伤害与范围增伤','溅射沿用本次反伤数值，再按各目标的易伤、护甲和减免结算。命中多个敌人不意味着吃范围伤害增幅。']]},
 'node:sp_artificer_siegewright_1':{mechanicsNotes:[['主动周期伤害','战斗中每 2 秒对身边 4 米内敌人造成当前荆棘 100% 的物理伤害，不必等待敌人攻击。'],['有效与无效加成','当前荆棘已含常驻荆棘、物理、通用增伤；不会再重复乘入。目标易伤和护甲仍参与；不吃首领、健康、减速等条件增伤或范围增伤。'],['万针不会使其暴击','本段不随机暴击，也不计入平均暴击倍率；普通受击荆棘与它分开计算。']]}
};
const esc=s=>String(s).replace(/[&<>"']/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;',"'":'&#39;'}[c]));
const backups=path.join(root,'work/reproduction/thorns-bd-20261212/entry-pages');fs.mkdirSync(backups,{recursive:true});
for(const [id,patch]of Object.entries(patches)){
 const e=d.entries[id];if(!e)throw Error(id);Object.assign(e,patch);
 const file=path.join(site,e.route,'index.html'),backup=path.join(backups,id.replace(':','-')+'.html');if(!fs.existsSync(backup))fs.copyFileSync(file,backup);
 let html=fs.readFileSync(file,'utf8').replace(/<section data-thorns-notes>[\s\S]*?<\/section>/g,'');
 if(patch.desc){const previous='荆棘影响对应战斗或成长收益，配装时优先确认是否服务当前构筑。';html=html.replaceAll(previous,esc(patch.desc));}
 html=html.replace('</article>','<section data-thorns-notes><h2>增伤判定与配装</h2>'+e.mechanicsNotes.map(([label,text])=>'<h3>'+esc(label)+'</h3><p>'+esc(text)+'</p>').join('')+'</section></article>');
 fs.writeFileSync(file,html);
}
fs.writeFileSync(path.join(site,'data.js'),'window.WIKI_DATA='+JSON.stringify(d)+';\n');
fs.writeFileSync(path.join(root,'work/logs/thorns-bd-20261212/entry-patches.json'),JSON.stringify(patches,null,2));
console.log('Updated four thorns detail pages and static fallbacks');
