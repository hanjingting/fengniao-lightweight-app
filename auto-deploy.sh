#!/bin/bash

# ==========================================
# 蜂鸟众包 App - GitHub Pages 自动部署脚本
# 用户: 韩婧婷 (hjingting0616)
# ==========================================

echo "🚀 开始自动部署流程..."

# 1. 检查是否已获取 Token
echo ""
echo "⚠️ 重要提示："
echo "GitHub 已停止支持密码登录。请先获取 Personal Access Token (PAT)。"
echo "如果没有 Token，请访问: https://github.com/settings/tokens"
echo "权限勾选: repo"
echo ""
read -p "请输入你的 GitHub Personal Access Token (以 ghp_ 开头): " GITHUB_TOKEN

if [ -z "$GITHUB_TOKEN" ]; then
    echo "❌ 错误：Token 不能为空！"
    exit 1
fi

# 2. 配置 Git 用户信息
echo "⚙️ 配置 Git 用户信息..."
git config --global user.email "hjingting_0616@163.com"
git config --global user.name "韩婧婷"

# 3. 设置远程仓库地址
echo "⚙️ 绑定远程仓库..."
REPO_URL="https://hjingting0616:${GITHUB_TOKEN}@github.com/hjingting0616/fengniao-lightweight-app.git"

# 如果已存在 origin，先删除
if git remote | grep -q "origin"; then
    git remote remove origin
fi

git remote add origin $REPO_URL

# 4. 重命名分支为 main
echo "⚙️ 切换主分支为 main..."
git branch -M main

# 5. 推送代码
echo "📤 正在推送代码到 GitHub..."
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 部署成功！"
    echo "----------------------------------------"
    echo "你的网站即将上线，请执行最后一步："
    echo "1. 访问: https://github.com/hjingting0616/fengniao-lightweight-app/settings/pages"
    echo "2. Branch 选择 'main', Folder 选择 '/(root)'，点击 Save。"
    echo "3. 等待 1-2 分钟，访问: https://hjingting0616.github.io/fengniao-lightweight-app/"
    echo "----------------------------------------"
else
    echo ""
    echo "❌ 推送失败！"
    echo "可能原因："
    echo "1. Token 错误或过期（请重新获取）"
    echo "2. 仓库尚未在 GitHub 上创建（请先去 github.com/new 创建仓库）"
    echo "3. 网络连接问题"
fi
