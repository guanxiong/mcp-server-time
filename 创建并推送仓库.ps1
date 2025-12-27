# 创建并推送 GitHub 仓库脚本
# 使用前请先在浏览器中创建仓库：https://github.com/new

Write-Host "🚀 准备推送代码到 GitHub..." -ForegroundColor Cyan
Write-Host ""

# 检查是否已配置远程仓库
$remoteUrl = git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ 远程仓库未配置" -ForegroundColor Red
    Write-Host ""
    Write-Host "请先在 GitHub 上创建仓库：" -ForegroundColor Yellow
    Write-Host "1. 访问：https://github.com/new" -ForegroundColor Gray
    Write-Host "2. 仓库名称：mcp-server-time" -ForegroundColor Gray
    Write-Host "3. 选择 Public" -ForegroundColor Gray
    Write-Host "4. 不要勾选任何初始化选项" -ForegroundColor Gray
    Write-Host "5. 点击 Create repository" -ForegroundColor Gray
    Write-Host ""
    Write-Host "创建完成后，运行以下命令添加远程仓库：" -ForegroundColor Yellow
    Write-Host "git remote add origin https://github.com/guanxiong-shen/mcp-server-time.git" -ForegroundColor Gray
    Write-Host ""
    exit 1
}

Write-Host "✅ 远程仓库已配置：$remoteUrl" -ForegroundColor Green
Write-Host ""

# 检查当前分支
$currentBranch = git branch --show-current
Write-Host "当前分支：$currentBranch" -ForegroundColor Cyan
Write-Host ""

# 检查是否有未提交的更改
$status = git status --porcelain
if ($status) {
    Write-Host "⚠️  检测到未提交的更改：" -ForegroundColor Yellow
    Write-Host $status -ForegroundColor Gray
    Write-Host ""
    $response = Read-Host "是否先提交这些更改？(y/n)"
    if ($response -eq 'y' -or $response -eq 'Y') {
        git add .
        $commitMsg = Read-Host "请输入提交信息（直接回车使用默认信息）"
        if ([string]::IsNullOrWhiteSpace($commitMsg)) {
            $commitMsg = "Update files"
        }
        git commit -m $commitMsg
        Write-Host "✅ 更改已提交" -ForegroundColor Green
        Write-Host ""
    }
}

# 尝试推送
Write-Host "📤 正在推送到 GitHub..." -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ 代码已成功推送到 GitHub！" -ForegroundColor Green
    Write-Host ""
    Write-Host "仓库地址：https://github.com/guanxiong-shen/mcp-server-time" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "下一步：" -ForegroundColor Yellow
    Write-Host "1. 发布到 npm：npm publish --access public" -ForegroundColor Gray
    Write-Host "2. 创建 GitHub Release" -ForegroundColor Gray
} else {
    Write-Host ""
    Write-Host "❌ 推送失败" -ForegroundColor Red
    Write-Host ""
    Write-Host "可能的原因：" -ForegroundColor Yellow
    Write-Host "1. GitHub 仓库尚未创建" -ForegroundColor Gray
    Write-Host "2. 网络连接问题" -ForegroundColor Gray
    Write-Host "3. 权限问题" -ForegroundColor Gray
    Write-Host ""
    Write-Host "请检查：" -ForegroundColor Yellow
    Write-Host "- 仓库是否已创建：https://github.com/guanxiong-shen/mcp-server-time" -ForegroundColor Gray
    Write-Host "- Git 代理配置：git config --global --get http.proxy" -ForegroundColor Gray
}
