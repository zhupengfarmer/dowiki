# DUNGEKON Wiki / 地下城冒险手册

中英文游戏 Wiki、分阶段开荒攻略、资料搜索、怪物面板、伤害机制与配装模拟、配装分享。

- 代码仓库：[zhupengfarmer/dowiki](https://github.com/zhupengfarmer/dowiki)
- 网站：[do.baizhigame.cn](https://do.baizhigame.cn/) · [dungekon.baizhigame.cn](https://dungekon.baizhigame.cn/)
- 当前代码与线上站点 **v1.25.0**，游戏资料 **0.53.182**；[上线与回归记录](docs/maintenance/2026-12-28-release-1250.md)。2026-12-20 将已有项目迁入 Git，迁移本身未改变线上版本。
- [以太软泥冲 12000 层：双终极护符、腰裤与魔方](outputs/以太软泥12000层构筑-0.53.182.md) · [离线模拟记录](docs/maintenance/2026-12-24-ooze-0182.md)
- [元素师打击流冲 12000 层：无魔方、无巅峰](outputs/元素师打击流12000层-0.53.182.md) · [测试记录](docs/maintenance/2026-12-25-elementalist-strikes.md)

## 运行

需要 Node.js 22.13+，运行网站不需要安装 npm 依赖。

```powershell
git clone https://github.com/zhupengfarmer/dowiki.git E:/codex/Projects/dowiki
cd E:/codex/Projects/dowiki
$env:TEMP="$PWD/work/tmp"
$env:TMP=$env:TEMP
$env:TMPDIR=$env:TEMP
npm start
```

打开 `http://127.0.0.1:3000/`，英文站为 `/en/`。默认仅监听本机，测试数据保存在忽略提交的 `work/private/` 中。部署到 Linux 时使用 [部署说明](docs/DEPLOYMENT.md) 配置反向代理和持久数据目录。

## 配装计算引擎

仓库包含计算引擎源码，没有捆绑 Godot 可执行文件。使用已安装的 Godot **4.6.2**，设置 `PLANNER_GODOT`，先生成脚本类缓存：

```powershell
$env:PLANNER_GODOT='你的 Godot 4.6.2 可执行文件绝对路径'
npm run prepare:engine
npm run test:engine
npm start
```

Linux 使用相同环境变量和命令，Godot 需要可执行权限。未配置运行时不影响 Wiki 浏览；配装计算接口会报告引擎不可用。

## 检查与打包

维护翻译及图片工具时，先执行 `npm ci` 安装已锁定的开发依赖。网站服务本身无需这些依赖。

```powershell
npm test
npm run package
npm run test:package
```

`npm test` 检查中英文 HTML 资源引用、JavaScript 语法、版本一致性、可疑私密文件和服务接口。`npm run test:engine` 验证当前版本的 33 组原生案例和完整接口结果，需要 Godot。`npm run package` 从当前 Git 快照生成完整部署包，重建压缩资源，不依赖旧的增量包；运行时另行安装。`npm run test:package` 解包后核验文件哈希、服务和全部配装向量，需要设置 `PLANNER_GODOT`。

## 目录

| 目录 | 内容 |
| --- | --- |
| `outputs/攻略站/` | 已上线的完整中英文站点、静态资源、数据与配装前端 |
| `outputs/攻略站统计服务/` | Node 服务、配装分享、统计及直播信息服务 |
| `work/portal/` | Wiki 生成器、样式组件、翻译字典、维护与测试脚本 |
| `work/deps/planner-engine/` | 配装计算引擎源码及完整结果测试向量 |
| `work/attributes/`、`outputs/recovered/` | 资料生成与数值维护所需的表格和脚本基线 |
| `docs/`、`CHANGELOG.md` | 维护流程、部署说明及历史版本索引 |
| `outputs/*.md`、`outputs/*交付清单.json` | 原有更新说明、验收和交付记录 |

历史项目采用增量维护，旧的基础构建脚本不能直接重放为当前完整版本。**当前已发布快照是可运行基线**；修改前阅读 [维护说明](docs/MAINTENANCE.md)，不要逐个执行所有历史更新脚本。

仓库不包含玩家账号、密码、会话、数据库或服务器密钥。网站素材与游戏数据的权利归原权利人；迁入本仓库不额外授予这些内容的再分发或商业使用许可。
