'use strict';
const fs=require('fs'),path=require('path'),{readAll,split}=require('./split-bootstrap-1191.cjs'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),mp=path.join(__dirname,'i18n/manual.json'),m=JSON.parse(fs.readFileSync(mp)),w=readAll(site),D=w.WIKI_DATA,C=w.WIKI_CHUNKS,T=(z,en)=>(m[z]=en,z);
const title=T('中文说明与实际效果','Chinese description and actual effect'),note=T('中文说明写每层 6%，当前实际增益 kn_hunt 为每层 8% 全伤增幅，最多 6 层；以实际效果配装。','The Chinese description says 6% per stack, while the current kn_hunt buff actually grants 8% all-damage amplification per stack, up to 6 stacks. Use the actual effect when planning.');
for(const id of ['mythic:long_hunt','sigil:pk_long_hunt']){const e=D.entries[id];e.mechanicsNotes=[...(e.mechanicsNotes||[]),[title,note]];}
const text='战斗中每 5 秒伤害提高 6%，最多 6 次。新遭遇开始时重置。';T(text,'Every 5 seconds in a fight, gain 6% more damage, up to 6 stacks. Resets when a new encounter begins.');
for(const s of Object.values(C.statuses.statusSources||{}))if(['mythic:long_hunt','sigil:pk_long_hunt'].includes(s.id))s.mechanicsNotes=D.entries[s.id].mechanicsNotes;
// Preserve exactly the displayed numbers in current release summaries.
for(const key of Object.keys(m))if(key.includes('完成原 30 阶后，花费 10 个终极魔盒'))m[key]='After completing the original 30 stages, spend 10 Ultimate Cubes and 1 billion gold to upgrade. Preserve the original 30 stages and receive stage 31 immediately. Stage 40 rolls Mythic, 50 Primal, and 60 rolls 80% ordinary Primal or 20% Ultimate Charms. Reset red stages for 3 Ultimate Cubes while preserving the original 30.';
fs.writeFileSync(mp,JSON.stringify(m,null,2));console.log(split(site,'zh-CN',false,w));
