# Trellis 模板市场

为 Trellis 项目提供可独立选择的开发规范和工作流。规范告诉助手项目要检查什么，工作流决定任务如何推进。两者可以分别使用。

## 选择模板

| 规范 | 模板 ID |
|---|---|
| [Python 命令行工具](specs/python-cli/index.md) | `python-cli` |
| [Python 桌面应用](specs/python-gui/index.md) | `python-gui` |
| [TypeScript / Node.js](specs/typescript-node/index.md) | `typescript-node` |
| [Rust / Tauri 桌面应用](specs/rust-tauri/index.md) | `rust-tauri` |
| [C# / .NET](specs/dotnet/index.md) | `dotnet` |
| [游戏汉化工具](specs/game-localization/index.md) | `game-localization` |
| [通用游戏测试](specs/game-testing/index.md) | `game-testing` |
| [多语言协作仓库](specs/polyglot/index.md) | `polyglot` |
| [Windows 便携应用](specs/windows-portable/index.md) | `windows-portable` |
| [Office 文档自动化](specs/office-automation/index.md) | `office-automation` |
| [Blender 角色与服装](specs/blender-character/index.md) | `blender-character` |
| [多媒体转录与字幕](specs/media-transcription/index.md) | `media-transcription` |
| [Windows 批处理与自动化](specs/windows-automation/index.md) | `windows-automation` |
| [文件整理与迁移](specs/file-migration/index.md) | `file-migration` |

使用支持 `trellis templates` 的 [Trellis CLI](https://github.com/galact-byte/Trellis)，在新项目中运行：

```bash
trellis templates
trellis init --pi -t market:python-cli --workflow market-tdd
```

`--pi` 可换成所用平台。`--workflow market-tdd` 选择[测试驱动工作流](workflows/tdd/workflow.md)，省略时使用 CLI 内置流程。首次获取默认市场需要 Git 和仓库访问权限，已有缓存时可离线使用。

## 从本地目录使用

在本仓库根目录登记一次 `trellis templates --add .`，然后切换到新项目目录运行：

```bash
trellis init --pi -t local:game-testing --workflow local-tdd
```

本地模式直接读取登记目录。使用默认市场时，运行 `trellis templates --refresh` 刷新缓存。两种方式都不会自动更新已有项目。需要更新时，先在空目录生成新版本，再对比合并，保留项目自己的规则和记录。

## 维护模板

新增规范时创建 `specs/<id>/index.md`，相关检查项使用 Markdown 文件。新增工作流时创建 `workflows/<id>/workflow.md`。将模板的 `id`、`type`、`name` 和相对路径 `path` 加入 [index.json](index.json)。同一类型的 ID 不得重复。

[游戏测试验证脚本](scripts/Test-Template.ps1) 用于单独验证旧版 CLI 的远程目录安装，需要 PowerShell 7 和已登录的 GitHub CLI。它只覆盖游戏测试模板，不是安装市场的前置步骤。

测试驱动工作流基于 [Trellis](https://github.com/galact-byte/Trellis) 的原生工作流修改，添加了测试先行与回归要求，沿用 [AGPL-3.0-only](workflows/tdd/LICENSE)。
