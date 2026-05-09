#!/bin/bash
# GitHub Pages 自动部署脚本

echo "🚀 GitHub Pages Deployment Script"
echo "======================================"
echo ""

# 检查必要的工具
if ! command -v git &> /dev/null; then
    echo "❌ Git not found. Installing..."
    sudo apt-get update && sudo apt-get install -y git
fi

# 设置变量
REPO_NAME="ip-lookup-tool"
USERNAME=""  # 在这里设置你的GitHub用户名
EMAIL=""    # 在这里设置你的GitHub邮箱

# 如果没有设置用户名和邮箱，使用默认值
if [ -z "$USERNAME" ]; then
    USERNAME=$(git config --global user.name 2>/dev/null || echo "your-username")
fi

if [ -z "$EMAIL" ]; then
    EMAIL=$(git config --global user.email 2>/dev/null || echo "your-email@example.com")
fi

echo "📦 Repository: $USERNAME/$REPO_NAME"
echo "📧 Email: $EMAIL"
echo ""

# 初始化Git仓库
if [ ! -d ".git" ]; then
    echo "🔧 Initializing Git repository..."
    git init
    git add .
    git commit -m "Initial commit: IP Lookup Tool"
fi

# 添加GitHub remote（如果还没有）
if ! git remote get-url origin &> /dev/null; then
    echo "🔗 Adding GitHub remote..."
    git remote add origin "https://github.com/$USERNAME/$REPO_NAME.git"
fi

echo ""
echo "📋 Manual Steps Required:"
echo "======================================"
echo ""
echo "1. Create a new GitHub repository:"
echo "   - Visit: https://github.com/new"
echo "   - Repository name: $REPO_NAME"
echo "   - Make it Public"
echo "   - Don't initialize with README"
echo ""
echo "2. Update your GitHub credentials:"
    echo "   git config --global user.name '$USERNAME'"
    echo "   git config --global user.email '$EMAIL'"
echo ""
echo "3. Push to GitHub:"
    echo "   git branch -M main"
    echo "   git push -u origin main"
echo ""
echo "4. Enable GitHub Pages:"
echo "   - Go to repository Settings > Pages"
echo "   - Source: Deploy from a branch"
echo "   - Branch: main / (root)"
echo "   - Save"
echo ""
echo "5. Your site will be live at:"
echo "   https://$USERNAME.github.io/$REPO_NAME/"
echo ""
echo "======================================"
echo ""
echo "✅ Setup complete! Follow the steps above to deploy."
