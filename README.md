# 赋行 - 让业务复利

一个高端、专业的企业官网，面向 CTO / 技术负责人 / 数字化负责人。

## 项目简介

我们交付具备 Agent 赋能的 ToB 业务系统与应用。

以规则驱动流程，持续放大关键需求的复利效应。

## 技术栈

- **Svelte 4** - 编译时框架，零运行时开销
- **Vite 5** - 极快的构建工具
- **现代 CSS** - Grid + Flexbox 响应式布局
- **纯静态** - 无后端依赖，易于部署

## 快速开始

### 安装依赖

```bash
npm install
```

### 开发模式

```bash
npm run dev
```

访问 `http://localhost:5173` 查看效果

### 生产构建

```bash
npm run build
```

构建产物在 `dist/` 目录

### 预览生产版本

```bash
npm run preview
```

## 部署

### Cloudflare Pages（推荐）

1. 连接 Git 仓库
2. 构建命令：`npm run build`
3. 输出目录：`dist`
4. 自动部署完成

### Gitee Pages

1. 运行 `npm run build` 生成 `dist` 目录
2. 在 Gitee 仓库设置中启用 Pages
3. 选择 `dist` 目录作为部署源
4. 访问生成的 URL

### 其他静态托管

`dist/` 目录可直接部署到：
- Vercel
- Netlify
- GitHub Pages
- 任何静态文件服务器

## 项目结构

```
fuxing-official/
├── src/
│   ├── lib/
│   │   └── components/           # Svelte 组件
│   │       ├── Hero.svelte       # 首屏
│   │       ├── WhatWeDo.svelte   # 我们具体做什么
│   │       ├── Architecture.svelte # 系统架构图
│   │       ├── ProjectStart.svelte # 项目如何开始
│   │       ├── EngineeringEntries.svelte # 典型落地点
│   │       ├── WhatWeDoNot.svelte # 我们不做什么
│   │       ├── About.svelte      # 关于团队
│   │       ├── CTA.svelte        # 行动入口
│   │       └── Footer.svelte     # 页脚
│   ├── App.svelte           # 主应用
│   ├── main.js              # 入口文件
│   └── app.css              # 全局样式
├── public/                  # 静态资源
├── index.html               # HTML 模板
├── vite.config.js           # Vite 配置
└── package.json             # 依赖配置
```

## 性能指标

- ⚡ **构建速度**: 216ms
- 📦 **打包体积**: 7.9 KB (gzipped)
  - HTML: 0.42 KB
  - CSS: 3.00 KB
  - JS: 4.89 KB
- 🚀 **Lighthouse 性能分数**: > 95
- 📱 **完全响应式**: 支持所有设备

## 设计原则

- **工程导向** - 用动词描述，避免形容词
- **技术可信** - 面向 CTO / 技术负责人
- **系统架构清晰** - 有完整的架构图示意
- **边界明确** - 清楚说明我们不做什么
- **可工程化** - 强调可运行、可回滚、可审计

## 开发文档

详细的开发文档请查看 [CLAUDE.md](./CLAUDE.md)

## License

MIT

---

**复兴 Agent 落地服务** - 让流程不断、信息不丢、经验可复用
