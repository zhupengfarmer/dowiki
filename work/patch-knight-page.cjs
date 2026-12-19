'use strict';
const fs=require('fs'),f='outputs/骑士图片攻略/guide.js';let s=fs.readFileSync(f,'utf8');
const insert=s.indexOf('function resources()');
const extra="function spending(){let e=D.economy?.campaigns.find(c=>c.file===route().file)?.phases[state.stage];if(!e)return '';return panel('08','本段实际整备账本','<div class=\"priority-row\"><span class=\"resource-pill\">'+raw('ui:gold')+' 花费 '+N(e.goldSpent)+'</span><span>强化 '+e.upgradeAttempts+'次 ／ 成功'+e.upgradeSuccess+' ／ 失败'+e.upgradeFailure+'</span><span>打造 '+(e.operations.forge||0)+'次</span><span>绑定 '+(e.operations.sigil_bind||0)+'次</span></div><div class=\"resource-strip\">'+Object.entries(e.materialsSpent).filter(([k])=>O['mat:'+k]).map(([k,v])=>'<span class=\"resource-pill\">'+raw('mat:'+k)+'<b>'+N(v)+'</b></span>').join('')+'</div>'+note('这是该路线本等级段的真实花费，不是预先要求的预算。70级段包含后续难度；实际余额见本级资源。'));}\n";
if(!s.includes('function spending()'))s=s.slice(0,insert)+extra+s.slice(insert);
s=s.replace("function resources(){let s=snap(),lv=state.level;","function resources(){let s=snap(),lv=state.level;");
const ending="+'<div class=\"compact-icons\">'+Object.keys(s.life||{}).filter(id=>O['life:'+id]).map(id=>I('life:'+id,'sm','✓')).join('')+'</div>'+note('生活效果可能被重排，按当前节点真实收益和前置总价选择经验、金币、材料、药水。背包留升级，缺金卖白绿，缺材拆垃圾，材料袋记得打开。'));";
if(s.includes(ending))s=s.replace(ending,ending.slice(0,-1)+"+spending();");
// Retain the exact game node position while identifying future boards as locked.
s=s.replace("'<div class=\"board-card\"><small>'+(i?'副星盘 '+i:'主星盘')", "'<div class=\"board-card '+(s.star_slots?.includes(id)?'':'future')+'\"><small>'+(i?'副星盘 '+i:'主星盘')");
s=s.replace("E(route().cfg.plan)","plan().boards.map(id=>E(boardNames[id]||id)).join(' → ')");
fs.writeFileSync(f,s);
