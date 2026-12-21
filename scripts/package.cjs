'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),zlib=require('node:zlib'),{execFileSync}=require('node:child_process');
const {setup}=require('./env.cjs'),root=setup();require('./verify.cjs')();
const version=require('../package.json').version,stage=path.join(root,'work/build/git-package-'+version),archive=path.join(root,'outputs/dowiki-v'+version+'-full.tar.gz');
if(fs.existsSync(stage)||fs.existsSync(archive))throw Error('Build output already exists; preserve or explicitly remove it before rebuilding');
const files=[];
function copy(src,rel){const target=path.join(stage,rel);fs.mkdirSync(path.dirname(target),{recursive:true});fs.copyFileSync(src,target);files.push(rel);}
try{
 for(const rel of fs.readdirSync(path.join(root,'outputs/攻略站'),{recursive:true})){
  const source=path.join(root,'outputs/攻略站',rel);if(!fs.statSync(source).isFile()||/\.(?:gz|br)$/.test(rel))continue;copy(source,path.join('public',rel));
  if(/\.(?:js|css|json)$/.test(rel)){const bytes=fs.readFileSync(source);if(bytes.length>=1024){const target=path.join(stage,'public',rel);fs.writeFileSync(target+'.gz',zlib.gzipSync(bytes,{level:9}));fs.writeFileSync(target+'.br',zlib.brotliCompressSync(bytes,{params:{[zlib.constants.BROTLI_PARAM_QUALITY]:6}}));files.push(path.join('public',rel)+'.gz',path.join('public',rel)+'.br');}}
 }
 for(const name of ['server.cjs','package.json','planner-service.cjs','planner-gallery-service.cjs','live-room-service.cjs'])copy(path.join(root,'outputs/攻略站统计服务',name),name);
 const engine=path.join(root,'work/deps/planner-engine'),proof=JSON.parse(fs.readFileSync(path.join(engine,'provenance.json'))),vector='check-update-'+proof.gameVersion.split('.').at(-1).padStart(4,'0')+'.json';
 if(!fs.existsSync(path.join(engine,vector)))throw Error('Missing current engine validation vectors: '+vector);
 for(const name of ['project.godot','worker.gd','worker.gd.uid','provenance.json',...new Set(['check-update-0180.json',vector])])copy(path.join(engine,name),path.join('planner-engine',name));
 for(const dir of ['core','game'])for(const name of fs.readdirSync(path.join(engine,dir)).filter(n=>/\.(gd|uid)$/.test(n)))copy(path.join(engine,dir,name),path.join('planner-engine',dir,name));
 const cache=path.join(engine,'.godot/global_script_class_cache.cfg');if(fs.existsSync(cache))copy(cache,'planner-engine/.godot/global_script_class_cache.cfg');
 const commit=execFileSync('git',['rev-parse','HEAD'],{cwd:root,encoding:'utf8',windowsHide:true}).trim();
 const manifest={siteVersion:version,gameVersion:require('../work/portal/updates.json')[0].gameVersion,sourceCommit:commit,fullPackage:true,runtimeIncluded:false,files:files.map(rel=>{const b=fs.readFileSync(path.join(stage,rel));return{path:rel.replaceAll('\\','/'),bytes:b.length,sha256:crypto.createHash('sha256').update(b).digest('hex')};})};
 fs.writeFileSync(path.join(stage,'source-manifest.json'),JSON.stringify(manifest,null,2));
 execFileSync('tar',['-czf',archive,'-C',stage,'.'],{cwd:root,windowsHide:true,timeout:180000});
 fs.writeFileSync(archive+'.sha256',crypto.createHash('sha256').update(fs.readFileSync(archive)).digest('hex')+'  '+path.basename(archive)+'\n');console.log('Full deployment package: '+archive+'; Godot runtime must be installed separately.');
}finally{
 if(fs.existsSync(stage)){const physical=fs.realpathSync(stage),allowed=fs.realpathSync(path.join(root,'work/build'));if(!physical.startsWith(allowed+path.sep))throw Error('Unsafe cleanup target');fs.rmSync(physical,{recursive:true});}
}
