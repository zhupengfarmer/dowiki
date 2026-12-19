# 普通 Linux 双应用部署 · 网站 1.12.0 / 采集器 1.0.2 / 游戏 0.53.172

不使用 Docker。网站与排队采集器是两个独立应用、两个系统用户、两个 systemd 服务。两者只通过匿名状态文件交换数据；网站不保存账号，也不访问 Steam 或游戏服务器。

## 文件与更新频率

| 应用 | 安装位置 | 作用 |
| --- | --- | --- |
| Wiki 网站 | `/opt/dungekon-wiki` | 页面、访问统计、读取排队 JSON |
| 排队采集器 | `/opt/dungekon-queue` | 自动登录固定小号，每 30 秒查询排队 |
| 私密配置 | `/etc/dungekon-queue` | 账号密码与原始 maFile，仅采集用户可读 |
| 状态文件 | `/var/lib/dungekon-queue/queue-status.json` | 采集器写、网站只读，不含身份或凭据 |
| 网站统计 | `/var/lib/dungekon-wiki` | 独立访客和访问次数，采集器不读写 |

采集器启动时自动登录；有效游戏会话复用，失效才重新登录。不是每 30 秒退出 Steam 再登录：反复授权可能替换会话并影响排队连续性。正常排队和可进入状态均按 30 秒更新；限流、网络故障、退出失败或服务端要求等待更久时退避。访客每 15 秒读取网站缓存，不额外请求游戏。

采集器先写同目录临时文件再原子替换 JSON，网站不会读到半截文件。采集器停机后旧排位自动隐藏；网站重启不会停止采集。两个服务没有相互的 Requires、PartOf 或停止钩子。单个采集器实例通过独占锁防止重复启动。

首页原有“服务器排队观测”卡片可点击进入 `/queue-monitor/`。导航菜单、侧栏及全站搜索均未增加监控入口。监控页按每次请求展示趋势点和记录，可选最近 30、60、120 次或全部记录，默认最近 60 次；不做小时聚合。排队位置和预计等待可切换，每条记录包含秒级时间、响应状态、排位、预计等待及相邻排位变化。

历史与当前状态写在同一份 JSON 中，保留最多 2,880 次且不超过 24 小时，重启采集器不会清空。认证中的临时状态和正常停止不会额外记为请求。失败请求保留状态，数值为空；中断不补点，图表断线。采集器每次实际请求完成后记录结果；正常间隔 30 秒，故障退避期间不会伪造 30 秒采样。游戏登录接口状态依据最近有效响应，无法确认时不声称服务器正常或停机。

采集器有独立版本号 **v1.0.2**，记录在 `queue-version.json`、启动日志和状态文件的 `collectorVersion` 中。监控页分别展示采集器版本和游戏版本；网站版本在页脚。查询本机采集器版本：`node /opt/dungekon-queue/queue-collector.cjs --version`。网站与采集器可独立升级，不要求版本号相同。

## 当前实测边界

采集器 v1.0.2 已修复后端认证响应中整数值浮点数（例如 1.0）的解析兼容问题；响应兼容自测 14 项。Windows 本地已用实际小号完成 Steam 登录、游戏认证和两次间隔 30 秒的角色选择／退出，复用同一 Steam 助手与游戏会话。

本地成功与目标 Linux 真实采样分别验收。服务器若收到 HTTP 429，保留退避截止时间，升级或重启不提前绕过。30 分钟是采集器的限流退避策略，不代表官方保证的冷却期限。

账号、票据、令牌和响应正文不进入日志或网站。其他架构不适用本 Linux x64 二进制包。

## 安装两个应用

需要 Linux x64、常见 glibc 发行版、Node.js 22.13 或更新版本（网站需要 node:sqlite）、TLS CA 证书及正确系统时间。Steam 登录助手自带 .NET 10 运行时，无需另装 .NET。Alpine/musl、ARM64 需要另行构建。

