/* Derived effects · player-facing links */
function secondaryEffectPanel(e){
 const kindNames={full:'满层爆发',burst:'结束爆炸',pulse:'周期伤害',thorns:'附加荆棘',proc:'独立追伤',reflect:'反伤与反射',stat:'属性脉冲',thornsPulse:'主动荆棘',dotBurst:'异常引爆',execute:'处决',wither:'削减生命',recast:'追加打击',cast:'触发施放'};
 const effects=(e.secondaryEffects||[]).filter(id=>E[id]);
 const cards=ids=>'<div class="secondary-grid">'+ids.map(id=>{const f=E[id],route=f.damageScaling?.components?.[0]?.route,r=route?D.damageScaling.routes[route]:null;return '<div class="secondary-card">'+pill(id)+'<span>'+esc(kindNames[f.effectKind]||r?.name||'衍生效果')+'</span><p>'+esc(f.desc)+'</p></div>';}).join('')+'</div>';
 let html='';
 if(e.cat==='effect'){
  html+=panel('触发与后续','<div class="tag-row">'+tag(kindNames[e.effectKind]||'衍生效果')+(e.damageScaling.components[0]?.type?tag(D.damageScaling.typeNames[e.damageScaling.components[0].type]||''):'')+'</div><p class="effect-description">'+esc(e.desc)+'</p><div class="effect-steps"><div><small>起点</small>'+pill(e.effectOwner)+'</div><b>→</b><div><small>独立结算</small>'+pill(e.id)+'</div>'+(e.effectOutputs||[]).map(id=>'<b>→</b><div><small>满足条件后继续</small>'+pill(id)+'</div>').join('')+'</div>');
  const sourceGroups=new Map();for(const s of e.effectSources||[]){if(!sourceGroups.has(s.id))sourceGroups.set(s.id,new Set());sourceGroups.get(s.id).add(s.note);}
  const rows=[...sourceGroups],renderSources=list=>'<div class="effect-source-list">'+list.map(([id,notes])=>'<div>'+pill(id)+'<p>'+esc([...notes].join('；'))+'</p></div>').join('')+'</div>';
  html+=panel('触发来源与前提',renderSources(rows.slice(0,8))+(rows.length>8?'<details class="effect-more"><summary>展开其余来源 · '+(rows.length-8)+' 项</summary>'+renderSources(rows.slice(8))+'</details>':'')+'<p class="note-inline">来源可施加前置状态或提供触发规则；仍需满足每一段的层数、距离、存活、几率与冷却条件。</p>',rows.length+' 个来源');
  if(e.effectTargets?.length)html+=panel('适用的技能','<details class="effect-more"><summary>展开适用技能 · '+e.effectTargets.length+' 项</summary>'+tiles(e.effectTargets)+'</details>');
 }
 if(effects.length)html+=panel('后续衍生效果',cards(effects.slice(0,6))+(effects.length>6?'<details class="effect-more"><summary>展开其余衍生效果 · '+(effects.length-6)+' 项</summary>'+cards(effects.slice(6))+'</details>':'')+'<p class="note-inline">这些效果需要逐层满足各自前提。施加状态不等于立即满层爆发，也不代表继承原技能的全部增伤。</p>',effects.length+' 项');
 const graph=D.effectGraph?.edges||[],paths=[];
 const walk=(id,nodes,notes,depth)=>{const next=graph.filter(r=>r.from===id);for(const r of next){if(paths.length>=10)return;const target=E[r.to];if(!target)continue;const chain=[...nodes,r.to],labels=[...notes,r.note];const cycle=nodes.includes(r.to);if(target.cat==='effect'||cycle)paths.push({nodes:chain,notes:labels,cycle});if(!cycle&&depth<4&&['status','reaction','effect','skill'].includes(target.cat))walk(r.to,chain,labels,depth+1);}};
 if(effects.length||e.cat==='effect'){walk(e.id,[e.id],[],0);if(paths.length)html+=panel('二级、三级效果链','<details class="effect-more"><summary>查看触发步骤与每步条件</summary><div class="effect-chain-list">'+paths.map(p=>'<div><div class="effect-chain">'+p.nodes.map((id,i)=>(i?'<b>→</b>':'')+pill(id)).join('')+'</div><ol>'+p.notes.map(note=>'<li>'+esc(note)+'</li>').join('')+'</ol>'+(p.cycle?'<p class="note-inline">再次回到此状态时，仍须重新满足触发条件；不是无限循环。</p>':'')+'</div>').join('')+'</div></details>');}
 return html;
}
/* End derived effects */
