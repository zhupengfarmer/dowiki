'use strict';
const fs=require('fs'),path=require('path');let code=fs.readFileSync(path.join(__dirname,'cleanup-damage.ps1'),'utf8').replaceAll('damage-scaling-20261212','game-update-20261212');
const start=code.indexOf('$relativeTargets=@('),end=code.indexOf('\n$plan=@()',start),targets=[
 'work/cache/game-update-20261212-browser','work/cache/game-update-20261212-gdre','work/tests/stats-0172','work/tests/packaged-0172','work/build/game-update-20261212',
 'work/tests/game-update-20261212/.godot','work/tests/game-update-20261212/user','work/tests/game-update-20261212/core','work/tests/game-update-20261212/game',
 'work/tests/game-update-20261212/test.gd.uid','work/tests/game-update-20261212/trade-test.gd.uid','work/tests/game-update-20261212/state-actions.json','work/tests/game-update-20261212/damage-actions.json','work/tests/game-update-20261212/selectors.json','work/tests/game-update-20261212/tables.json','work/tests/game-update-20261212/actual.json','work/tests/game-update-20261212/trade-actual.json'
];
if(start<0||end<0)throw Error('Cleanup anchor missing');code=code.slice(0,start)+'$relativeTargets=@(\n'+targets.map(t=>" '"+t+"'").join(',\n')+'\n)'+code.slice(end);fs.writeFileSync(path.join(__dirname,'cleanup-0172.ps1'),code);
