<p align="center"><img src="assets/header.png" alt="Trellis 模板市场" width="100%"></p>

<p align="center"><strong>14 套项目规范 · 1 套测试驱动工作流</strong><br>按项目选择要检查的内容，再决定是否使用测试驱动开发。</p>

<p align="center"><a href="#快速开始">快速开始</a> · <a href="#选择模板">浏览规范</a> · <a href="workflows/tdd/workflow.md">TDD 工作流</a> · <a href="https://github.com/galact-byte/Trellis">Trellis CLI</a></p>

## 快速开始

安装 Trellis 后，在新项目根目录运行以下命令，即可使用 Python 命令行工具规范和测试驱动工作流。首次下载需要 Git 和网络，无需登录 GitHub。

```bash
trellis init --pi -t market:python-cli --workflow market-tdd
```

将 `--pi` 换成你使用的平台参数，`market:` 后面填写下表中的模板 ID。省略 `--workflow market-tdd` 时使用内置工作流。

<details>
<summary>仍在使用 @galact-byte/trellis 0.8.0？</summary>

这个版本需要显式指定仓库地址：

```bash
trellis init --pi --registry gh:galact-byte/trellis-templates#main -t python-cli
```

要同时启用测试驱动工作流，在命令末尾追加 `--workflow tdd --workflow-source gh:galact-byte/trellis-templates#main`。

</details>

## 选择模板

### 开发语言与应用框架

| 规范 | 模板 ID |
|---|---|
| [Python 命令行工具](specs/python-cli/index.md) | `python-cli` |
| [Python 桌面应用](specs/python-gui/index.md) | `python-gui` |
| [TypeScript / Node.js](specs/typescript-node/index.md) | `typescript-node` |
| [Rust / Tauri 桌面应用](specs/rust-tauri/index.md) | `rust-tauri` |
| [C# / .NET](specs/dotnet/index.md) | `dotnet` |
| [多语言协作仓库](specs/polyglot/index.md) | `polyglot` |

### 游戏与数字内容

| 规范 | 模板 ID |
|---|---|
| [游戏汉化工具](specs/game-localization/index.md) | `game-localization` |
| [通用游戏测试](specs/game-testing/index.md) | `game-testing` |
| [Blender 角色与服装](specs/blender-character/index.md) | `blender-character` |
| [多媒体转录与字幕](specs/media-transcription/index.md) | `media-transcription` |

### Windows 与办公自动化

| 规范 | 模板 ID |
|---|---|
| [Windows 便携应用](specs/windows-portable/index.md) | `windows-portable` |
| [Office 文档自动化](specs/office-automation/index.md) | `office-automation` |
| [Windows 批处理与自动化](specs/windows-automation/index.md) | `windows-automation` |
| [文件整理与迁移](specs/file-migration/index.md) | `file-migration` |

## 更新模板

运行 `trellis templates` 查看可用模板，`trellis templates --refresh` 刷新本地缓存。已有缓存可离线使用。

### 从本地目录使用

在本仓库根目录登记一次 `trellis templates --add .`，然后切换到新项目目录运行：

```bash
trellis init --pi -t local:game-testing --workflow local-tdd
```

本地模式直接读取登记目录。更新模板不会自动修改已有项目。需要更新时，先在空目录生成新版本，再对比合并，保留项目自己的规则和记录。

## 维护模板

新增规范时创建 `specs/<id>/index.md`，相关检查项使用 Markdown 文件。新增工作流时创建 `workflows/<id>/workflow.md`。将模板的 `id`、`type`、`name` 和相对路径 `path` 加入 [index.json](index.json)。同一类型的 ID 不得重复。

[游戏测试验证脚本](scripts/Test-Template.ps1) 用于单独验证旧版 CLI 的远程目录安装，需要 PowerShell 7 和已登录的 GitHub CLI。它只覆盖游戏测试模板，不是安装市场的前置步骤。

测试驱动工作流基于 [Trellis](https://github.com/galact-byte/Trellis) 的原生工作流修改，添加了测试先行与回归要求，沿用 [AGPL-3.0-only](workflows/tdd/LICENSE)。
