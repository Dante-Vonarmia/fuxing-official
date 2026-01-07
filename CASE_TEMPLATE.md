# 客户案例模板

## 案例结构标准

每个案例必须包含以下 4 个部分：

1. **客户问题** - 原来卡在什么地方
2. **我们怎么做** - 工程动作（4步左右）
3. **客户拿到什么** - 最终交付
4. **系统流程图** - 可选但推荐

## 添加新案例步骤

### Step 1: 创建案例数据文件

在 `src/routes/` 目录下创建新文件，如 `YourCaseName.svelte`

```svelte
<script>
  import CaseDetail from './CaseDetail.svelte';

  const caseData = {
    industry: '行业标签',        // 如：海外获客、智能制造、供应链
    title: '案例标题',           // 简洁描述，不超过20字
    subtitle: '副标题',          // 一句话亮点
    problem: '客户问题描述',     // 1-2句话，直接、具体

    steps: [                     // 工程步骤，建议4步
      {
        title: '建立数据底座',   // Step 标题
        details: [
          '接入了哪些系统',
          '抽取了哪些字段',
          '做了什么处理'
        ]
      },
      {
        title: '部署 Agent',
        details: [
          '配置了什么',
          '怎么运行',
          '怎么触发'
        ]
      },
      {
        title: '接入业务系统',
        details: [
          '写入哪里',
          '触发什么',
          '如何确认'
        ]
      },
      {
        title: '持续运行与优化',
        details: [
          '监控什么',
          '如何调整',
          '如何迭代'
        ]
      }
    ],

    results: [                   // 客户最终拿到的，4-6条
      '一个可登录的系统',
      'Agent 长期运行',
      '数据闭环',
      '决策可追溯',
      '不依赖人工',
      '可审计可回滚'
    ],

    diagram: `                   // 可选：流程图 HTML
      <div style="...">
        <!-- 流程图内容 -->
      </div>
    `
  };
</script>

<CaseDetail {caseData} />
```

### Step 2: 在案例列表页添加卡片

编辑 `src/routes/Cases.svelte`，在 `cases-grid` 中添加：

```svelte
<CaseCard
  industry="你的行业标签"
  title="你的案例标题"
  problem="客户问题一句话描述"
  href="/cases/your-case-url"
/>
```

### Step 3: 配置路由

编辑 `src/AppRouter.svelte`，添加路由：

```svelte
import YourCaseName from './routes/YourCaseName.svelte';

// 在 Router 组件中添加
<Route path="/cases/your-case-url" component={YourCaseName} />
```

### Step 4: 测试

```bash
npm run dev
```

访问 `/cases/your-case-url` 查看效果

## 内容写作指南

### ❌ 避免这些

- "智能""赋能""颠覆"等营销词汇
- 技术细节（如模型名称、算法）
- 抽象概念（如"提升效率""优化体验"）
- 没有数据支撑的结论

### ✅ 应该这样写

- 用动词：接入、抽取、配置、部署、触发
- 讲系统：CRM、数据库、API、Agent 实例
- 说结果：不再靠人、信息不丢、可追溯
- 重工程：哪里卡住、怎么解决、现在怎么跑

## 参考案例

查看 `src/routes/OverseasB2BAcquisition.svelte` 作为标准模板

## 常见问题

**Q: 案例太复杂怎么办？**
A: 只讲主线，细节放到 steps 的 details 里

**Q: 没有流程图可以吗？**
A: 可以，diagram 字段留空即可

**Q: 如何添加截图？**
A: 放在 `public/cases/` 目录，用 `<img>` 标签引用

**Q: 案例 URL 怎么定？**
A: 用英文短横线命名，如 `/cases/supply-chain-automation`

---

**重要提醒**：所有案例必须经过脱敏处理，不暴露客户具体信息
