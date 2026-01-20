# proxy-with Plugin

一个 oh-my-zsh 插件，用于在命令前添加 `cc` 前缀时自动添加代理环境变量。

## 功能

在任何命令前加上 `cc`，该命令会自动在代理环境下执行，自动设置以下环境变量：

```bash
export https_proxy=http://127.0.0.1:7890
export http_proxy=http://127.0.0.1:7890
export all_proxy=socks5://127.0.0.1:7890
```

## 安装

1. 将插件目录复制到 oh-my-zsh 的 plugins 目录：

```bash
# 如果已经在 ~/.oh-my-zsh/plugins/proxy-with 目录，跳过此步
cp -r proxy-with ~/.oh-my-zsh/plugins/
```

2. 在 `~/.zshrc` 文件中启用插件：

```bash
plugins=(... proxy-with)
```

3. 重新加载 zsh 配置：

```bash
source ~/.zshrc
```

## 使用方法

### 基本用法

在任何命令前加上 `cc`：

```bash
# 克隆仓库
cc git clone https://github.com/user/repo.git

# 使用 curl 下载
cc curl https://example.com/file.zip

# 使用 wget 下载
cc wget https://example.com/file.zip

# 使用 npm 安装包
cc npm install package-name

# 使用 pip 安装包
cc pip install package-name

# 使用 docker 拉取镜像
cc docker pull nginx
```

### 示例

```bash
# 克隆 GitHub 仓库（需要代理）
cc git clone https://github.com/openai/openai-python.git

# 下载文件
cc curl -O https://example.com/large-file.zip

# 使用 pip 安装
cc pip install transformers

# 使用 npm 安装
cc npm install -g @vue/cli

# 使用 yarn 安装
cc yarn add axios
```

## 配置

如果需要修改代理地址，可以编辑插件文件 `proxy-with.plugin.zsh`：

```bash
# 修改这些变量
PROXY_HTTPS="http://127.0.0.1:7890"
PROXY_HTTP="http://127.0.0.1:7890"
PROXY_ALL="socks5://127.0.0.1:7890"
```

## 工作原理

插件通过 shell 函数包装命令，在执行前设置环境变量：

```bash
cc() {
    https_proxy="$PROXY_HTTPS" \
    http_proxy="$PROXY_HTTP" \
    all_proxy="$PROXY_ALL" \
    "$@"
}
```

这样，命令会在设置了代理环境变量的子进程中执行。

## 注意事项

1. **只对单次命令生效**：`cc` 只对当前命令有效，不会影响后续命令
2. **需要代理软件**：需要本地运行代理软件（如 Clash、V2Ray 等）并在指定端口监听
3. **命令语法**：`cc` 后面直接跟要执行的命令和参数，不需要额外的引号

## 对比其他方式

### 传统方式（手动设置环境变量）
```bash
export https_proxy=http://127.0.0.1:7890
export http_proxy=http://127.0.0.1:7890
export all_proxy=socks5://127.0.0.1:7890
git clone https://github.com/user/repo.git
unset https_proxy http_proxy all_proxy
```

### 使用插件方式
```bash
cc git clone https://github.com/user/repo.git
```

插件方式更简洁，且不会污染当前 shell 环境。

## 许可证

MIT
