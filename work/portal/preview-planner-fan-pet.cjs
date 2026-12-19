'use strict';
const path=require('path'),{createWikiServer}=require('./stats-server.cjs');const root=path.resolve(__dirname,'../..');
const server=createWikiServer({root:path.join(root,'outputs/攻略站'),dataDir:path.join(root,'work/tests/planner-fan-pet-data'),planner:{engine:path.join(root,'work/deps/planner-engine'),bin:path.join(root,'work/deps/godot-4.6.2/Godot_v4.6.2-stable_win64_console.exe'),core:path.join(root,'work/portal/planner-core.js'),runtime:path.join(root,'work/tests/planner-fan-pet-runtime')}});server.listen(4185,'127.0.0.1',()=>console.log('Planner preview: 4185'));for(const signal of ['SIGINT','SIGTERM'])process.once(signal,()=>server.close());

