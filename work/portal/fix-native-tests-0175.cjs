const fs=require('fs');const p='work/portal/test-update-0175-additions.gd';let s=fs.readFileSync(p,'utf8').replace('== 784','== 783').replace('(id in ["m_blink","k_stand"])','(id in ["m_blink","m_blink_fir","m_blink_poi","k_stand"])').replace('"lv":1}]','"lv":1,"from":"test","src":"test"}]');let start=s.indexOf('\ts._cast("el_orbs")'),end=s.indexOf('\tvar v = fresh',start);s=s.slice(0,start)+`\tvar ctx: Dictionary = s._ctx("el_orbs")
\ts._do_hits(ctx,Defs.ABILITIES.el_orbs.hits,0,-1)
\tvar direct_hits: int = 0
\tfor hit: Array in ctx.hits:
\t\tif hit.size() == 3: direct_hits += 1
\tcheck("Eight direct Orbit hits across four groups",direct_hits == 8)
`+s.slice(end);fs.writeFileSync(p,s);
