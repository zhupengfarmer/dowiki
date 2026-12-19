const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'..');
const old=fs.readFileSync(path.join(__dirname,'monk-tests.gd'),'utf8');
const helpers=old.slice(old.indexOf('func allocate('),old.indexOf('func route_skills('));
const snap=old.slice(old.indexOf('func snap('),old.indexOf('func campaign('));
const head=fs.readFileSync(path.join(__dirname,'monk-full-controller.gd'),'utf8');
const target=path.join(__dirname,'monk-full.gd'),content=head+'\n'+helpers+'\n'+snap;
if(!fs.existsSync(target)||fs.readFileSync(target,'utf8')!==content)fs.writeFileSync(target,content);
console.log('Built standalone full-system harness');