分别将网站服务部署包解压至 `/opt/dungekon-wiki`，将采集器部署包解压至 `/opt/dungekon-queue`。以下命令供管理员按已有配置调整；已有用户或文件时保留，不要覆盖已有账号和统计数据。

```bash
sudo useradd --system --home-dir /nonexistent --shell /usr/sbin/nologin dungekon
sudo useradd --system --home-dir /nonexistent --shell /usr/sbin/nologin dungekon-queue
sudo install -d -o dungekon -g dungekon -m 700 /var/lib/dungekon-wiki
sudo install -d -o root -g dungekon -m 750 /etc/dungekon-wiki
sudo install -d -o dungekon-queue -g dungekon-queue -m 700 /etc/dungekon-queue
sudo install -d -o dungekon-queue -g dungekon-queue -m 750 /var/lib/dungekon-queue
sudo install -o root -g dungekon -m 640 /opt/dungekon-wiki/wiki.env.example /etc/dungekon-wiki/wiki.env
sudo install -o dungekon-queue -g dungekon-queue -m 600 /opt/dungekon-queue/queue.env.example /etc/dungekon-queue/queue.env
sudo chmod 755 /opt/dungekon-queue/steam-auth/dungekon-steam-login
sudo install -o root -g root -m 644 /opt/dungekon-wiki/dungekon-wiki.service /etc/systemd/system/dungekon-wiki.service
sudo install -o root -g root -m 644 /opt/dungekon-queue/dungekon-queue.service /etc/systemd/system/dungekon-queue.service
```

检查 `command -v node`；若不是 `/usr/bin/node`，分别修改两个服务的 ExecStart。网站程序和 public 需允许网站用户读取；采集程序与 steam-auth 目录需允许采集用户读取。两个应用目录由管理员维护，服务用户不需要写入。

## 放置账号

将本机私密目录中的 `steam-account.json` 和 `authenticator.maFile`，通过你自己的安全传输工具放到服务器 `/etc/dungekon-queue/`。发布包不包含真实凭据。

账号文件格式（这里是占位说明，不是实际凭据）：

```json
{"username":"专用小号登录名","password":"专用小号密码","slot":0}
```

slot 从 0 开始，第一个角色填 0；必须是已有角色。maFile 保持原始 JSON，不要只复制验证码。程序只使用 shared_secret 生成 Steam Guard 登录码，不执行交易或修改验证器。

```bash
sudo chown dungekon-queue:dungekon-queue /etc/dungekon-queue/steam-account.json /etc/dungekon-queue/authenticator.maFile
sudo chmod 600 /etc/dungekon-queue/steam-account.json /etc/dungekon-queue/authenticator.maFile
```

网站用户不在私密目录授权范围内；只通过 SupplementaryGroups=dungekon-queue 读取权限 640 的状态 JSON。不要把密码或 maFile 放在 public、网页环境变量或命令行参数中。

## 启动与查看

