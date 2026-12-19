'use strict';
const fs=require('fs'),path=require('path');
let source=fs.readFileSync(path.join(__dirname,'verify-0172.cjs'),'utf8').replaceAll('stats-0172','combat-audit-20261212/regression-stats').replaceAll('game-update-20261212','combat-audit-20261212').replaceAll("'1.11.0'","'1.11.1'");
new Function('require','__dirname',source)(require,__dirname);
