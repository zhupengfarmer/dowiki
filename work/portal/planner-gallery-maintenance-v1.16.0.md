# 配装广场维护（1.16.0）

当前站点及计算引擎均为 1.16.0，游戏仍为 0.53.172。`/planner/` 和 `/en/planner/` 默认进入 `planner-gallery.js` 的公开列表；`#new`、`#edit` 打开编辑器，旧 `#build=DK1-…` 继续兼容，`#shared=<UUID>` 从服务载入公开快照。页面使用站点根目录 `<base>`，因此内部分享链接必须包含当前 pathname，不能只输出 `href="#shared=…"`。

新增 `planner-gallery-service.cjs`：列表与详情 GET、发布 POST、所有者撤回 DELETE，均位于 `/api/planner/builds`。独立 `builds.sqlite` 位于原持久数据目录，升级不可覆盖。浏览器生成 32 字节随机撤回凭据，服务只保存其 HMAC；不要求访客提供游戏账号。重复发布由所有者摘要和构筑摘要去重；每来源每小时 20 次新分享，名称仅作纯文本展示，最大 60 个 UTF-16 字符单位。数据库与统计密钥都纳入备份。

Linux 原生 `OS.read_string_from_stdin()` 会截断较长请求。服务把规范化 JSON 写到运行目录 `tmp/request-<UUID>.json`，stdin 只发送 `PLANNER_FILE <私有路径>`；完成、报错、超时都清理请求文件。不得改回整份 JSON 单行传递。相同构筑的并发请求共用计算任务。进程回调必须验证当前子进程身份，防止旧进程退出影响新进程。

初始敌方状态曾被设为 600000 毫秒，刷新 DOT 时继承这段错误长持续时间，既夸大伤害也导致 12 目标组合超时。现在按 1 级原生持续时间加构筑持续时间加成初始化，后续自然刷新。生产计算用 `qa_compact` 汇总每类伤害和主目标伤害并保留首个代表命中，不能再按 12000 行截断结算。原始逐命中记录保留用于对照测试；两种观察方式均须与未改动 Sim 比较状态、事件、RNG、属性和实际扣血。

条件数值修改通过 `calculationChanged` 更新状态并重新计算，尽量保留现有输入节点；新增／移除条件需要重绘时恢复 details、焦点和滚动位置。可用自身增益的选项缓存与当前伤害结果分离，失败时保留选项，但必须清除旧伤害数值。伤害乘区展开状态跨等待和重试保留。

维护入口：`prepare-planner-gallery-release.cjs`、`package-planner-gallery.ps1`、`planner-gallery-deploy.md`。打包包括私有 `planner-gallery-service.cjs` 与 `check-large.json`。部署脚本 `deploy-v1.16.0.sh` 在原发布模板之外增加了持久 SQLite 的 VACUUM INTO 备份，未来生成新部署脚本时保留这一项。Linux 预检必须同时运行 675 字节和 2308 字节两套向量，后者覆盖原 stdin 截断问题。部署依旧保持排队采集服务 inactive/disabled。

新增验证：`test-planner-support-regression.cjs`（881 组合）、`test-planner-gallery-api.cjs`（持久化、去重、分页、限额、权限）、`test-planner-gallery-browser.cjs`（中英、三个桌面宽度、发布／打开／刷新／撤回、失败重试保留选项）、`test-planner-linux-production.cjs`。原生对照现在覆盖 652 构筑、两种观察模式，共 157784 次检查。线上浏览器测试的临时分享必须在 finally 中撤回；CDP 同文档 hash 导航仍会保留上一构筑的全局对象，测试必须等待载入完成，不能仅等待 `window.BuildPlanner` 已存在。
