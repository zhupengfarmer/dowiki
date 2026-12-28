'use strict';
// Interactive credentials are kept in process memory, never written to disk.
const fs=require('node:fs'),path=require('node:path'),crypto=require('node:crypto');
const root=require('../env.cjs').setup();
const {Client}=require(process.env.DOWIKI_SSH2||'E:/codex/workspace/地下城/work/deps/queue-repair/node_modules/ssh2');
const pin=fs.readFileSync('E:/codex/workspace/地下城/work/private/queue-repair/server-host-key.sha256','utf8').trim();
const script=fs.realpathSync(process.argv[2]);
if(!script.startsWith(fs.realpathSync(path.join(root,'scripts/deploy'))+path.sep))throw Error('Reviewed deployment script required');
const upload=process.argv.includes('--upload');
async function password(){
 if(!process.stdin.isTTY)throw Error('Interactive terminal required');
 process.stdout.write('SSH password: ');process.stdin.setRawMode(true);process.stdin.resume();let value='';
 return new Promise((resolve,reject)=>{const handler=b=>{for(const c of b.toString()){if(c==='\u0003'){process.stdin.setRawMode(false);reject(Error('Cancelled'));return;}if(c==='\r'||c==='\n'){process.stdin.off('data',handler);process.stdin.setRawMode(false);process.stdin.pause();process.stdout.write('\n');resolve(value);return;}if(c==='\u007f'||c==='\b')value=value.slice(0,-1);else value+=c;}};process.stdin.on('data',handler);});
}
(async()=>{
 const secret=await password(),conn=new Client();
 const connected=new Promise((resolve,reject)=>{conn.once('ready',resolve);conn.once('error',reject);});
 conn.connect({host:'39.107.31.237',port:22,username:'root',password:secret,readyTimeout:15000,keepaliveInterval:15000,hostVerifier:key=>crypto.createHash('sha256').update(key).digest('hex')===pin});
 try{
  await connected;
  if(upload){
   const archive=path.join(root,'outputs/dowiki-v1.25.0-full.tar.gz');
   const expected=fs.readFileSync(archive+'.sha256','utf8').split(/\s/)[0];
   if(crypto.createHash('sha256').update(fs.readFileSync(archive)).digest('hex')!==expected)throw Error('Archive digest mismatch');
   const sftp=await new Promise((resolve,reject)=>conn.sftp((e,s)=>e?reject(e):resolve(s)));
   console.log('Uploading verified Wiki v1.25.0 full package');let progress=0;
   await new Promise((resolve,reject)=>sftp.fastPut(archive,'/opt/dungekon-wiki/wiki-v1.25.0-upload.tar.gz',{step:(n,chunk,total)=>{const pct=Math.floor(n/total*4)*25;if(pct>progress){progress=pct;console.log('Upload '+pct+'%');}}},e=>e?reject(e):resolve()));
   sftp.end();
  }
  await new Promise((resolve,reject)=>conn.exec('bash -se',{pty:false},(e,stream)=>{if(e)return reject(e);stream.on('data',b=>process.stdout.write(b));stream.stderr.on('data',b=>process.stderr.write(b));stream.once('close',code=>code===0?resolve():reject(Error('Remote exit '+code)));stream.end(fs.readFileSync(script));}));
 }finally{conn.end();}
})().catch(e=>{console.error(e.message);process.exitCode=1;});
