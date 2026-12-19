const fs=require('fs'),p='work/portal/planner.js';let s=fs.readFileSync(p,'utf8');const pairs=[
["每个技能可选择一个元素变体和一个辅助；绝技不能重复。","每个技能可选择一个元素变体和一个辅助；两个绝技栏可装备同源的不同元素变体，同一具体技能不能重复。"],
["Choose one variant and one support per skill; Arts cannot be duplicated.","Choose one variant and one support per skill. Both Art slots can use different variants of the same skill; the exact same skill cannot be equipped twice."],
["variants=b?Object.values(d.skills).filter(x=>x.src===b.id):[]","variants=b?C.availableVariants(d,s,i,b.id):[]"],
["x.id===x.src&&x.kind===C.kinds[i]&&x.lvl<=s.l&&x.wt.includes(weapon())&&!s.sk.some((k,j)=>j!==i&&k?.id===x.id)","x.id===x.src&&C.availableVariants(d,s,i,x.id).length>0"],
["if(picker.type==='skill')s.sk[picker.index]={id,v:id,s:''};","if(picker.type==='skill'){const chosen=C.availableVariants(d,s,picker.index,id)[0];if(!chosen)return;s.sk[picker.index]={id,v:chosen.id,s:''};}"],
["if(key==='variant'&&s.sk[arg])s.sk[arg].v=value;","if(key==='variant'&&s.sk[arg]){if(!C.canEquipSkill(d,s,+arg,value)){message=L('同一具体技能不能重复装备，请选择其他元素变体。','The exact same skill is already equipped. Choose another variant.');render();return;}s.sk[arg].v=value;}"]
];for(const [a,b]of pairs){if(!s.includes(a))throw Error('Missing '+a);s=s.replace(a,b);}new(require('vm').Script)(s);fs.writeFileSync(p,s);for(const n of ['planner.js','planner-core.js'])fs.copyFileSync('work/portal/'+n,'outputs/攻略站/'+n);
