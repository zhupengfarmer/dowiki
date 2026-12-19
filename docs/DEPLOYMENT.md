# Linux 部署

当前两个域名共用一个站点服务和数据库：`do.baizhigame.cn`、`dungekon.baizhigame.cn`。Nginx 配置与证书分别按域名管理，现有服务名为 `dungekon-wiki`，上游 `127.0.0.1:3000`。

## 发布来源

1. 从 Git 的指定提交或标签检出，执行 `npm test` 和相关变更测试。
2. 配置 Godot 4.6.2，执行 `npm run prepare:engine`、`npm run test:engine`。
3. 在已提交且工作区干净的版本上执行 `npm run package`，得到 `outputs/dowiki-vX.Y.Z-full.tar.gz` 和 SHA256。完整包可独立铺设当前站点，不需要串联旧补丁；包内不含 Godot 可执行文件。
4. 在服务器解压到新的只读发布目录，安装或复用可执行的 Linux Godot 4.6.2。`planner-engine/` 与服务代码位于 `public/` 外，严禁直接暴露整个发布目录。
5. 若包中没有 `.godot/global_script_class_cache.cfg`，先在服务用户可写的引擎目录用 `godot --headless --editor --import --path <引擎目录>` 生成缓存，确认无脚本错误后再切换服务。已执行 `prepare:engine` 的构建会包含这份注册缓存。

## 服务环境

参考 `deploy/wiki.env.example`，实际环境文件保存在服务器 ` /etc/dungekon-wiki/wiki.env`，不提交 Git。

```ini
HOST=127.0.0.1
PORT=3000
WIKI_ROOT=/opt/dungekon-wiki/releases/vX.Y.Z/public
STATS_DATA_DIR=/var/lib/dungekon-wiki
TRUST_PROXY_CIDRS=127.0.0.1/32,::1/128
PUBLIC_ORIGIN=
PLANNER_ENGINE=/opt/dungekon-wiki/releases/vX.Y.Z/planner-engine
PLANNER_GODOT=/你的可复用运行时目录/godot
PLANNER_RUNTIME=/var/lib/dungekon-wiki/planner-runtime
```

`PUBLIC_ORIGIN` 留空时，现有程序逐个请求检查 Origin 的 Host 是否与请求 Host 一致；Nginx 必须传递 `Host $host`，只绑定两个认可的域名。不要改为 `*` 或去掉 Origin 校验。两个域名分别签发证书，并由 `certbot-renew.timer` 自动续期，续期后检查并重载 Nginx。

## 持久数据与回滚

升级前使用 SQLite 一致性备份保留 `visits.sqlite`、`builds.sqlite`，保留原有 `ip-hash.key`。不要以仓库内容覆盖 `/var/lib/dungekon-wiki/`，不要把这些文件提交 Git。现有原子切换与数据库备份流程可参考 `work/portal/deploy-update-0180.sh`，其中的版本、包哈希和基线路径是历史值，不能直接复用于新版本。

切换服务的发布路径，保留之前的 systemd override，检查服务状态和错误日志。验证两个域名的 HTTPS、HTTP 跳转、中英文深层页面、静态资源、统计、共享配装、同源计算请求和私有路径 404；计算接口繁忙时按既有机制等待重试。失败时恢复原 override 并重启原发布。排队服务继续 inactive/disabled。

## 浏览器本地数据

两个域名共用服务器数据，浏览器草稿与配装所有权标识依域名保存在本地，不会自动跨域迁移。旧域名继续可访问。
