# 完整自动化脚本：创建 GitHub 仓库、推送代码、验证

param(
    [string]$GitHubToken = $env:GITHUB_TOKEN
)

$ErrorActionPreference = "Stop"

Write-Host "🚀 开始自动化流程..." -ForegroundColor Cyan
Write-Host ""

# 如果没有提供 token，提示用户输入
if ([string]::IsNullOrWhiteSpace($GitHubToken)) {
    Write-Host "需要 GitHub Personal Access Token 来创建仓库" -ForegroundColor Yellow
    Write-Host "获取 Token: https://github.com/settings/tokens" -ForegroundColor Gray
    Write-Host ""
    $secureToken = Read-Host "请输入 GitHub Token" -AsSecureString
    $BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureToken)
    $GitHubToken = [System.Runtime.InteropServices.Marshal]::PtrToStringAuto($BSTR)
}

if ([string]::IsNullOrWhiteSpace($GitHubToken)) {
    Write-Host "❌ Token 不能为空" -ForegroundColor Red
    exit 1
}

$repoName = "mcp-server-time"
$repoDescription = "A simple Model Context Protocol (MCP) server for getting current time with timezone support"
$repoUrl = "https://github.com/guanxiong-shen/$repoName"

Write-Host "📦 步骤 1: 创建 GitHub 仓库..." -ForegroundColor Cyan

# 创建仓库
$body = @{
    name = $repoName
    description = $repoDescription
    private = $false
    auto_init = $false
} | ConvertTo-Json

try {
    $headers = @{
        "Authorization" = "token $GitHubToken"
        "Accept" = "application/vnd.github.v3+json"
        "User-Agent" = "PowerShell-MCP-Time-Server"
    }
    
    $response = Invoke-RestMethod -Uri "https://api.github.com/user/repos" `
        -Method Post `
        -Headers $headers `
        -Body $body `
        -ContentType "application/json"
    
    Write-Host "✅ 仓库创建成功: $($response.html_url)" -ForegroundColor Green
    
    # 更新远程仓库地址
    Write-Host ""
    Write-Host "📝 步骤 2: 配置远程仓库..." -ForegroundColor Cyan
    git remote remove origin 2>$null
    git remote add origin $response.clone_url
    Write-Host "✅ 远程仓库已配置" -ForegroundColor Green
    
    # 推送代码
    Write-Host ""
    Write-Host "📤 步骤 3: 推送代码到 GitHub..." -ForegroundColor Cyan
    git push -u origin main
    
    Write-Host ""
    Write-Host "✅ 代码已成功推送！" -ForegroundColor Green
    Write-Host ""
    Write-Host "🎉 完成！仓库地址: $($response.html_url)" -ForegroundColor Cyan
    Write-Host ""
    
    # 验证仓库
    Write-Host "🔍 步骤 4: 验证仓库..." -ForegroundColor Cyan
    Start-Sleep -Seconds 2
    $verifyResponse = Invoke-RestMethod -Uri "https://api.github.com/repos/guanxiong-shen/$repoName" `
        -Headers $headers
    
    if ($verifyResponse.name -eq $repoName) {
        Write-Host "✅ 仓库验证成功！" -ForegroundColor Green
        Write-Host "   名称: $($verifyResponse.name)" -ForegroundColor Gray
        Write-Host "   描述: $($verifyResponse.description)" -ForegroundColor Gray
        Write-Host "   可见性: $($verifyResponse.visibility)" -ForegroundColor Gray
        Write-Host "   URL: $($verifyResponse.html_url)" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "📋 下一步操作：" -ForegroundColor Yellow
    Write-Host "1. 发布到 npm: npm publish --access public" -ForegroundColor Gray
    Write-Host "2. 创建 GitHub Release" -ForegroundColor Gray
    Write-Host "3. 提交到 MCP Registry: https://github.com/mcp" -ForegroundColor Gray
    
} catch {
    Write-Host ""
    Write-Host "❌ 错误: $($_.Exception.Message)" -ForegroundColor Red
    
    if ($_.Exception.Response.StatusCode -eq 422) {
        Write-Host "   仓库可能已存在，尝试直接推送..." -ForegroundColor Yellow
        git remote set-url origin "https://github.com/guanxiong-shen/$repoName.git"
        git push -u origin main
    } else {
        Write-Host ""
        Write-Host "请检查：" -ForegroundColor Yellow
        Write-Host "1. Token 是否正确且有 repo 权限" -ForegroundColor Gray
        Write-Host "2. 网络连接是否正常" -ForegroundColor Gray
        exit 1
    }
}
