#!/bin/bash

# 蜂鸟众包轻量化App GitHub Pages部署脚本
# 使用前请先获取GitHub Personal Access Token

echo "=========================================="
echo "蜂鸟众包轻量化App - GitHub Pages部署"
echo "=========================================="
echo ""

# 配置变量
REPO_NAME="fengniao-lightweight-app"
GITHUB_USERNAME="hjingting0616"  # 请替换为你的GitHub用户名
ACCESS_TOKEN=""  # 请在此处填入你的Personal Access Token

# 检查是否已设置Token
if [ -z "$ACCESS_TOKEN" ]; then
    echo "⚠️  请先获取GitHub Personal Access Token："
    echo "1. 访问 https://github.com/settings/tokens"
    echo "2. 点击 'Generate new token (classic)'"
    echo "3. 勾选 'repo' 和 'workflow' 权限"
    echo "4. 复制生成的Token"
    echo ""
    read -p "请输入你的Personal Access Token: " ACCESS_TOKEN
fi

# 创建远程仓库
echo "📦 正在创建GitHub仓库..."
curl -s -X POST \
  -H "Authorization: token $ACCESS_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  https://api.github.com/user/repos \
  -d "{\"name\":\"$REPO_NAME\",\"description\":\"蜂鸟众包轻量化App 1.0 - 交互式原型\",\"private\":false}"

echo ""
echo "✅ 仓库创建成功！"
echo ""

# 添加远程仓库
echo "🔗 正在关联远程仓库..."
git remote add origin https://$GITHUB_USERNAME:$ACCESS_TOKEN@github.com/$GITHUB_USERNAME/$REPO_NAME.git

# 推送到GitHub
echo "🚀 正在推送代码..."
git push -u origin main

echo ""
echo "=========================================="
echo "✅ 部署完成！"
echo "=========================================="
echo ""
echo "📱 访问链接: https://$GITHUB_USERNAME.github.io/$REPO_NAME/"
echo ""
echo "⚙️  启用GitHub Pages步骤："
echo "1. 访问 https://github.com/$GITHUB_USERNAME/$REPO_NAME/settings/pages"
echo "2. 在 'Source' 下拉框选择 'main' 分支"
echo "3. 点击 'Save' 保存"
echo "4. 等待1-2分钟，Pages即可访问"
echo ""
