const fs=require('fs');
// A data-only reader. Never evaluates GDScript, imports a target module or calls target functions.
function parseFile(file){
 const text=fs.readFileSync(file,'utf8'), positions=new WeakMap(), constants={};
 const lineAt=(at)=>1+text.slice(0,at).split('\n').length-1;
 let at=0;
 function ws(){while(at<text.length){if(/\s/.test(text[at])){at++;continue;}if(text[at]==='#'){while(at<text.length&&text[at]!=='\n')at++;continue;}break;}}
 function string(){const begin=at++;while(at<text.length){if(text[at]==='\\'){at+=2;continue;}if(text[at++]==='"')break;}const raw=text.slice(begin,at);try{return JSON.parse(raw);}catch{return raw.slice(1,-1).replace(/\\"/g,'"').replace(/\\n/g,'\n');}}
 function opaque(){const start=at;let depth=0;while(at<text.length){const c=text[at];if(c==='"'){string();continue;}if('([{'.includes(c)){depth++;at++;continue;}if(')]}'.includes(c)){if(depth===0)break;depth--;at++;continue;}if((c===','||c==='\n')&&depth===0)break;at++;}return {$expression:text.slice(start,at).trim()};}
 function value(){ws();const begin=at,c=text[at];if(c==='"')return string();if(c==='['){at++;const a=[];positions.set(a,lineAt(begin));ws();while(text[at]!==']'){if(at>=text.length)throw Error('Unterminated array');a.push(value());ws();if(text[at]===','){at++;ws();}else if(text[at]!==']')throw Error('Expected comma at '+lineAt(at));}at++;return a;}
  if(c==='{'){at++;const o={};positions.set(o,lineAt(begin));ws();while(text[at]!=='}'){if(at>=text.length)throw Error('Unterminated dictionary');let k;if(text[at]==='"')k=string();else{const ks=at;while(at<text.length&&text[at]!==':')at++;k=text.slice(ks,at).trim();}ws();if(text[at]!==':')throw Error('Expected colon at '+lineAt(at));at++;o[String(k)]=value();ws();if(text[at]===','){at++;ws();}else if(text[at]!=='}')throw Error('Expected comma at '+lineAt(at));}at++;return o;}
  const word=/^(true|false|null)\b/.exec(text.slice(at));if(word){at+=word[0].length;return {true:true,false:false,null:null}[word[0]];}
  const num=/^-?(?:0x[0-9a-fA-F]+|(?:\d+(?:\.\d*)?|\.\d+)(?:[eE][+-]?\d+)?)/.exec(text.slice(at));if(num){const end=at+num[0].length;let p=end;while(text[p]===' '||text[p]==='\t')p++;if(!'+-*/%'.includes(text[p]||'\0')){at=end;return Number(num[0]);}}
  return opaque();
 }
 const errors=[];for(const m of text.matchAll(/^const\s+(\w+)[^=\n]*=\s*/gm)){at=m.index+m[0].length;if(!['[','{'].includes(text[at]))continue;try{constants[m[1]]=value();}catch(e){errors.push({constant:m[1],line:lineAt(at),error:String(e)});}}
 return {constants,positions,errors,text};
}
module.exports={parseFile};
