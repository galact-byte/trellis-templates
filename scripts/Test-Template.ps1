param(
    [string]$WorkRoot = 'E:\DevData',
    [string]$Developer = 'galact',
    [string]$Proxy = ''
)

& {
    $ErrorActionPreference = 'Stop'
    $previous = @{}
    foreach ($name in @('HTTP_PROXY', 'HTTPS_PROXY', 'NODE_USE_ENV_PROXY', 'GIGET_AUTH')) {
        $previous[$name] = [Environment]::GetEnvironmentVariable($name, 'Process')
    }
    $entered = $false
    try {
        $dir = Join-Path $WorkRoot ('trellis-check-' + [Guid]::NewGuid().ToString('N'))
        New-Item -ItemType Directory -Path $dir -ErrorAction Stop | Out-Null
        Push-Location -LiteralPath $dir
        $entered = $true
        Write-Host "验证目录：$dir"
        if ($Proxy) {
            $env:HTTP_PROXY = $Proxy
            $env:HTTPS_PROXY = $Proxy
            $env:NODE_USE_ENV_PROXY = '1'
        }
        $env:GIGET_AUTH = gh auth token
        if ($LASTEXITCODE -ne 0 -or -not $env:GIGET_AUTH) { throw 'GitHub 认证不可用' }
        $initArgs = @(
            'init', '--pi', '-u', $Developer, '--yes', '--no-monorepo'
            '--registry'
            'gh:galact-byte/trellis-templates/specs/game-testing#main'
        )
        trellis @initArgs
        if ($LASTEXITCODE -ne 0) { throw 'Trellis 初始化失败，请保留输出' }

        $spec = Join-Path $dir '.trellis\spec'
        $expected = @(
            'index.md'
            'testing/index.md'
            'testing/coverage-and-handoff.md'
            'testing/evidence-and-reporting.md'
            'testing/save-data-safety.md'
            'testing/specialized-checks.md'
            'testing/tooling-and-environment.md'
        )
        if (-not (Test-Path -LiteralPath $spec -PathType Container)) {
            throw '没有安装规范，请保留输出；不要在游戏目录重试'
        }
        if ((Test-Path "$spec/frontend") -or (Test-Path "$spec/backend")) {
            throw '已回落默认开发规范，不能视为成功'
        }
        $files = @(Get-ChildItem -LiteralPath $spec -Recurse -File -Force)
        if ($files.Count -ne $expected.Count) { throw '规范文件数量不符，请核对模板版本' }
        foreach ($relative in $expected) {
            $file = Join-Path $spec $relative
            if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
                throw "缺少规范：$relative"
            }
            if ([string]::IsNullOrWhiteSpace((Get-Content -LiteralPath $file -Raw -Encoding UTF8))) {
                throw "规范为空：$relative"
            }
        }
        Write-Host "目录与非空检查通过：$($expected.Count) 份规范。接入前仍需核对正文。"
        Write-Host "验证目录保留在：$dir"
    } finally {
        foreach ($name in $previous.Keys) {
            if ($null -eq $previous[$name]) {
                Remove-Item -LiteralPath "Env:$name" -ErrorAction SilentlyContinue
            } else {
                [Environment]::SetEnvironmentVariable($name, $previous[$name], 'Process')
            }
        }
        if ($entered) { Pop-Location }
    }
}
