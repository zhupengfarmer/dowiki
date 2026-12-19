const fs=require("fs");
const s=fs.readFileSync("outputs/recovered/core/sim.gd","utf8").split(/\r?\n/);
for(let i=0;i<s.length;i++)if(/^\t\t"(equip|adv|potion|pot|rerun|zone|diff|sell|salvage)/.test(s[i]))console.log(i+1,s.slice(i,i+17).join("\n"));
console.log(fs.readdirSync("outputs/recovered/core"));
