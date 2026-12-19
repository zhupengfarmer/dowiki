'use strict';
const fs=require('fs'),path=require('path');const root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站');
const markup='<aside class="site-stats" data-site-stats aria-label="站点统计"><h3 class="stats-heading">站点统计</h3><div class="stats-metric"><b data-stat-ips>—</b><span>独立访客 IP</span></div><div class="stats-metric"><b data-stat-views>—</b><span>访问次数</span></div><small data-stat-note>正在连接</small></aside>';
let js=fs.readFileSync(path.join(site,'site.js'),'utf8');
if(!js.includes('data-site-stats')){const anchor='方便追踪每次改动。</p></div></section>';if(!js.includes(anchor))throw Error('Statistics banner anchor missing');js=js.replace(anchor,'方便追踪每次改动。</p></div>'+markup+'</section>');fs.writeFileSync(path.join(site,'site.js'),js);}
// Queue monitoring has been retired. Shared assets contain site statistics only.
require('./sync-shared-assets.cjs')();
const count=fs.readdirSync(site,{recursive:true}).filter(f=>f==='index.html'||f.endsWith(path.sep+'index.html')).length;
const service=path.join(root,'outputs/攻略站统计服务');fs.mkdirSync(service,{recursive:true});fs.copyFileSync(path.join(__dirname,'stats-server.cjs'),path.join(service,'server.cjs'));
for(const name of ['dungekon-wiki.service','wiki.env.example'])fs.copyFileSync(path.join(__dirname,name),path.join(service,name));
fs.copyFileSync(path.join(__dirname,'statistics-deploy.md'),path.join(service,'README.md'));
fs.writeFileSync(path.join(service,'package.json'),JSON.stringify({name:'dungekon-wiki',private:true,version:require('./updates.json')[0].siteVersion,engines:{node:'>=22.13.0'},scripts:{start:'node server.cjs'}},null,2)+'\n');
console.log(JSON.stringify({statisticsPages:count,service}));
