# 安装指南

## 快速安装

### 步骤 1：确认插件位置

插件已经位于以下目录：
```
~/.oh-my-zsh/plugins/proxy-with/
```

### 步骤 2：启用插件

编辑你的 `~/.zshrc` 文件：

```bash
nano ~/.zshrc
```

找到 `plugins=(...)` 这一行，添加 `proxy-with`：

```bash
# 示例：
plugins=(git zsh-autosuggestions proxy-with)
```

### 步骤 3：重新加载配置

```bash
source ~/.zshrc
```

### 步骤 4：验证安装

运行以下命令验证插件是否正常工作：

```bash
# 测试基本功能
cc echo "插件安装成功！"

# 测试代理环境变量
cc echo "https_proxy=$https_proxy"
```

如果看到输出，说明插件已成功安装！

## 手动安装（如果插件不在正确位置）

如果插件不在 `~/.oh-my-zsh/plugins/` 目录，可以手动复制：

```bash
# 创建插件目录
mkdir -p ~/.oh-my-zsh/plugins/proxy-with

# 复制插件文件（假设你有插件文件）
cp proxy-with.plugin.zsh ~/.oh-my-zsh/plugins/proxy-with/
```

然后按照步骤 2-4 启用插件。

## 配置代理地址

插件默认使用以下代理配置：
- HTTPS 代理：`http://127.0.0.1:7890`
- HTTP 代理：`http://127.0.0.1:7890`
- SOCKS5 代理：`socks5://127.0.0.1:7890`

如需修改，编辑插件文件：

```bash
nano ~/.oh-my-zsh/plugins/proxy-with/proxy-with.plugin.zsh
```

修改以下变量：

```bash
PROXY_HTTPS="http://127.0.0.1:7890"    # 修改为你的 HTTPS 代理
PROXY_HTTP="http://127.0.0.1:7890"     # 修改为你的 HTTP 代理
PROXY_ALL="socks5://127.0.0.1:7890"    # 修改为你的 SOCKS5 代理
```

保存后重新加载配置：

```bash
source ~/.zshrc
```

## 验证安装

### 方法 1：使用测试脚本

```bash
source ~/.oh-my-zsh/plugins/proxy-with/test-proxy-with.zsh
```

### 方法 2：手动测试

```bash
# 测试基本功能
cc echo "测试成功"

# 测试代理环境变量
cc echo "https_proxy=$https_proxy http_proxy=$http_proxy all_proxy=$all_proxy"

# 测试实际命令
cc curl --version
```

## 常见问题

### Q: 插件没有生效？

A: 检查以下几点：
1. 确认 `~/.zshrc` 中已添加 `proxy-with` 到 plugins 数组
2. 确认已执行 `source ~/.zshrc`
3. 确认插件文件存在：`ls ~/.oh-my-zsh/plugins/proxy-with/`

### Q: 如何卸载插件？

A: 从 `~/.zshrc` 中移除 `proxy-with`，然后重新加载配置：
```bash
# 编辑 ~/.zshrc，移除 proxy-with
nano ~/.zshrc

# 重新加载配置
source ~/.zshrc
```

### Q: 代理端口不是 7890 怎么办？

A: 编辑插件文件修改代理配置，参考上面的"配置代理地址"部分。

## 下一步

- 查看 [QUICKSTART.md](QUICKSTART.md) 快速上手
- 查看 [USAGE.md](USAGE.md) 查看更多使用示例
- 查看 [README.md](README.md) 了解详细功能

## 获取帮助

如果遇到问题：
1. 查看文档
2. 检查代理软件是否正常运行
3. 确认网络连接

---

**安装完成！** 🎉
