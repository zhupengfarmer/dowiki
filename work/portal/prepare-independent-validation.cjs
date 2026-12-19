'use strict';
const fs=require('node:fs'),path=require('node:path');
for(const name of ['test-queue.cjs','verify-queue.cjs','test-queue-statistics.cjs','test-packaged-queue.cjs']){
 const file=path.join(__dirname,name);let s=fs.readFileSync(file,'utf8').replaceAll('queue-site-20261212','queue-independent-20261212').replaceAll('1.11.6','1.11.7');
 if(name==='verify-queue.cjs')s=s.replace("'releasing','disabled','stale'","'releasing','disabled','stale','authenticating','verification_required','terms_required','version_mismatch'").replace('==="服务器排队观测"','==="独立排队采集"');
 if(name==='test-packaged-queue.cjs')s=s.replace("d.updates[0].title==='服务器排队观测'&&d.updates[1].title==='关卡预期平均经验'","d.updates[0].title==='独立排队采集'&&d.updates[1].title==='服务器排队观测'&&d.updates[2].title==='关卡预期平均经验'");
 fs.writeFileSync(file,s);
}
console.log('Independent application validation prepared');
