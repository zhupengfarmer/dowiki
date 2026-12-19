'use strict';
const fs=require('fs'),path=require('path');const code=fs.readFileSync(path.join(__dirname,'run-damage-runtime.cjs'),'utf8').replaceAll('damage-scaling-20261212','game-update-20261212');new Function('require','__dirname',code)(require,__dirname);
fs.copyFileSync(path.resolve(__dirname,'../tests/game-update-20261212/tables.json'),path.resolve(__dirname,'../logs/game-update-20261212/runtime-tables.json'));
