'use strict';
const fs=require('fs'),path=require('path');
let s=fs.readFileSync(path.join(__dirname,'release-thorns-bd.ps1'),'utf8').replaceAll('thorns-bd-20261212','derived-effects-20261212').replaceAll('1.11.2','1.11.3').replaceAll('1652','2012').replaceAll('entry-browser-validation.json','effect-browser-validation.json').replaceAll('Thorns detail page verification incomplete','Derived effect page verification incomplete');
s=s.replace("'guide/systems/version-0172/index.html'","'enemies/effect/index.html','enemies/effect/aftershock/index.html','enemies/effect/granite-burst/index.html','enemies/effect/knell-toll/index.html','enemies/effect/ascnode-as_earthshaker_3-followup-0/index.html','enemies/stat/boss_bp/index.html','enemies/stat/dodge_bp/index.html','guide/systems/version-0172/index.html'");
s=s.replace('damageContent=32554;baseline=236','damageContent=36902;baseline=7695').replace('thornsDetailBrowser=16','derivedEffectBrowser=$entries.total');
s=s.replace('$entries.total -lt 16','$entries.total -lt 700');
fs.writeFileSync(path.join(__dirname,'release-derived-effects.ps1'),s);console.log('Prepared 1.11.3 release with current verification gates');
