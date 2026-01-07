<section class="what-we-do" id="what-we-do">
  <div class="container">
    <div class="section-header">
      <h2>Agent Runtime · 核心技术能力</h2>
    </div>

    <div class="capabilities">
      <!-- 模型策略与成本控制 -->
      <div class="capability">
        <div class="capability-icon">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M12 2L2 7l10 5 10-5-10-5zM2 17l10 5 10-5M2 12l10 5 10-5"/>
          </svg>
        </div>
        <h3>模型策略与成本控制</h3>
        <p class="capability-desc">按任务选模型，成本可控，调用可约束</p>
      </div>

      <!-- Agent 执行与流程能力 -->
      <div class="capability">
        <div class="capability-icon">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <circle cx="12" cy="12" r="10"/>
            <polyline points="12 6 12 12 16 14"/>
          </svg>
        </div>
        <h3>Agent 执行与流程能力</h3>
        <p class="capability-desc">多步执行，后台运行，状态可追踪</p>
      </div>

      <!-- 企业系统集成能力 -->
      <div class="capability">
        <div class="capability-icon">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <rect x="3" y="3" width="7" height="7"/>
            <rect x="14" y="3" width="7" height="7"/>
            <rect x="14" y="14" width="7" height="7"/>
            <rect x="3" y="14" width="7" height="7"/>
          </svg>
        </div>
        <h3>企业系统集成能力</h3>
        <p class="capability-desc">直连 CRM/ERP/数据库，结构化执行，边界清晰</p>
      </div>

      <!-- 规则与业务约束 -->
      <div class="capability">
        <div class="capability-icon">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/>
          </svg>
        </div>
        <h3>规则与业务约束</h3>
        <p class="capability-desc">规则优先于模型，经验可沉淀，规则可迭代</p>
      </div>

      <!-- 数据与结果可信度 -->
      <div class="capability">
        <div class="capability-icon">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/>
          </svg>
        </div>
        <h3>数据与结果可信度</h3>
        <p class="capability-desc">私有数据优先，结果可追溯来源</p>
      </div>

      <!-- 部署与运行方式 -->
      <div class="capability">
        <div class="capability-icon">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <rect x="2" y="3" width="20" height="14" rx="2"/>
            <line x1="8" y1="21" x2="16" y2="21"/>
            <line x1="12" y1="17" x2="12" y2="21"/>
          </svg>
        </div>
        <h3>部署与运行方式</h3>
        <p class="capability-desc">私有化部署，非平台依赖，长期运行</p>
      </div>
    </div>
  </div>
</section>

<style>
  .what-we-do {
    background: white;
    padding: var(--space-xl) 0;
  }

  .section-header {
    text-align: center;
    margin-bottom: var(--space-xl);
  }

  .section-header h2 {
    font-size: clamp(1.75rem, 4vw, 2.25rem);
    margin-bottom: var(--space-xs);
    color: var(--color-text-dark);
  }

  .section-subtitle {
    font-size: 0.95rem;
    color: var(--color-text-light);
    margin: var(--space-xs) 0;
  }

  .section-intro {
    font-size: 1.05rem;
    color: var(--color-text);
    margin-top: var(--space-md);
    font-weight: 500;
  }

  .capabilities {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 2rem;
    max-width: 1600px;
    margin: 0 auto;
  }

  .capability {
    background: var(--color-bg-light);
    border: 1px solid var(--color-border);
    border-radius: var(--radius-lg);
    padding: 2rem 2rem;
    transition: var(--transition);
    text-align: center;
    display: flex;
    flex-direction: column;
    align-items: center;
    min-height: 260px;
  }

  .capability:hover {
    box-shadow: var(--shadow-md);
    border-color: var(--color-secondary);
    transform: translateY(-4px);
  }

  .capability-icon {
    width: 56px;
    height: 56px;
    margin-bottom: 1.25rem;
    color: var(--color-secondary);
    flex-shrink: 0;
  }

  .capability-icon svg {
    width: 100%;
    height: 100%;
  }

  .capability h3 {
    font-size: 1.125rem;
    font-weight: 600;
    color: var(--color-text-dark);
    margin: 0 0 0.75rem 0;
    line-height: 1.4;
  }

  .capability-desc {
    font-size: 0.875rem;
    line-height: 1.6;
    color: var(--color-text);
    margin: 0;
    flex-grow: 1;
  }

  @media (max-width: 1024px) {
    .capabilities {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media (max-width: 768px) {
    .capabilities {
      grid-template-columns: 1fr;
      gap: var(--space-md);
    }

    .capability {
      padding: var(--space-md);
    }

    .capability-icon {
      width: 40px;
      height: 40px;
    }

    .capability h3 {
      font-size: 1rem;
    }

    .capability-keywords {
      font-size: 0.75rem;
    }
  }
</style>
