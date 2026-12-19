'use strict';
// Dependency-free deployment service. Keep the data directory outside the public directory.
const http=require('node:http'),fs=require('node:fs'),path=require('node:path'),net=require('node:net'),crypto=require('node:crypto');
const {DatabaseSync}=require('node:sqlite');
const zlib=require('node:zlib'),{pipeline}=require('node:stream');
function normalizedIP(ip){
 if(!net.isIP(ip))return null;
 if(ip.startsWith('::ffff:')&&net.isIP(ip.slice(7))===4)return ip.slice(7);
 if(net.isIP(ip)===6){const canonical=new URL('http://['+ip+']/').hostname.slice(1,-1),mapped=canonical.match(/^::ffff:([a-f0-9]+):([a-f0-9]+)$/);if(mapped){const hi=parseInt(mapped[1],16),lo=parseInt(mapped[2],16);return [hi>>8,hi&255,lo>>8,lo&255].join('.');}return canonical;}
 return ip;
}
function trustedNetworks(value=''){
 const list=new net.BlockList();
 for(const raw of value.split(',').map(s=>s.trim()).filter(Boolean)){
  const [addr,bits]=raw.split('/'),family=net.isIP(addr);
  if(!family)throw Error('Invalid TRUST_PROXY_CIDRS');
  if(bits===undefined)list.addAddress(addr,family===4?'ipv4':'ipv6');
  else{if(!/^\d+$/.test(bits))throw Error('Invalid proxy prefix');list.addSubnet(addr,+bits,family===4?'ipv4':'ipv6');}
 }
 return ip=>list.check(ip,net.isIP(ip)===4?'ipv4':'ipv6');
}
function clientIP(req,trust){
 let ip=normalizedIP(req.socket.remoteAddress||'');if(!ip)return null;
 if(!trust(ip))return ip;
 const chain=String(req.headers['x-forwarded-for']||'').split(',').map(s=>normalizedIP(s.trim()));
 for(let i=chain.length-1;i>=0&&trust(ip);i--){if(!chain[i])return null;ip=chain[i];}
 return ip;
}
function createWikiServer(options={}){
 const root=fs.realpathSync(options.root||process.env.WIKI_ROOT||path.join(__dirname,'public'));
 const data=path.resolve(options.dataDir||process.env.STATS_DATA_DIR||path.join(__dirname,'data'));
 if(data===root||data.startsWith(root+path.sep))throw Error('STATS_DATA_DIR must be outside public');
 fs.mkdirSync(data,{recursive:true});
 const secretFile=path.join(data,'ip-hash.key');
 try{fs.writeFileSync(secretFile,crypto.randomBytes(32),{flag:'wx',mode:0o600});}catch(e){if(e.code!=='EEXIST')throw e;}
 const secret=fs.readFileSync(secretFile);if(secret.length!==32)throw Error('Invalid statistics key');
 const db=new DatabaseSync(path.join(data,'visits.sqlite'));
 db.exec('PRAGMA journal_mode=WAL; PRAGMA synchronous=FULL; CREATE TABLE IF NOT EXISTS visitors (hash TEXT PRIMARY KEY) WITHOUT ROWID; CREATE TABLE IF NOT EXISTS views (id TEXT, hash TEXT, PRIMARY KEY(id,hash)) WITHOUT ROWID; CREATE TABLE IF NOT EXISTS totals (id INTEGER PRIMARY KEY CHECK(id=1), unique_ips INTEGER NOT NULL, page_views INTEGER NOT NULL); INSERT OR IGNORE INTO totals VALUES(1,0,0);');
 const addVisitor=db.prepare('INSERT OR IGNORE INTO visitors VALUES(?)'),addView=db.prepare('INSERT OR IGNORE INTO views VALUES(?,?)'),addTotals=db.prepare('UPDATE totals SET unique_ips=unique_ips+?,page_views=page_views+? WHERE id=1'),read=db.prepare('SELECT unique_ips AS uniqueIps,page_views AS pageViews FROM totals WHERE id=1');
 const trust=trustedNetworks(options.trustedProxyCidrs??process.env.TRUST_PROXY_CIDRS??'');
 const snapshot=()=>({...read.get(),enabled:true});
 const json=(res,status,value)=>{res.writeHead(status,{'Content-Type':'application/json; charset=utf-8','Cache-Control':'no-store','X-Content-Type-Options':'nosniff'});res.end(JSON.stringify(value));};
 let planner,gallery;
 const liveRoom=require('./live-room-service.cjs').createLiveRoomService(options.liveRoom);
 const server=http.createServer(async(req,res)=>{
  let url;try{url=new URL(req.url,'http://localhost');}catch{return json(res,400,{error:'bad_request'});}
  if(url.pathname==='/api/creator-live'){
   if(req.method!=='GET'){res.setHeader('Allow','GET');return json(res,405,{error:'method_not_allowed'});}
   return json(res,200,await liveRoom.get());
  }
  if(url.pathname==='/api/planner/builds'||url.pathname.startsWith('/api/planner/builds/')){
   try{gallery||=require('./planner-gallery-service.cjs').createBuildGallery({root,dataDir:data,clientIP:req=>clientIP(req,trust),secret});
    if(await gallery.handle(req,res,url))return;return json(res,404,{error:'not_found'});
   }catch{return json(res,503,{error:'gallery_unavailable'});}
  }
  if(url.pathname==='/api/planner/calculate'){
   if(req.method!=='POST'){res.setHeader('Allow','POST');return json(res,405,{error:'method_not_allowed'});}
   if(req.headers['sec-fetch-site']==='cross-site')return json(res,403,{error:'origin'});
   if(req.headers.origin){let valid=false;try{const u=new URL(req.headers.origin);valid=process.env.PUBLIC_ORIGIN?u.origin===process.env.PUBLIC_ORIGIN:u.host===req.headers.host&&['http:','https:'].includes(u.protocol);}catch{}if(!valid)return json(res,403,{error:'origin'});}
   if(!/^application\/json(?:;|$)/i.test(req.headers['content-type']||''))return json(res,415,{error:'content_type'});
   try{let bytes=0,body='';for await(const chunk of req){bytes+=chunk.length;if(bytes>64000){json(res,413,{error:'too_large'});req.resume();return;}body+=chunk;}
    let input;try{input=JSON.parse(body);}catch{return json(res,400,{error:'invalid_request'});}
    if(!planner){const {createPlannerService}=require('./planner-service.cjs');planner=createPlannerService({...options.planner,root,dataDir:data});}
    return json(res,200,await planner.calculate(input));
   }catch(error){return json(res,error.status||503,{error:error.status?error.message:'calculation_unavailable'});}
  }
  if(url.pathname==='/api/site-stats'){
   if(req.method==='GET')return json(res,200,snapshot());
   if(req.method!=='POST'){res.setHeader('Allow','GET, POST');return json(res,405,{error:'method_not_allowed'});}
   const origin=req.headers.origin;
   if(req.headers['sec-fetch-site']==='cross-site')return json(res,403,{error:'origin'});
   if(origin){let valid=false;try{const u=new URL(origin);valid=process.env.PUBLIC_ORIGIN?u.origin===process.env.PUBLIC_ORIGIN: u.host===req.headers.host&&['http:','https:'].includes(u.protocol);}catch{}if(!valid)return json(res,403,{error:'origin'});}
   if(!/^application\/json(?:;|$)/i.test(req.headers['content-type']||''))return json(res,415,{error:'content_type'});
   try{
    let body='',size=0;for await(const chunk of req){size+=chunk.length;if(size>1024){json(res,413,{error:'too_large'});req.resume();return;}body+=chunk;}
    const event=JSON.parse(body);if(!/^[a-f0-9-]{36}$/i.test(event.id||''))return json(res,400,{error:'visit_id'});
    const ip=clientIP(req,trust);if(!ip)return json(res,400,{error:'address'});
    const hash=crypto.createHmac('sha256',secret).update(ip).digest('hex');
    db.exec('BEGIN IMMEDIATE');try{const v=addView.run(event.id,hash).changes;const u=v?addVisitor.run(hash).changes:0;addTotals.run(u,v);db.exec('COMMIT');}catch(e){db.exec('ROLLBACK');throw e;}
    return json(res,200,snapshot());
   }catch{return json(res,400,{error:'invalid_request'});}
  }
  if(!['GET','HEAD'].includes(req.method))return json(res,405,{error:'method_not_allowed'});
  const types={'.html':'text/html; charset=utf-8','.js':'application/javascript; charset=utf-8','.json':'application/json; charset=utf-8','.css':'text/css; charset=utf-8','.png':'image/png','.webp':'image/webp','.ico':'image/x-icon','.svg':'image/svg+xml','.txt':'text/plain; charset=utf-8','.xml':'application/xml; charset=utf-8'};
  let file;try{
   file=path.resolve(root,'.'+decodeURIComponent(url.pathname));if(file!==root&&!file.startsWith(root+path.sep))throw Error();
   if(fs.statSync(file).isDirectory())file=path.join(file,'index.html');
   file=fs.realpathSync(file);if(!file.startsWith(root+path.sep)||!types[path.extname(file)])throw Error();
   const stat=fs.statSync(file);if(!stat.isFile())throw Error();
   const compressible=/\.(?:html|js|json|css|svg|txt|xml)$/.test(file)&&stat.size>=1024;
   const encodings=String(req.headers['accept-encoding']||'').toLowerCase().split(',').map(v=>{const [name,...params]=v.trim().split(';');const q=params.find(p=>p.trim().startsWith('q='));return {name,q:q?Number(q.trim().slice(2)):1};});
   const allowed=name=>{const exact=encodings.find(e=>e.name===name);return exact?exact.q>0:encodings.some(e=>e.name==='*'&&e.q>0);};
   const encoding=compressible?(allowed('br')?'br':allowed('gzip')?'gzip':''):'';
   const immutableAsset=/\/assets\/[a-f0-9]{16}\.(png|webp)$/.test(file.replaceAll('\\','/'));
   const versioned=/\.(js|css|json)$/.test(file)&&/^\d+\.\d+\.\d+$/.test(url.searchParams.get('v')||'');
   const cacheControl=file.endsWith('.html')?'no-cache':immutableAsset?'public, max-age=31536000, immutable':versioned?'public, max-age=86400, immutable':'public, max-age=300';
   const headers={'Content-Type':types[path.extname(file)],'X-Content-Type-Options':'nosniff','Cache-Control':cacheControl,ETag:'W/"'+stat.size.toString(16)+'-'+Math.trunc(stat.mtimeMs).toString(16)+'"'};
   if(compressible)headers.Vary='Accept-Encoding';
   if(String(req.headers['if-none-match']||'').split(',').map(s=>s.trim()).includes(headers.ETag)){res.writeHead(304,headers);res.end();return;}
   let payload=file;
   if(encoding){headers['Content-Encoding']=encoding;const prebuilt=file+(encoding==='br'?'.br':'.gz');try{const compressed=fs.statSync(prebuilt);if(compressed.isFile()&&compressed.mtimeMs>=stat.mtimeMs){payload=prebuilt;headers['Content-Length']=compressed.size;}}catch{}}
   else headers['Content-Length']=stat.size;
   res.writeHead(200,headers);
   if(req.method==='HEAD')res.end();else if(encoding&&payload===file)pipeline(fs.createReadStream(file),encoding==='br'?zlib.createBrotliCompress({params:{[zlib.constants.BROTLI_PARAM_QUALITY]:4}}):zlib.createGzip({level:6}),res,()=>{});else pipeline(fs.createReadStream(payload),res,()=>{});
  }catch{const localized=url.pathname==='/en'||url.pathname.startsWith('/en/'),fallback=path.join(root,localized?'en/404.html':'404.html');res.writeHead(404,{'Content-Type':'text/html; charset=utf-8','Cache-Control':'no-cache'});if(req.method==='HEAD')res.end();else res.end(fs.readFileSync(fs.existsSync(fallback)?fallback:path.join(root,'404.html')));}
 });
 server.headersTimeout=15000;server.requestTimeout=15000;
 server.on('close',()=>{planner?.close();gallery?.close();db.close();});
 return server;
}
if(require.main===module){const server=createWikiServer();server.listen(+(process.env.PORT||3000),process.env.HOST||'127.0.0.1',()=>console.log('DUNGEKON Wiki listening on '+server.address().port));for(const signal of ['SIGINT','SIGTERM'])process.once(signal,()=>{server.close();});}
module.exports={createWikiServer,normalizedIP,trustedNetworks,clientIP};
