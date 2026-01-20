# Changelog

所有对 proxy-with 插件的变更都会记录在这里。

## [Unreleased]

### Added
- 插件核心功能：`cc` 命令前缀自动添加代理环境变量
- 完整的 README 文档
- 详细的 USAGE 使用指南
- 测试脚本 test-proxy-with.zsh
- .gitignore 文件配置
- CHANGELOG 变更日志

### Changed
- 优化插件兼容性，支持非交互式 shell
- 修复 compdef 在非交互模式下的错误

## [1.0.0] - 2026-01-20

### Added
- 初始版本发布
- 实现基本的 `cc` 命令功能
- 支持以下代理环境变量：
  - `https_proxy=http://127.0.0.1:7890`
  - `http_proxy=http://127.0.0.1:7890`
  - `all_proxy=socks5://127.0.0.1:7890`
- 支持命令补全功能
- 提供详细的文档和使用示例

### Features
- 简洁的命令语法：`cc <command> [args...]`
- 不污染当前 shell 环境
- 支持所有标准 shell 命令
- 兼容 oh-my-zsh 框架

## 版本说明

### 版本号规则
采用 [语义化版本](https://semver.org/lang/zh-CN/)：
- **主版本号 (MAJOR)**: 不兼容的 API 修改
- **次版本号 (MINOR)**: 向后兼容的功能性新增
- **修订号 (PATCH)**: 向后兼容的问题修正

### 发布流程
1. 更新 CHANGELOG.md
2. 更新版本号
3. 提交代码
4. 创建 Git 标签

## 贡献指南

欢迎提交 Issue 和 Pull Request！

### 提交规范
- 使用英文描述变更
- 遵循现有的代码风格
- 添加必要的测试
- 更新相关文档

### 报告问题
如果发现 Bug 或有功能建议，请在 GitHub 上创建 Issue。

## 许可证

MIT License
