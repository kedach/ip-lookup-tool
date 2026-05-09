#!/bin/bash
# GitHub一键部署脚本

echo "🚀 GitHub 部署向导"
echo "======================================"
echo ""
echo "📍 当前目录: $(pwd)"
echo ""

# 检查Git仓库
if [ ! -d ".git" ]; then
    echo "❌ 不是一个Git仓库"
    echo "请先运行 git init"
    exit 1
fi

echo "✅ Git仓库已就绪"
echo ""

# 检查是否有远程仓库
if git remote get-url origin &> /dev/null; then
    echo "🔗 已有远程仓库: $(git remote get-url origin)"
    echo ""
    read -p "是否要更新远程仓库地址？(y/n): " update_remote
    if [ "$update_remote" = "y" ]; then
        echo ""
        read -p "请输入你的GitHub用户名: " username
        git remote set-url origin "https://github.com/$username/ip-lookup-tool.git"
        echo "✅ 远程仓库已更新"
    fi
else
    echo "🔗 添加远程仓库..."
    echo ""
    read -p "请输入你的GitHub用户名: " username
    git remote add origin "https://github.com/$username/ip-lookup-tool.git"
    echo "✅ 远程仓库已添加"
fi

echo ""
echo "📋 接下来的步骤："
echo ""
echo "1️⃣  创建GitHub仓库："
echo "   访问: https://github.com/new"
echo "   仓库名: ip-lookup-tool"
echo "   选择: Public"
echo ""
echo "2️⃣  获取Personal Access Token："
echo "   访问: https://github.com/settings/tokens"
echo "   生成token，勾选repo权限"
echo ""
echo "3️⃣  推送到GitHub："
echo "   git push -u origin main"
echo "   (会要求输入用户名和token)"
echo ""
echo "4️⃣  启用GitHub Pages："
echo "   进入仓库 Settings > Pages"
echo "   Source: Deploy from a branch"
echo "   Branch: main / (root)"
echo ""
echo "======================================"
echo ""
echo "准备好了吗？按照上面的步骤操作！"
echo ""
