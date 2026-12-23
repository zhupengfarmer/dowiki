'use strict';
const fs=require('node:fs');require('./env.cjs').setup();
let s=fs.readFileSync('work/portal/export-monsters-0181.cjs','utf8').replaceAll('0181','0182').replaceAll('0.53.181','0.53.182').replaceAll('game-update-current','game-update-20261223').replace('length!==6000','length!==12000');
fs.writeFileSync('work/portal/export-monsters-0182.cjs',s);
s=fs.readFileSync('work/portal/monster-atlas-export-0181.gd','utf8')
.replace('5000,5500,6000]:','5000,5500,6000,6001,6500,7000,8500,10000,11000,12000]:')
.replace('[4000,4001,6000]:','[4000,4001,6000,6001,12000]:')
.replace('EndlessData.MAX,6000','EndlessData.MAX,12000')
.replace('all 6000 endless layers present','all 12000 endless layers present')
.replace('atlas.endless.size(),6000','atlas.endless.size(),12000')
.replace('["stk","ssh"','["sm","sl","sv","stk","ssh"')
.replace('["mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","boss","mini","elite"]','["sm","sl","sv","mhp","dmg","dmin","dmax","xp","armor","mres","aspd","mvp","crit","critdmg","dodge","size","boss","mini","elite"]')
.replace('var out:Dictionary={"layer":layer','var out:Dictionary={"abyssMods":EndlessData.abyss_mods(layer),"shieldBase":EndlessData.shield_layers(layer,"normal"),"layer":layer');
fs.writeFileSync('work/portal/monster-atlas-export-0182.gd',s);
