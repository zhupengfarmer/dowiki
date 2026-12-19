'use strict';
const path=require('node:path'),{spawnSync}=require('node:child_process'),{setup}=require('./env.cjs'),root=setup();
const bin=process.env.PLANNER_GODOT;if(!bin)throw Error('Set PLANNER_GODOT to your installed Godot 4.6.2 executable');
const engine=path.join(root,'work/deps/planner-engine');
const result=spawnSync(bin,['--headless','--editor','--import','--path',engine,'--log-file',path.join(root,'work/logs/engine-import.log')],{stdio:'inherit',windowsHide:true,timeout:120000,env:{...process.env,APPDATA:path.join(root,'work/cache/godot-import'),LOCALAPPDATA:path.join(root,'work/cache/godot-import'),XDG_DATA_HOME:path.join(root,'work/cache/godot-import'),XDG_CACHE_HOME:path.join(root,'work/cache/godot-import')}});
if(result.error)throw result.error;process.exitCode=result.status||0;
