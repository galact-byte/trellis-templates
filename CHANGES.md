# 修改记录 — Trellis 测试规范模板

## 2026-11-04 — 新增通用游戏测试模板

### 背景与目标
- 创建单仓库多模板的最小目录与索引，首个模板提供通用游戏 QA 方法，汉化为按需专项。

### 影响与兼容性
- 模板目标为 Trellis 原生 spec 目录结构；不包含游戏数据，不修改任何现有游戏或全局工具。
- 既有项目更新先备份并比较差异，回退恢复本地规范备份，不自动覆盖项目事实。

### 文件与实现
| 操作 | 路径 | 说明 |
| --- | --- | --- |
| 新增 | `README.md`、`index.json`、`.gitignore` | 安装说明、模板索引与本地配置隔离 |
| 新增 | `specs/game-testing/index.md` | 首次接入与项目本地事实契约 |
| 新增 | `specs/game-testing/testing/index.md` | 测试读取入口、通用检查与验收 |
| 新增 | `specs/game-testing/testing/evidence-and-reporting.md` | 证据、问题分类与报告 |
| 新增 | `specs/game-testing/testing/save-data-safety.md` | 原进度保护、授权改档与还原账本 |
| 新增 | `specs/game-testing/testing/coverage-and-handoff.md` | 覆盖、回归与交接 |
| 新增 | `specs/game-testing/testing/tooling-and-environment.md` | 工具能力与操作边界 |
| 新增 | `specs/game-testing/testing/specialized-checks.md` | 本地化、性能、显示与兼容专项 |
| 新增 | `CHANGES.md` | 变更及真实验证状态 |

### 验证
- `python -m json.tool index.json`：JSON 语法检查通过。
- `python -` 内联静态校验：11 个允许文件、9 个 Markdown 本地链接全部通过；索引版本/类型/目标目录、路径不越界、UTF-8、文件末尾换行和无尾随空格检查通过。
- 模板污染与凭据模式扫描通过：spec 中无本机绝对路径、旧游戏标识、无关开发层、待填正文或令牌模式。该扫描不替代远程拉取与实际游戏验证。
- 真实 `trellis init --pi --yes --no-monorepo --registry git@github.com:galact-byte/trellis-templates#main --template game-testing`：采用仅对子进程生效的本地 Git 源映射，7 个 spec 文件内容完全一致；未生成 frontend/backend；`get_context.py --mode packages` 识别 `testing`；安装目录未包含现有登录令牌。此为本地源检查，不冒充远程认证成功。
- 远程已创建为私有仓库，API 回读 `private=true`、默认分支 `main`；初始提交 `aa227a7` 推送后已通过 `git ls-remote` 回读。

### 已知限制与后续
- 远程 init 尚未通过：测试机 GitHub DNS 查询返回回环地址，路由器 DNS 查询超时；已有 Git 配置的 TLS backend 与当前 Git 不兼容。实际远程 init 的 CLI 虽退出 0，日志包含 clone 失败，未安装模板，不能按成功报告。未修改系统 DNS、全局 Git、SSH 或安全设置。
- README 区分已通过的本地安装检查与待完成的远程拉取，并提供仅当次调用使用现有 gh 认证的方式；完整远程接入仍需网络与 Git 访问恢复后复验。
- 本次不代表任何游戏已经完成测试，不包含游戏问题修复。
