# 杨晨的个人主页

> 科技风格个人网站 - 展示个人品牌与作品

## 🚀 在线访问

**GitHub Pages 部署地址：**
```
https://你的GitHub用户名.github.io/yangchen-site/
```

## ✨ 特性

- 🌌 深色科技风格设计
- 💫 动态粒子效果
- 🔮 鼠标跟随光晕
- 📐 网格背景动画
- 📱 响应式设计（支持移动端和桌面端）
- 🎨 渐变文字效果
- ⚡ 扫描线动画
- 🔲 装饰性边框和光圈

## 📦 项目结构

```
yangchen-site/
├── index.html              # 主页面
├── README.md               # 项目说明（本文件）
├── 502错误解决方案.md      # 部署问题解决方案
├── GitHub部署指南.md       # GitHub Pages 详细部署教程
├── 部署说明.md             # 其他部署选项
├── serve.py                # 本地服务器脚本
└── start_server.py         # 简化服务器启动脚本
```

## 🛠️ 本地运行

### 方案一：使用 Python
```bash
cd /root/clawd/办公资料/杨晨个人网站
python3 start_server.py
# 访问 http://localhost:8000
```

### 方案二：使用 Python 内置服务器
```bash
cd /root/clawd/办公资料/杨晨个人网站
python3 -m http.server 8000
# 访问 http://localhost:8000
```

## 🚀 部署到 GitHub Pages

本项目已配置为使用 GitHub Pages 部署。

### 快速部署步骤

1. **创建 GitHub 仓库**
   - 访问 https://github.com/new
   - 仓库名：`yangchen-site`
   - 选择 Public

2. **推送代码到 GitHub**
   ```bash
   # 添加远程仓库（替换 YOUR_USERNAME）
   git remote add origin https://github.com/YOUR_USERNAME/yangchen-site.git

   # 推送代码
   git push -u origin main
   ```

3. **启用 GitHub Pages**
   - 进入仓库：Settings → Pages
   - Source 选择 "Deploy from a branch"
   - Branch 选择 "main"
   - 点击 Save

4. **访问你的网站**
   ```
   https://YOUR_USERNAME.github.io/yangchen-site/
   ```

## 📚 参考文档

- [502错误解决方案.md](./502错误解决方案.md) - 部署问题排查
- [GitHub部署指南.md](./GitHub部署指南.md) - 详细部署教程
- [部署说明.md](./部署说明.md) - 多种部署选项

## 🔧 后续优化

### 计划添加功能
- [ ] 个人简介
- [ ] 作品展示
- [ ] 联系方式
- [ ] 社交媒体链接
- [ ] 博客/文章页面
- [ ] 多语言支持
- [ ] 搜索功能

### 视觉优化
- [ ] 更多动画效果
- [ ] 自定义图标
- [ ] 背景图片/视频
- [ ] 暗色/亮色模式切换

## 📝 更新日志

### v1.0.0 (2026-01-31)
- ✨ 初始版本
- 🎨 科技风格主页设计
- 📱 响应式布局
- 🌌 动态粒子效果

## 📄 许可证

MIT License

---

**Created by 杨晨**
