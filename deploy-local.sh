#!/bin/bash
# 本地预览服务器 - IP查询工具
# 运行这个脚本来在本地测试你的工具

echo "🚀 Starting IP Lookup Tool - Local Preview Server..."
echo ""
echo "📁 Working directory: $(pwd)"
echo ""
echo "🌐 Server will be available at: http://localhost:8000"
echo ""
echo "⚠️  Press Ctrl+C to stop the server"
echo ""
echo "======================================"
echo ""

# 检查Python是否可用
if command -v python3 &> /dev/null; then
    echo "✅ Using Python 3"
    python3 -m http.server 8000
elif command -v python &> /dev/null; then
    echo "✅ Using Python 2"
    python -m SimpleHTTPServer 8000
else
    echo "❌ Python not found. Please install Python first."
    echo "   Ubuntu/Debian: sudo apt-get install python3"
    echo "   macOS: brew install python3"
    exit 1
fi
