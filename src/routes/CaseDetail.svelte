<script>
  import Navigation from '../lib/components/Navigation.svelte';
  import Footer from '../lib/components/Footer.svelte';

  export let caseData = {};
</script>

<Navigation />

<main class="case-detail">
  <!-- Hero -->
  <section class="case-hero">
    <div class="container-narrow">
      <div class="case-tag">{caseData.industry}</div>
      <h1>{caseData.title}</h1>
      <p class="case-subtitle">{caseData.subtitle}</p>
    </div>
  </section>

  <!-- Problem -->
  <section class="case-section">
    <div class="container-narrow">
      <h2 class="section-title">客户问题</h2>
      <div class="problem-box">
        <p>{caseData.problem}</p>
      </div>
    </div>
  </section>

  <!-- Engineering Steps -->
  <section class="case-section bg-light">
    <div class="container-narrow">
      <h2 class="section-title">我们怎么做</h2>
      <div class="steps-list">
        {#each caseData.steps || [] as step, index}
          <div class="eng-step">
            <div class="step-header">
              <div class="step-num">Step {index + 1}</div>
              <h3>{step.title}</h3>
            </div>
            <ul class="step-details">
              {#each step.details as detail}
                <li>{detail}</li>
              {/each}
            </ul>
          </div>
        {/each}
      </div>
    </div>
  </section>

  <!-- Results -->
  <section class="case-section">
    <div class="container-narrow">
      <h2 class="section-title">客户最终拿到什么？</h2>
      <div class="results-grid">
        {#each caseData.results || [] as result}
          <div class="result-item">
            <div class="result-icon">✓</div>
            <p>{result}</p>
          </div>
        {/each}
      </div>
    </div>
  </section>

  <!-- System Diagram (optional) -->
  {#if caseData.diagram}
    <section class="case-section bg-light">
      <div class="container-narrow">
        <h2 class="section-title">系统流程</h2>
        <div class="diagram-box">
          {@html caseData.diagram}
        </div>
      </div>
    </section>
  {/if}

  <!-- Back to Cases -->
  <section class="case-section">
    <div class="container-narrow text-center">
      <a href="/cases" class="btn btn-primary">返回案例列表</a>
    </div>
  </section>
</main>

<Footer />

<style>
  .case-detail {
    padding-top: 70px;
  }

  .case-hero {
    padding: var(--space-xl) 0;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    text-align: center;
  }

  .case-tag {
    display: inline-block;
    padding: 0.5rem 1rem;
    background: rgba(255, 255, 255, 0.2);
    border-radius: var(--radius-sm);
    font-size: 0.9rem;
    font-weight: 600;
    margin-bottom: var(--space-md);
    font-family: var(--font-mono);
  }

  .case-hero h1 {
    color: white;
    font-size: clamp(2rem, 5vw, 2.75rem);
    margin-bottom: var(--space-md);
  }

  .case-subtitle {
    font-size: 1.125rem;
    opacity: 0.95;
    max-width: 700px;
    margin: 0 auto;
  }

  .case-section {
    padding: var(--space-xl) 0;
  }

  .case-section.bg-light {
    background: var(--color-bg-light);
  }

  .section-title {
    text-align: center;
    margin-bottom: var(--space-lg);
    font-size: clamp(1.75rem, 4vw, 2.25rem);
  }

  .problem-box {
    padding: var(--space-lg);
    background: linear-gradient(135deg, #fff3cd 0%, #ffeaa7 100%);
    border-radius: var(--radius-lg);
    border-left: 4px solid #f39c12;
  }

  .problem-box p {
    margin: 0;
    font-size: 1.125rem;
    line-height: 1.8;
    color: var(--color-primary);
  }

  .steps-list {
    display: flex;
    flex-direction: column;
    gap: var(--space-lg);
  }

  .eng-step {
    background: white;
    padding: var(--space-lg);
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow-sm);
  }

  .step-header {
    display: flex;
    align-items: center;
    gap: var(--space-md);
    margin-bottom: var(--space-md);
  }

  .step-num {
    background: var(--color-secondary);
    color: white;
    padding: 0.5rem 1rem;
    border-radius: var(--radius-sm);
    font-weight: 700;
    font-size: 0.9rem;
    white-space: nowrap;
    font-family: var(--font-mono);
  }

  .step-header h3 {
    margin: 0;
    font-size: 1.25rem;
    color: var(--color-primary);
  }

  .step-details {
    list-style: none;
    padding: 0;
    margin: 0;
  }

  .step-details li {
    padding: var(--space-sm) 0 var(--space-sm) var(--space-md);
    border-left: 3px solid var(--color-border);
    margin-bottom: var(--space-sm);
    color: var(--color-text);
    line-height: 1.7;
  }

  .step-details li:last-child {
    margin-bottom: 0;
  }

  .results-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
    gap: var(--space-md);
  }

  .result-item {
    display: flex;
    align-items: flex-start;
    gap: var(--space-sm);
    padding: var(--space-md);
    background: var(--color-bg-light);
    border-radius: var(--radius-md);
  }

  .result-icon {
    width: 32px;
    height: 32px;
    background: var(--color-secondary);
    color: white;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 700;
    flex-shrink: 0;
  }

  .result-item p {
    margin: 0;
    line-height: 1.7;
    color: var(--color-text);
  }

  .diagram-box {
    background: white;
    padding: var(--space-lg);
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow-sm);
  }

  @media (max-width: 768px) {
    .eng-step {
      padding: var(--space-md);
    }

    .step-header {
      flex-direction: column;
      align-items: flex-start;
      gap: var(--space-sm);
    }

    .results-grid {
      grid-template-columns: 1fr;
    }
  }
</style>
