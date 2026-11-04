# Trellis 测试规范模板

一个私有仓库，按目录提供可复用的 spec 模板。当前模板：[通用游戏测试](specs/game-testing/index.md)，覆盖一般游戏 QA；汉化只是可选专项。

## 安装到新游戏项目

需要已有 Trellis、Git 和可访问本私有仓库的 GitHub 认证。当前适配目标是 Trellis 0.6.17；无需安装额外客户端或修改全局认证。

在新游戏的项目目录中使用直接目录源：

```bash
GIGET_AUTH="$(gh auth token)" trellis init --registry gh:galact-byte/trellis-templates/specs/game-testing#main --pi -u galact
```

Windows PowerShell 可仅为本次调用提供已有认证，用完恢复原环境：

```powershell
$previous = $env:GIGET_AUTH
try {
    $env:GIGET_AUTH = gh auth token
    if ($LASTEXITCODE -ne 0 -or -not $env:GIGET_AUTH) { throw 'GitHub 认证不可用' }
    trellis init --registry gh:galact-byte/trellis-templates/specs/game-testing#main --pi -u galact
} finally {
    $env:GIGET_AUTH = $previous
}
```

不要把令牌填入命令文本、配置或文件，不开启命令追踪或输出环境变量。`gh` 已登录并不意味着下载器会自动采用其认证。没有有效权限时，请先由仓库管理员确认访问资格，不降低安全控制。

**验证状态：模板内容已通过真实 Trellis 0.6.17 CLI 的本地 Git 源安装检查；远程库已确认私有并推送，远程 init 仍受测试机网络限制，尚未通过。** 本地检查确认 7 个 spec 文件与源内容一致、没有默认前后端层且可识别 `testing` 层。这不代表上述远程命令或任何游戏已测试通过。

仓库还提供标准 [index.json](index.json)，便于以后增加模板。已有可用 SSH Git 认证的环境也可使用原生 Git 后端选择模板：

```bash
trellis init --registry git@github.com:galact-byte/trellis-templates#main --template game-testing --pi -u galact
```

Trellis 0.6.17 的私有 HTTP 索引探测不会自动携带下载令牌，因此不推荐把根 `gh:` 源与 `--template` 组合使用。直接目录方式不依赖私有索引读取；Git 后端仍需本机 Git 认证与网络正常。

## 确认安装结果

- 检查 `.trellis/spec/index.md` 与 `testing/` 中的文件是否完整，内容是否与本仓库模板一致；不应额外生成与本模板无关的开发层。
- 即使命令退出成功，也要检查实际文件：下载失败可能回落到默认规范。
- 从安装后的 `index.md` 开始，首次只核实当前游戏并建立本地事实契约，不需要读取任何旧游戏项目。

断网、超时或权限失败时停止接入，不宣称模板已安装。保留已有规范，确认网络、登录权限和源引用后，在隔离空目录重试；分享日志前清除敏感信息。

## 更新与扩展

更新先在隔离目录拉取并比较差异，备份本地规范后只合并需要的通用规则。不要在已有游戏项目直接使用 `--overwrite`，不要覆盖项目事实、存档或测试记录；需要回退时恢复更新前的规范备份。

以后新增模板只需加入实际有内容的 `specs/<模板名>/`，再追加对应索引条目。仓库不收录游戏资源、截图、日志、存档、本机路径或凭据。
