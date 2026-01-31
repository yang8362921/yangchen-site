# 快速部署到 GitHub Pages

## 方法一：使用 GitHub CLI (推荐)

```bash
# 1. 安装 GitHub CLI (如果还没安装)
# Linux/Unix
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update
sudo apt install gh

# 2. 登录 GitHub
gh auth login

# 3. 创建仓库并上传
cd /root/clawd/办公资料/杨晨个人网站
gh repo create yangchen-site --public --source=. --remote=origin

# 4. 启用 GitHub Pages
gh api repos/yangchenyang/yangchen-site/pages -X PUT -f source[branch]=main
```

## 方法二：手动步骤

```bash
# 1. 初始化 Git
cd /root/clawd/办公资料/杨晨个人网站
git init
git add .
git commit -m "Initial commit: 杨晨的个人主页"

# 2. 创建 GitHub 仓库
# 访问 https://github.com/new 创建新仓库

# 3. 连接并推送
git remote add origin https://github.com/你的用户名/yangchen-site.git
git branch -M main
git push -u origin main

# 4. 启用 GitHub Pages
# - 进入仓库设置
# - 选择 Settings -> Pages
# - Source 选择 "Deploy from a branch"
# - Branch 选择 "main"
# - 点击 Save

# 5. 访问你的网站
# https://你的用户名.github.io/yangchen-site/
```

## 方法三：使用 VS Code (图形界面)

1. 打开 VS Code
2. 安装 GitHub Pull Requests and Issues 扩展
3. 打开源文件夹：`/root/clawd/办公资料/杨晨个人网站`
4. 点击"Publish to GitHub"按钮
5. 在仓库设置中启用 GitHub Pages

## 访问地址

部署成功后，访问地址为：
```
https://你的GitHub用户名.github.io/yangchen-site/
```

## 自定义域名 (可选)

1. 在 GitHub Pages 设置中添加自定义域名
2. 在域名服务商设置 DNS：
   - `CNAME` 记录指向 `你的用户名.github.io`
   - 或 `A` 记录指向 GitHub Pages IP

## HTTPS

GitHub Pages 自动提供 HTTPS 证书，无需额外配置。
