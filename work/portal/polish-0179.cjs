'use strict';
const fs=require('fs'),path=require('path'),{readAll,split}=require('./split-bootstrap-1191.cjs'),root=path.resolve(__dirname,'../..'),site=path.join(root,'outputs/攻略站'),mp=path.join(__dirname,'i18n/manual.json'),m=JSON.parse(fs.readFileSync(mp)),w=readAll(site),D=w.WIKI_DATA,C=w.WIKI_CHUNKS;
const T=(z,en)=>(m[z]=en,z),rules=C.world.monsterAtlas.rules;
const old=rules.endlessBaselineNote,en=m[old];rules.endlessBaselineNote=T(old+' 金币为未计角色与掉落数量加成的整波基础奖励。',en+' Gold shows the whole-wave base reward before hero and Drop Quantity bonuses.');
let js=fs.readFileSync(path.join(site,'site.js'),'utf8');const before="if(isEndless)html+='<p class=\"monster-alert\">无尽词缀已计入面板；汲取、狂怒、护佑还会在战斗中按条件生效。此处未叠加随机稀有晋升。</p>';";if(!js.includes(before))throw Error('Monster baseline note anchor missing');js=js.replace(before,"if(isEndless)html+='<p class=\"monster-alert\">'+esc(D.monsterAtlas.rules.endlessBaselineNote)+'</p>';");fs.writeFileSync(path.join(site,'site.js'),js);
// Native localization entries are authoritative names; register them for the English build.
const loc=require('../extracted/lang/zh-CN.json'),clean=s=>String(s).replace(/\[(?:\/?(?:b|i|u|center|right|left)|\/?color(?:=[^\]]*)?)\]/g,'').replace(/\{\/?h\}/g,'');for(const part of ['src','ui'])for(const [en,zh]of Object.entries(loc[part]))if(typeof zh==='string'&&zh!==en&&!m[clean(zh)])m[clean(zh)]=clean(en);
fs.writeFileSync(mp,JSON.stringify(m,null,2));console.log(split(site,'zh-CN',false,w));
