const fs=require('fs'),p='work/portal/test-art-planner.cjs';let s=fs.readFileSync(p,'utf8');const start=s.indexOf('  for(const g of families){await nav'),end=s.indexOf('\n  await nav(build',start);if(start<0||end<0)throw Error('anchor');s=s.slice(0,start)+`  for(const g of families){
   await nav(build(g[0].id));
   await b.evaluate('document.querySelector('+JSON.stringify('[data-p-action="skill-picker"][data-index="3"]')+').click()');
   await wait('!!document.querySelector("#plDialog[open]")');
   const pick='[data-p-action="pick"][data-id="'+g[0].src+'"]',variant='[data-p-field="variant:3"]';
   check(await b.evaluate('!!document.querySelector('+JSON.stringify(pick)+')'),'Family selectable '+locale+g[0].src);
   await b.evaluate('document.querySelector('+JSON.stringify(pick)+').click()');
   check(await b.evaluate('BuildPlanner.getState().sk[3]?.v')===g[1].id,'Select next available variant '+locale+g[0].src);
   const opts=await b.evaluate('[...document.querySelector('+JSON.stringify(variant)+').options].map(x=>x.value)');
   check(!opts.includes(g[0].id)&&opts.includes(g[1].id),'Exclude exact duplicate '+locale+g[0].src);
   await b.evaluate('const e=document.querySelector('+JSON.stringify(variant)+');e.add(new Option("duplicate",'+JSON.stringify(g[0].id)+'));e.value='+JSON.stringify(g[0].id)+';e.dispatchEvent(new Event("change",{bubbles:true}));');
   check(await b.evaluate('BuildPlanner.getState().sk[2].v=== '+JSON.stringify(g[0].id)+'&&BuildPlanner.getState().sk[3].v=== '+JSON.stringify(g[1].id)),'Reject duplicate preserves both '+locale+g[0].src);
  }`+s.slice(end);fs.writeFileSync(p,s);
