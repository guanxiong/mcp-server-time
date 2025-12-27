# GitHub 仓库初始化脚本 (PowerShell)

Write-Host "🚀 初始化 GitHub 仓库..." -ForegroundColor Cyan

# 检查是否已初始化 git
if (-not (Test-Path ".git")) {
    Write-Host "📦 初始化 Git 仓库..." -ForegroundColor Yellow
    git init
    git branch -M main
}

# 添加所有文件
Write-Host "📝 添加文件..." -ForegroundColor Yellow
git add .

# 创建初始提交
Write-Host "💾 创建初始提交..." -ForegroundColor Yellow
git commit -m "Initial commit: MCP Time Server v1.0.0"

# 提示用户添加远程仓库
Write-Host ""
Write-Host "✅ Git 仓库已初始化！" -ForegroundColor Green
Write-Host ""
Write-Host "📋 下一步操作：" -ForegroundColor Cyan
Write-Host "1. 在 GitHub 上创建新仓库：https://github.com/new"
Write-Host "2. 复制仓库 URL（HTTPS 或 SSH）"
Write-Host "3. 运行以下命令添加远程仓库："
Write-Host ""
Write-Host "   git remote add origin https://github.com/your-username/mcp-server-time.git" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
Write-Host "或者使用 SSH：" -ForegroundColor Gray
Write-Host "   git remote add origin git@github.com:your-username/mcp-server-time.git" -ForegroundColor Gray
Write-Host "   git push -u origin main" -ForegroundColor Gray
Write-Host ""
