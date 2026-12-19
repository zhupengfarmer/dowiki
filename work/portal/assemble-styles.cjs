'use strict';
const fs=require('node:fs'),path=require('node:path');
const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站/site.css');
const fragments=['combat.css','combat-conditions.css','damage.css','encyclopedia.css','derived-effects.css','monster-atlas.css','stage-xp.css','endgame-page.css','elementalist.css','assassin.css','mage.css','ranger.css','status.css','stats.css','desktop-layout.css'];
function assembleStyles(){
let output=fs.readFileSync(site,'utf8').replace(/\n\/\* WIKI_FEATURE_STYLES_START \*\/[\s\S]*?\/\* WIKI_FEATURE_STYLES_END \*\/\s*/g,'\n').trimEnd();
const classes=text=>new Set([...text.matchAll(/\.([a-zA-Z_][\w-]*)/g)].map(m=>m[1]));
const included=classes(output),added=[];
output+='\n/* WIKI_FEATURE_STYLES_START */\n';
for(const name of fragments){
 const source=fs.readFileSync(path.join(__dirname,name),'utf8'),required=classes(source),missing=[...required].filter(c=>!included.has(c));
 output+='\n\n/* Bundled feature stylesheet: '+name+' */\n'+source.trim()+'\n';
 for(const c of required)included.add(c);
 added.push({file:name,missingClasses:missing.length,examples:missing.slice(0,12)});
}
output+='/* WIKI_FEATURE_STYLES_END */\n';
fs.writeFileSync(site,output);
const result={siteCssBytes:Buffer.byteLength(output),added};
fs.writeFileSync(path.join(root,'work/logs/style-assembly.json'),JSON.stringify(result,null,2)+'\n');
console.log(JSON.stringify(result,null,2));
if(fs.existsSync(path.join(root,'outputs/攻略站/en/index.html'))){
 const builder=path.join(__dirname,'i18n/build.cjs'),prepare=path.join(__dirname,'i18n/prepare.cjs');
 delete require.cache[require.resolve(prepare)];
 delete require.cache[require.resolve(builder)];
 require(builder);
}
require('./sync-shared-assets.cjs')();
return result;
}
module.exports=assembleStyles;
if(require.main===module)assembleStyles();
