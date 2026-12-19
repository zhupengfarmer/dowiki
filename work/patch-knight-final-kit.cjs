'use strict';
const fs=require('fs'),f='outputs/骑士图片攻略/guide.js';let s=fs.readFileSync(f,'utf8');
if(!s.includes('function matureKit()')){
 const at=s.indexOf('function build()');
 s=s.slice(0,at)+"function matureKit(){let r=route(),s=r.final;if(state.stage!==6||s.level<70)return '';return panel('08','70级后的实际推进配装','<div data-final-snapshot>'+note('此处为后续难度的当前实物：'+['普通','黄昏','血月'][s.difficulty||0]+' '+s.zone+'-'+s.depth+'，累计 '+N(s.seconds/3600)+'模拟小时。与初到70级快照分开显示；未完成的难度不算通关。')+skillSlots(s)+trees(s)+equip(s)+systems(s)+resourceStrip(s)+'</div>');}\n"+s.slice(at);
 const needle="+note('新解锁只表示可选择。最终路线由清图、Boss、生存及资源测试决定。'));";
 if(!s.includes(needle))throw Error('Build end');
 s=s.replace(needle,needle.slice(0,-1)+'+matureKit();');
}
s=s.replace("plan().boards.map((id,i)=>'<div class=\"board-card", "D.plans[s.configuration?.plan||route().cfg.plan].boards.map((id,i)=>'<div class=\"board-card");
s=s.replace('function detail(id,slot){','function detail(id,slot,final=false){').replace('if(!o)return;let s=snap(),e=','if(!o)return;let s=final?route().final:snap(),e=');
s=s.replace('detail(b.dataset.object,b.dataset.equip);','detail(b.dataset.object,b.dataset.equip,!!b.closest("[data-final-snapshot]"));');
fs.writeFileSync(f,s);
