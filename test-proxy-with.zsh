#!/usr/bin/env zsh
# 测试脚本 - 用于验证 proxy-with 插件功能

# 加载插件
source "${0:a:h}/proxy-with.plugin.zsh"

echo "=== Testing proxy-with plugin ==="
echo ""

# 测试 1: 显示帮助信息
echo "Test 1: Running 'cc' without arguments (should show usage)"
cc
echo ""

# 测试 2: 测试环境变量是否正确设置
echo "Test 2: Testing environment variables"
echo "Running: cc echo 'Testing proxy variables'"
cc echo "Testing proxy variables"
echo ""

# 测试 3: 测试实际命令
echo "Test 3: Testing with actual command"
echo "Running: cc echo 'https_proxy=$https_proxy http_proxy=$http_proxy all_proxy=$all_proxy'"
cc echo "https_proxy=$https_proxy http_proxy=$http_proxy all_proxy=$all_proxy"
echo ""

# 测试 4: 测试带参数的命令
echo "Test 4: Testing command with arguments"
echo "Running: cc echo 'arg1' 'arg2' 'arg3'"
cc echo "arg1" "arg2" "arg3"
echo ""

# 测试 5: 测试 curl 命令（实际执行会失败，但可以验证环境变量）
echo "Test 5: Testing curl command (will fail but shows proxy is set)"
echo "Running: cc curl --version"
cc curl --version
echo ""

echo "=== All tests completed ==="
