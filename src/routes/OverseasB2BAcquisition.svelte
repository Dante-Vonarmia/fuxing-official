<script>
  import CaseDetail from './CaseDetail.svelte';

  const caseData = {
    industry: '海外获客',
    title: '海外 ToB 获客 Agent 系统',
    subtitle: '从数据碎片到可成交线索',

    problem: '客户原本依赖人工 + 多个平台搜索海外潜在客户，数据分散、判断依赖经验，线索转化效率低。',

    steps: [
      {
        title: '建立数据底座',
        details: [
          '接入 LinkedIn / 工商 / 招标 / 内部 CRM',
          '统一清洗、结构化、去重',
          '建立客户实体数据库'
        ]
      },
      {
        title: '部署获客 Agent',
        details: [
          '每个市场 / 行业配置一个 Agent 实例',
          'Agent 持续运行、自动更新线索',
          '支持自然语言查询和配置',
          '成本可控、权限明确'
        ]
      },
      {
        title: 'Agent 直连 CRM',
        details: [
          'Agent 自动标注客户阶段（潜在 / 已联系 / 有意向等）',
          '推进销售流程，触发下一步动作',
          '给出行动建议和风险提示',
          '所有操作可追溯、可审计'
        ]
      },
      {
        title: 'Agent 辅助决策',
        details: [
          '自然语言生成报表和数据分析',
          '支持管理层复盘与预测',
          '监听数据源变化，实时更新客户情报',
          '记录证据链，支持决策回溯'
        ]
      }
    ],

    results: [
      '一个可登录的 Web 系统（界面 + API）',
      '多个长期运行的获客 Agent 实例',
      'CRM + 报表 + 决策闭环',
      '不依赖 Prompt，不依赖"会不会用 AI"',
      '数据不外泄，模型只是算力插件',
      '所有动作可审计、可回滚'
    ],

    diagram: `
      <div style="text-align: center; padding: 2rem 0;">
        <div style="display: flex; flex-direction: column; gap: 1rem; max-width: 600px; margin: 0 auto;">
          <div style="padding: 1rem; background: #e3f2fd; border-radius: 8px; font-weight: 600;">
            数据源（LinkedIn / 工商 / 招标 / 内部 CRM）
          </div>
          <div style="font-size: 2rem; color: #3498db;">↓</div>
          <div style="padding: 1rem; background: #f3e5f5; border-radius: 8px; font-weight: 600;">
            数据底座（清洗 / 结构化 / 去重）
          </div>
          <div style="font-size: 2rem; color: #3498db;">↓</div>
          <div style="padding: 1rem; background: #fff3e0; border-radius: 8px; font-weight: 600;">
            获客 Agent 实例（持续运行 / 自动更新）
          </div>
          <div style="font-size: 2rem; color: #3498db;">↓</div>
          <div style="padding: 1rem; background: #e8f5e9; border-radius: 8px; font-weight: 600;">
            CRM 系统（自动标注 / 推进流程）
          </div>
          <div style="font-size: 2rem; color: #3498db;">↓</div>
          <div style="padding: 1rem; background: #fce4ec; border-radius: 8px; font-weight: 600;">
            决策支持（报表 / 复盘 / 预测）
          </div>
        </div>
      </div>
    `
  };
</script>

<CaseDetail {caseData} />
