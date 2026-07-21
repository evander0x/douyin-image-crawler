#!/bin/bash
# 抖音图文采集工具 - 一键安装脚本
# 用法: ./setup.sh

set -e

echo "=== 抖音图文采集工具 安装 ==="

# 1. 检查 Python
if ! command -v python3 &> /dev/null; then
    echo "错误: 未找到 python3，请先安装 Python 3.11+"
    exit 1
fi
echo "Python: $(python3 --version)"

# 2. 检查 uv（用于创建虚拟环境）
if ! command -v uv &> /dev/null; then
    echo "安装 uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.cargo/bin:$PATH"
fi
echo "uv: $(uv --version)"

# 3. 创建虚拟环境（Python 3.12）
echo "创建虚拟环境..."
uv venv --python 3.12 venv 2>/dev/null || uv venv --python 3.11 venv 2>/dev/null || python3 -m venv venv
source venv/bin/activate

# 4. 安装依赖
echo "安装 f2..."
uv pip install f2 requests 2>/dev/null || pip install f2 requests

# 5. 创建下载目录
mkdir -p downloads

echo ""
echo "=== 安装完成 ==="
echo ""
echo "使用步骤:"
echo "1. 把抖音 cookie 保存到 .cookie.txt"
echo "   (浏览器登录 douyin.com → F12 → Network → 复制 Cookie)"
echo ""
echo "2. 下载单个图文:"
echo "   ./download.sh \"抖音链接\""
echo ""
echo "3. 批量下载作者主页:"
echo "   source venv/bin/activate"
echo "   f2 dy -u \"主页链接\" -M post -k \"\$(cat .cookie.txt)\" -p ./downloads"
