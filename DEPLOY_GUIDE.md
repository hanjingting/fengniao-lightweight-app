# GitHub Pages 部署指南

## 快速部署步骤

### 第一步：获取GitHub Personal Access Token

1. 访问 [GitHub Settings → Tokens](https://github.com/settings/tokens)
2. 点击 **"Generate new token (classic)"**
3. 填写Note（如"fengniao-deploy"）
4. 勾选以下权限：
   - ✅ **repo** (完整仓库控制)
   - ✅ **workflow** (工作流权限)
5. 点击 **"Generate token"**
6. **复制生成的Token**（只显示一次，请妥善保存）

### 第二步：创建GitHub仓库

**方式A：通过网页创建（推荐）**
1. 访问 [https://github.com/new](https://github.com/new)
2. Repository name: `fengniao-lightweight-app`
3. Description: `蜂鸟众包轻量化App 1.0 - 交互式原型`
4. 选择 **Public**（公开仓库）
5. **不要**勾选 "Initialize with README"
6. 点击 **"Create repository"**

**方式B：通过命令行创建**
```bash
cd /Users/tbsg/.real/users/user-35c408a4317451bcba56f582a08996b5/workspace/github-deploy
chmod +x deploy.sh
./deploy.sh
```

### 第三步：推送代码到GitHub

在终端执行以下命令（将 `<YOUR_TOKEN>` 替换为第一步获取的Token）：

```bash
cd /Users/tbsg/.real/users/user-35c408a4317451bcba56f582a08996b5/workspace/github-deploy

# 添加远程仓库（替换为你的GitHub用户名）
git remote add origin https://hjingting0616:<YOUR_TOKEN>@github.com/hjingting0616/fengniao-lightweight-app.git

# 推送到GitHub
git push -u origin main
```

### 第四步：启用GitHub Pages

1. 访问仓库设置页面：
   ```
   https://github.com/hjingting0616/fengniao-lightweight-app/settings/pages
   ```

2. 在 **"Build and deployment"** 部分：
   - Source: 选择 **"Deploy from a branch"**
   - Branch: 选择 **"main"** 分支
   - Folder: 选择 **"/ (root)"**
   - 点击 **"Save"**

3. 等待1-2分钟，Pages会自动部署

### 第五步：访问你的网站

部署成功后，访问链接：
```
https://hjingting0616.github.io/fengniao-lightweight-app/
```

---

## 常见问题

### Q1: 推送时提示认证失败？
**A**: 检查Personal Access Token是否正确，确保Token未过期且有`repo`权限。

### Q2: GitHub Pages显示404？
**A**: 
- 确认已启用Pages功能（第四步）
- 等待2-3分钟让GitHub构建完成
- 检查仓库中是否有`index.html`文件

### Q3: 如何更新内容？
**A**: 
```bash
cd /Users/tbsg/.real/users/user-35c408a4317451bcba56f582a08996b5/workspace/github-deploy
# 修改index.html文件
git add .
git commit -m "更新说明"
git push
```

### Q4: 如何自定义域名？
**A**: 
1. 在仓库根目录创建`CNAME`文件，内容为你的域名（如`fengniao.example.com`）
2. 在DNS服务商处添加CNAME记录指向`hjingting0616.github.io`
3. 在GitHub Pages设置中添加自定义域名

---

## 安全提示

⚠️ **重要**：
- Personal Access Token等同于密码，请勿泄露
- 建议设置Token过期时间（如90天）
- 不要在代码中硬编码Token
- 定期轮换Token

---

## 技术支持

如有问题，请联系：
- 产品设计：韩婧婷(银香芋)
- 技术负责人：段元浩(沅浩)
