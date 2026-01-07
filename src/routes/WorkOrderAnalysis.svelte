<script>
  import Navigation from '../lib/components/Navigation.svelte';
  import Footer from '../lib/components/Footer.svelte';

  const caseData = {
    industry: '城市治理',
    title: '城市治理｜政府工单信号巡检与治理闭环 Agent',
    subtitle: '把"人盯数据"升级为"系统盯信号、自动成闭环"',

    problemTitle: '项目背景',
    problemSubtitle: '在政府工单管理场景中，系统并不缺',
    problemList: ['工单列表', '分类统计', '地图热力图', '月报、周报'],
    problemCore: `真正的难点在于：

风险与问题往往不是"单条工单"，
而是隐藏在数量变化、空间聚集、反复回潮中的"信号"。

这些信号如果依赖人工发现，必然存在三个现实问题：`,
    problemIssues: [
      '发现滞后，往往等到舆情或上级问责才被注意',
      '判断依赖经验，换人即断层',
      '汇报材料临时拼凑，口径难以复盘和复用'
    ],

    goal: '本项目并不试图替代人员决策，也不介入具体执法或人事判断，目标只有一个：把原本只能靠人长期盯、凭经验判断的"治理信号"，变成系统在后台持续运行、自动触发、可回放的机制。',

    capabilities: [
      {
        icon: 'fa-tower-broadcast',
        color: '#3b82f6',
        title: '7×24 小时后台信号巡检',
        subtitle: '不是"点一下分析"',
        details: [
          '系统以 Agent 方式持续运行，对工单数据进行周期性巡检',
          '同类问题的净增与异常增长',
          '特定区域的空间聚集',
          '问题反复回潮、长期未清零',
          '跨部门、跨流程的处理滞后',
          '这些巡检不依赖人工操作，在后台自动完成'
        ]
      },
      {
        icon: 'fa-file-shield',
        color: '#8b5cf6',
        title: '异常触发即生成"风险卡"',
        subtitle: '不是一段分析文字',
        details: [
          '一旦巡检结果触发预设阈值，系统自动生成风险卡',
          '异常类型与触发原因',
          '使用的数据范围与对比口径',
          '历史基线与当前偏离情况',
          '涉及区域、问题类型、时间区间',
          '每张风险卡都自带证据链与判断路径'
        ]
      },
      {
        icon: 'fa-rotate',
        color: '#06b6d4',
        title: '治理动作自动进入闭环',
        subtitle: '流程驱动，而非人工记忆',
        details: [
          '风险卡生成后，Agent 会按既定机制推送至对应责任单位',
          '进入待办 / 催办 / 升级流程',
          '超时自动提醒与升级',
          '整个过程是流程驱动，不依赖人工跟进'
        ]
      },
      {
        icon: 'fa-sliders',
        color: '#10b981',
        title: '判断与调整可被"确认并沉淀"',
        subtitle: '经验不再停留在人脑中',
        details: [
          '管理人员只需确认当前判断是否合理',
          '或对阈值、规则进行调整',
          '这些确认与调整会被记录为规则版本',
          '在后续运行中自动生效',
          '经验逐步沉淀为可复用的治理机制'
        ]
      },
      {
        icon: 'fa-clock-rotate-left',
        color: '#f59e0b',
        title: '全流程可回放、可审计、可复盘',
        subtitle: '责任从"追人"转为"追逻辑"',
        details: [
          '任何一条信号、一次触发、一次处置，都可以回放',
          '当时使用了哪些数据',
          '触发了哪些规则',
          '为什么被判定为异常',
          '后续采取了哪些动作',
          '这是政府场景中极其关键的一点'
        ]
      }
    ],

    changes: [
      {
        before: '人盯人、人盯表',
        after: '系统盯异常'
      },
      {
        before: '被动汇总工单',
        after: '主动发现治理信号'
      },
      {
        before: '临时拼凑汇报',
        after: '系统自动生成、口径可复用'
      },
      {
        before: '经验依赖',
        after: '机制积累，越用越稳'
      }
    ],

    whyAgent: {
      title: '为什么这必须是 Agent，而不是接一个大模型',
      comparison: [
        {
          type: '大模型',
          capability: '只能"回答一次问题"'
        },
        {
          type: 'Agent',
          capability: '能长期运行、主动触发、推进闭环、沉淀经验'
        }
      ],
      conclusion: '在这个项目中，大模型只是工具之一，真正起作用的是：一个能在系统里跑流程、盯信号、推动作、留证据的执行型 Agent。'
    },

    demoLink: 'https://class-azul-57304685.figma.site'
  };
