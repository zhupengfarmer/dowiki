"use strict";
const fs=require("fs"),path=require("path"),assert=require("assert");
const root=path.resolve(__dirname,"..");
assert(fs.realpathSync(root).split(path.sep).slice(0,2).join("/").toLowerCase()==="e:/codex");
const t=JSON.parse(fs.readFileSync(path.join(root,"work/attributes/parsed-tables.json"),"utf8"));
const zh=JSON.parse(fs.readFileSync(path.join(root,"work/extracted/lang/zh-CN.json"),"utf8")).src;
const T=t.kit_data.TALENTS;
const priorities={
 titan:["0_0","1_1","0_1","1_2","2_0","4_1","5_1","6_1","7_1","0_2","2_1","2_2","3_0","4_2","5_2","6_0","3_2","4_0","5_0","6_2","7_2","7_0","3_1","1_0"],
 huntress:["0_1","0_0","1_1","1_2","2_1","3_1","3_0","4_1","5_1","6_1","7_1","0_2","1_0","2_0","2_2","3_2","4_0","4_2","5_0","5_2","6_0","6_2","7_0","7_2"],
 conqueror_duelmaster:["0_1","0_0","1_1","1_0","2_1","3_1","3_0","4_1","0_2","1_2","2_0","2_2","3_2","4_0","4_2"],
 huntress_windrunner:["0_1","0_0","1_1","1_0","2_1","3_1","3_2","4_1","0_2","1_2","2_2","3_0","4_0","2_0","4_2"],
 titan_juggernaut:["0_1","0_0","1_1","1_0","2_0","2_2","3_2","4_1","0_2","3_1","1_2","2_1","3_0","4_0","4_2"]
};
function boardOrder(board,n){const out=[],r={};for(let i=0;i<n;i++){const id=priorities[board].map(x=>"st_"+board+"_"+x).find(id=>T[id]&&i>=T[id].req&&(r[id]||0)<T[id].max);assert(id,board+" "+i);r[id]=(r[id]||0)+1;out.push(id);}return out;}
function plan(main){const pools={};for(const b of [main,"conqueror_duelmaster","huntress_windrunner","titan_juggernaut"])pools[b]=boardOrder(b,b===main?30:b==="titan_juggernaut"?10:15);const order=[...pools[main].slice(0,15),...pools.conqueror_duelmaster,...pools.huntress_windrunner,...pools[main].slice(15),...pools.titan_juggernaut];assert.equal(order.length,70);return {main,boards:[main,"conqueror_duelmaster","huntress_windrunner","titan_juggernaut"],order,specials:main==="titan"?["sp_titan_0","sp_conqueror_duelmaster_2","sp_huntress_windrunner_1","sp_titan_3"]:["sp_huntress_2","sp_conqueror_duelmaster_2","sp_huntress_windrunner_1","sp_huntress_1"]};}
const result={plans:{titan:plan("titan"),huntress:plan("huntress")},asc:{stonefist:[1,3,6,7,2],earthshaker:[1,3,5,8,2],stoneguard:[1,4,5,7,2]},names:{}};
for(const [id,v]of Object.entries(T))result.names[id]=zh[v.name]||v.name;
fs.writeFileSync(path.join(root,"work/monk-plans.json"),JSON.stringify(result,null,2));
console.log(JSON.stringify({planPoints:70,plans:Object.keys(result.plans),asc:result.asc}));
