'use strict';
const fs=require('fs'),path=require('path');
let script=fs.readFileSync(path.join(__dirname,'combat-audit-test.gd'),'utf8');
script=script.replace('test_base();test_damage();','test_thorns_paths();test_base();test_damage();');
script+='\n'+fs.readFileSync(path.join(__dirname,'thorns-extra-tests.gd'),'utf8');
fs.writeFileSync(path.join(__dirname,'thorns-bd-test.gd'),script);
