<script>
  import { onMount } from 'svelte';

  let currentStep = 0;
  let sectionElement;

  onMount(() => {
    const observer = new IntersectionObserver(
      (entries) => {
        entries.forEach(entry => {
          if (entry.isIntersecting) {
            startAnimation();
          }
        });
      },
      { threshold: 0.3 }
    );

    if (sectionElement) {
      observer.observe(sectionElement);
    }

    return () => observer.disconnect();
  });

  function startAnimation() {
    currentStep = 0;
    const interval = setInterval(() => {
      currentStep++;
      if (currentStep > 7) {
        clearInterval(interval);
      }
    }, 800);
  }
</script>

<section class="architecture bg-light" bind:this={sectionElement}>
  <div class="container">
    <h2 class="text-center">系统架构与实施流程</h2>
    <p class="section-desc">滚动查看完整流程演示</p>

    <div class="arch-layout">
      <!-- 左侧：系统架构 -->
      <div class="arch-column">
        <h3 class="column-title">技术架构</h3>
        <div class="arch-diagram">
          <div class="arch-layer">
            <div class="arch-box system" class:active={currentStep >= 1} class:current={currentStep === 1}>业务系统 / CRM / CMS</div>
          </div>

          <div class="arch-arrow" class:active={currentStep >= 2}>
            <div class="arrow-line"></div>
          </div>

          <div class="arch-layer">
            <div class="arch-box rule" class:active={currentStep >= 2} class:current={currentStep === 2}>规则 & 状态层</div>
          </div>

          <div class="arch-arrow" class:active={currentStep >= 3}>
            <div class="arrow-line"></div>
          </div>

          <div class="arch-layer">
            <div class="arch-box agent" class:active={currentStep >= 3} class:current={currentStep === 3}>Agent 执行服务</div>
          </div>

          <div class="arch-arrow split" class:active={currentStep >= 4}>
            <div class="arrow-line"></div>
          </div>

          <div class="arch-layer multi">
            <div class="arch-box capability" class:active={currentStep >= 4} class:current={currentStep === 4}>OCR</div>
            <div class="arch-box capability" class:active={currentStep >= 4} class:current={currentStep === 4}>规则引擎</div>
            <div class="arch-box capability optional" class:active={currentStep >= 4} class:current={currentStep === 4}>LLM (可选)</div>
          </div>

          <div class="arch-arrow merge" class:active={currentStep >= 5}>
            <div class="arrow-line"></div>
          </div>

          <div class="arch-layer">
            <div class="arch-box result" class:active={currentStep >= 5} class:current={currentStep === 5}>结果写回 & 审计</div>
          </div>

          <div class="arch-arrow" class:active={currentStep >= 6}>
            <div class="arrow-line"></div>
          </div>

          <div class="arch-layer">
            <div class="arch-box system" class:active={currentStep >= 6} class:current={currentStep === 6}>现有系统</div>
          </div>
        </div>
      </div>

      <!-- 右侧：实施流程 -->
      <div class="arch-column">
        <h3 class="column-title">实施流程</h3>
        <div class="engineering-steps">
          <div class="eng-step" class:active={currentStep >= 1} class:current={currentStep === 1}>
            <div class="eng-number">1</div>
            <div class="eng-content">
              <h4>选定已有业务流程</h4>
            </div>
          </div>

          <div class="eng-step" class:active={currentStep >= 2} class:current={currentStep === 2}>
            <div class="eng-number">2</div>
            <div class="eng-content">
              <h4>明确输入输出与规则</h4>
            </div>
          </div>

          <div class="eng-step" class:active={currentStep >= 3} class:current={currentStep === 3}>
            <div class="eng-number">3</div>
            <div class="eng-content">
              <h4>拆解为可执行任务</h4>
            </div>
          </div>

          <div class="eng-step" class:active={currentStep >= 4} class:current={currentStep === 4}>
            <div class="eng-number">4</div>
            <div class="eng-content">
              <h4>接入 Agent 执行</h4>
            </div>
          </div>

          <div class="eng-step" class:active={currentStep >= 5} class:current={currentStep === 5}>
            <div class="eng-number">5</div>
            <div class="eng-content">
              <h4>真实数据验证</h4>
            </div>
          </div>

          <div class="eng-step" class:active={currentStep >= 6} class:current={currentStep === 6}>
            <div class="eng-number">6</div>
            <div class="eng-content">
              <h4>决策是否扩展</h4>
            </div>
          </div>
        </div>

        <div class="engineering-principle" class:active={currentStep >= 7}>
          <p>可运行 · 可回滚 · 可审计</p>
        </div>
      </div>
    </div>
  </div>
</section>

