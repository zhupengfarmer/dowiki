const fs=require('fs'),p=__dirname+'/';
let s=fs.readFileSync(p+'verify-mage-v1.6.cjs','utf8').replaceAll('mage','ranger').replaceAll('MAGE','RANGER').replaceAll('法师','游侠').replaceAll('1.6.0','1.7.0').replaceAll('v1.6','v1.7').replaceAll('length===5','length===6');
s=s.replace('length===8&&document.querySelector(".update-entry")','length===9&&document.querySelector(".update-entry")').replace("['游侠','RANGER']","['游侠','RANGER','弓箭']").replace("['monk','knight','elementalist','assassin','ranger']","['monk','knight','elementalist','assassin','mage','ranger']").replace("'guide/knight/7',...", "'guide/knight/7','guide/mage/6','guide/assassin/6',...");
const anchor="  await go('guide/ranger/4');";
const alt=["  await go('guide/ranger/5');", "  await ev('document.querySelector(\".defensive-stars\").open=true');", "  await layout('Ranger defense alternative '+width);", "  check('Alternative point order '+width,await ev('document.querySelectorAll(\".defensive-stars .point-order>div\").length===60'));"].join('\n');
s=s.replace(anchor,alt+'\n'+anchor);
fs.writeFileSync(p+'verify-ranger-v1.7.cjs',s.replaceAll('daranger','damage').replaceAll('iranger','image'));
