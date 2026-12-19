'use strict';
const fs=require('node:fs'),path=require('node:path');
const root=path.resolve(__dirname,'..');
function setup(){
 for(const name of ['tmp','cache','logs'])fs.mkdirSync(path.join(root,'work',name),{recursive:true});
 const temp=path.join(root,'work/tmp');
 for(const name of ['TEMP','TMP','TMPDIR'])process.env[name]=temp;
 process.env.npm_config_cache=path.join(root,'work/cache/npm');
 return root;
}
module.exports={root,setup};
