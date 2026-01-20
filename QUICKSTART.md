# 快速开始指南

## 5 分钟快速上手

### 第一步：启用插件

编辑你的 `~/.zshrc` 文件：

```bash
nano ~/.zshrc
```

找到 `plugins=(...)` 这一行，添加 `proxy-with`：

```bash
plugins=(git zsh-autosuggestions proxy-with)
```

保存并退出（Ctrl+X, Y, Enter）。

### 第二步：重新加载配置

```bash
source ~/.zshrc
```

### 第三步：测试插件

运行以下命令测试：

```bash
# 测试基本功能
cc echo "插件工作正常！"

# 测试代理环境变量
cc echo "https_proxy=$https_proxy"
```

如果看到输出，说明插件已成功启用！

## 立即使用

### 克隆 GitHub 仓库

```bash
cc git clone https://github.com/openai/openai-python.git
```

### 下载文件

```bash
cc curl -O https://example.com/file.zip
```

### 安装 Python 包

```bash
cc pip install requests
```

### 安装 Node.js 包

```bash
cc npm install axios
```

## 常用命令速查

| 命令 | 说明 |
|------|------|
| `cc git clone <url>` | 克隆 Git 仓库 |
| `cc curl <url>` | 使用 curl 下载 |
| `cc wget <url>` | 使用 wget 下载 |
| `cc pip install <package>` | 安装 Python 包 |
| `cc npm install <package>` | 安装 Node.js 包 |
| `cc docker pull <image>` | 拉取 Docker 镜像 |

## 配置代理地址

如果需要修改代理地址，编辑插件文件：

```bash
nano ~/.oh-my-zsh/plugins/proxy-with/proxy-with.plugin.zsh
```

修改以下变量：

```bash
PROXY_HTTPS="http://127.0.0.1:7890"
PROXY_HTTP="http://127.0.0.1:7890"
PROXY_ALL="socks5://127.0.0.1:7890"
```

保存后重新加载配置：

```bash
source ~/.zshrc
```

## 故障排除

### 问题：命令没有反应

**解决方案：**
1. 检查代理软件是否运行
2. 确认端口是否正确（默认 7890）
3. 重启终端

### 问题：命令仍然无法连接

**解决方案：**
1. 测试代理是否工作：
   ```bash
   cc curl -v https://www.google.com
   ```
2. 检查环境变量：
   ```bash
   cc env | grep proxy
   ```

### 问题：插件未加载

**解决方案：**
1. 检查 `~/.zshrc` 中是否正确添加了插件
2. 重新加载配置：
   ```bash
   source ~/.zshrc
   ```
3. 检查插件目录是否存在：
   ```bash
   ls ~/.oh-my-zsh/plugins/proxy-with/
   ```

## 下一步

- 查看 [README.md](README.md) 了解详细功能
- 查看 [USAGE.md](USAGE.md) 查看更多使用示例
- 查看 [CHANGELOG.md](CHANGELOG.md) 了解版本更新

## 获取帮助

如果遇到问题：
1. 查看文档
2. 检查代理软件是否正常运行
3. 确认网络连接

---

**祝使用愉快！** 🎉
