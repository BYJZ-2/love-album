#!/bin/bash
# ========================================
# Love Album - 本地预览服务器启动脚本
# ========================================

echo "🌸 正在启动我们的时光之旅..."
echo ""

# 尝试使用 Python3
if command -v python3 &> /dev/null; then
    echo "✅ 检测到 Python3"
    echo "📡 服务器将在 http://localhost:8080 启动"
    echo "🛑 按 Ctrl+C 停止服务器"
    echo ""
    cd "$(dirname "$0")"
    python3 -m http.server 8080
    exit $?
fi

# 尝试使用 Python2
if command -v python2 &> /dev/null; then
    echo "⚠️ 仅检测到 Python2"
    echo "📡 服务器将在 http://localhost:8080 启动"
    echo "🛑 按 Ctrl+C 停止服务器"
    echo ""
    cd "$(dirname "$0")"
    python2 -m SimpleHTTPServer 8080
    exit $?
fi

# 尝试使用 Node.js
if command -v npx &> /dev/null; then
    echo "⚠️ 未检测到 Python，尝试使用 serve (Node.js)"
    echo "📡 服务器将在 http://localhost:8080 启动"
    echo "🛑 按 Ctrl+C 停止服务器"
    echo ""
    cd "$(dirname "$0")"
    npx serve . 8080 --single
    exit $?
fi

# 都没有的话
echo "❌ 请安装以下任一工具以启动本地预览:"
echo ""
echo "  选项 1: Python (推荐)"
echo "    macOS: brew install python3"
echo "    Ubuntu: sudo apt install python3"
echo ""
echo "  选项 2: Node.js + serve"
echo "    npm i -g serve"
echo ""
echo "  或者直接用浏览器打开 index.html 文件！"
exit 1
