<section class="project-start">
  <div class="container-narrow">
    <h2 class="text-center">项目通常如何开始</h2>

    <div class="engineering-steps">
      <div class="eng-step">
        <div class="eng-number">1</div>
        <div class="eng-content">
          <h4>选定一个已有业务流程（不新造）</h4>
        </div>
      </div>

      <div class="eng-step">
        <div class="eng-number">2</div>
        <div class="eng-content">
          <h4>明确输入、输出、规则与人工确认点</h4>
        </div>
      </div>

      <div class="eng-step">
        <div class="eng-number">3</div>
        <div class="eng-content">
          <h4>将流程拆解为可执行任务</h4>
        </div>
      </div>

      <div class="eng-step">
        <div class="eng-number">4</div>
        <div class="eng-content">
          <h4>接入 Agent 执行与调度</h4>
        </div>
      </div>

      <div class="eng-step">
        <div class="eng-number">5</div>
        <div class="eng-content">
          <h4>跑真实数据，验证稳定性</h4>
        </div>
      </div>

      <div class="eng-step">
        <div class="eng-number">6</div>
        <div class="eng-content">
          <h4>再决定是否扩展</h4>
        </div>
      </div>
    </div>

    <div class="engineering-principle">
      <p>我们不承诺"智能"，只承诺"可运行、可回滚、可审计"。</p>
    </div>
  </div>
</section>

<style>
  .project-start {
    background: white;
  }

  .project-start h2 {
    margin-bottom: var(--space-xl);
  }

  .engineering-steps {
    display: flex;
    flex-direction: column;
    gap: var(--space-sm);
    margin-bottom: var(--space-lg);
  }

  .eng-step {
    display: flex;
    align-items: center;
    gap: var(--space-md);
    padding: var(--space-md);
    background: var(--color-bg-light);
    border-radius: var(--radius-md);
    transition: var(--transition);
  }

  .eng-step:hover {
    background: white;
    box-shadow: var(--shadow-md);
    transform: translateX(4px);
  }

  .eng-number {
    width: 40px;
    height: 40px;
    background: var(--color-primary);
    color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.25rem;
    font-weight: 700;
    flex-shrink: 0;
  }

  .eng-content h4 {
    margin: 0;
    font-size: 1.125rem;
    font-weight: 600;
    color: var(--color-text);
  }

  .engineering-principle {
    padding: var(--space-lg);
    background: linear-gradient(135deg, #fff3cd 0%, #ffeaa7 100%);
    border-radius: var(--radius-lg);
    border-left: 4px solid #f39c12;
    text-align: center;
  }

  .engineering-principle p {
    margin: 0;
    font-size: 1.125rem;
    font-weight: 700;
    color: var(--color-primary);
    font-family: var(--font-mono);
  }

  @media (max-width: 768px) {
    .eng-step {
      padding: var(--space-sm);
      gap: var(--space-sm);
    }

    .eng-number {
      width: 36px;
      height: 36px;
      font-size: 1.125rem;
    }

    .eng-content h4 {
      font-size: 1rem;
    }

    .engineering-principle {
      padding: var(--space-md);
    }

    .engineering-principle p {
      font-size: 1rem;
    }
  }
</style>
