#!/bin/bash
# Vercel一键部署脚本

echo "🚀 Vercel 部署向导"
echo "======================================"
echo ""
echo "📍 当前目录: $(pwd)"
echo ""

# 检查是否有vercel命令
if ! command -v vercel &> /dev/null; then
    echo "❌ Vercel CLI 未安装"
    echo "📦 正在安装..."
    npm install -g vercel
fi

echo "✅ Vercel CLI 已就绪"
echo ""
echo "📋 接下来你需要："
echo ""
echo "1️⃣  登录Vercel账户："
echo "   vercel login"
echo ""
echo "2️⃣  部署项目："
echo "   vercel --prod"
echo ""
echo "3️⃣  按照提示操作："
echo "   - 输入你的邮箱"
    echo "   - 确认部署设置"
echo "   - 等待部署完成"
echo ""
echo "🌐 部署完成后，你会获得："
echo "   https://ip-lookup-tool.vercel.app"
echo ""
echo "======================================"
echo ""
echo "准备好了吗？运行这个命令："
echo "vercel login"
echo ""
