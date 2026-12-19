const fs=require("fs"),t=require("./attributes/parsed-tables.json");
const zh=JSON.parse(fs.readFileSync("work/extracted/lang/zh-CN.json","utf8")).src;
for(const [id,m]of Object.entries(t.desk_data.MOBS))if(m.lead)console.log(id,JSON.stringify(m));
console.log("DESK",Object.keys(t.desk_data));
for(const [id,v]of Object.entries(t.desk_data.EABIL))console.log("ABILITY",id,JSON.stringify(v));
