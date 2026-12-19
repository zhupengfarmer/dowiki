function calculateDefenseDamage(input){
 const integer=(value,min,max)=>Math.max(min,Math.min(max,Math.trunc(Number(value)||0)));
 const raw=integer(input.rawDamage,0,1e12),defense=integer(input.defense,0,1e12),level=integer(input.attackerLevel,1,10000),resistanceBp=integer(input.resistanceBp,0,7000),generalDrBp=integer(input.generalDrBp,0,6500),preBp=input.preBp===undefined?10000:integer(input.preBp,1,10000);
 const unit=10000n,def=BigInt(defense),reductionBp=Number(def*unit/(def+50n*BigInt(level)));
 const afterDefense=Number(BigInt(raw)*(unit-BigInt(reductionBp))/unit);
 const afterResistance=Number(BigInt(afterDefense)*(unit-BigInt(resistanceBp))/unit);
 const afterGeneral=Number(BigInt(afterResistance)*(unit-BigInt(generalDrBp))/unit);
 const remainingBp=Number(BigInt(preBp)*(unit-BigInt(reductionBp))/unit*(unit-BigInt(resistanceBp))/unit*(unit-BigInt(generalDrBp))/unit);
 const adjustedBp=remainingBp>=1500?remainingBp:700+Math.floor(800*remainingBp/1500);
 const reconstructedRaw=BigInt(raw)*unit/BigInt(preBp);
 const damage=Math.max(1,afterGeneral,remainingBp<1500?Number(reconstructedRaw*BigInt(adjustedBp)/unit):0);
 return {rawDamage:raw,defense,attackerLevel:level,reductionBp,resistanceBp,generalDrBp,preBp,remainingBp,adjustedBp,afterDefense,afterResistance,afterGeneral,damage};
}
function defenseResultHtml(value){
 return '<span class="eyebrow">DAMAGE BEFORE SHIELD</span><div class="tool-big" id="defenseDamage">'+n(value.damage)+'</div><p>本段防御结算后伤害 · 护盾吸收前</p><div class="facts-grid">'+statTag('护甲／魔抗减伤',(value.reductionBp/100).toFixed(2)+'%')+statTag('衰减后保留比例',(value.adjustedBp/100).toFixed(2)+'%')+'</div><div class="facts-grid defense-stages">'+statTag('① 护甲／魔抗后',n(value.afterDefense))+statTag('② 对应抗性后',n(value.afterResistance))+statTag('③ 一般减伤后',n(value.afterGeneral))+statTag('④ 高额减伤衰减后',n(value.damage))+'</div><div class="note-inline">抗性上限 70%，一般减伤上限 65%。综合保留比例低于 15% 时，改为 7%＋8%×原保留比例÷15%。按游戏万分比逐层取整；护盾、无敌、单击封顶与保命效果另计。</div>';
}