</script>

<Navigation />

<main class="case-detail">
  <!-- Header -->
  <section class="case-header">
    <div class="container">
      <div class="breadcrumb">
        <a href="/cases">客户案例</a>
        <span>/</span>
        <span>{caseData.industry}</span>
      </div>
      <h1>{caseData.title}</h1>
      <p class="subtitle">{caseData.subtitle}</p>
    </div>
  </section>

  <!-- Demo Button -->
  <section class="demo-section">
    <div class="container">
      <a href={caseData.demoLink} target="_blank" rel="noopener noreferrer" class="btn btn-demo">
        <i class="fas fa-play-circle"></i> 查看系统演示
      </a>
    </div>
  </section>

  <!-- Problem Background -->
  <section class="case-section">
    <div class="container-narrow">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-building-columns"></i>
        </div>
        <h2>{caseData.problemTitle}</h2>
        <p class="problem-subtitle">{caseData.problemSubtitle}</p>
      </div>

      <div class="features-grid">
        {#each caseData.problemList as feature}
          <div class="feature-tag">
            <i class="fas fa-check"></i>
            {feature}
          </div>
        {/each}
      </div>

      <div class="problem-card">
        <div class="problem-core">
          <pre>{caseData.problemCore}</pre>
        </div>
        <div class="problem-issues">
          {#each caseData.problemIssues as issue}
            <div class="issue-item">
              <i class="fas fa-triangle-exclamation"></i>
              <span>{issue}</span>
            </div>
          {/each}
        </div>
      </div>
    </div>
  </section>

  <!-- Project Goal -->
  <section class="case-section bg-gradient">
    <div class="container-narrow">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-bullseye"></i>
        </div>
        <h2>项目目标</h2>
      </div>
      <div class="goal-box">
        <p>{caseData.goal}</p>
      </div>
    </div>
  </section>

  <!-- Capabilities -->
  <section class="case-section">
    <div class="container">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-gears"></i>
        </div>
        <h2>我们是如何做的（Agent 的真实工作方式）</h2>
      </div>
      <div class="capabilities-grid">
        {#each caseData.capabilities as capability, index}
          <div class="cap-card">
            <div class="cap-icon" style="background: {capability.color}">
              <i class="fas {capability.icon}"></i>
            </div>
            <div class="cap-num">{index + 1}</div>
            <h4 class="cap-title">{capability.title}</h4>
            <p class="cap-sub">{capability.subtitle}</p>
          </div>
        {/each}
      </div>
    </div>
  </section>

  <!-- Before After Comparison -->
  <section class="case-section bg-dark">
    <div class="container-narrow">
      <h3 class="compact-title">项目带来的真实变化</h3>
      <div class="changes-compact">
        {#each caseData.changes as change, index}
          <div class="change-item">
            <span class="item-num">{index + 1}</span>
            <span class="from-text">{change.before}</span>
            <i class="fas fa-arrow-right change-icon"></i>
            <span class="to-text">{change.after}</span>
          </div>
        {/each}
      </div>
    </div>
  </section>

  <!-- Why Agent -->
  <section class="case-section">
    <div class="container-narrow">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-robot"></i>
        </div>
        <h2>{caseData.whyAgent.title}</h2>
      </div>
      <div class="why-agent-box">
        <div class="comparison-table">
          {#each caseData.whyAgent.comparison as item}
            <div class="comparison-row">
              <div class="comparison-type" class:agent={item.type === 'Agent'}>
                {item.type}
              </div>
              <div class="comparison-capability">
                {item.capability}
              </div>
            </div>
          {/each}
        </div>
        <div class="conclusion-box">
          <p>{caseData.whyAgent.conclusion}</p>
        </div>
      </div>
    </div>
  </section>

  <!-- Back Button -->
  <section class="case-section">
    <div class="container">
      <div class="back-link">
        <a href="/cases" class="btn btn-secondary">
          <i class="fas fa-arrow-left"></i> 返回案例列表
        </a>
      </div>
    </div>
  </section>
</main>

<Footer />

<style>
  .case-detail {
    padding-top: 70px;
    min-height: 100vh;
  }

  /* Header */
  .case-header {
    background: linear-gradient(135deg, #2563eb 0%, #1e40af 100%);
    color: white;
    padding: var(--space-xl) 0;
    position: relative;
    overflow: hidden;
  }

  .case-header::before {
    content: '';
    position: absolute;
    width: 200%;
    height: 200%;
    background: radial-gradient(circle, rgba(255,255,255,0.1) 0%, transparent 70%);
    top: -50%;
    left: -50%;
    animation: pulse 15s ease-in-out infinite;
  }

  @keyframes pulse {
    0%, 100% { transform: translate(0, 0) scale(1); }
    50% { transform: translate(30px, -30px) scale(1.1); }
  }

  .breadcrumb {
    font-size: 0.9rem;
    margin-bottom: var(--space-md);
    opacity: 0.9;
    position: relative;
    z-index: 1;
  }

  .breadcrumb a {
    color: white;
    text-decoration: none;
    transition: opacity 0.3s;
  }

  .breadcrumb a:hover {
    opacity: 0.8;
  }

  .breadcrumb span {
    margin: 0 var(--space-xs);
  }

  .case-header h1 {
    font-size: clamp(1.75rem, 4vw, 2.5rem);
    margin-bottom: var(--space-sm);
    font-weight: 700;
    color: white;
    position: relative;
    z-index: 1;
  }

  .subtitle {
    font-size: 1.125rem;
    opacity: 0.95;
    color: white;
    position: relative;
    z-index: 1;
  }

  /* Demo Section */
  .demo-section {
    padding: var(--space-xl) 0;
    background: white;
    text-align: center;
  }

  .btn-demo {
    display: inline-flex;
    align-items: center;
    gap: var(--space-sm);
    padding: 1rem 2.5rem;
    background: linear-gradient(135deg, #2563eb 0%, #1e40af 100%);
    color: white;
    border-radius: 50px;
    text-decoration: none;
    font-weight: 600;
    font-size: 1.05rem;
    box-shadow: 0 10px 30px rgba(37, 99, 235, 0.3);
    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
    position: relative;
    overflow: hidden;
  }

  .btn-demo::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
    transition: left 0.6s;
  }

  .btn-demo:hover::before {
    left: 100%;
  }

  .btn-demo:hover {
    transform: translateY(-3px);
    box-shadow: 0 15px 40px rgba(37, 99, 235, 0.4);
  }

  /* Section Styles */
  .case-section {
    padding: var(--space-lg) 0;
  }

  .case-section.bg-gradient {
    background: linear-gradient(180deg, #f0f9ff 0%, #ffffff 100%);
  }

  .case-section.bg-dark {
    background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
    color: white;
    padding: var(--space-md) 0;
  }

  .container-narrow {
    max-width: 900px;
    margin: 0 auto;
    padding: 0 var(--space-md);
  }

  /* Section Header */
  .section-header {
    text-align: center;
    margin-bottom: var(--space-lg);
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: var(--space-xs);
  }

  .section-icon {
    width: 44px;
    height: 44px;
    background: linear-gradient(135deg, #2563eb 0%, #1e40af 100%);
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 4px 12px rgba(37, 99, 235, 0.25);
  }

  .section-icon.light {
    background: linear-gradient(135deg, rgba(255,255,255,0.2) 0%, rgba(255,255,255,0.1) 100%);
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
  }

  .section-icon i {
    font-size: 1.125rem;
    color: white;
  }

  .section-header h2 {
    font-size: 1.375rem;
    margin: 0;
    font-weight: 700;
    color: var(--color-text-dark);
  }

  .section-header.light h2 {
    color: white;
  }

  .compact-title {
    text-align: center;
    font-size: 1.25rem;
    font-weight: 700;
    color: white;
    margin: 0 0 var(--space-md) 0;
  }

  .problem-subtitle {
    font-size: 1.125rem;
    line-height: 1.6;
    color: var(--color-text);
    margin: var(--space-sm) 0 0 0;
    font-weight: 500;
    max-width: 700px;
  }

  /* Features Grid */
  .features-grid {
    display: flex;
    flex-wrap: wrap;
    gap: var(--space-xs);
    justify-content: center;
    margin-bottom: var(--space-md);
  }

  .feature-tag {
    display: inline-flex;
    align-items: center;
    gap: 4px;
    padding: 0.375rem 0.75rem;
    background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
    border-radius: 16px;
    font-size: 0.75rem;
    font-weight: 500;
    color: #1e40af;
  }

  .feature-tag i {
    font-size: 0.7rem;
  }

  /* Problem Card */
  .problem-card {
    background: white;
    padding: var(--space-md);
    border-radius: 16px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.06);
    border: 1px solid rgba(37, 99, 235, 0.1);
  }

  .problem-core {
    margin-bottom: var(--space-md);
  }

  .problem-core pre {
    white-space: pre-wrap;
    word-wrap: break-word;
    font-family: inherit;
    font-size: 0.9rem;
    line-height: 1.6;
    margin: 0;
    color: var(--color-text);
  }

  .problem-issues {
    display: flex;
    flex-direction: column;
    gap: var(--space-xs);
  }

  .issue-item {
    display: flex;
    align-items: flex-start;
    gap: var(--space-xs);
    padding: var(--space-xs) var(--space-sm);
    background: linear-gradient(135deg, #fef3c7 0%, #fde68a 100%);
    border-radius: 8px;
    border-left: 3px solid #f59e0b;
  }

  .issue-item i {
    color: #f59e0b;
    margin-top: 0.2rem;
    flex-shrink: 0;
    font-size: 0.875rem;
  }

  .issue-item span {
    line-height: 1.5;
    color: var(--color-text-dark);
    font-size: 0.875rem;
  }

  /* Goal Box */
  .goal-box {
    background: white;
    padding: var(--space-md);
    border-radius: 16px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.06);
    border-left: 3px solid #2563eb;
  }

  .goal-box p {
    font-size: 0.9rem;
    line-height: 1.6;
    color: var(--color-text);
    margin: 0;
  }

  /* Capabilities Grid */
  .capabilities-grid {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: var(--space-sm);
    max-width: 1200px;
    margin: 0 auto;
  }

  .cap-card {
    background: white;
    padding: var(--space-md);
    border-radius: 12px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.04);
    transition: all 0.3s ease;
    border: 1px solid rgba(0,0,0,0.06);
    text-align: center;
    position: relative;
  }

  .cap-card:hover {
    box-shadow: 0 6px 20px rgba(0,0,0,0.1);
    transform: translateY(-4px);
  }

  .cap-icon {
    width: 56px;
    height: 56px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto var(--space-sm);
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
  }

  .cap-icon i {
    font-size: 1.5rem;
    color: white;
  }

  .cap-num {
    position: absolute;
    top: var(--space-xs);
    right: var(--space-xs);
    width: 24px;
    height: 24px;
    background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
    border-radius: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 700;
    font-size: 0.75rem;
    color: #2563eb;
  }

  .cap-title {
    font-size: 0.9rem;
    font-weight: 600;
    margin: 0 0 var(--space-xs) 0;
    color: var(--color-text-dark);
    line-height: 1.3;
  }

  .cap-sub {
    font-size: 0.75rem;
    color: var(--color-text-light);
    margin: 0;
    line-height: 1.4;
  }

  /* Changes Compact */
  .changes-compact {
    display: flex;
    flex-direction: column;
    gap: var(--space-xs);
  }

  .change-item {
    display: flex;
    align-items: center;
    gap: var(--space-sm);
    background: rgba(255, 255, 255, 0.05);
    backdrop-filter: blur(5px);
    padding: var(--space-xs) var(--space-sm);
    border-radius: 8px;
    border: 1px solid rgba(255, 255, 255, 0.1);
    transition: all 0.2s ease;
  }

  .change-item:hover {
    background: rgba(255, 255, 255, 0.08);
    border-color: rgba(255, 255, 255, 0.2);
  }

  .item-num {
    width: 24px;
    height: 24px;
    background: rgba(59, 130, 246, 0.2);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 6px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 600;
    font-size: 0.75rem;
    color: white;
    flex-shrink: 0;
  }

  .from-text {
    color: rgba(255, 255, 255, 0.7);
    font-size: 0.85rem;
    flex: 1;
  }

  .change-icon {
    color: rgba(255, 255, 255, 0.3);
    font-size: 0.875rem;
    flex-shrink: 0;
  }

  .to-text {
    color: white;
    font-size: 0.85rem;
    font-weight: 500;
    flex: 1;
  }

  /* Why Agent Box */
  .why-agent-box {
    background: white;
    padding: var(--space-md);
    border-radius: 16px;
    box-shadow: 0 4px 20px rgba(0,0,0,0.06);
  }

  .comparison-table {
    display: flex;
    flex-direction: column;
    gap: var(--space-xs);
    margin-bottom: var(--space-md);
  }

  .comparison-row {
    display: flex;
    align-items: center;
    gap: var(--space-sm);
    padding: var(--space-xs) var(--space-sm);
    background: var(--color-bg-light);
    border-radius: 8px;
  }

  .comparison-type {
    padding: 0.375rem 0.75rem;
    background: #e5e7eb;
    border-radius: 6px;
    font-weight: 600;
    font-size: 0.75rem;
    color: #6b7280;
    min-width: 80px;
    text-align: center;
  }

  .comparison-type.agent {
    background: linear-gradient(135deg, #2563eb 0%, #1e40af 100%);
    color: white;
  }

  .comparison-capability {
    flex: 1;
    font-size: 0.85rem;
    line-height: 1.5;
    color: var(--color-text);
  }

  .conclusion-box {
    padding: var(--space-sm);
    background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
    border-radius: 8px;
    border-left: 3px solid #2563eb;
  }

  .conclusion-box p {
    margin: 0;
    font-size: 0.875rem;
    line-height: 1.6;
    color: var(--color-text-dark);
  }

  /* Back Link */
  .back-link {
    text-align: center;
  }

  .btn {
    display: inline-flex;
    align-items: center;
    gap: var(--space-xs);
    padding: 0.85rem 1.75rem;
    border-radius: 12px;
    text-decoration: none;
    font-weight: 600;
    transition: all 0.3s ease;
  }

  .btn-secondary {
    background: var(--color-bg-light);
    color: var(--color-text);
    border: 2px solid var(--color-border);
  }

  .btn-secondary:hover {
    background: white;
    border-color: #2563eb;
    color: #2563eb;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
  }

  @media (max-width: 1024px) {
    .capabilities-grid {
      grid-template-columns: repeat(3, 1fr);
    }
  }

  @media (max-width: 768px) {
    .case-header h1 {
      font-size: 1.5rem;
    }

    .features-grid {
      justify-content: flex-start;
    }

    .capabilities-grid {
      grid-template-columns: repeat(2, 1fr);
      gap: var(--space-sm);
    }

    .cap-card {
      padding: var(--space-sm);
    }

    .cap-icon {
      width: 44px;
      height: 44px;
    }

    .cap-icon i {
      font-size: 1.25rem;
    }

    .cap-title {
      font-size: 0.8rem;
    }

    .cap-sub {
      font-size: 0.7rem;
    }

    .change-item {
      flex-wrap: wrap;
    }

    .from-text, .to-text {
      flex: 1 1 100%;
    }

    .change-icon {
      transform: rotate(90deg);
      margin: 0 auto;
    }
  }
</style>
