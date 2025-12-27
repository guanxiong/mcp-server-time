# ⚡ 快速开始 - 一键自动化

## 🚀 立即执行

运行以下命令，完成所有自动化流程：

```powershell
cd D:\code\feishu\time_mcp_server
.\完整自动化.ps1
```

脚本会自动：
1. ✅ 创建 GitHub 仓库
2. ✅ 推送代码
3. ✅ 验证仓库

## 📋 需要准备

只需要一个 **GitHub Personal Access Token**：

1. 访问：https://github.com/settings/tokens
2. 点击 "Generate new token" -> "Generate new token (classic)"
3. 选择权限：**repo** (全部权限)
4. 生成并复制 token

运行脚本时，会提示你输入 Token。

## ✅ 执行后验证

脚本执行成功后，访问：
- https://github.com/guanxiong-shen/mcp-server-time

## 📦 下一步

1. **发布到 npm**：
   ```powershell
   npm login
   npm publish --access public
   ```

2. **创建 GitHub Release**

3. **提交到 MCP Registry**

---

**提示**：Git 代理已配置为 `http://127.0.0.1:7897`
