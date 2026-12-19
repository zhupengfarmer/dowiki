'use strict';
const fs=require('fs'),path=require('path');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),css=path.join(root,'outputs/攻略站/site.css');
if(!root.toLowerCase().startsWith('e:\\codex\\'))throw Error('Unsafe workspace');
let s=fs.readFileSync(css,'utf8');
if(!s.includes('/* Codex readability v2 */')){
  const sizes={7:12,8:12,9:12,10:13,11:14,12:15,13:16,14:16,15:17,16:18,17:19,18:20,19:21,20:22,21:23,22:24,23:25,24:26,25:27,26:28,27:29,28:30,30:32,31:33,32:34,37:40,38:41,40:43,43:46,46:48,48:50};
  s=s.replace(/(font-size:)(\d+)px/g,(_,a,n)=>a+(sizes[n]||n)+'px');
  s=s.replace(/(font:(?:\d{3}\s+)?)(\d+)px/g,(_,a,n)=>a+(sizes[n]||n)+'px');
  s+='\n/* Codex readability v2 */\n';
}
s=s.split('/* Codex ornament v2 */')[0].trimEnd()+'\n/* Codex ornament v2 */\n'+fs.readFileSync(path.join(__dirname,'ornaments.css'),'utf8');
fs.writeFileSync(css,s);
console.log('Typography scale applied');
