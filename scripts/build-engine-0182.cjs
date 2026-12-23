'use strict';
// Keep the existing observation instrumentation, including shield early returns.
const fs=require('node:fs'),path=require('node:path'),Module=require('node:module');const root=require('./env.cjs').setup(),file=path.join(root,'work/portal/build-planner-engine.cjs');
let s=fs.readFileSync(file,'utf8').replaceAll('game-update-current','game-update-20261223').replaceAll('0.53.181','0.53.182');
// The existing logger belongs at the common damage entry, before either shield path.
const start=s.indexOf("replace('\\treturn d\\n"),end=s.indexOf('// Include native map-trait',start);if(start<0||end<0)throw Error('Logger anchors');
const block=s.slice(start,end),templateStart=block.indexOf('`'),templateEnd=block.lastIndexOf('`');let logger=block.slice(templateStart+1,templateEnd);
logger=logger.replace('static var det_hits:', '');
const wrapped="replace('func _enemy_take(e: Dictionary, d: int, type: String) -> int:', `func _enemy_take(e: Dictionary, d: int, type: String) -> int:\n\\tvar out_damage: int = _qa_enemy_take(e, d, type)\n\\t_qa_record(e, out_damage, type)\n\\treturn out_damage\n\nfunc _qa_enemy_take(e: Dictionary, d: int, type: String) -> int:`);\nsim += `\\nfunc _qa_record(e: Dictionary, d: int, type: String) -> int:\\n"+logger+"`;\n";
s=s.slice(0,start)+wrapped+s.slice(end);
const m=new Module(file,module);m.filename=file;m.paths=Module._nodeModulePaths(path.dirname(file));m._compile(s,file);
