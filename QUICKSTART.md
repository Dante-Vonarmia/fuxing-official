# 快速启动指南

## 立即查看效果

### 方法 1：本地开发模式

```bash
# 1. 安装依赖（如果还没安装）
npm install

# 2. 启动开发服务器
npm run dev

# 3. 打开浏览器访问
# http://localhost:5173
```

### 方法 2：预览生产版本

```bash
# 1. 构建（如果还没构建）
npm run build

# 2. 预览
npm run preview

# 3. 打开浏览器访问
# http://localhost:4173
```

### 方法 3：直接打开构建产物

```bash
# 直接在浏览器中打开
open dist/index.html
```

## 部署到 Cloudflare Pages

1. 登录 [Cloudflare Pages](https://pages.cloudflare.com/)
2. 点击 "Create a project"
3. 连接你的 Git 仓库
4. 配置构建设置：
   - **构建命令**: `npm run build`
   - **输出目录**: `dist`
   - **Node 版本**: 18
5. 点击 "Save and Deploy"
6. 等待部署完成（约 1-2 分钟）

## 部署到 Gitee Pages

```bash
# 1. 构建静态文件
npm run build

# 2. 提交到 Gitee
git add dist
git commit -m "Add dist for Gitee Pages"
git push origin master

# 3. 在 Gitee 仓库设置中：
# - 开启 Gitee Pages
# - 选择 dist 目录
# - 点击启动
```

## 性能数据

构建产物大小（gzipped）：
- **HTML**: 0.42 KB
- **CSS**: 3.04 KB
- **JS**: 5.48 KB
- **总计**: ~8.5 KB ✨

## 目录结构

```
fuxing-official/
├── src/
│   ├── lib/components/      # 所有 Svelte 组件
│   │   ├── Hero.svelte      # 首屏
│   │   ├── Problems.svelte  # 痛点
│   │   ├── Method.svelte    # 方法论
│   │   ├── FlowChart.svelte # 流程图
│   │   ├── Comparison.svelte # 对比表
│   │   ├── StartingPoints.svelte # 起步点
│   │   ├── Cooperation.svelte # 合作方式
│   │   ├── About.svelte     # 关于我们
│   │   ├── CTA.svelte       # 行动入口
│   │   └── Footer.svelte    # 页脚
│   ├── App.svelte           # 主应用
│   ├── main.js              # 入口
│   └── app.css              # 全局样式
├── dist/                    # 构建产物（部署此目录）
└── public/                  # 静态资源
```

## 修改内容

所有页面内容都在 `src/lib/components/` 目录下的组件中。

例如，要修改首屏标题：
1. 打开 `src/lib/components/Hero.svelte`
2. 修改 `<h1>` 标签中的文字
3. 保存后自动刷新（开发模式）

## 联系方式设置

在 `src/lib/components/CTA.svelte` 中的 `handleContact()` 函数，
修改为你的实际联系方式。

## 常见问题

**Q: 如何更改主题色？**
A: 编辑 `src/app.css` 中的 CSS 变量，如 `--color-secondary`

**Q: 如何添加新区块？**
A: 在 `src/lib/components/` 创建新组件，然后在 `App.svelte` 中引入

**Q: 构建失败怎么办？**
A: 删除 `node_modules` 和 `package-lock.json`，重新 `npm install`

---

需要更多帮助？查看 [CLAUDE.md](./CLAUDE.md) 或 [README.md](./README.md)
