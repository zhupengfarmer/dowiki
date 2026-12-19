const fs=require('fs'),path=require('path'),dir=path.resolve(__dirname,'..');
for(const name of ['audit-all-page-styles','audit-desktop-layouts','audit-style-interactions']){
 let s=fs.readFileSync(path.join(dir,name+'.cjs'),'utf8').replaceAll('style-audit-20261213','i18n-20261213').replaceAll("'http://127.0.0.1:4173/'+","'http://127.0.0.1:4173/en/'+");
 if(name==='audit-all-page-styles')s=s.replace(".filter(f=>f==='index.html'||f.endsWith(path.sep+'index.html'))",".filter(f=>f.startsWith('en'+path.sep)&&(f==='index.html'||f.endsWith(path.sep+'index.html')))");
 if(name==='audit-style-interactions')s=s.replace("e.value='减速'","e.value='slowed'").replace("e.value='武僧'","e.value='Monk'");
 fs.writeFileSync(path.join(dir,name+'-en.cjs'),s);
}
console.log('English browser audit scripts prepared');
