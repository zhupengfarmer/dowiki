'use strict';
const fs=require('fs'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),research=fs.realpathSync('E:/codex/Projects/dungekon-elementalist-guide');
const targets=[path.join(root,'work/cache/portal-combat-browser'),path.join(research,'work/tests/combat-bytecode'),path.join(research,'work/tests/runtime/combat-probe.gd'),path.join(research,'work/tmp/stop-prism-1103')];
const records=[],skipped=[],directories=[];
function audit(file){if(!fs.existsSync(file))return;const st=fs.lstatSync(file);if(st.isSymbolicLink()){skipped.push({file,reason:'link preserved'});return;}const real=fs.realpathSync(file);if(![root,research].some(r=>real.startsWith(r+path.sep)))throw Error('Unsafe cleanup '+real);if(st.isDirectory()){for(const n of fs.readdirSync(file))audit(path.join(file,n));directories.push(file);}else if(st.isFile())records.push({file,bytes:st.size});}
targets.forEach(audit);fs.writeFileSync(path.join(root,'work/logs/portal-combat-cleanup-plan.json'),JSON.stringify({targets,records,skipped},null,2));
let removed=0,bytes=0;for(const r of records)try{fs.unlinkSync(r.file);removed++;bytes+=r.bytes;}catch(e){skipped.push({file:r.file,reason:e.code});}
for(const dir of directories)try{if(fs.readdirSync(dir).length===0)fs.rmdirSync(dir);}catch(e){skipped.push({file:dir,reason:e.code});}
const result={date:'2026-12-11',removed,bytes,skipped,preserved:['source and test scripts','verification records','versioned deliverables','elementalist research runtime and checkpoint for continued build comparison']};fs.writeFileSync(path.join(root,'work/logs/portal-combat-cleanup-result.json'),JSON.stringify(result,null,2));console.log(JSON.stringify(result));
