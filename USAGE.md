# proxy-with 插件使用指南

## 快速开始

### 1. 启用插件

在 `~/.zshrc` 文件中添加：

```bash
plugins=(... proxy-with)
```

然后重新加载配置：

```bash
source ~/.zshrc
```

### 2. 基本用法

在任何命令前加上 `cc`：

```bash
cc <命令> [参数...]
```

## 实际使用示例

### Git 操作

```bash
# 克隆 GitHub 仓库
cc git clone https://github.com/openai/openai-python.git

# 克隆 GitLab 仓库
cc git clone https://gitlab.com/user/repo.git

# 拉取远程分支
cc git pull origin main

# 推送代码
cc git push origin main

# 克隆私有仓库（需要认证）
cc git clone https://github.com/user/private-repo.git
```

### 下载文件

```bash
# 使用 curl 下载
cc curl -O https://example.com/file.zip
cc curl -L -o output.zip https://example.com/file.zip

# 使用 wget 下载
cc wget https://example.com/file.zip

# 使用 axel 多线程下载
cc axel -n 8 https://example.com/large-file.zip
```

### 包管理工具

```bash
# Python pip
cc pip install requests
cc pip install -r requirements.txt
cc pip install transformers torch

# Node.js npm
cc npm install axios
cc npm install -g @vue/cli
cc npm install --save-dev typescript

# Node.js yarn
cc yarn add react
cc yarn global add create-react-app

# Ruby gem
cc gem install rails

# Go go
cc go get github.com/gin-gonic/gin

# Rust cargo
cc cargo install ripgrep
```

### Docker

```bash
# 拉取镜像
cc docker pull nginx:latest
cc docker pull python:3.9

# 登录 Docker Hub
cc docker login -u username -p password

# 推送镜像
cc docker push myimage:latest
```

### API 测试

```bash
# 测试 API 端点
cc curl -X GET https://api.github.com/users/octocat

# 带认证的 API 请求
cc curl -H "Authorization: Bearer token" https://api.example.com/data

# POST 请求
cc curl -X POST -H "Content-Type: application/json" \
  -d '{"key":"value"}' https://api.example.com/endpoint
```

### 系统更新

```bash
# macOS (需要代理)
cc brew update
cc brew upgrade

# Ubuntu/Debian (需要代理)
cc apt update
cc apt upgrade

# CentOS/RHEL (需要代理)
cc yum update
```

### 其他网络工具

```bash
# 使用 ssh 连接
cc ssh user@remote-server

# 使用 rsync 同步
cc rsync -avz /local/path/ user@remote:/remote/path/

# 使用 scp 传输
cc scp file.txt user@remote:/path/
```

## 高级用法

### 1. 临时使用代理

`cc` 命令只对当前命令有效，不会影响后续命令：

```bash
# 这个命令使用代理
cc git clone https://github.com/user/repo.git

# 这个命令不使用代理
git status
```

### 2. 组合命令

```bash
# 使用 && 连接多个命令
cc git clone https://github.com/user/repo.git && cd repo && ls

# 使用管道
cc curl https://example.com/data.json | jq '.'
```

### 3. 脚本中使用

```bash
#!/bin/bash
# 在脚本中使用 cc 命令

# 下载文件
cc wget https://example.com/data.zip

# 解压
unzip data.zip

# 处理数据
python process.py
```

### 4. 与 sudo 结合

```bash
# 注意：sudo 会重置环境变量，需要这样使用：
cc sudo -E apt update

# 或者使用以下方式：
sudo https_proxy=http://127.0.0.1:7890 \
     http_proxy=http://127.0.0.1:7890 \
     all_proxy=socks5://127.0.0.1:7890 \
     apt update
```

## 配置自定义代理地址

如果需要修改代理地址，编辑插件文件：

```bash
nano ~/.oh-my-zsh/plugins/proxy-with/proxy-with.plugin.zsh
```

修改以下变量：

```bash
PROXY_HTTPS="http://127.0.0.1:7890"    # HTTPS 代理
PROXY_HTTP="http://127.0.0.1:7890"     # HTTP 代理
PROXY_ALL="socks5://127.0.0.1:7890"    # SOCKS5 代理
```

## 常见问题

### Q: 为什么有些命令仍然无法连接？

A: 某些命令可能不读取环境变量，或者使用了其他代理设置。可以尝试：
1. 检查代理软件是否正常运行
2. 确认端口是否正确（默认 7890）
3. 尝试使用 `curl` 测试代理是否工作

### Q: 如何禁用代理？

A: `cc` 命令只对当前命令有效，后续命令自动不使用代理。如果需要完全禁用，可以：
1. 不使用 `cc` 前缀
2. 或者重启终端

### Q: 是否支持 Windows？

A: 支持，在 Windows Terminal 或 Git Bash 中使用方式相同。

### Q: 如何验证代理是否生效？

A: 使用以下命令测试：

```bash
# 测试 HTTPS
cc curl -v https://www.google.com

# 查看环境变量
cc env | grep proxy
```

## 与其他工具对比

### vs 手动设置环境变量

**手动方式：**
```bash
export https_proxy=http://127.0.0.1:7890
export http_proxy=http://127.0.0.1:7890
export all_proxy=socks5://127.0.0.1:7890
git clone https://github.com/user/repo.git
unset https_proxy http_proxy all_proxy
```

**使用插件：**
```bash
cc git clone https://github.com/user/repo.git
```

### vs 使用 `proxychains`

**proxychains：**
```bash
proxychains git clone https://github.com/user/repo.git
```

**使用插件：**
```bash
cc git clone https://github.com/user/repo.git
```

插件的优势：
- 更简洁的语法
- 不需要额外安装工具
- 更好的 shell 集成
- 支持命令补全

## 技术细节

插件通过 shell 函数实现：

```bash
cc() {
    https_proxy="$PROXY_HTTPS" \
    http_proxy="$PROXY_HTTP" \
    all_proxy="$PROXY_ALL" \
    "$@"
}
```

这会在子进程中设置环境变量，执行命令后自动清理，不会污染当前 shell 环境。

## 相关资源

- [oh-my-zsh 插件文档](https://github.com/ohmyzsh/ohmyzsh/wiki/Plugins)
- [zsh 手册](http://zsh.sourceforge.net/Doc/Release/)
