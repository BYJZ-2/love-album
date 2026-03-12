# 🌸 我们的时光之旅 - Love Album

一个专为情侣打造的浪漫网页版电子相册！❤️

## ✨ 功能特点

- 💕 **浪漫暖色调设计** - 粉色系渐变背景，柔和温馨
- 🖼️ **精美相册展示** - 10 张照片位，悬停放大效果
- 🎵 **背景音乐播放器** - 支持本地音频上传播放
- 💌 **爱心留言板** - 留言记录保存在浏览器中
- 📱 **响应式设计** - 手机和电脑都美观
- ✨ **动画效果** - 心形浮动、淡入淡出等

## 📁 文件结构

```
love-album/
├── index.html          # 主页面
├── assets/
│   ├── css/
│   │   └── style.css   # 样式文件
│   └── js/
│       └── app.js      # JavaScript 功能脚本
└── README.md           # 本文件
```

## 🚀 快速开始

### 方案一：本地预览（最简单）

1. **直接在浏览器打开**
   ```bash
   cd /root/.openclaw/workspace/love-album
   open index.html
   ```
   
2. **使用 Python 启动简单服务器**
   ```bash
   cd /root/.openclaw/workspace/love-album
   python3 -m http.server 8080
   ```
   然后在浏览器访问 `http://localhost:8080`

3. **使用 Node.js 启动简单服务器**
   ```bash
   cd /root/.openclaw/workspace/love-album
   npx serve .
   ```

## 🖼️ 如何替换照片

### 方法 1: 直接替换图片路径（推荐）

在 `index.html` 中，找到 `<img>` 标签，修改 `src` 属性：

```html
<!-- 原来的占位图 -->
<img src="https://images.unsplash.com/photo-xxx" alt="旅行回忆 1" class="photo">

<!-- 换成你自己的照片 -->
<img src="images/photo1.jpg" alt="第一次约会" class="photo">
```

**步骤**:
1. 在项目目录下创建 `images` 文件夹
2. 把你的照片复制进去
3. 在 `index.html` 中按上面的方式修改 `src` 路径
4. 同时可以修改 `alt` 文字和 `<p class="photo-caption">` 中的 caption

### 方法 2: 添加更多照片

在 `index.html` 的 `.photo-gallery` 区域复制粘贴现有的 `.photo-card` 块：

```html
<div class="photo-card">
    <div class="photo-frame">
        <img src="你的照片路径.jpg" alt="描述" class="photo">
        <div class="photo-overlay">
            <p class="photo-caption">配文</p>
        </div>
    </div>
</div>
```

## 🎵 如何更换音乐

当前版本使用**本地上传**方式（无需配置服务器）：

1. 点击页面右下角的 **"📁 上传音乐"** 按钮
2. 选择你和她喜欢的歌曲（mp3/wav/flac 等格式）
3. 音乐会自动开始播放 ❤️

**提示**: 
- 建议上传一首你们有意义的歌（定情曲、共同喜欢的歌等）
- 文件大小不超过 10MB 体验更好
- 每次访问都需要重新上传（数据不会永久保存）

### 未来可扩展功能

如果你想让音乐自动播放，可以联系我把服务器端功能加上，比如：
- 指定音乐文件 URL
- 多首歌曲轮播
- 接入网易云/QQ 音乐 API

## 💌 留言板使用说明

当前版本使用 **localStorage** 存储留言：

- ✅ **优点**: 无需服务器，开箱即用
- ⚠️ **限制**: 留言只保存在访问者的浏览器中
- 💡 **适用场景**: 私人口味秀恩爱、个人纪念

### 如果想让双方都能看到对方的留言

有几种方案：

**方案 A: GitHub Issues（免费）**
```javascript
// 在 app.js 中实现与 GitHub Issues API 的交互
// 需要先创建一个私有仓库，生成 Personal Access Token
```

**方案 B: LeanCloud/Bmob（免费额度）**
- 注册一个免费的云开发平台账号
- 将留言数据存入云端
- 适合长期保存和情感分享

**方案 C: Firebase Realtime Database**
- Google 提供的实时数据库
- 有免费额度，适合小型项目

如果你需要我帮你实现这些后端功能，随时告诉我！🎁

## 🌐 部署到服务器

### 方案 1: GitHub Pages（免费，强烈推荐！）

这是最简单、最稳定的免费托管方案！

**步骤**:

1. **创建 GitHub 仓库**
   ```bash
   # 登录 github.com，新建仓库，名字叫 love-album
   ```

2. **上传代码**
   ```bash
   cd /root/.openclaw/workspace/love-album
   git init
   git add .
   git commit -m "Initial commit: 我们的爱情相册"
   git branch -M main
   git remote add origin https://github.com/你的用户名/love-album.git
   git push -u origin main
   ```

