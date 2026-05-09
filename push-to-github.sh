#!/bin/bash
# GitHub推送脚本

echo "🚀 GitHub 推送脚本"
echo "======================================"
echo ""
echo "📍 当前目录: $(pwd)"
echo ""

# 检查是否在正确的目录
if [ ! -f "index.html" ]; then
    echo "❌ 错误：不在正确的目录中"
    echo "请运行: cd /root/passive-income-empire/network-tools/ip-lookup-tool"
    exit 1
fi

echo "✅ 在正确的目录中"
echo ""

# 检查Git状态
echo "📋 Git状态:"
git status
echo ""

# 检查是否有未提交的更改
if [ -n "$(git status --porcelain)" ]; then
    echo "📝 有未提交的更改"
    echo ""
    read -p "是否要提交这些更改？(y/n): " should_commit
    if [ "$should_commit" = "y" ]; then
        echo ""
        read -p "请输入提交信息: " commit_message
        git add .
        git commit -m "$commit_message"
        echo "✅ 已提交更改"
    else
        echo "⚠️  未提交更改，继续推送..."
    fi
else
    echo "✅ 没有未提交的更改"
fi

echo ""
echo "🔗 推送远程仓库信息:"
git remote -v
echo ""

# 推送到GitHub
echo "📤 推送到GitHub..."
echo ""
echo "⚠️  当要求输入认证信息时："
echo "   - Username: 输入你的GitHub用户名"
echo "   - Password: 粘贴你的Personal Access Token（不是密码！）"
echo ""
echo "开始推送..."
echo ""

git push -u origin main

# 检查推送结果
if [ $? -eq 0 ]; then
    echo ""
    echo "======================================"
    echo "✅ 推送成功！"
    echo "======================================"
    echo ""
    echo "🌐 下一步："
    echo "1. 访问你的仓库: https://github.com/kedach/ip-lookup-tool"
    echo "2. 启用GitHub Pages: https://github.com/kedach/ip-lookup-tool/settings/pages"
    echo "3. 等待1-2分钟，访问你的网站: https://kedach.github.io/ip-lookup-tool/"
    echo ""
else
    echo ""
    echo "======================================"
    echo "❌ 推送失败"
    echo "======================================"
    echo ""
    echo "可能的原因："
    echo "1. GitHub仓库还没创建"
    echo "2. Personal Access Token无效"
    echo "3. 网络连接问题"
    echo ""
    echo "请检查并重试"
fi

echo ""
