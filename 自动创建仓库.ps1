# 自动创建 GitHub 仓库并推送代码
# 需要 GitHub Personal Access Token

param(
    [string]$GitHubToken = ""
)

Write-Host "🚀 自动创建 GitHub 仓库并推送代码" -ForegroundColor Cyan
Write-Host ""

# 如果没有提供 token，提示用户输入
if ([string]::IsNullOrWhiteSpace($GitHubToken)) {
    Write-Host "需要 GitHub Personal Access Token 来创建仓库" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "获取 Token 的方法：" -ForegroundColor Cyan
    Write-Host "1. 访问：https://github.com/settings/tokens" -ForegroundColor Gray
    Write-Host "2. 点击 'Generate new token' -> 'Generate new token (classic)'" -ForegroundColor Gray
    Write-Host "3. 选择权限：repo (全部权限)" -ForegroundColor Gray
    Write-Host "4. 生成并复制 token" -ForegroundColor Gray
    Write-Host ""
    $GitHubToken = Read-Host "请输入你的 GitHub Personal Access Token" -AsSecureString
    $GitHubToken = [Runtime.InteropServices.Marshal]::PtrToStringAuto(
        [Runtime.InteropServices.Marshal]::SecureStringToBSTR($GitHubToken)
    )
}

if ([string]::IsNullOrWhiteSpace($GitHubToken)) {
    Write-Host "❌ Token 不能为空" -ForegroundColor Red
    exit 1
}

$repoName = "mcp-server-time"
$repoDescription = "A simple Model Context Protocol (MCP) server for getting current time with timezone support"
$username = "guanxiong-shen"

Write-Host "正在创建仓库：$repoName" -ForegroundColor Cyan

# 创建仓库的 JSON 数据
$body = @{
    name = $repoName
    description = $repoDescription
    private = $false
    auto_init = $false
} | ConvertTo-Json

# 调用 GitHub API 创建仓库
try {
    $headers = @{
        "Authorization" = "token $GitHubToken"
        "Accept" = "application/vnd.github.v3+json"
        "User-Agent" = "PowerShell"
    }
    
    $response = Invoke-RestMethod -Uri "https://api.github.com/user/repos" `
        -Method Post `
        -Headers $headers `
        -Body $body `
        -ContentType "application/json"
    
    Write-Host "✅ 仓库创建成功！" -ForegroundColor Green
    Write-Host "仓库 URL: $($response.html_url)" -ForegroundColor Cyan
    Write-Host ""
    
    # 检查远程仓库是否已配置
    $remoteUrl = git remote get-url origin 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "配置远程仓库..." -ForegroundColor Cyan
        git remote add origin $response.clone_url
    } else {
        Write-Host "更新远程仓库地址..." -ForegroundColor Cyan
        git remote set-url origin $response.clone_url
    }
    
    Write-Host "✅ 远程仓库已配置" -ForegroundColor Green
    Write-Host ""
    
    # 推送代码
    Write-Host "📤 正在推送代码..." -ForegroundColor Cyan
    git push -u origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ 代码已成功推送到 GitHub！" -ForegroundColor Green
        Write-Host ""
        Write-Host "仓库地址：$($response.html_url)" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "下一步：" -ForegroundColor Yellow
        Write-Host "1. 发布到 npm：npm publish --access public" -ForegroundColor Gray
        Write-Host "2. 创建 GitHub Release" -ForegroundColor Gray
        Write-Host "3. 提交到 MCP Registry：https://github.com/mcp" -ForegroundColor Gray
    } else {
        Write-Host ""
        Write-Host "❌ 推送失败，请检查错误信息" -ForegroundColor Red
    }
    
} catch {
    Write-Host ""
    Write-Host "❌ 创建仓库失败" -ForegroundColor Red
    Write-Host "错误信息：$($_.Exception.Message)" -ForegroundColor Red
    Write-Host ""
    Write-Host "请检查：" -ForegroundColor Yellow
    Write-Host "1. Token 是否正确" -ForegroundColor Gray
    Write-Host "2. Token 是否有 repo 权限" -ForegroundColor Gray
    Write-Host "3. 网络连接是否正常" -ForegroundColor Gray
    Write-Host ""
    Write-Host "或者手动创建仓库：" -ForegroundColor Yellow
    Write-Host "访问：https://github.com/new" -ForegroundColor Gray
}