3. **启用 GitHub Pages**
   - 进入仓库 Settings → Pages
   - Source 选择 "main" branch
   - Save
   - 几分钟后访问 `https://你的用户名.github.io/love-album`

✅ **优点**: 
- 完全免费
- CDN 加速，访问速度快
- 无需自己维护服务器

---

### 方案 2: 腾讯云/阿里云轻量应用服务器

如果你有云服务器，可以参考这个步骤：

**使用 Nginx 部署**

1. **安装 Nginx**
   ```bash
   sudo apt update
   sudo apt install nginx
   ```

2. **上传项目**
   ```bash
   # SCP 传输整个文件夹到服务器
   scp -r /root/.openclaw/workspace/love-album user@your-server-ip:/var/www/
   ```

3. **配置 Nginx**
   ```bash
   sudo nano /etc/nginx/sites-available/love-album
   ```
   
   添加配置：
   ```nginx
   server {
       listen 80;
       server_name your-domain.com;
       
       root /var/www/love-album;
       index index.html;
       
       location / {
           try_files $uri $uri/ =404;
       }
   }
   ```
   
4. **启用站点**
   ```bash
   sudo ln -s /etc/nginx/sites-available/love-album /etc/nginx/sites-enabled/
   sudo nginx -t
   sudo systemctl reload nginx
   ```

5. **配置 SSL（Let's Encrypt）**
   ```bash
   sudo apt install certbot python3-certbot-nginx
   sudo certbot --nginx -d your-domain.com
   ```

---

### 方案 3: Vercel/Netlify（现代化静态托管）

**Vercel 部署**:

1. 安装 Vercel CLI
   ```bash
   npm i -g vercel
   ```

2. 进入项目目录
   ```bash
   cd /root/.openclaw/workspace/love-album
   vercel
   ```

3. 按照提示登录并确认部署

**Netlify 部署**（更简单，可以直接拖拽）:
- 访问 https://www.netlify.com
- 注册后拖拽整个项目文件夹即可

---

## 🔧 自定义修改

### 修改配色主题

在 `assets/css/style.css` 顶部的 `:root` 变量区：

```css
:root {
    --color-bg-primary: #fff5f5;      /* 主背景色 */
    --color-bg-secondary: #ffe6eb;    /* 次背景色 */
    --color-accent-1: #ffb6c1;        /* 强调色 1 */
    --color-accent-2: #ff8fa3;        /* 强调色 2 */
    --color-accent-3: #ffd7d9;        /* 强调色 3 */
    --color-text-primary: #4a3740;    /* 主文字色 */
}
```

你可以改成她喜欢的颜色！💗

### 修改文案

在 `index.html` 中找到对应位置修改：

```html
<h1 class="title">🌸 我们的时光之旅 💕</h1>
<p class="subtitle">每一张照片，都是我们爱的证明</p>
```

### 调整动画速度

在 `assets/css/style.css` 中搜索关键帧动画，调整时间：

```css
/* 默认 0.6 秒 */
@keyframes fadeInUp {
    from { opacity: 0; transform: translateY(30px); }
    to { opacity: 1; transform: translateY(0); }
}
```

---

## 🛠️ 技术栈

- **HTML5** - 语义化结构
- **CSS3** - 渐变、动画、Flexbox/Grid 布局
- **Vanilla JavaScript** - 原生 JS，无依赖
- **localStorage** - 前端数据持久化

---

## 🎉 下一步建议

1. ✅ **替换真实照片** - 把你们的甜蜜瞬间放进去
2. 🎵 **选一首特别的歌** - 作为背景音乐
3. 💌 **写几句心里话** - 在留言板留下第一句话
4. 📱 **发到手机上测试** - 确保移动端也好看
5. 🚀 **部署上线** - 用 GitHub Pages 分享给全世界（或者直接发链接给她看）

---

## 💝 小贴士

- 可以在特殊的日子（纪念日、生日）做惊喜更新
- 每张照片的 caption 里写写当时的故事和心情
- 留言板是双向的——让她也来写一些话给你
- 如果她有社恐，可以先不公开，只发私聊链接 😊

---

## ❓ 遇到问题？

如果遇到任何问题，或者想添加新功能：

1. 先查看本文档的配置说明
2. 检查浏览器控制台是否有报错（F12）
3. 随时找我帮忙！我会继续优化这个项目 💪

---

**Made with ❤️ by OpenClaw Agent**  
为你们定制的爱情纪念册

---

*最后，祝你们永远幸福甜蜜，像这相册里的每一个瞬间一样美好！🌟*
