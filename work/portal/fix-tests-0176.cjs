const fs=require('fs'),path=require('path');
const p=path.join(__dirname,'test-planner-update-0176.cjs');let s=fs.readFileSync(p,'utf8');s=s.replace("wait('window.BuildPlanner?.isReadOnly()')",`wait('window.BuildPlanner?.isReadOnly()&&!!document.getElementById("plTab-cube")')`);fs.writeFileSync(p,s);
