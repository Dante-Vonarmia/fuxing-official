# 复兴官方门户网站

## 项目概述

这是一个简单的门户介绍页面，采用现代化的纯静态网站技术栈，注重性能和效率。

## 技术栈

### 核心技术
- **Svelte 4** - 编译时框架，零运行时开销
- **Vite 5** - 极快的构建工具和开发服务器
- **现代 CSS** - CSS Grid + Flexbox + CSS 变量
- **纯前端** - 无后端依赖，完全静态化

### UI/UX 设计
- **设计参考**：`/Users/dantevonalcatraz/Development/bundle`
- **布局系统**：CSS Grid + Flexbox
- **响应式设计**：Mobile-first 方法
- **动画效果**：CSS transitions + Intersection Observer API

### 性能优化
- **图片优化**：WebP 格式 + lazy loading
- **代码分割**：按需加载
- **CSS/JS 压缩**：生产环境自动优化
- **CDN 部署**：Cloudflare Pages / Gitee Pages

## 项目结构

```
fuxing-official/
├── src/                    # 源代码目录
│   ├── index.html         # 主页面
│   ├── styles/            # 样式文件
│   │   ├── main.css       # 主样式
│   │   ├── variables.css  # CSS 变量
│   │   └── components/    # 组件样式
│   ├── scripts/           # JavaScript
│   │   └── main.js        # 主脚本
│   └── assets/            # 静态资源
│       ├── images/        # 图片
│       ├── fonts/         # 字体
│       └── icons/         # 图标
├── public/                # 公共资源（直接复制到 dist）
├── dist/                  # 构建输出（不提交到 git）
├── vite.config.js         # Vite 配置
├── package.json           # 项目依赖
├── .gitignore             # Git 忽略文件
├── README.md              # 用户文档
└── CLAUDE.md              # AI 开发文档（本文档）
```

## 开发指南

### 环境要求
- Node.js >= 18.0.0
- npm >= 9.0.0

### 快速开始

```bash
# 安装依赖
npm install

# 启动开发服务器
npm run dev

# 构建生产版本
npm run build

# 预览生产版本
npm run preview
```

### 开发规范

#### 代码风格
- 使用 2 空格缩进
- CSS 使用 BEM 命名规范
- JavaScript 使用 ES6+ 语法
- 优先使用语义化的 HTML 标签

#### 组件化开发
- 每个组件独立样式文件
- 使用 CSS 变量统一主题
- 保持组件可复用性

#### 性能考虑
- 图片必须优化（推荐 WebP）
- CSS 关键路径内联
- JavaScript 延迟加载非关键脚本
- 使用 `loading="lazy"` 懒加载图片

## 设计参考说明

### UI 组件库（Bundle）
位置：`/Users/dantevonalcatraz/Development/bundle`

**可用组件：**
- Header/Navigation（导航栏）
- Hero/Banner（横幅）
- Content Blocks（内容块）
- Features（特性展示）
- Contact Forms（联系表单）
- Footer（页脚）
- Counters（计数器）
- Testimonials（推荐/评价）

**设计提取原则：**
1. 保留设计风格和视觉元素
2. 使用现代 CSS 重写布局（去除 Bootstrap 依赖）
3. 简化 JavaScript 交互（去除 jQuery 依赖）
4. 优化动画性能（使用 CSS transform 和 Intersection Observer）

## 部署方案

### Cloudflare Pages（推荐）

**优势：**
- 全球 CDN 加速
- 自动 HTTPS
- 无限带宽
- Git 自动部署

**部署步骤：**
1. 连接 Git 仓库
2. 构建命令：`npm run build`
3. 输出目录：`dist`
4. 自动部署完成

### Gitee Pages（国内备选）

**优势：**
- 国内访问速度快
- 支持自定义域名
- 免费托管

**部署步骤：**
1. 推送代码到 Gitee
2. 开启 Gitee Pages 服务
3. 指定 `dist` 目录
4. 访问生成的 URL

### 手动部署

```bash
# 构建
npm run build

# dist 目录可直接部署到任何静态托管服务
```

## 开发流程

### 第一阶段：基础搭建
- [ ] 初始化 Vite 项目
- [ ] 配置项目结构
- [ ] 设置 CSS 变量和基础样式
- [ ] 创建基本 HTML 结构

### 第二阶段：组件开发
- [ ] 导航栏组件
- [ ] Hero 横幅组件
- [ ] 内容区块组件
- [ ] 页脚组件

### 第三阶段：优化与测试
- [ ] 性能优化
- [ ] 响应式测试
- [ ] 浏览器兼容性测试
- [ ] SEO 优化

### 第四阶段：部署
- [ ] 构建生产版本
- [ ] 部署到 Cloudflare Pages / Gitee Pages
- [ ] 配置自定义域名（如需要）

## 性能目标

- **Lighthouse 分数**：
  - Performance: > 95
  - Accessibility: > 95
  - Best Practices: > 95
  - SEO: > 95

- **加载性能**：
  - First Contentful Paint (FCP): < 1.5s
  - Largest Contentful Paint (LCP): < 2.5s
  - Total Blocking Time (TBT): < 200ms
  - Cumulative Layout Shift (CLS): < 0.1

## 浏览器支持

- Chrome/Edge (最新 2 个版本)
- Firefox (最新 2 个版本)
- Safari (最新 2 个版本)
- iOS Safari (最新 2 个版本)
- Android Chrome (最新 2 个版本)

## 注意事项

1. **严格遵循 bundle 设计规范**：所有 UI 实现必须参考 bundle 中的设计
2. **性能优先**：每个功能都要考虑性能影响
3. **简单至上**：不引入不必要的依赖
4. **响应式设计**：移动端优先，确保各设备完美显示
5. **SEO 友好**：语义化 HTML + Meta 标签优化

## 待办事项

等待用户提供具体的页面内容和设计要求后：
- [ ] 确定页面具体内容
- [ ] 选择需要的 UI 组件
- [ ] 制定详细的开发计划
- [ ] 开始编码实现

---

**文档版本**: 1.0.0
**创建日期**: 2026-01-07
**最后更新**: 2026-01-07
