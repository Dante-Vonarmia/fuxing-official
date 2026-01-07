<script>
  import Navigation from '../lib/components/Navigation.svelte';
  import Footer from '../lib/components/Footer.svelte';
</script>

<Navigation />

<main class="case-detail">
  <!-- Header -->
  <section class="case-header">
    <div class="container">
      <div class="breadcrumb">
        <a href="/cases">客户案例</a>
        <span>/</span>
        <span>清洁设备行业</span>
      </div>
      <h1>客户案例一｜清洁设备行业</h1>
      <p class="subtitle">用 Agent 把"获客"从靠感觉，变成可判断、可验证的体系</p>
    </div>
  </section>

  <!-- Problem Statement -->
  <section class="case-section">
    <div class="container">
      <div class="demo-link-top">
        <a href="https://audio-fix-26082879.figma.site" target="_blank" rel="noopener noreferrer" class="btn btn-demo-top">
          <i class="fas fa-play-circle"></i> 查看系统演示
        </a>
      </div>

      <div class="problem-statement">
        <p class="lead-text">在清洁设备行业，线索从来不算少。</p>
        <p class="lead-text-emphasis">真正的问题是——没人知道哪些线索值得跟，哪些一开始就该放弃。</p>
      </div>

      <div class="context-box">
        <p class="context-intro">这家客户在合作前，已经具备完整的获客渠道：</p>
        <div class="channels-list">
          <span class="channel-tag">官网</span>
          <span class="channel-tag">电话</span>
          <span class="channel-tag">微信</span>
          <span class="channel-tag">展会</span>
          <span class="channel-tag">代理推荐</span>
        </div>
        <p class="context-outro">一样不缺。</p>
        <p class="highlight-issue">但成交始终不稳定，销售精力被大量低价值线索消耗。</p>
      </div>
    </div>
  </section>

  <!-- Solution: Agent Judgment Layer -->
  <section class="case-section bg-light">
    <div class="container">
      <h2>我们解决的不是"获客数量"，而是线索判断</h2>
      <p class="section-intro">
        我们没有替客户多投广告，也没有重做 CRM，<br/>
        而是在线索进入之后、销售介入之前，引入 Agent 作为判断层。
      </p>

      <!-- Agent Workflow -->
      <div class="agent-workflow">
        <div class="workflow-stage">
          <div class="stage-icon"><i class="fas fa-inbox"></i></div>
          <div class="stage-title">线索进入</div>
          <div class="stage-desc">官网/展会/推荐</div>
        </div>

        <div class="workflow-arrow">→</div>

        <div class="workflow-stage highlight">
          <div class="stage-icon"><i class="fas fa-robot"></i></div>
          <div class="stage-title">Agent 判断层</div>
          <div class="stage-desc">结构化 + 对照 + 建议</div>
        </div>

        <div class="workflow-arrow">→</div>

        <div class="workflow-stage">
          <div class="stage-icon"><i class="fas fa-user-tie"></i></div>
          <div class="stage-title">销售介入</div>
          <div class="stage-desc">明确可执行</div>
        </div>
      </div>

      <!-- Three Tasks -->
      <div class="three-tasks">
        <h3>Agent 在每一条线索进入时，都会自动完成三件事：</h3>
        <div class="tasks-grid">
          <div class="task-card">
            <div class="task-number">1</div>
            <div class="task-content">
              <h4>线索结构化</h4>
              <p>识别行业、应用场景、客户规模与采购阶段</p>
            </div>
          </div>
          <div class="task-card">
            <div class="task-number">2</div>
            <div class="task-content">
              <h4>历史对照</h4>
              <p>与已成交、已流失线索进行相似度匹配</p>
            </div>
          </div>
          <div class="task-card">
            <div class="task-number">3</div>
            <div class="task-content">
              <h4>结论输出</h4>
              <p>给出明确的跟进建议，而不是模糊评分</p>
            </div>
          </div>
        </div>
      </div>

      <!-- Decision Output -->
      <div class="decision-output">
        <p class="output-intro">销售看到的不是"分数"，而是清晰可执行的判断结果：</p>
        <div class="decision-options">
          <div class="decision-option priority">
            <span class="option-icon"><i class="fas fa-star"></i></span>
            <span class="option-label">优先跟进</span>
          </div>
          <div class="decision-option nurture">
            <span class="option-icon"><i class="fas fa-calendar-days"></i></span>
            <span class="option-label">长期培育</span>
          </div>
          <div class="decision-option filter">
            <span class="option-icon"><i class="fas fa-ban"></i></span>
            <span class="option-label">建议过滤</span>
          </div>
        </div>
        <p class="output-note">并附带判断依据</p>
      </div>

      <!-- Dynamic Adjustment -->
      <div class="dynamic-adjustment-section">
        <h3>判断不是一次性的，而是会"修正"的</h3>
        <div class="adjustment-content">
          <p class="adjustment-intro">随着沟通推进，Agent 持续吸收客户反馈、跟进节奏、时间窗口变化，动态调整线索状态。最终是否成交，都会反向喂给 Agent，用于修正后续判断。</p>
          <p class="adjustment-conclusion">每一批线索，都会让下一批更准。</p>
        </div>
      </div>
    </div>
  </section>

  <!-- Implementation & Cost -->
  <section class="case-section">
    <div class="container">
      <h2>如何落地 & 成本结构</h2>

      <div class="impl-cost-grid">
        <div class="impl-section">
          <h3>项目落地</h3>
          <div class="impl-points">
            <div class="impl-point">
              <span class="point-bullet">•</span>
              <span>不改原有系统，Agent 作为中间层接入</span>
            </div>
            <div class="impl-point">
              <span class="point-bullet">•</span>
              <span>1–2 周完成接入与初始判断逻辑</span>
            </div>
            <div class="impl-point">
              <span class="point-bullet">•</span>
              <span>支持本地或私有云部署，数据不出域</span>
            </div>
          </div>
        </div>

        <div class="cost-section">
          <h3>成本结构</h3>
          <div class="cost-points-compact">
            <div class="cost-point-compact">
              <span class="point-bullet">•</span>
              <span>初期为一次性配置成本</span>
            </div>
            <div class="cost-point-compact">
              <span class="point-bullet">•</span>
              <span>运行只在"线索变化"时触发</span>
            </div>
            <div class="cost-point-compact">
              <span class="point-bullet">•</span>
              <span>线索量越大，单条成本越低</span>
            </div>
          </div>
          <p class="cost-note">越用越省、越用越准的成本结构</p>
        </div>
      </div>
    </div>
  </section>

  <!-- Real Changes -->
  <section class="case-section bg-light">
    <div class="container">
      <h2>带来的真实变化</h2>

      <div class="changes-grid">
        <div class="change-card">
          <div class="change-icon"><i class="fas fa-bullseye"></i></div>
          <p>销售精力集中在高价值线索</p>
        </div>
        <div class="change-card">
          <div class="change-icon"><i class="fas fa-users"></i></div>
          <p>新销售也能快速做出一致判断</p>
        </div>
        <div class="change-card">
          <div class="change-icon"><i class="fas fa-chart-line"></i></div>
          <p>成交结果开始具备可预测性</p>
        </div>
        <div class="change-card highlight">
          <div class="change-icon"><i class="fas fa-lightbulb"></i></div>
          <p><strong>管理层第一次看清：</strong><br/>问题不在"线索多不多"，而在"判断对不对"</p>
        </div>
      </div>
    </div>
  </section>

  <!-- Back to Cases -->
  <section class="case-section">
    <div class="container-narrow">
      <div class="back-link">
        <a href="/cases" class="btn btn-secondary">← 返回案例列表</a>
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

  .case-header {
    background: linear-gradient(135deg, rgba(142, 68, 173, 0.95) 0%, rgba(155, 89, 182, 0.95) 100%),
                url('data:image/svg+xml,<svg width="100" height="100" xmlns="http://www.w3.org/2000/svg"><defs><pattern id="grid" width="40" height="40" patternUnits="userSpaceOnUse"><path d="M 40 0 L 0 0 0 40" fill="none" stroke="rgba(255,255,255,0.05)" stroke-width="1"/></pattern></defs><rect width="100" height="100" fill="url(%23grid)"/></svg>');
    background-size: cover;
    color: white;
    padding: var(--space-lg) 0;
    position: relative;
  }

  .case-header::before {
    content: '';
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: radial-gradient(circle at 20% 50%, rgba(255, 255, 255, 0.05) 0%, transparent 50%);
    pointer-events: none;
  }

  .breadcrumb {
    font-size: 0.9rem;
    margin-bottom: var(--space-md);
    opacity: 0.9;
  }

  .breadcrumb a {
    color: white;
    text-decoration: none;
  }

  .breadcrumb a:hover {
    text-decoration: underline;
  }

  .breadcrumb span {
    margin: 0 var(--space-xs);
  }

  .case-header h1 {
    font-size: clamp(1.75rem, 4vw, 2.5rem);
    margin-bottom: var(--space-sm);
    font-weight: 700;
    color: white;
  }

  .subtitle {
    font-size: 1.125rem;
    opacity: 0.95;
    color: white;
  }

  .case-section {
    padding: var(--space-lg) 0;
  }

  .case-section.bg-light {
    background: var(--color-bg-light);
  }

  .case-section h2 {
    font-size: 1.5rem;
    margin-bottom: var(--space-md);
    color: var(--color-text-dark);
    text-align: center;
    line-height: 1.4;
  }

  .section-intro {
    text-align: center;
    font-size: 1rem;
    color: var(--color-text);
    margin-bottom: var(--space-lg);
    line-height: 1.7;
  }

  /* Demo Link Top */
  .demo-link-top {
    text-align: center;
    margin-bottom: var(--space-xl);
  }

  .btn-demo-top {
    display: inline-flex;
    align-items: center;
    gap: var(--space-xs);
    padding: 0.85rem 2rem;
    background: linear-gradient(135deg, var(--color-primary) 0%, var(--color-secondary) 100%);
    color: white;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
    font-size: 1rem;
    box-shadow: 0 4px 12px rgba(52, 152, 219, 0.3);
    transition: all 0.3s ease;
  }

  .btn-demo-top:hover {
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(52, 152, 219, 0.4);
    background: linear-gradient(135deg, var(--color-secondary) 0%, #2ecc71 100%);
  }

  .btn-demo-top i {
    font-size: 1.1rem;
  }

  /* Problem Statement */
  .problem-statement {
    margin-bottom: var(--space-lg);
  }

  .lead-text {
    font-size: 1.1rem;
    color: var(--color-text);
    text-align: center;
    margin-bottom: var(--space-sm);
    line-height: 1.6;
  }

  .lead-text-emphasis {
    font-size: 1.2rem;
    font-weight: 700;
    color: var(--color-text-dark);
    text-align: center;
    margin-bottom: var(--space-md);
    line-height: 1.6;
  }

  .context-box {
    background: linear-gradient(135deg, #fff9e6 0%, #fff3cd 100%);
    padding: var(--space-md);
    border-radius: 12px;
    border-left: 4px solid #f39c12;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
  }

  .context-intro,
  .context-outro {
    font-size: 1.05rem;
    color: var(--color-text);
    margin-bottom: var(--space-md);
    line-height: 1.7;
  }

  .channels-list {
    display: flex;
    flex-wrap: wrap;
    gap: var(--space-sm);
    margin: var(--space-md) 0;
  }

  .channel-tag {
    background: white;
    padding: 0.5rem 1rem;
    border-radius: 20px;
    font-weight: 600;
    font-size: 0.95rem;
    color: var(--color-primary);
    box-shadow: 0 2px 4px rgba(0,0,0,0.08);
  }

  .highlight-issue {
    font-size: 1.1rem;
    font-weight: 700;
    color: #c0392b;
    margin-top: var(--space-md);
    padding: var(--space-md);
    background: rgba(231, 76, 60, 0.08);
    border-radius: 8px;
    line-height: 1.6;
  }

  /* Agent Workflow */
  .agent-workflow {
    display: flex;
    align-items: center;
    justify-content: center;
    gap: var(--space-md);
    margin-bottom: var(--space-lg);
    flex-wrap: wrap;
  }

  .workflow-stage {
    background: white;
    padding: var(--space-md);
    border-radius: 12px;
    text-align: center;
    min-width: 140px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
    border: 1px solid rgba(0,0,0,0.05);
    transition: all 0.3s ease;
  }

  .workflow-stage:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  }

  .workflow-stage.highlight {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border-color: transparent;
    box-shadow: 0 4px 16px rgba(102, 126, 234, 0.3);
  }

  .stage-icon {
    font-size: 2rem;
    margin-bottom: var(--space-xs);
  }

  .stage-icon i {
    color: inherit;
  }

  .stage-title {
    font-size: 1rem;
    font-weight: 700;
    margin-bottom: 0.25rem;
  }

  .workflow-stage.highlight .stage-title {
    color: white;
  }

  .stage-desc {
    font-size: 0.85rem;
    opacity: 0.8;
  }

  .workflow-arrow {
    font-size: 1.5rem;
    font-weight: 700;
    color: var(--color-primary);
  }

  /* Three Tasks */
  .three-tasks {
    margin-bottom: var(--space-lg);
  }

  .three-tasks h3 {
    font-size: 1.1rem;
    font-weight: 600;
    color: var(--color-text-dark);
    margin-bottom: var(--space-md);
    text-align: center;
    line-height: 1.6;
  }

  .tasks-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
    gap: var(--space-md);
  }

  .task-card {
    background: white;
    padding: var(--space-md);
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.04);
    display: flex;
    gap: var(--space-sm);
    transition: all 0.3s ease;
    border: 1px solid rgba(0,0,0,0.04);
  }

  .task-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    border-color: var(--color-primary);
  }

  .task-number {
    width: 40px;
    height: 40px;
    background: linear-gradient(135deg, var(--color-primary) 0%, var(--color-secondary) 100%);
    color: white;
    border-radius: 10px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.25rem;
    font-weight: 700;
    flex-shrink: 0;
    box-shadow: 0 2px 6px rgba(52, 152, 219, 0.2);
  }

  .task-content h4 {
    font-size: 1rem;
    font-weight: 700;
    color: var(--color-text-dark);
    margin: 0 0 0.35rem 0;
  }

  .task-content p {
    margin: 0;
    font-size: 0.9rem;
    color: var(--color-text);
    line-height: 1.5;
  }

  /* Decision Output */
  .decision-output {
    background: white;
    padding: var(--space-lg);
    border-radius: 12px;
    box-shadow: 0 2px 12px rgba(0,0,0,0.06);
  }

  .output-intro {
    font-size: 1rem;
    font-weight: 600;
    color: var(--color-text-dark);
    margin-bottom: var(--space-md);
    text-align: center;
  }

  .decision-options {
    display: flex;
    justify-content: center;
    gap: var(--space-md);
    margin-bottom: var(--space-sm);
    flex-wrap: wrap;
  }

  .decision-option {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: var(--space-xs);
    padding: var(--space-md);
    border-radius: 10px;
    min-width: 120px;
    transition: all 0.3s ease;
  }

  .decision-option.priority {
    background: linear-gradient(135deg, #d1f2eb 0%, #a3e4d7 100%);
    border: 2px solid #2ecc71;
  }

  .decision-option.nurture {
    background: linear-gradient(135deg, #fef5e7 0%, #fdebd0 100%);
    border: 2px solid #f39c12;
  }

  .decision-option.filter {
    background: linear-gradient(135deg, #fadbd8 0%, #f5b7b1 100%);
    border: 2px solid #e74c3c;
  }

  .decision-option:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  }

  .option-icon {
    font-size: 2rem;
  }

  .option-icon i {
    color: inherit;
  }

  .option-label {
    font-size: 0.95rem;
    font-weight: 700;
    color: var(--color-text-dark);
  }

  .output-note {
    text-align: center;
    font-size: 0.85rem;
    color: var(--color-text-light);
    font-style: italic;
  }

  /* Dynamic Adjustment */
  .dynamic-adjustment-section {
    margin-top: var(--space-lg);
    padding: var(--space-lg);
    background: linear-gradient(135deg, #e8f8f5 0%, #d1f2eb 100%);
    border-radius: 12px;
  }

  .dynamic-adjustment-section h3 {
    font-size: 1.15rem;
    font-weight: 700;
    color: var(--color-text-dark);
    margin: 0 0 var(--space-sm) 0;
    text-align: center;
  }

  .adjustment-content {
    text-align: center;
  }

  .adjustment-intro {
    font-size: 0.95rem;
    color: var(--color-text);
    line-height: 1.6;
    margin-bottom: var(--space-sm);
  }

  .adjustment-conclusion {
    font-size: 1rem;
    font-weight: 700;
    color: #27ae60;
    margin: 0;
  }

  /* Implementation & Cost Grid */
  .impl-cost-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: var(--space-lg);
  }

  .impl-section,
  .cost-section {
    background: white;
    padding: var(--space-lg);
    border-radius: 12px;
    box-shadow: 0 2px 12px rgba(0,0,0,0.04);
    border: 1px solid var(--color-border);
  }

  .impl-section h3,
  .cost-section h3 {
    font-size: 1.1rem;
    font-weight: 700;
    color: var(--color-primary);
    margin: 0 0 var(--space-md) 0;
    text-align: center;
  }

  .impl-points,
  .cost-points-compact {
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
  }

  .impl-point,
  .cost-point-compact {
    display: flex;
    align-items: flex-start;
    gap: var(--space-sm);
    font-size: 0.95rem;
    color: var(--color-text);
    line-height: 1.5;
  }

  .point-bullet {
    color: var(--color-secondary);
    font-weight: 700;
    font-size: 1.25rem;
    line-height: 1;
    flex-shrink: 0;
  }

  .cost-note {
    margin-top: var(--space-md);
    padding-top: var(--space-md);
    border-top: 1px solid var(--color-border);
    text-align: center;
    font-size: 0.9rem;
    font-weight: 600;
    color: #27ae60;
  }

  /* Changes Grid */
  .changes-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
    gap: var(--space-md);
  }

  .change-card {
    background: white;
    padding: var(--space-md);
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.04);
    text-align: center;
    transition: all 0.3s ease;
    border: 1px solid transparent;
  }

  .change-card:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    border-color: var(--color-primary);
  }

  .change-card.highlight {
    background: linear-gradient(135deg, #fef5e7 0%, #fdebd0 100%);
    border-color: #f39c12;
  }

  .change-icon {
    font-size: 2.5rem;
    margin-bottom: var(--space-sm);
    color: var(--color-primary);
  }

  .change-icon i {
    color: inherit;
  }

  .change-card p {
    margin: 0;
    font-size: 0.95rem;
    color: var(--color-text);
    line-height: 1.5;
  }

  .change-card.highlight p {
    font-size: 1rem;
  }

  /* Summary Section */
  .summary-section {
    background: linear-gradient(135deg, rgba(102, 126, 234, 0.05) 0%, rgba(118, 75, 162, 0.05) 100%);
  }

  .summary-box {
    background: white;
    padding: var(--space-lg);
    border-radius: 12px;
    box-shadow: 0 4px 16px rgba(0,0,0,0.06);
    text-align: center;
    border: 2px solid var(--color-primary);
  }

  .summary-box h3 {
    font-size: 1.25rem;
    font-weight: 700;
    color: var(--color-primary);
    margin: 0 0 var(--space-md) 0;
  }

  .summary-text {
    font-size: 1.15rem;
    font-weight: 600;
    color: var(--color-text-dark);
    line-height: 1.7;
    margin: 0;
  }

  .back-link {
    text-align: center;
    margin-top: var(--space-lg);
  }

  .btn {
    display: inline-block;
    padding: 0.75rem 1.5rem;
    border-radius: var(--radius-md);
    text-decoration: none;
    font-weight: 600;
    transition: var(--transition);
  }

  .btn-secondary {
    background: var(--color-text-light);
    color: white;
  }

  .btn-secondary:hover {
    background: var(--color-text);
    transform: translateY(-2px);
  }

  @media (max-width: 768px) {
    .case-header {
      padding: var(--space-lg) 0;
    }

    .case-section {
      padding: var(--space-lg) 0;
    }

    .agent-workflow {
      flex-direction: column;
    }

    .workflow-arrow {
      transform: rotate(90deg);
    }

    .tasks-grid {
      grid-template-columns: 1fr;
    }

    .decision-options {
      flex-direction: column;
      align-items: stretch;
    }

    .impl-cost-grid {
      grid-template-columns: 1fr;
    }

    .changes-grid {
      grid-template-columns: 1fr;
    }

    .summary-text {
      font-size: 1.15rem;
    }
  }
</style>
