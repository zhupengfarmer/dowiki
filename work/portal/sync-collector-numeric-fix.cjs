'use strict';
const fs=require('node:fs'),path=require('node:path');
const root=fs.realpathSync(path.resolve(__dirname,'../..')),collector=path.join(root,'outputs/排队采集器');
if(!root.toLowerCase().startsWith('e:\\codex\\'))throw Error('Unexpected physical workspace');
const local=JSON.parse(fs.readFileSync(path.join(root,'work/logs/queue-repair-20261212/local-live-validation.json'),'utf8'));
if(!local.authPassed||!local.liveGameQueueTested||!local.releasedCharacter)throw Error('Live local verification is incomplete');
for(const name of ['steam-helper-client.cjs','steam-account-auth.cjs','queue-collector.cjs','queue-monitor.cjs','queue-status-file.cjs','queue-version.json'])fs.copyFileSync(path.join(__dirname,name),path.join(collector,name));
for(const name of ['Program.cs','SteamLogin.csproj','packages.lock.json'])fs.copyFileSync(path.join(__dirname,'steam-auth',name),path.join(collector,'source/steam-auth',name));
const changeFile=path.join(collector,'CHANGELOG.md');let changes=fs.readFileSync(changeFile,'utf8');
if(!changes.includes('## v1.0.2'))changes=changes.replace('# Dungekon 排队采集器更新记录','# Dungekon 排队采集器更新记录\n\n## v1.0.2 · 2026-12-12 · 游戏 0.53.172\n\n- 修复游戏认证已返回 HTTP 200，却因 terms / terms_ver 的 1.0 或科学记数法数字格式而误判失败的问题。\n- 协议版本按精确整数读取，支持 64 位范围；缺失字段按零处理，异常类型或非整数仍拒绝，不自动接受条款。\n- 保留 Steam 常驻连接、正常 30 秒查询与持久退避；账号、票据、令牌和响应正文不写日志。\n- 新增 14 项数字响应兼容测试；本地新号已完成两次真实查询及退出，复用同一 Steam 助手与游戏会话。');
fs.writeFileSync(changeFile,changes);
for(const file of ['outputs/排队采集器/README.md','outputs/攻略站统计服务/queue-linux-deploy.md','outputs/攻略站-Linux排队服务部署.md','work/portal/dual-app-deploy.md']){
 const full=path.join(root,file);let text=fs.readFileSync(full,'utf8');
 text=text.replace(/^# 普通 Linux 双应用部署 · 网站 1\.12\.0 \/ 采集器 1\.0\.1/m,'# 普通 Linux 双应用部署 · 网站 1.12.0 / 采集器 1.0.2').replace('独立版本号 **v1.0.1**','独立版本号 **v1.0.2**');
 text=text.replace(/## 当前实测边界[\s\S]*?(?=## 安装两个应用)/,'## 当前实测边界\n\n采集器 v1.0.2 已修复后端认证响应中整数值浮点数（例如 1.0）的解析兼容问题；响应兼容自测 14 项。Windows 本地已用实际小号完成 Steam 登录、游戏认证和两次间隔 30 秒的角色选择／退出，复用同一 Steam 助手与游戏会话。\n\n本地成功与目标 Linux 真实采样分别验收。服务器若收到 HTTP 429，保留退避截止时间，升级或重启不提前绕过。30 分钟是采集器的限流退避策略，不代表官方保证的冷却期限。\n\n账号、票据、令牌和响应正文不进入日志或网站。其他架构不适用本 Linux x64 二进制包。\n\n');
 fs.writeFileSync(full,text);
}
console.log('Collector v1.0.2 sources and deployment documentation synchronized; website pages unchanged.');
