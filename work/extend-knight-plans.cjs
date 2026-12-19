'use strict';
const fs=require('fs'),p=JSON.parse(fs.readFileSync('work/attributes/parsed-tables.json')),f='work/knight-plans.json',plans=JSON.parse(fs.readFileSync(f));
const pref={
 titan:['0_0','0_1','1_1','1_2','2_0','4_1','5_1','6_1','7_1'],
 titan_ironhide:['0_1','1_1','1_2','2_1','3_2','4_1','0_0','1_0','0_2','2_0','3_0','3_1','4_0','4_2'],
 titan_juggernaut:['0_1','0_0','1_1','1_0','2_0','2_2','3_2','4_1'],
 artificer_siegewright:['0_1','0_0','1_1','1_0','2_1','3_1','3_2','4_1'],
 huntress_windrunner:['0_1','0_0','1_1','1_0','2_1','3_1','3_2','4_1']
};
function order(b,n){let ranks={},out=[],ids=[...new Set([...(pref[b]||[]).map(x=>'st_'+b+'_'+x),...p.star_data.BOARDS[b].nodes])];for(let i=0;i<n;i++){let id=ids.find(id=>i>=p.kit_data.TALENTS[id].req&&(ranks[id]||0)<p.kit_data.TALENTS[id].max);if(!id)throw Error(b+i);ranks[id]=(ranks[id]||0)+1;out.push(id);}return out;}
const defs={
 titan_ward:{boards:['titan','titan_ironhide','titan_juggernaut','artificer_siegewright'],specials:['sp_titan_0','sp_titan_ironhide_2','sp_titan_juggernaut_0','sp_titan_3']},
 titan_siege_ward:{boards:['titan','artificer_siegewright','titan_ironhide','huntress_windrunner'],specials:['sp_titan_0','sp_artificer_siegewright_1','sp_titan_ironhide_2','sp_titan_3']}
};
for(const [id,d]of Object.entries(defs)){const pool=d.boards.map((b,i)=>order(b,i?15:30));d.order=[...pool[0].slice(0,15),...pool[1],...pool[2],...pool[0].slice(15),...pool[3].slice(0,10)];plans.plans[id]=d;}
fs.writeFileSync(f,JSON.stringify(plans,null,2));console.log(JSON.stringify({plans:Object.keys(plans.plans)}));
