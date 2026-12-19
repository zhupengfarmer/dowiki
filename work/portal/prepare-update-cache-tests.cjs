'use strict';
const fs=require('fs'),path=require('path'),vm=require('vm');
const root=path.resolve(__dirname,'../..'),out=path.join(root,'work/tests/update-0171-cache');fs.mkdirSync(out,{recursive:true});
const P=require('../attributes/parsed-tables.json'),box={window:{}};vm.runInNewContext(fs.readFileSync(path.join(root,'outputs/攻略站/data.js'),'utf8'),box);const D=box.window.WIKI_DATA;
function fn(src,name){const at=src.indexOf('func '+name+'(');if(at<0)throw Error(name);const end=src.indexOf('\nfunc ',at+5);return src.slice(at,end<0?undefined:end).trim()+'\n';}
const pre='extends RefCounted\nconst Defs=preload("res://defs.gd")\nconst KitData=preload("res://kit.gd")\nvar st: Dictionary={}\nvar tl: Dictionary={}\nvar bok: Dictionary={}\nvar _bok_key: String=""\nvar active: Array=[]\nstatic var _cache_mx=Mutex.new()\nstatic var _bok_cache: Dictionary={}\nfunc asc_active()->Array:\n\treturn active\n';
for(const [name,file]of [['old',fs.existsSync(path.join(root,'work/reproduction/baseline-0.53.170/outputs/recovered/core/sim.gd'))?'work/reproduction/baseline-0.53.170/outputs/recovered/core/sim.gd':'outputs/recovered/core/sim.gd'],['new','work/reproduction/game-update-0171/core/sim.gd']]){const src=fs.readFileSync(path.join(root,file),'utf8');fs.writeFileSync(path.join(out,name+'.gd'),pre+fn(src,'_kit_scan')+(name==='new'?fn(src,'_bok_build'):''));}
fs.writeFileSync(path.join(out,'defs.gd'),'extends RefCounted\nstatic var TALENTS: Dictionary={}\nstatic var ABILITIES: Dictionary={}\nstatic var BUFFS: Dictionary={}\n');fs.writeFileSync(path.join(out,'kit.gd'),'extends RefCounted\nstatic var CLASS_KIT: Dictionary={}\n');
const cases=[];
for(const cls of Object.keys(D.guides))for(const p of D.guides[cls].phases){const nodes=Object.fromEntries(p.nodes.map(n=>[n.id.split(':')[1],n.rank]));for(const id of p.ascNodes)nodes[id.split(':')[1]]=1;cases.push({hero:{cls,sk:nodes,ab:{slots:p.skills.map(s=>s?s.id.split(':')[1]:'')}},active:p.ascNodes.map(id=>id.split(':')[1]),tl:{}});}
for(const [id,s]of Object.entries(P.skill_data.SKILLS))cases.push({hero:{cls:s.cls||'monk',sk:{},ab:{slots:[id]}},active:[],tl:{}});
for(const [id,t]of Object.entries(P.kit_data.TALENTS))cases.push({hero:{cls:t.cls==='*'?'monk':t.cls,sk:{[id]:1},ab:{slots:[]}},active:[],tl:{}});
for(const [id,d]of Object.entries(P.wiki_data.UNIQUES))cases.push({hero:{cls:d.cls||'knight',sk:{},ab:{slots:[]}},active:[],tl:{['u:'+id]:[d]}});
fs.writeFileSync(path.join(out,'data.json'),JSON.stringify({talents:P.kit_data.TALENTS,abilities:P.skill_data.SKILLS,buffs:P.kit_data.BUFFS,kit:P.kit_data.CLASS_KIT,cases}));
fs.writeFileSync(path.join(out,'project.godot'),'config_version=5\n[application]\nconfig/name="0.53.171 buff cache regression"\n');
fs.writeFileSync(path.join(out,'test.gd'),[
'extends SceneTree',
'const Old=preload("res://old.gd")','const New=preload("res://new.gd")','const Defs=preload("res://defs.gd")','const Kit=preload("res://kit.gd")',
'var checks=0','var failures=[]',
'func check(label:String,ok:bool):',' checks+=1',' if not ok: failures.append(label)',
'func _initialize():',
' var d:Dictionary=JSON.parse_string(FileAccess.get_file_as_string("res://data.json"))',
' Defs.TALENTS=d.talents; Defs.ABILITIES=d.abilities; Defs.BUFFS=d.buffs; Kit.CLASS_KIT=d.kit',
' for i in d.cases.size():','  var c:Dictionary=d.cases[i]','  var a=Old.new();var b=New.new()',
'  a.st={"hero":c.hero.duplicate(true)};b.st=a.st.duplicate(true);a.tl=c.tl.duplicate(true);b.tl=c.tl.duplicate(true);a.active=c.active;b.active=c.active',
'  a._kit_scan();b._kit_scan()','  check("cold %d"%i,a.bok==b.bok)',
'  var warm=New.new();warm.st=a.st.duplicate(true);warm.tl=c.tl.duplicate(true);warm.active=c.active;warm._kit_scan()',
'  check("warm %d"%i,warm.bok==a.bok)','  b.bok["__mutated"]=true',
'  var copy=New.new();copy.st=a.st.duplicate(true);copy.tl=c.tl.duplicate(true);copy.active=c.active;copy._kit_scan()',
'  check("copy isolation %d"%i,copy.bok==a.bok)',
' var ids:Array=Defs.BUFFS.keys()',
' var changed=New.new();changed.st={"hero":{"cls":"knight","sk":{},"ab":{"slots":[]}}};changed.tl={"u:test":[{"buff":ids[0]}]};changed._kit_scan()',
' var key=changed._bok_key',' changed.tl["u:test"][0]={"buff":ids[1]};changed._kit_scan()',
' check("same source content invalidates key",key!=changed._bok_key)',
' var fresh=New.new();fresh.st=changed.st.duplicate(true);fresh.tl=changed.tl.duplicate(true);fresh._kit_scan()',
' check("mutated source equals fresh",fresh.bok==changed.bok)',
' New._bok_cache.clear()',' for i in 2050: New._bok_cache[str(i)]={}',
' fresh._bok_key="";fresh._kit_scan()',' check("cache limit clears",New._bok_cache.size()==1)',
' var record={"total":checks,"passed":checks-failures.size(),"failures":failures,"cases":d.cases.size(),"scope":"Extracted original buff scan functions; no full-run time estimate"}',
' var f=FileAccess.open('+JSON.stringify(path.join(root,'work/logs/game-update-20261211/buff-cache-validation.json').replaceAll('\\','/'))+',FileAccess.WRITE);f.store_string(JSON.stringify(record,"  "));f.close()',
' print(JSON.stringify(record));quit(0 if failures.is_empty() else 1)'
].join('\n').replaceAll('\\n','\n'));
// Write real newlines in the generated GDScript files.
for(const name of ['old.gd','new.gd','defs.gd','kit.gd','project.godot']){const f=path.join(out,name);fs.writeFileSync(f,fs.readFileSync(f,'utf8').replaceAll('\\n','\n').replaceAll('\\t','\t'));}
console.log(JSON.stringify({cases:cases.length,out}));
