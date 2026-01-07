<script>
  import Navigation from '../lib/components/Navigation.svelte';
  import Footer from '../lib/components/Footer.svelte';

  const caseData = {
    industry: '企业采购',
    title: '企业采购｜GLP 采购决策支持系统',
    subtitle: '让风险在采购判断阶段就被看见',

    problemTitle: '客户面临的核心问题',
    problemSubtitle: '采购决策的风险，长期暴露在"事后解释"的时间点。',
    problem: `在大型企业采购与供应链管理中，
多数风险并非源自"流程错误"，
而是在规则尚未被显式定义时，被默许发生。

采购人员在执行中承担结果责任，
但关键判断往往依赖隐性经验、历史默契或口头共识。

当问题被发现时，
已进入审计、追责或复盘阶段，
决策已无法回退，只能解释。`,

    steps: [
      {
        icon: 'fa-database',
        color: '#667eea',
        title: '采购数据持续接入',
        details: [
          '支持历史与新增合同的批量接入',
          '不要求一次性数据标准化',
          '允许真实业务中的不完整与不规范'
        ]
      },
      {
        icon: 'fa-align-left',
        color: '#764ba2',
        title: '合同字段结构化与对齐',
        details: [
          '自动识别合同关键字段（品类、配置、币种、价格等）',
          '对字段一致性与可比性进行持续校验',
          '识别潜在口径偏差并形成标记'
        ]
      },
      {
        icon: 'fa-brain',
        color: '#f093fb',
        title: '采购认知资产构建',
        details: [
          '将分散合同转化为统一的采购知识结构',
          '形成品类价格区间与历史分布',
          '支持随新数据进入持续修正判断'
        ]
      },
      {
        icon: 'fa-triangle-exclamation',
        color: '#fa709a',
        title: '风险与异常的提前暴露',
        details: [
          '在合同进入阶段标记潜在异常',
          '异常不直接阻断流程，但进入可追溯状态',
          '支持后续查询、复盘与管理介入'
        ]
      },
      {
        icon: 'fa-magnifying-glass-chart',
        color: '#4facfe',
        title: '决策支持与查询',
        details: [
          '基于历史与当前数据提供结构化查询',
          '支持管理层快速了解价格区间、样本量与趋势',
          '查询结果可追溯到具体合同与规则依据'
        ]
      },
      {
        icon: 'fa-gears',
        color: '#00f2fe',
        title: '系统运行特征',
        details: [
          '系统在后台持续运行，不依赖人工触发',
          '所有判断过程可回放、可审计',
          '系统价值随时间与数据积累增强'
        ]
      }
    ],

    demoLink: 'https://swan-score-62387029.figma.site'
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

  <!-- Problem -->
  <section class="case-section">
    <div class="container-narrow">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-circle-exclamation"></i>
        </div>
        <h2>{caseData.problemTitle}</h2>
        <p class="problem-subtitle">{caseData.problemSubtitle}</p>
      </div>
      <div class="problem-card">
        <div class="problem-visual">
          <svg viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
            <defs>
              <linearGradient id="problemGrad" x1="0%" y1="0%" x2="100%" y2="100%">
                <stop offset="0%" style="stop-color:#667eea;stop-opacity:1" />
                <stop offset="100%" style="stop-color:#764ba2;stop-opacity:1" />
              </linearGradient>
            </defs>
            <circle cx="100" cy="100" r="80" fill="url(#problemGrad)" opacity="0.1"/>
            <circle cx="100" cy="100" r="60" fill="url(#problemGrad)" opacity="0.2"/>
            <circle cx="100" cy="100" r="40" fill="url(#problemGrad)" opacity="0.3"/>
            <path d="M 70 80 L 130 80 L 130 140 L 90 140 L 90 100 L 70 100 Z" fill="url(#problemGrad)"/>
            <rect x="85" y="65" width="30" height="10" rx="2" fill="#fff" opacity="0.8"/>
          </svg>
        </div>
        <div class="problem-content">
          <pre>{caseData.problem}</pre>
        </div>
      </div>
    </div>
  </section>

  <!-- Data Flow -->
  <section class="case-section bg-gradient">
    <div class="container">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-diagram-project"></i>
        </div>
        <h2>系统数据流转</h2>
      </div>
      <div class="flow-container">
        <div class="flow-stage">
          <div class="flow-icon" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%)">
            <i class="fas fa-file-import"></i>
          </div>
          <h3>数据接入</h3>
          <p>PDF / Word / Excel<br/>批量导入</p>
        </div>

        <div class="flow-arrow">
          <svg width="80" height="40" viewBox="0 0 80 40">
            <path d="M 0 20 L 60 20" stroke="url(#arrowGrad)" stroke-width="2" fill="none"/>
            <polygon points="60,15 75,20 60,25" fill="url(#arrowGrad)"/>
            <defs>
              <linearGradient id="arrowGrad">
                <stop offset="0%" style="stop-color:#764ba2"/>
                <stop offset="100%" style="stop-color:#f093fb"/>
              </linearGradient>
            </defs>
          </svg>
        </div>

        <div class="flow-stage">
          <div class="flow-icon" style="background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%)">
            <i class="fas fa-microchip"></i>
          </div>
          <h3>智能处理</h3>
          <p>字段识别<br/>语义对齐</p>
        </div>

        <div class="flow-arrow">
          <svg width="80" height="40" viewBox="0 0 80 40">
            <path d="M 0 20 L 60 20" stroke="url(#arrowGrad2)" stroke-width="2" fill="none"/>
            <polygon points="60,15 75,20 60,25" fill="url(#arrowGrad2)"/>
            <defs>
              <linearGradient id="arrowGrad2">
                <stop offset="0%" style="stop-color:#f5576c"/>
                <stop offset="100%" style="stop-color:#4facfe"/>
              </linearGradient>
            </defs>
          </svg>
        </div>

        <div class="flow-stage">
          <div class="flow-icon" style="background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%)">
            <i class="fas fa-database"></i>
          </div>
          <h3>知识构建</h3>
          <p>价格区间<br/>持续修正</p>
        </div>

        <div class="flow-arrow">
          <svg width="80" height="40" viewBox="0 0 80 40">
            <path d="M 0 20 L 60 20" stroke="url(#arrowGrad3)" stroke-width="2" fill="none"/>
            <polygon points="60,15 75,20 60,25" fill="url(#arrowGrad3)"/>
            <defs>
              <linearGradient id="arrowGrad3">
                <stop offset="0%" style="stop-color:#00f2fe"/>
                <stop offset="100%" style="stop-color:#43e97b"/>
              </linearGradient>
            </defs>
          </svg>
        </div>

        <div class="flow-stage">
          <div class="flow-icon" style="background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%)">
            <i class="fas fa-chart-line"></i>
          </div>
          <h3>决策输出</h3>
          <p>风险标记<br/>查询分析</p>
        </div>
      </div>
    </div>
  </section>

  <!-- Solution Steps -->
  <section class="case-section">
    <div class="container">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-list-check"></i>
        </div>
        <h2>系统如何落地</h2>
      </div>
      <div class="steps-grid">
        {#each caseData.steps as step, index}
          <div class="step-card">
            <div class="step-header">
              <div class="step-icon" style="background: {step.color}">
                <i class="fas {step.icon}"></i>
              </div>
              <span class="step-badge">{index + 1}</span>
            </div>
            <h3>{step.title}</h3>
            <ul>
              {#each step.details as detail}
                <li>{detail}</li>
              {/each}
            </ul>
          </div>
        {/each}
      </div>
    </div>
  </section>

  <!-- Before After Comparison -->
  <section class="case-section bg-dark">
    <div class="container">
      <div class="section-header light">
        <div class="section-icon light">
          <i class="fas fa-code-compare"></i>
        </div>
        <h2>风险识别时间对比</h2>
      </div>
      <div class="comparison-grid">
        <div class="comparison-card before">
          <div class="comparison-label">使用前</div>
          <div class="comparison-visual">
            <div class="timeline">
              <div class="timeline-point"></div>
              <div class="timeline-point"></div>
              <div class="timeline-point"></div>
              <div class="timeline-point risk">
                <i class="fas fa-exclamation-triangle"></i>
              </div>
            </div>
            <div class="timeline-labels">
              <span>合同签订</span>
              <span>执行中</span>
              <span>审计</span>
              <span class="risk-label">风险发现</span>
            </div>
          </div>
          <p class="comparison-desc">风险在事后发现，往往已造成损失</p>
        </div>

        <div class="comparison-card after">
          <div class="comparison-label">使用后</div>
          <div class="comparison-visual">
            <div class="timeline">
              <div class="timeline-point success">
                <i class="fas fa-shield-halved"></i>
              </div>
              <div class="timeline-point"></div>
              <div class="timeline-point"></div>
              <div class="timeline-point safe">
                <i class="fas fa-check"></i>
              </div>
            </div>
            <div class="timeline-labels">
              <span class="success-label">风险标记</span>
              <span>规则执行</span>
              <span>持续监控</span>
              <span class="safe-label">风险规避</span>
            </div>
          </div>
          <p class="comparison-desc">风险前移至合同进入阶段即被发现</p>
        </div>
      </div>
    </div>
  </section>

  <!-- Results -->
  <section class="case-section">
    <div class="container-narrow">
      <div class="section-header">
        <div class="section-icon">
          <i class="fas fa-trophy"></i>
        </div>
        <h2>运行后产生的变化</h2>
      </div>
      <div class="results-list">
        <div class="result-item">
          <div class="result-icon">
            <i class="fas fa-clock-rotate-left"></i>
          </div>
          <div class="result-content">
            <h3>风险暴露时间前移</h3>
            <p>从事后发现 → 合同进入阶段标记</p>
          </div>
        </div>
        <div class="result-item">
          <div class="result-icon">
            <i class="fas fa-list-check"></i>
          </div>
          <div class="result-content">
            <h3>采购工作模式转变</h3>
            <p>从"判断对错" → "执行规则"</p>
          </div>
        </div>
        <div class="result-item">
          <div class="result-icon">
            <i class="fas fa-user-tie"></i>
          </div>
          <div class="result-content">
            <h3>管理层关注重心转移</h3>
            <p>从频繁介入事务 → 关注异常与聚集信号</p>
          </div>
        </div>
        <div class="result-item">
          <div class="result-icon">
            <i class="fas fa-book"></i>
          </div>
          <div class="result-content">
            <h3>经验传承方式改变</h3>
            <p>从个人记忆 → 系统形式被继承</p>
          </div>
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
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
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
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border-radius: 50px;
    text-decoration: none;
    font-weight: 600;
    font-size: 1.05rem;
    box-shadow: 0 10px 30px rgba(102, 126, 234, 0.3);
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
    box-shadow: 0 15px 40px rgba(102, 126, 234, 0.4);
  }

  /* Section Styles */
  .case-section {
    padding: var(--space-xl) 0;
  }

  .case-section.bg-gradient {
    background: linear-gradient(180deg, #f8f9ff 0%, #ffffff 100%);
  }

  .case-section.bg-dark {
    background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
    color: white;
  }

  .container-narrow {
    max-width: 900px;
    margin: 0 auto;
    padding: 0 var(--space-md);
  }

  /* Section Header */
  .section-header {
    text-align: center;
    margin-bottom: var(--space-xl);
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: var(--space-sm);
  }

  .section-icon {
    width: 60px;
    height: 60px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 16px;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
  }

  .section-icon.light {
    background: linear-gradient(135deg, rgba(255,255,255,0.2) 0%, rgba(255,255,255,0.1) 100%);
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
  }

  .section-icon i {
    font-size: 1.5rem;
    color: white;
  }

  .section-header h2 {
    font-size: 1.75rem;
    margin: 0;
    font-weight: 700;
    color: var(--color-text-dark);
  }

  .section-header.light h2 {
    color: white;
  }

  .problem-subtitle {
    font-size: 1.125rem;
    line-height: 1.6;
    color: var(--color-text);
    margin: var(--space-sm) 0 0 0;
    font-weight: 500;
    max-width: 700px;
  }

  /* Problem Card */
  .problem-card {
    display: grid;
    grid-template-columns: 200px 1fr;
    gap: var(--space-lg);
    background: white;
    padding: var(--space-lg);
    border-radius: 20px;
    box-shadow: 0 10px 40px rgba(0,0,0,0.08);
    border: 1px solid rgba(102, 126, 234, 0.1);
  }

  .problem-visual svg {
    width: 100%;
    height: auto;
  }

  .problem-content pre {
    white-space: pre-wrap;
    word-wrap: break-word;
    font-family: inherit;
    font-size: 1rem;
    line-height: 1.8;
    margin: 0;
    color: var(--color-text);
  }

  /* Flow Container */
  .flow-container {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 0;
    flex-wrap: wrap;
    padding: var(--space-lg) 0;
  }

  .flow-stage {
    text-align: center;
    padding: var(--space-md);
  }

  .flow-icon {
    width: 80px;
    height: 80px;
    border-radius: 20px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0 auto var(--space-sm);
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
    transition: all 0.3s ease;
  }

  .flow-stage:hover .flow-icon {
    transform: translateY(-5px) scale(1.05);
  }

  .flow-icon i {
    font-size: 1.75rem;
    color: white;
  }

  .flow-stage h3 {
    font-size: 1rem;
    font-weight: 600;
    margin: 0 0 var(--space-xs) 0;
    color: var(--color-text-dark);
  }

  .flow-stage p {
    font-size: 0.875rem;
    color: var(--color-text-light);
    margin: 0;
    line-height: 1.6;
  }

  .flow-arrow {
    flex-shrink: 0;
  }

  /* Steps Grid */
  .steps-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
    gap: var(--space-lg);
  }

  .step-card {
    background: white;
    padding: var(--space-lg);
    border-radius: 20px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.06);
    transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
    border: 2px solid transparent;
  }

  .step-card:hover {
    box-shadow: 0 15px 40px rgba(0,0,0,0.12);
    transform: translateY(-5px);
    border-color: rgba(102, 126, 234, 0.2);
  }

  .step-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: var(--space-md);
  }

  .step-icon {
    width: 56px;
    height: 56px;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 6px 15px rgba(0,0,0,0.15);
  }

  .step-icon i {
    font-size: 1.5rem;
    color: white;
  }

  .step-badge {
    width: 36px;
    height: 36px;
    background: linear-gradient(135deg, #f8f9ff 0%, #e8ebff 100%);
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 700;
    font-size: 1.1rem;
    color: #667eea;
  }

  .step-card h3 {
    font-size: 1.1rem;
    font-weight: 600;
    margin: 0 0 var(--space-md) 0;
    color: var(--color-text-dark);
  }

  .step-card ul {
    list-style: none;
    padding: 0;
    margin: 0;
  }

  .step-card li {
    padding-left: 1.5rem;
    position: relative;
    margin-bottom: var(--space-sm);
    line-height: 1.7;
    color: var(--color-text);
    font-size: 0.95rem;
  }

  .step-card li:last-child {
    margin-bottom: 0;
  }

  .step-card li::before {
    content: '';
    position: absolute;
    left: 0;
    top: 0.6em;
    width: 6px;
    height: 6px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 50%;
  }

  /* Comparison Grid */
  .comparison-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
    gap: var(--space-xl);
  }

  .comparison-card {
    background: rgba(255, 255, 255, 0.1);
    backdrop-filter: blur(10px);
    padding: var(--space-lg);
    border-radius: 20px;
    border: 2px solid rgba(255, 255, 255, 0.2);
    transition: all 0.3s ease;
  }

  .comparison-card:hover {
    background: rgba(255, 255, 255, 0.15);
    transform: translateY(-5px);
  }

  .comparison-label {
    display: inline-block;
    padding: 0.5rem 1.25rem;
    border-radius: 20px;
    font-weight: 600;
    font-size: 0.9rem;
    margin-bottom: var(--space-lg);
  }

  .comparison-card.before .comparison-label {
    background: rgba(231, 76, 60, 0.2);
    color: #ff6b6b;
    border: 2px solid rgba(231, 76, 60, 0.3);
  }

  .comparison-card.after .comparison-label {
    background: rgba(46, 204, 113, 0.2);
    color: #51cf66;
    border: 2px solid rgba(46, 204, 113, 0.3);
  }

  .comparison-visual {
    margin: var(--space-lg) 0;
  }

  .timeline {
    display: flex;
    align-items: center;
    justify-content: space-between;
    position: relative;
    margin-bottom: var(--space-sm);
  }

  .timeline::before {
    content: '';
    position: absolute;
    top: 50%;
    left: 0;
    right: 0;
    height: 2px;
    background: rgba(255, 255, 255, 0.3);
    z-index: 0;
  }

  .timeline-point {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.2);
    border: 3px solid rgba(255, 255, 255, 0.5);
    position: relative;
    z-index: 1;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .timeline-point.risk {
    background: linear-gradient(135deg, #ff6b6b 0%, #ee5a6f 100%);
    border-color: #ff6b6b;
    box-shadow: 0 0 20px rgba(255, 107, 107, 0.5);
  }

  .timeline-point.success {
    background: linear-gradient(135deg, #51cf66 0%, #37b24d 100%);
    border-color: #51cf66;
    box-shadow: 0 0 20px rgba(81, 207, 102, 0.5);
  }

  .timeline-point.safe {
    background: linear-gradient(135deg, #51cf66 0%, #37b24d 100%);
    border-color: #51cf66;
  }

  .timeline-point i {
    color: white;
    font-size: 1rem;
  }

  .timeline-labels {
    display: flex;
    justify-content: space-between;
  }

  .timeline-labels span {
    flex: 1;
    text-align: center;
    font-size: 0.85rem;
    color: rgba(255, 255, 255, 0.7);
  }

  .risk-label {
    color: #ff6b6b !important;
    font-weight: 600;
  }

  .success-label {
    color: #51cf66 !important;
    font-weight: 600;
  }

  .safe-label {
    color: #51cf66 !important;
    font-weight: 600;
  }

  .comparison-desc {
    text-align: center;
    font-size: 0.95rem;
    line-height: 1.6;
    color: rgba(255, 255, 255, 0.9);
    margin: 0;
  }

  /* Results List */
  .results-list {
    display: flex;
    flex-direction: column;
    gap: var(--space-md);
  }

  .result-item {
    display: flex;
    gap: var(--space-md);
    background: white;
    padding: var(--space-lg);
    border-radius: 16px;
    box-shadow: 0 5px 20px rgba(0,0,0,0.06);
    transition: all 0.3s ease;
    border-left: 4px solid transparent;
  }

  .result-item:hover {
    box-shadow: 0 10px 30px rgba(0,0,0,0.1);
    transform: translateX(5px);
    border-left-color: #667eea;
  }

  .result-icon {
    width: 56px;
    height: 56px;
    flex-shrink: 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    box-shadow: 0 6px 15px rgba(102, 126, 234, 0.3);
  }

  .result-icon i {
    font-size: 1.5rem;
    color: white;
  }

  .result-content h3 {
    font-size: 1.1rem;
    font-weight: 600;
    margin: 0 0 var(--space-xs) 0;
    color: var(--color-text-dark);
  }

  .result-content p {
    font-size: 0.95rem;
    line-height: 1.6;
    color: var(--color-text);
    margin: 0;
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
    border-color: #667eea;
    color: #667eea;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.1);
  }

  @media (max-width: 768px) {
    .problem-card {
      grid-template-columns: 1fr;
    }

    .problem-visual {
      max-width: 150px;
      margin: 0 auto;
    }

    .flow-container {
      flex-direction: column;
      gap: var(--space-sm);
    }

    .flow-arrow {
      transform: rotate(90deg);
    }

    .comparison-grid,
    .steps-grid {
      grid-template-columns: 1fr;
    }
  }
</style>
