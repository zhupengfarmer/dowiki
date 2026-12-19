'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'../..'),task='monster-atlas-20261212';
let gd=fs.readFileSync(path.join(__dirname,'derived-effects-test.gd'),'utf8').replace('var passed:int=0;var failed:Array=[]','export_monster_atlas()\n\tvar passed:int=0;var failed:Array=[]');
gd+='\n'+fs.readFileSync(path.join(__dirname,'monster-atlas-export.gd'),'utf8');fs.writeFileSync(path.join(__dirname,'monster-atlas-test.gd'),gd);
for(const [src,dest]of [['prepare-derived-runtime.cjs','prepare-monster-runtime.cjs'],['run-derived-runtime.cjs','run-monster-runtime.cjs'],['verify-derived-combat.cjs','verify-monster-combat.cjs'],['verify-derived-regression.cjs','verify-monster-regression.cjs'],['test-derived-stats.cjs','test-monster-stats.cjs']]){
 let s=fs.readFileSync(path.join(__dirname,src),'utf8').replaceAll('derived-effects-20261212',task).replaceAll('1.11.3','1.11.4');
 if(src==='prepare-derived-runtime.cjs')s=s.replaceAll('derived-effects-test.gd','monster-atlas-test.gd');
 if(src==='run-derived-runtime.cjs')s=s.replace('console.log(JSON.stringify({passed:',"fs.copyFileSync(path.join(fixture,'monster-atlas.json'),path.join(logs,'monster-atlas.json'));console.log(JSON.stringify({passed:");
 fs.writeFileSync(path.join(__dirname,dest),s);
}
console.log('Prepared monster export and isolated validation');
