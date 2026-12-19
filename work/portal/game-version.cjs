'use strict';
const fs=require('fs'),path=require('path');
const src=fs.readFileSync(path.resolve(__dirname,'../../outputs/recovered/core/defs.gd'),'utf8');
const version=src.match(/const BUILD[^=]*=\s*"([^"]+)"/)?.[1];
if(!version)throw Error('Missing game build');
module.exports=version;
