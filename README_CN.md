# MCP 时间服务器 - 中文说明

这是一个简单的 Model Context Protocol (MCP) 时间服务器，可以在 Cursor、Claude Desktop 等支持 MCP 的应用中方便地获取当前时间。

## 🚀 快速开始

### 安装（使用 npx，推荐）

无需安装，直接在 MCP 配置中使用：

```json
{
  "mcpServers": {
    "time-server": {
      "command": "npx",
      "args": ["-y", "@guanxiong-shen/mcp-server-time"]
    }
  }
}
```

### 配置 Cursor

1. 编辑配置文件：`C:\Users\<用户名>\.cursor\mcp.json`（Windows）或 `~/.cursor/mcp.json`（macOS/Linux）
2. 添加上面的配置
3. 重启 Cursor

### 配置 Claude Desktop

1. 编辑配置文件：
   - macOS: `~/Library/Application Support/Claude/claude_desktop_config.json`
   - Windows: `%APPDATA%\Claude\claude_desktop_config.json`
2. 添加上面的配置
3. 重启 Claude Desktop

## 🛠️ 使用方法

配置完成后，你可以直接询问：

- "现在几点了？"
- "北京时间现在几点？"
- "今天是几号？星期几？"
- "获取当前时间戳"

## 📦 发布到 GitHub 和 npm

### 发布前准备

1. **更新 package.json**：
   - npm 用户名：`@guanxiong-shen`
   - 更新 author、repository 等信息

2. **创建 GitHub 仓库**：
   - 在 GitHub 上创建新仓库
   - 复制仓库 URL

3. **初始化 Git**：
   ```bash
   # Windows
   .\init-github.ps1
   
   # Linux/macOS
   ./init-github.sh
   ```

4. **推送代码**：
   ```bash
   git remote add origin https://github.com/guanxiong-shen/mcp-server-time.git
   git push -u origin main
   ```

### 发布到 npm

```bash
npm login
npm publish --access public
```

详细步骤请查看 `发布前检查清单.md`。

## 📚 更多信息

- 完整文档：查看 `README.md`
- 发布指南：查看 `发布指南.md`
- 检查清单：查看 `发布前检查清单.md`
