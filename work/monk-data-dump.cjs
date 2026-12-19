const fs=require("fs"),t=require("./attributes/parsed-tables.json"),d=require("../outputs/副本与BD数据.json");
const zh=JSON.parse(fs.readFileSync("work/extracted/lang/zh-CN.json","utf8")).src;
const tr=s=>zh[s]||s;
for(const [id,s]of Object.entries(t.sigil_data.SIGILS))if(s.cls?.includes("monk")&&s.t===3){const u=t.wiki_data.UNIQUES[s.fx.slice(2)]||{};console.log("SIGIL",id,JSON.stringify({...s,name:tr(u.name),desc:tr(u.desc),rules:u.rules,fxdata:u.fx,talents:u.talents,tok:u.tok}));}
console.log("BOARDS",Object.entries(t.star_data.BOARDS).filter(([k])=>["titan","huntress","conqueror_duelmaster","huntress_windrunner","titan_juggernaut"].includes(k)).map(([k,v])=>[k,tr(v.name)]));
console.log("MAPS");for(const s of d.stages.filter(s=>s.diff===0&&[4,7].includes(s.depth)))console.log(JSON.stringify({z:s.zone,d:s.depth,lvl:s.enemyLevels||s.lvls,m:s.mobs.filter(m=>m.kind==="final").map(m=>({id:m.id,name:m.name,n:m.count,lead:m.lead,v:m.values[1]}))}));
console.log("ELIXIRS",JSON.stringify(t.defs.ELIXIRS));
