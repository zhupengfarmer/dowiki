'use strict';
const fs=require('fs'),path=require('path'),crypto=require('crypto'),vm=require('vm');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),out=path.join(root,'outputs'),b={window:{}};
vm.runInNewContext(fs.readFileSync(path.join(out,'攻略站/data.js'),'utf8'),b);
const d=b.window.WIKI_DATA,u=d.updates[0],prefix='攻略站-v'+u.siteVersion+'-game'+d.version;
if(!out.toLowerCase().startsWith('e:\\codex\\'))throw Error('Unsafe destination');
const files=fs.readdirSync(out).filter(n=>/^攻略站-/.test(n)&&fs.statSync(path.join(out,n)).isFile());
const records=[];
for(const name of files){
  const target=prefix+name.slice('攻略站'.length);
  if(name.endsWith('.md')){
    let text=fs.readFileSync(path.join(out,name),'utf8');
    text=text.replace('# DUNGEKON Wiki 与攻略站','# DUNGEKON Wiki 与攻略站 · v'+u.siteVersion+' / 游戏 '+d.version);
    text=text.replaceAll('攻略站-发布包.zip',prefix+'-发布包.zip').replaceAll('攻略站-启动预览.cmd',prefix+'-启动预览.cmd');
    fs.writeFileSync(path.join(out,target),text);
  }else fs.copyFileSync(path.join(out,name),path.join(out,target));
  const data=fs.readFileSync(path.join(out,target));records.push({file:target,bytes:data.length,sha256:crypto.createHash('sha256').update(data).digest('hex')});
}
fs.writeFileSync(path.join(out,prefix+'-交付清单.json'),JSON.stringify({siteVersion:u.siteVersion,gameVersion:d.version,date:u.date,files:records},null,2));
console.log(prefix+' · '+records.length+' versioned deliverables');
