#!/bin/bash
# 抖音图文下载脚本
# 用法: ./download.sh <抖音链接>

set -e

# 项目根目录
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
COOKIE_FILE="$PROJECT_DIR/.cookie.txt"
DOWNLOAD_DIR="$PROJECT_DIR/downloads"

# 检查参数
if [ -z "$1" ]; then
    echo "用法: ./download.sh <抖音链接>"
    echo "示例:"
    echo "  ./download.sh https://v.douyin.com/GETFJyOfLLg/"
    echo "  ./download.sh https://www.douyin.com/note/7660344958956670449"
    echo "  ./download.sh \"https://www.douyin.com/user/self?modal_id=7660344958956670449&...\""
    exit 1
fi

RAW_URL="$1"

# 激活虚拟环境
source "$PROJECT_DIR/venv/bin/activate"

# 提取 modal_id 并转成 note 格式
# 匹配 modal_id=数字
if echo "$RAW_URL" | grep -qE "modal_id=[0-9]+"; then
    MODAL_ID=$(echo "$RAW_URL" | grep -oE "modal_id=[0-9]+" | head -1 | cut -d= -f2)
    URL="https://www.douyin.com/note/$MODAL_ID"
    echo "检测到 modal_id: $MODAL_ID，转换为: $URL"
else
    URL="$RAW_URL"
fi

# 读取 cookie
if [ ! -f "$COOKIE_FILE" ]; then
    echo "错误: 找不到 cookie 文件 $COOKIE_FILE"
    echo "请先把 cookie 保存到 .cookie.txt"
    exit 1
fi
COOKIE=$(cat "$COOKIE_FILE")

echo "开始下载..."
echo "-----------------------------------"

f2 dy -u "$URL" -M one -k "$COOKIE" -p "$DOWNLOAD_DIR" -f true -d true

echo "-----------------------------------"
echo "下载完成！文件在: $DOWNLOAD_DIR/douyin/one/"
