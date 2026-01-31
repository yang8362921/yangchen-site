#!/bin/bash
# GitHub Pages 一键部署脚本
# 使用方法：./deploy.sh YOUR_GITHUB_USERNAME

USERNAME=$1

if [ -z "$USERNAME" ]; then
    echo "❌ 错误：请提供 GitHub 用户名"
    echo "使用方法: ./deploy.sh YOUR_GITHUB_USERNAME"
    echo "示例: ./deploy.sh yangchen123"
    exit 1
fi

REPO="yangchen-site"
REMOTE_URL="https://github.com/${USERNAME}/${REPO}.git"

echo "🚀 开始部署到 GitHub Pages..."
echo "📁 仓库地址: ${REMOTE_URL}"
echo ""

# 检查是否已存在远程仓库
git remote get-url origin > /dev/null 2>&1
if [ $? -eq 0 ]; then
    echo "📝 已存在远程仓库，更新远程地址..."
    git remote set-url origin "${REMOTE_URL}"
else
    echo "📝 添加远程仓库..."
    git remote add origin "${REMOTE_URL}"
fi

echo ""
echo "⏳ 正在推送代码到 GitHub..."
echo ""
echo "如果提示需要身份验证："
echo "  - 方案1: 使用个人访问令牌（推荐）"
echo "  - 方案2: 使用 SSH 密钥（更安全）"
echo ""
echo "详细说明请查看: GitHub完整部署步骤.md"
echo ""
echo "按下回车继续，或 Ctrl+C 取消..."
read

git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ 代码推送成功！"
    echo ""
    echo "🎉 下一步："
    echo "1. 访问: https://github.com/${USERNAME}/${REPO}"
    echo "2. 点击 Settings → Pages"
    echo "3. Source 选择 'Deploy from a branch'"
    echo "4. Branch 选择 'main'"
    echo "5. 点击 Save"
    echo ""
    echo "🌐 等待 1-3 分钟后，访问："
    echo "   https://${USERNAME}.github.io/${REPO}/"
else
    echo ""
    echo "❌ 推送失败，请检查："
    echo "  1. GitHub 用户名是否正确"
    echo "  2. 是否有 GitHub 账号"
    echo "  3. 是否需要身份验证（GITHUB_TOKEN 或 SSH）"
    echo ""
    echo "详细问题排查: 查看 GitHub完整部署步骤.md"
fi
