'use strict';
const fs=require('fs'),path=require('path');
const dir=__dirname,task='derived-effects-20261212';
let script=fs.readFileSync(path.join(dir,'thorns-bd-test.gd'),'utf8').replace('test_thorns_paths();test_base();','test_derived_effects();test_thorns_paths();test_base();');script+='\n'+fs.readFileSync(path.join(dir,'derived-effects-extra-tests.gd'),'utf8');fs.writeFileSync(path.join(dir,'derived-effects-test.gd'),script);
for(const [src,dest]of [['prepare-thorns-runtime.cjs','prepare-derived-runtime.cjs'],['run-thorns-runtime.cjs','run-derived-runtime.cjs'],['verify-thorns-browser.cjs','verify-derived-combat.cjs'],['verify-thorns-regression.cjs','verify-derived-regression.cjs'],['test-thorns-stats.cjs','test-derived-stats.cjs'],['test-packaged-thorns.cjs','test-packaged-derived.cjs']]){
 let s=fs.readFileSync(path.join(dir,src),'utf8').replaceAll('thorns-bd-20261212',task).replaceAll('1.11.2','1.11.3');
 if(src==='prepare-thorns-runtime.cjs')s=s.replace('thorns-bd-test.gd','derived-effects-test.gd');
 fs.writeFileSync(path.join(dir,dest),s);
}
let cleanup=fs.readFileSync(path.join(dir,'cleanup-thorns-bd.ps1'),'utf8').replaceAll('thorns-bd-20261212',task).replace(" 'work/tmp/game-windows-read.cs',",'');
cleanup=cleanup.replace('$relativeTargets=@(',"$relativeTargets=@(\n 'work/cache/derived-effects-20261212-effect-browser',\n 'work/tests/derived-effects-20261212/effect-browser-stats',");fs.writeFileSync(path.join(dir,'cleanup-derived-effects.ps1'),cleanup);
console.log('Prepared isolated original-function and desktop regression suites');
