'use strict';
const fs=require('fs'),path=require('path'),root=path.resolve(__dirname,'../..');
const code=fs.readFileSync(path.join(__dirname,'inspect-installed-update.cjs'),'utf8').replaceAll('game-update-20261211','game-update-20261212');
new Function('require','__dirname',code)(require,__dirname);
