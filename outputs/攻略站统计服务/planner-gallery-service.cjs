'use strict';
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto'),zlib=require('node:zlib'),{DatabaseSync}=require('node:sqlite');
function createBuildGallery({root,dataDir,clientIP,secret,now=()=>Date.now()}){
 const C=require(path.join(root,'planner-core.js')),d=JSON.parse(fs.readFileSync(path.join(root,'planner-data.zh-CN.json'))),classes=new Set(d.classes.map(c=>c.id));
 const db=new DatabaseSync(path.join(dataDir,'builds.sqlite'));
 db.exec('PRAGMA journal_mode=WAL; PRAGMA synchronous=FULL; CREATE TABLE IF NOT EXISTS builds (id TEXT PRIMARY KEY, name TEXT NOT NULL, class_id TEXT NOT NULL, level INTEGER NOT NULL, game_version TEXT NOT NULL, code TEXT NOT NULL, summary TEXT NOT NULL, owner_hash TEXT NOT NULL, fingerprint TEXT NOT NULL, created_at INTEGER NOT NULL, UNIQUE(owner_hash,fingerprint)); CREATE INDEX IF NOT EXISTS builds_class_date ON builds(class_id,created_at DESC,id); CREATE INDEX IF NOT EXISTS builds_date ON builds(created_at DESC,id); CREATE TABLE IF NOT EXISTS build_rate (hash TEXT PRIMARY KEY, window INTEGER NOT NULL, count INTEGER NOT NULL);');
 const item=row=>row&&({id:row.id,name:row.name,classId:row.class_id,level:row.level,gameVersion:row.game_version,createdAt:new Date(row.created_at).toISOString(),...JSON.parse(row.summary)});
 const detail=db.prepare('SELECT * FROM builds WHERE id=?'),find=db.prepare('SELECT * FROM builds WHERE owner_hash=? AND fingerprint=?');
 const json=(res,status,value)=>{res.writeHead(status,{'Content-Type':'application/json; charset=utf-8','Cache-Control':'no-store','X-Content-Type-Options':'nosniff'});res.end(JSON.stringify(value));};
 const owner=req=>{const token=req.headers['x-build-owner'];return typeof token==='string'&&/^[a-f0-9]{64}$/.test(token)?crypto.createHmac('sha256',secret).update('build-owner:'+token).digest('hex'):null;};
 const sameOrigin=req=>{if(req.headers['sec-fetch-site']==='cross-site')return false;if(!req.headers.origin)return true;try{const u=new URL(req.headers.origin);return process.env.PUBLIC_ORIGIN?u.origin===process.env.PUBLIC_ORIGIN:u.host===req.headers.host&&['http:','https:'].includes(u.protocol);}catch{return false;}};
 async function handle(req,res,url){
  const match=url.pathname.match(/^\/api\/planner\/builds(?:\/([a-f0-9-]{36}))?\/?$/);if(!match)return false;
  const id=match[1];
  if(req.method==='GET'){
   if(id){const row=detail.get(id);json(res,row?200:404,row?{...item(row),code:row.code,isOwner:row.owner_hash===owner(req)}:{error:'not_found'});return true;}
   const cls=url.searchParams.get('class')||'';if(cls&&!classes.has(cls)){json(res,400,{error:'invalid_class'});return true;}
   const raw=url.searchParams.get('page')||'1',page=Number(raw);if(!/^\d{1,6}$/.test(raw)||page<1){json(res,400,{error:'invalid_page'});return true;}
   const where=cls?' WHERE class_id=?':'',args=cls?[cls]:[],total=db.prepare('SELECT COUNT(*) AS count FROM builds'+where).get(...args).count,pageSize=24;
   const rows=db.prepare('SELECT * FROM builds'+where+' ORDER BY created_at DESC,id DESC LIMIT ? OFFSET ?').all(...args,pageSize,(page-1)*pageSize);
   json(res,200,{items:rows.map(row=>({...item(row),isOwner:row.owner_hash===owner(req)})),total,page,pageSize,pages:Math.max(1,Math.ceil(total/pageSize))});return true;
  }
  if(!['POST','DELETE'].includes(req.method)||(req.method==='POST'&&id)||(req.method==='DELETE'&&!id)){res.setHeader('Allow',id?'GET, DELETE':'GET, POST');json(res,405,{error:'method_not_allowed'});return true;}
  if(!sameOrigin(req)){json(res,403,{error:'origin'});return true;}
  const ownerHash=owner(req);if(!ownerHash){json(res,400,{error:'owner_required'});return true;}
  if(req.method==='DELETE'){
   const row=detail.get(id);if(!row){json(res,404,{error:'not_found'});return true;}if(row.owner_hash!==ownerHash){json(res,403,{error:'owner'});return true;}
   db.prepare('DELETE FROM builds WHERE id=? AND owner_hash=?').run(id,ownerHash);json(res,200,{deleted:true,id});return true;
  }
  if(!/^application\/json(?:;|$)/i.test(req.headers['content-type']||'')){json(res,415,{error:'content_type'});return true;}
  let input;try{let body='',bytes=0;for await(const chunk of req){bytes+=chunk.length;if(bytes>64000){json(res,413,{error:'too_large'});req.resume();return true;}body+=chunk;}input=JSON.parse(body);}catch{json(res,400,{error:'invalid_request'});return true;}
  const name=typeof input?.name==='string'?input.name.trim():'';
  if(!name||name.length>60||/[\x00-\x1f\x7f]/.test(name)){json(res,400,{error:'invalid_name'});return true;}
  if(input?.state?.v!==1||!classes.has(input.state.c)){json(res,400,{error:'invalid_build'});return true;}
  let build;try{build=C.normalize(d,input.state);}catch{json(res,400,{error:'invalid_build'});return true;}
  if(!build.sk.some(Boolean)){json(res,400,{error:'empty_build'});return true;}
  build.n=name;const serialized=JSON.stringify(build),fingerprint=crypto.createHash('sha256').update(d.build+':'+serialized).digest('hex'),existing=find.get(ownerHash,fingerprint);
  if(existing){json(res,200,{...item(existing),code:existing.code});return true;}
  const ip=clientIP(req);if(!ip){json(res,400,{error:'address'});return true;}
  const t=now(),window=Math.floor(t/3600000),hash=crypto.createHmac('sha256',secret).update('build-rate:'+ip).digest('hex'),rate=db.prepare('SELECT window,count FROM build_rate WHERE hash=?').get(hash);
  if(rate?.window===window&&rate.count>=20){res.setHeader('Retry-After',String(Math.ceil((3600000-t%3600000)/1000)));json(res,429,{error:'publish_limit'});return true;}
  const code='DK1-'+zlib.deflateRawSync(Buffer.from(serialized)).toString('base64url'),next=crypto.randomUUID();
  const summary=JSON.stringify({weapon:C.context(d,build).weapon,skills:build.sk.map(s=>s?.v||'')});
  db.exec('BEGIN IMMEDIATE');try{
   db.prepare('INSERT INTO builds VALUES(?,?,?,?,?,?,?,?,?,?)').run(next,name,build.c,build.l,d.build,code,summary,ownerHash,fingerprint,t);
   db.prepare('INSERT INTO build_rate VALUES(?,?,1) ON CONFLICT(hash) DO UPDATE SET window=excluded.window,count=CASE WHEN build_rate.window=excluded.window THEN build_rate.count+1 ELSE 1 END').run(hash,window);
   db.prepare('DELETE FROM build_rate WHERE window<?').run(window-24);db.exec('COMMIT');
  }catch(e){db.exec('ROLLBACK');throw e;}
  const row=detail.get(next);json(res,201,{...item(row),code:row.code});return true;
 }
 return {handle,close:()=>db.close()};
}
module.exports={createBuildGallery};
