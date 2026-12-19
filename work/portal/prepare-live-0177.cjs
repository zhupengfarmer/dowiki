const fs=require('fs'),path=require('path');
let s=fs.readFileSync(path.join(__dirname,'test-live-bootstrap-1192.cjs'),'utf8').replaceAll('bootstrap-1191','game-update-20261215').replaceAll('1.19.2','1.20.0').replace("['','enemies/stat/mcr_bp','guide/systems/combat','planner']","['','guide/systems/cube','guide/systems/version-0177','planner']");
fs.writeFileSync(path.join(__dirname,'test-live-update-0177.cjs'),s);
