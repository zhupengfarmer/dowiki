'use strict';
const fs=require('node:fs'),path=require('node:path');
for(const name of ['test-queue.cjs','test-independent-queue.cjs','test-queue-statistics.cjs','test-packaged-queue.cjs','test-packaged-collector.cjs','verify-queue.cjs']){
 const p=path.join(__dirname,name);let s=fs.readFileSync(p,'utf8').replaceAll('1.11.7','1.11.8');
 if(name==='test-independent-queue.cjs')s=s.replace("'x'.repeat(9000)","'x'.repeat(1048577)");
 if(name==='verify-queue.cjs')s=s.replace('==="独立排队采集"','==="排队监控与逐次趋势"');
 if(name==='test-packaged-queue.cjs')s=s.replace("d.updates[0].title==='独立排队采集'&&d.updates[1].title==='服务器排队观测'&&d.updates[2].title==='关卡预期平均经验'","d.updates[0].title==='排队监控与逐次趋势'&&d.updates[1].title==='独立排队采集'&&d.updates[2].title==='服务器排队观测'");
 fs.writeFileSync(p,s);
}
console.log('Dashboard validation versions synchronized');