<style>
  .architecture {
    background: var(--color-bg-light);
    padding: var(--space-xl) 0;
  }

  .architecture h2 {
    margin-bottom: var(--space-sm);
  }

  .section-desc {
    text-align: center;
    color: var(--color-text-light);
    font-size: 0.95rem;
    margin-bottom: var(--space-xl);
  }

  .arch-layout {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 3rem;
    max-width: 1400px;
    margin: 0 auto;
  }

  .arch-column {
    background: white;
    padding: 2rem;
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow-md);
  }

  .column-title {
    text-align: center;
    font-size: 1.5rem;
    font-weight: 700;
    color: var(--color-text-dark);
    margin: 0 0 2rem 0;
    padding-bottom: 1rem;
    border-bottom: 2px solid var(--color-border);
  }

  /* 技术架构样式 */
  .arch-diagram {
    display: flex;
    flex-direction: column;
  }

  .arch-layer {
    display: flex;
    justify-content: center;
    gap: var(--space-sm);
  }

  .arch-layer.multi {
    gap: var(--space-md);
  }

  .arch-box {
    padding: 1rem;
    border-radius: var(--radius-md);
    font-weight: 600;
    text-align: center;
    flex: 1;
    font-size: 0.95rem;
    transition: all 0.5s ease;
    opacity: 0.3;
    transform: scale(0.95);
    filter: grayscale(0.8);
  }

  .arch-box.active {
    opacity: 1;
    transform: scale(1);
    filter: grayscale(0);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
  }

  .arch-box.current {
    transform: scale(1.08);
    box-shadow: 0 12px 30px rgba(52, 152, 219, 0.4);
    border-width: 3px;
  }

  .arch-box.system {
    background: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
    color: #1565c0;
    border: 2px solid #64b5f6;
  }

  .arch-box.rule {
    background: linear-gradient(135deg, #f3e5f5 0%, #e1bee7 100%);
    color: #6a1b9a;
    border: 2px solid #ba68c8;
  }

  .arch-box.agent {
    background: linear-gradient(135deg, #fff3e0 0%, #ffe0b2 100%);
    color: #e65100;
    border: 2px solid #ffb74d;
    font-weight: 700;
  }

  .arch-box.capability {
    background: linear-gradient(135deg, #e8f5e9 0%, #c8e6c9 100%);
    color: #2e7d32;
    border: 2px solid #81c784;
    font-size: 0.9rem;
    padding: 0.75rem;
  }

  .arch-box.capability.optional {
    opacity: 0.6;
    border-style: dashed;
  }

  .arch-box.result {
    background: linear-gradient(135deg, #fce4ec 0%, #f8bbd0 100%);
    color: #c2185b;
    border: 2px solid #f06292;
  }

  .arch-box:hover {
    transform: scale(1.05) translateY(-2px);
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
  }

  .arch-arrow {
    text-align: center;
    padding: 0.5rem 0;
    position: relative;
    opacity: 0.2;
    transition: all 0.5s ease;
  }

  .arch-arrow.active {
    opacity: 1;
  }

  .arrow-line {
    width: 3px;
    height: 30px;
    background: linear-gradient(to bottom, var(--color-secondary), var(--color-secondary) 80%, transparent);
    margin: 0 auto;
    position: relative;
  }

  .arrow-line::after {
    content: '';
    position: absolute;
    bottom: -6px;
    left: 50%;
    transform: translateX(-50%);
    width: 0;
    height: 0;
    border-left: 6px solid transparent;
    border-right: 6px solid transparent;
    border-top: 8px solid var(--color-secondary);
  }

  /* 实施流程样式 */
  .engineering-steps {
    display: flex;
    flex-direction: column;
    gap: 1rem;
    margin-bottom: 1.5rem;
  }

  .eng-step {
    display: flex;
    align-items: center;
    gap: 1rem;
    padding: 1rem;
    background: var(--color-bg-light);
    border-radius: var(--radius-md);
    transition: all 0.5s ease;
    opacity: 0.4;
    transform: translateX(-10px);
    border-left: 3px solid transparent;
  }

  .eng-step.active {
    opacity: 1;
    transform: translateX(0);
  }

  .eng-step.current {
    background: linear-gradient(135deg, #e3f2fd 0%, #ffffff 100%);
    box-shadow: 0 6px 20px rgba(52, 152, 219, 0.5);
    border-left: 4px solid var(--color-primary);
    transform: translateX(12px) scale(1.02);
  }

  .eng-step.current .eng-number {
    background: linear-gradient(135deg, var(--color-primary), #2980b9);
    box-shadow: 0 4px 12px rgba(52, 152, 219, 0.6);
    transform: scale(1.1);
  }

  .eng-step:hover {
    background: white;
    box-shadow: var(--shadow-md);
    transform: translateX(8px);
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
    font-size: 1.125rem;
    font-weight: 700;
    flex-shrink: 0;
    box-shadow: 0 4px 8px rgba(52, 152, 219, 0.3);
  }

  .eng-content h4 {
    margin: 0;
    font-size: 1rem;
    font-weight: 600;
    color: var(--color-text-dark);
  }

  .engineering-principle {
    padding: 1.5rem;
    background: linear-gradient(135deg, #fff9e6 0%, #ffeaa7 100%);
    border-radius: var(--radius-lg);
    border-left: 4px solid #f39c12;
    text-align: center;
    opacity: 0.3;
    transform: scale(0.95);
    transition: all 0.5s ease;
  }

  .engineering-principle.active {
    opacity: 1;
    transform: scale(1);
    box-shadow: 0 6px 16px rgba(243, 156, 18, 0.3);
  }

  .engineering-principle p {
    margin: 0;
    font-size: 1.125rem;
    font-weight: 700;
    color: #e67e22;
    font-family: var(--font-mono);
  }

  @media (max-width: 1024px) {
    .arch-layout {
      grid-template-columns: 1fr;
      gap: 2rem;
    }
  }

  @media (max-width: 768px) {
    .arch-column {
      padding: 1.5rem;
    }

    .column-title {
      font-size: 1.25rem;
      margin-bottom: 1.5rem;
    }

    .arch-layer.multi {
      flex-direction: column;
      gap: var(--space-sm);
    }

    .arch-box {
      padding: 0.75rem;
      font-size: 0.85rem;
    }

    .arrow-line {
      height: 24px;
    }

    .eng-step {
      padding: 0.75rem;
      gap: 0.75rem;
    }

    .eng-number {
      width: 36px;
      height: 36px;
      font-size: 1rem;
    }

    .eng-content h4 {
      font-size: 0.9rem;
    }

    .engineering-principle {
      padding: 1rem;
    }

    .engineering-principle p {
      font-size: 1rem;
    }
  }
</style>
