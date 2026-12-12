# 修改记录 — Trellis 模板市场

## 2026-12-13 — 独立分发开发规范和 TDD 工作流

- 目标：让项目规范和测试驱动流程独立于 CLI 更新。原有 `specs/game-testing` 内容和路径保持不变。
- 内容：`index.json` 增加十三套规范和一个工作流，涵盖应用开发、游戏汉化、便携交付、文档自动化、角色配装、转录字幕、Windows 批处理和文件迁移。新增规范位于 `specs/`，工作流及其许可位于 `workflows/tdd/`。
- 验证：用隔离 Git 仓库模拟默认市场，八套规范均在断网条件下成功初始化并与来源逐文件比对（忽略换行差异）。另从本地目录加载游戏测试规范、六套专项规范和 TDD，逐文件比对规范并检查三个测试先行提示位置。索引与 README 本地链接检查通过。
- 兼容性：默认市场需要支持 `trellis templates` 的 CLI。已有项目不会自动更新。远端发布后仍需验证匿名访问与首次下载。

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
| 新增 | `scripts/Test-Template.ps1` | 独立空目录验证、可选代理、现有认证与失败检查 |

### 验证
- `python -m json.tool index.json`：JSON 语法检查通过。
- `python -` 内联静态校验：11 个允许文件、9 个 Markdown 本地链接全部通过；索引版本/类型/目标目录、路径不越界、UTF-8、文件末尾换行和无尾随空格检查通过。
- 模板污染与凭据模式扫描通过：spec 中无本机绝对路径、旧游戏标识、无关开发层、待填正文或令牌模式。该扫描不替代远程拉取与实际游戏验证。
- 真实 `trellis init --pi --yes --no-monorepo --registry git@github.com:galact-byte/trellis-templates#main --template game-testing`：采用仅对子进程生效的本地 Git 源映射，7 个 spec 文件内容完全一致；未生成 frontend/backend；`get_context.py --mode packages` 识别 `testing`；安装目录未包含现有登录令牌。此为本地源检查，不冒充远程认证成功。
- 远程已创建为私有仓库，API 回读 `private=true`、默认分支 `main`；初始提交 `aa227a7` 推送后已通过 `git ls-remote` 回读。
- 网络恢复后，用户在独立空目录用 PowerShell 参数数组及现有 gh 认证完成真实远程 `init`。助手随后逐字节核验全部 7 个 spec 文件，与已发布模板完全一致；不存在 frontend/backend；`get_context.py --mode packages` 仅识别 testing 层；扫描安装目录 107 个文件，未包含当前登录令牌。
- README 简化为用途、单条脚本命令、接入与更新、验收限制；完整 PowerShell 流程移至 `scripts/Test-Template.ps1`，每次自动新建空目录，不在现有游戏项目初始化。
- PowerShell 7 本地可控测试通过 20 个场景：启用/不启用代理各覆盖成功、认证失败、CLI 非零退出/异常、无规范、默认规范回落、缺文件、文件名错误、空文件及多余文件；验证参数传递、空目录隔离、原目录和四项环境变量恢复。修正原本不存在的变量应删除而不是恢复为空字符串的边界。
- 新脚本使用此前已通过真实远程验证的源和参数；上述 20 个场景使用本地可控命令，未将其算作新增的真实网络成功次数。

### 已知限制与后续
- 线路仍可能波动：实际追踪曾观察到 API 认证跳转成功、codeload HEAD 返回 200，但 codeload GET 在 TLS 阶段 ECONNRESET；网络恢复后同一直接目录源命令安装成功，不能把之前失败认定为模板或 Token 错误。未修改系统 DNS、全局 Git、SSH 或安全设置。
- Trellis 下载失败时可能退出 0 并回落到默认规范，必须检查实际文件，不能只凭退出码宣称成功。默认前后端规范由安装包本地生成，不能用其初始化速度证明远程链路健康。
- SSH Git 方式仍是未在本机通过远程验证的备选，不将 HTTPS 下载成功等同于 SSH 认证成功。
- 本次不代表任何游戏已经完成测试，不包含游戏问题修复。
