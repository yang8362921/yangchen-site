# 🚀 GitHub Pages 部署完整步骤

## 当前状态 ✅

**已完成：**
- ✅ Git 仓库已初始化
- ✅ 代码已提交到本地仓库
- ✅ 分支已重命名为 `main`
- ✅ 2 次提交已创建

**下一步：** 推送到 GitHub 并启用 GitHub Pages

---

## 📋 完整部署步骤

### 第 1 步：创建 GitHub 仓库

1. **访问 GitHub**
   - 打开浏览器，访问：https://github.com/new
   - 登录你的 GitHub 账号（如果没有，注册一个）

2. **创建新仓库**
   - **Repository name（仓库名）：** 输入 `yangchen-site`
   - **Description（描述）：** 可选，输入 "杨晨的个人主页 - 科技风格网站"
   - **Public/Private：** 选择 **Public**（必须选 Public 才能使用 GitHub Pages）
   - **不要勾选** "Add a README file"
   - **不要勾选** "Add .gitignore"
   - **不要勾选** "Choose a license"

3. **点击 "Create repository"**

---

### 第 2 步：推送代码到 GitHub

**在服务器上执行以下命令：**

```bash
cd /root/clawd/办公资料/杨晨个人网站

# 添加远程仓库（替换 YOUR_USERNAME 为你的 GitHub 用户名）
git remote add origin https://github.com/YOUR_USERNAME/yangchen-site.git

# 推送代码到 GitHub
git push -u origin main
```

**如果提示需要身份验证：**
1. 使用 GitHub 个人访问令牌（推荐）
2. 或者使用 SSH 密钥

---

### 第 3 步：启用 GitHub Pages

**在 GitHub 网站上操作：**

1. **进入仓库设置**
   - 打开你的仓库：https://github.com/YOUR_USERNAME/yangchen-site
   - 点击顶部的 **Settings（设置）** 标签

2. **配置 Pages**
   - 在左侧菜单找到 **Pages**（在 "Code and automation" 部分）
   - 点击进入 **Pages**

3. **部署设置**
   - **Source（源）：** 选择 **Deploy from a branch**
   - **Branch（分支）：**
     - 点击下拉菜单，选择 **main**
     - 文件夹选择 **/(root)**
   - 点击 **Save（保存）**

4. **等待部署完成**
   - GitHub 会自动开始部署
   - 等待 1-3 分钟

5. **查看部署状态**
   - 在 Pages 页面顶部会显示：
     - ✅ 旁边显示 "Your site is live at: https://YOUR_USERNAME.github.io/yangchen-site/"
     - 或 ⏳ 显示 "Your site is deploying..."（正在部署中）
     - 或 ❌ 显示错误信息（需要查看日志）

---

### 第 4 步：访问你的网站

**部署成功后，访问：**
```
https://YOUR_USERNAME.github.io/yangchen-site/
```

**示例：**
- 如果你的 GitHub 用户名是 `yangchen123`
- 访问地址就是：`https://yangchen123.github.io/yangchen-site/`

---

## 🔧 获取 GitHub 个人访问令牌（如果需要）

如果 `git push` 时提示需要密码，你需要使用个人访问令牌：

1. **创建令牌**
   - 访问：https://github.com/settings/tokens
   - 点击 **Generate new token (classic)**
   - Note：输入 "YangChen Site Deploy"
   - Expiration：选择 "No expiration" 或 "90 days"
   - 勾选 `repo` 权限
   - 点击 **Generate token**

2. **复制令牌**
   - 复制生成的令牌（以 `ghp_` 开头）

3. **使用令牌推送**
   ```bash
   # 当提示输入密码时，粘贴令牌
   git push -u origin main
   # Password: ghp_xxxxxxxxxxxxxxxxxxxxx
   ```

---

## 🔑 使用 SSH 密钥（推荐，更安全）

### 步骤 1：生成 SSH 密钥

```bash
# 生成新的 SSH 密钥
ssh-keygen -t ed25519 -C "your_email@example.com"

# 查看公钥
cat ~/.ssh/id_ed25519.pub
```

### 步骤 2：添加到 GitHub

1. 复制公钥内容
2. 访问：https://github.com/settings/keys
3. 点击 **New SSH key**
4. Title：输入 "Server Key"
5. Key：粘贴公钥内容
6. 点击 **Add SSH key**

### 步骤 3：测试连接

```bash
ssh -T git@github.com
# 应该显示：Hi YOUR_USERNAME! You've successfully authenticated...
```

### 步骤 4：使用推送

```bash
# 使用 SSH URL 而不是 HTTPS
git remote set-url origin git@github.com:YOUR_USERNAME/yangchen-site.git
git push -u origin main
```

---

## 📝 部署状态说明

| 状态 | 说明 | 操作 |
|------|------|------|
| ✅ Your site is live | 部署成功 | 直接访问网站 ✅ |
| ⏳ Deploying | 正在部署中 | 等待 1-3 分钟 |
| ❌ Build failed | 构建失败 | 查看错误日志 |
| ⚠️ Pending build | 等待构建 | 无需操作，等待即可 |

---

## 🐛 常见问题

### Q1: 页面显示 404 Not Found
**原因：** Pages 还在部署中
**解决：** 等待 2-3 分钟后刷新

### Q2: Build failed
**原因：** 可能有语法错误或文件问题
**解决：**
1. 查看 Pages 设置中的 "Deployments" 日志
2. 检查 `index.html` 是否存在
3. 确保仓库是 Public（Private 无法使用）

### Q3: 推送时提示 "Permission denied"
**原因：** GitHub 身份验证失败
**解决：** 使用个人访问令牌或 SSH 密钥

### Q4: 网站样式丢失
**原因：** 文件路径问题
**解决：** 确认 `index.html` 在仓库根目录

---

## 🎉 部署成功后

你的网站可以通过以下地址访问：
```
https://YOUR_USERNAME.github.io/yangchen-site/
```

**永久免费，自动 HTTPS，全球 CDN 加速！** ✨

---

## 📞 需要帮助？

如果在部署过程中遇到问题，提供以下信息：

1. **GitHub 用户名：** 用于确认访问地址
2. **错误信息：** 复制完整的错误提示
3. **当前步骤：** 告诉我在第几步遇到问题

我会帮你解决！ 🚀
