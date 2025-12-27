#!/bin/bash

# GitHub 仓库初始化脚本

echo "🚀 初始化 GitHub 仓库..."

# 检查是否已初始化 git
if [ ! -d ".git" ]; then
    echo "📦 初始化 Git 仓库..."
    git init
    git branch -M main
fi

# 添加所有文件
echo "📝 添加文件..."
git add .

# 创建初始提交
echo "💾 创建初始提交..."
git commit -m "Initial commit: MCP Time Server v1.0.0"

# 提示用户添加远程仓库
echo ""
echo "✅ Git 仓库已初始化！"
echo ""
echo "📋 下一步操作："
echo "1. 在 GitHub 上创建新仓库：https://github.com/new"
echo "2. 复制仓库 URL（HTTPS 或 SSH）"
echo "3. 运行以下命令添加远程仓库："
echo ""
echo "   git remote add origin https://github.com/your-username/mcp-server-time.git"
echo "   git push -u origin main"
echo ""
echo "或者使用 SSH："
echo "   git remote add origin git@github.com:your-username/mcp-server-time.git"
echo "   git push -u origin main"
echo ""
