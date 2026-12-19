'use strict';
const fs=require('fs');
const src=fs.readFileSync('work/knight-matrix.gd','utf8');
function func(name){const a=src.indexOf('func '+name+'(');let b=src.indexOf('\nfunc ',a+1);if(b<0)b=src.length;return src.slice(a,b);}
let gd='extends SceneTree\nconst ROOT="E:/codex/workspace/地下城"\nvar plans: Dictionary\nvar errors: Array=[]\n';
gd+=func('act')+'\n'+func('allocate')+'\n';
gd+=fs.readFileSync('work/knight-final-bench-body.gd','utf8');
fs.writeFileSync('work/knight-final-bench.gd',gd);fs.writeFileSync('work/tests/knight-runtime/final-bench.gd',gd);
