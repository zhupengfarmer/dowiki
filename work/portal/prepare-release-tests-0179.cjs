'use strict';
const fs=require('fs'),path=require('path');
for(const name of ['finalize','test-bootstrap','test-bootstrap-sweep','test-live-update']){let s=fs.readFileSync(path.join(__dirname,name+'-0178.cjs'),'utf8').replaceAll('game-update-20261215b','game-update-20261217').replaceAll('1.21.0','1.22.0').replaceAll('0178','0179');fs.writeFileSync(path.join(__dirname,name+'-0179.cjs'),s);}
console.log('Prepared release finalization, bootstrap and browser checks');