编辑网站 wiki.env 中的域名与目录，再启动两个服务：

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now dungekon-queue
sudo systemctl enable --now dungekon-wiki
sudo systemctl status dungekon-queue dungekon-wiki
curl --fail http://127.0.0.1:3000/api/queue-status
```

可分别执行 `sudo systemctl restart dungekon-wiki` 或 `sudo systemctl restart dungekon-queue`，互不启停。

网站 API 只允许匿名 GET，返回状态、排位、预计等待、观测时间、下一次检查时间、游戏／采集器版本和匿名逐次历史，不返回 Steam ID、账号、密码、票据、token 或原始角色数据。网站访问量不改变采样频率。采集器没有对外监听端口。一次响应最多读取 1 MiB 状态文件，历史字段再次白名单过滤；过期时当前数值隐藏，24 小时内历史仍可查看。

状态文件示意（示例数据，不是真实观测）：

```json
{"enabled":true,"state":"queued","scope":"monitor_account","gameVersion":"0.53.172","collectorVersion":"1.0.0","position":37,"etaSeconds":92,"observedAt":"2026-12-12T12:00:00.000Z","nextCheckAt":"2026-12-12T12:00:30.000Z","serverTime":"2026-12-12T12:00:00.000Z","updatedAt":"2026-12-12T12:00:00.000Z","history":[{"at":"2026-12-12T12:00:00.000Z","state":"queued","position":37,"etaSeconds":92}]}
```

## Nginx

在已有 HTTPS 站点配置中，将网页与 API 转发给网站应用，不将私密目录映射到 Web：

```nginx
location / {
    proxy_pass http://127.0.0.1:3000;
    proxy_set_header Host $host;
    proxy_set_header X-Forwarded-For $remote_addr;
    proxy_set_header X-Forwarded-Proto $scheme;
}
```

不要缓存 `/api/queue-status`。本包 API 会处理文件失效、格式错误与过期数据。

## 状态与维护

- 页面展示监测账号当前排位，不代表全服总人数或新玩家位置。账号进入后立即 `/char/leave`，下次正常采样等待 30 秒。
- 进入结果不确定或退出失败时，先处理退出，不发起新的角色进入；未确认退出不会显示可进入。
- Steam 密码错误、Guard 拒绝、游戏资格不足、封禁或明确会话被替换时停止自动重试。改好私密配置或重启采集器再试，避免与其他登录反复争抢。
- 一般会话过期自动重新授权；限流退避。邮件验证显示“需要验证”；游戏协议待确认显示“等待账号确认”，不会代替你同意协议。
- 游戏更新导致登录版本不符时显示“等待版本适配”。更新采集器 queue-game.json 的 build 和实际 PCK SHA256，不能只改网站显示版本。
- 采集器停止并不保证立即取消服务器队列位置；未发现独立队列取消接口。已有角色进入后才可以明确请求退出。
- 查看日志：`sudo journalctl -u dungekon-queue -n 50 --no-pager`。助手的私密标准输出只通过进程管道传输，不写 journal；日志不打印凭据或原始认证响应。
- 更新网站保留 `/var/lib/dungekon-wiki`；更新采集器保留 `/etc/dungekon-queue` 和 `/var/lib/dungekon-queue`。两个应用可分别替换、重启。

## 重新构建 Steam 助手

采集包包含 source/steam-auth、NuGet 锁文件和 THIRD-PARTY-NOTICES.md。可用 .NET 10 SDK 从源码发布：

```bash
dotnet publish source/steam-auth/SteamLogin.csproj -c Release -r linux-x64 --self-contained true -o steam-auth -p:PublishSingleFile=false -p:InvariantGlobalization=true
```

SteamKit2 DLL 未合并，允许替换兼容构建。保留第三方许可、声明与对应源码信息。

## Linux 认证故障修复（v1.0.1）

若默认 Steam 节点无法连接，可在 queue.env 设置 `QUEUE_STEAM_CM_ENDPOINT=cmp1-hkg1.steamserver.net:443`；只允许 Steam 官方域名与 443 端口，继续校验 TLS。节点是否可达取决于服务器网络。

`/var/lib/dungekon-queue/auth-retry.json` 保存白名单错误与退避时间（600 权限），重启不会跳过未到期的限流等待；勿删除该文件来加速重试。日志中的 `gameStatus`、`gameError`、`stage` 可区分认证链路故障。`steam_down` 是该次游戏认证返回的上游错误，不能直接据此判断全服停机。

目标服务器曾出现 HTTP 503 / steam_down，随后触发 Steam 登录限流。服务 active 不等于采样成功；以 queued/available、非空 observedAt 和网站一致显示为验收标准。修复包不会绕过服务端认证或限流。

## Steam 连接常驻（v1.0.1）

采集器运行期间保持 Steam 登录。正常每 30 秒查询游戏排队；游戏会话有效时复用，失效才通过同一 Steam 连接申请新票据和游戏会话。游戏认证 503 或限流不会主动退出 Steam，按退避期限再试。Steam 断线后需要重新连接；服务重启也需重新建立连接，但保留未到期的退避期限。
