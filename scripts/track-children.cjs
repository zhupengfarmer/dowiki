'use strict';
// The production close() initiates worker termination. Tests must also wait for
// the child's close event before deleting the directory used by its exit log.
module.exports=function trackChildren(){
 const cp=require('node:child_process'),original=cp.spawn,active=new Set();
 cp.spawn=function(...args){const child=original.apply(this,args);active.add(child);child.once('close',()=>active.delete(child));return child;};
 return {
  async wait(){let timer;try{await Promise.race([Promise.all([...active].map(child=>new Promise(resolve=>child.once('close',resolve)))),new Promise((_,reject)=>{timer=setTimeout(()=>reject(Error('Owned child process did not exit; preserving its temporary files')),10000);})]);}finally{clearTimeout(timer);cp.spawn=original;}},
 };
};
