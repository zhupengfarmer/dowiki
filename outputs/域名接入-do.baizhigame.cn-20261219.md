# 新域名接入记录

已将 `https://do.baizhigame.cn/` 接入现有攻略站。原域名 `https://dungekon.baizhigame.cn/` 继续服务，两个域名共用站点版本 v1.23.0、游戏资料 0.53.180、统计数据库及配装分享数据库。本次仅调整部署配置，没有发布新的网站版本。

- DNS：`do.baizhigame.cn` 的 A 记录指向 `39.107.31.237`。
- 新增 Nginx 配置：`/www/server/panel/vhost/nginx/html_do.baizhigame.cn.conf`，保留原域名配置。
- HTTP 自动转向当前域名的 HTTPS，保留路径和查询参数；ACME 验证目录正常开放。
- 新域名使用独立 Let's Encrypt 证书，到期时间 2027-03-19；复用启用中的 `certbot-renew.timer`，证书续期后检查并重载 Nginx。
- `/etc/dungekon-wiki/wiki.env` 中 `PUBLIC_ORIGIN` 留空，使用程序现有的 Origin 与当前 Host 一致校验。Nginx 传递实际 Host；外站 Origin 仍被拒绝。未来部署应保留此设置，以支持两个域名。
- 服务器备份及验收结果：`/opt/dungekon-wiki/backups/20261219-domain-do/`。配置备份包含私密环境变量，应只供管理员访问。

验收通过：两个域名各 12 个中英文页面、5 项静态资源、HTTP 跳转、HTTPS 证书、统计读取、配装分享列表、完整基础配装计算结果。三类写入接口的同源校验通过，外站请求返回 403；统计和分享校验使用无效请求，未创建测试访问记录或分享。另由本地公网客户端确认两个域名共 14 项页面、接口及资源正常响应。

原有本地草稿和配装所有权标识由浏览器按域名保存，不会自动跨域名迁移；原域名仍可正常使用。

本地验证记录：`work/logs/domain-do-20261219/`。任务未启动额外测试服务；一次性 SSH 凭据文件已自动删除。
