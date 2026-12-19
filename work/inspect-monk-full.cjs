const fs=require('fs'),path=require('path');
for(const route of process.argv.slice(2).length?process.argv.slice(2):['fist','rising','hurl']) {
 const file=path.join(__dirname,'../outputs/武僧全系统-'+route+'-1103.json');
 if(!fs.existsSync(file))continue;
 const d=JSON.parse(fs.readFileSync(file,'utf8')),s=d.final;
 console.log(route,JSON.stringify({status:d.status,level:s.level,hours:s.seconds/3600,kills:s.kills,deaths:s.deaths,ops:s.ops,mats:s.mats,pet:s.minion,minions:s.minions,bless:s.bless.map(x=>x?.bl),eq:Object.fromEntries(Object.entries(s.equipment).map(([k,v])=>[k,{lv:v.ilvl,kon:v.kon,bsg:v.bsg,up:v.up}])),supports:s.skill_configuration.map(x=>x.s),inv:s.inventory.length,errors:d.errors}));
}
