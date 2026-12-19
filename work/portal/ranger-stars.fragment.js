function rangerDefensiveStars(s){
 const a=s.defensiveStars;if(!a)return '';
 return panel('承伤不足时的备用点序','<details class="tree-details defensive-stars"><summary>展开本阶段防护盘完整点序 <span>＋</span></summary><p class="note-inline">先检查药水、生命、回复与对应抗性。仍不能稳定清完整图时，再按此点序重排；生存够用继续主线盘。备用盘会替换原盘效果，不与主线叠加。</p><h3>主盘 → 副盘</h3>'+tiles(a.boards.map(id=>'board:'+id))+'<h3>特殊节点顺序</h3>'+tiles(a.specials)+'<h3>完整普通点顺序</h3><div class="point-order">'+a.pointOrder.map(x=>'<div><b>'+x.level+' 级</b>'+pill(x.id,'',x.rank)+'<small>'+esc(E['board:'+E[x.id].board].name)+'</small></div>').join('')+'</div></details>');
}
