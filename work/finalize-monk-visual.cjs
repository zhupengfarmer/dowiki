'use strict';
const fs=require('fs'),path=require('path');
const root=path.resolve(__dirname,'..'),guide=path.join(root,'outputs/武僧开荒攻略'),visual=path.join(root,'outputs/武僧图片攻略');
const stages=fs.readdirSync(guide).filter(f=>/^0[1-7]-/.test(f)).sort();
const start='<!-- MONK-VISUAL-ENTRY -->',end='<!-- /MONK-VISUAL-ENTRY -->';
for(const file of ['README.md',...stages]){
 const target=path.join(guide,file),phase=stages.indexOf(file)+1;
 const content=fs.readFileSync(target,'utf8').replace(new RegExp('\\n?'+start+'[\\s\\S]*?'+end+'\\n?','g'),'');
 const index=content.indexOf('\n'),title=phase?'本阶段图片攻略':'七阶段图片攻略';
 const block='\n\n'+start+'\n\n**[打开'+title+'](../武僧图片攻略/index.html'+(phase?'#s'+phase:'')+')** · [七张阶段长图](../武僧图片攻略/README.md)\n\n技能、天赋、升华、装备、纹章、辅助、宠物、护符和资源已换成游戏原图。图片版默认隐藏名称，点击图片放大；以下文字保留为详细证据。\n\n'+end+'\n';
 fs.writeFileSync(target,content.slice(0,index)+block+content.slice(index));
}
fs.writeFileSync(path.join(visual,'README.md'),
 '# 武僧七阶段图片攻略\n\n'+
 '**[打开互动图片版](index.html)**\n\n'+
 '选左侧阶段和路线，拖动等级条。默认隐藏物品名称；点击图片可放大，左下可以开关名称、调大图片。\n\n'+
 '| 阶段 | 互动页 | 阶段长图 |\n| --- | --- | --- |\n'+
 stages.map((file,i)=>{const range=file.replace(/^0\d-/,'').replace('.md','');return '| '+range+' | [打开](index.html#s'+(i+1)+') | [看图](阶段长图/0'+(i+1)+'-'+(i*10)+'-'+((i+1)*10)+'级.png) |';}).join('\n')+
 '\n\n内容包含技能槽、普通星盘逐级位置、特殊点、升华、11部位真实装备、词条图例、纹章分支、辅助、宠物、护符、强化打造、宝石药剂、药水、生活树、背包、金币材料、普通怪与Boss、固定同装与自然路线对照。\n\n'+
 '共800张从当前客户端原包导出的图片，无需联网。传奇纹章原本共用一张图，少数属性没有独立专图，因此这两类保留必要短标签。星盘按行与左中右标记，避免同图误点。\n\n'+
 '自然路线已验证普通通关、投石2707延伸样本黄昏通关；血月完整通关尚未验证。图中模拟小时包含回刷，不是现实通关时长承诺。\n\n'+
 '[图片来源](图片来源.json) · [图片SHA256](图片校验.json) · [页面验证](验证结果.json) · [原文证据](../武僧开荒攻略/README.md)\n\n'+
 '重建数据：work/build-monk-visual.cjs；只读导图：work/export-monk-images.gd；页面验证：work/verify-monk-visual.cjs。所有新增交付和验证记录均存放在本项目E盘目录。\n');
console.log(JSON.stringify({updatedEntries:stages.length+1,readme:path.join(visual,'README.md')}));
