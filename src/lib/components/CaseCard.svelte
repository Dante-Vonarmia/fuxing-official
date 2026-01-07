<script>
  export let title = '';
  export let industry = '';
  export let problem = '';
  export let href = '';
</script>

<a {href} class="case-card">
  <div class="case-industry">{industry}</div>
  <h3>{title}</h3>
  <p class="case-problem">{problem}</p>
  <div class="case-arrow">查看详情 →</div>
</a>

<style>
  .case-card {
    display: block;
    padding: var(--space-lg);
    background: white;
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow-sm);
    border: 2px solid transparent;
    transition: var(--transition);
    text-decoration: none;
    color: inherit;
  }

  .case-card:hover {
    border-color: var(--color-secondary);
    transform: translateY(-4px);
    box-shadow: var(--shadow-lg);
  }

  .case-industry {
    display: inline-block;
    padding: 0.25rem 0.75rem;
    background: rgba(52, 152, 219, 0.1);
    color: var(--color-secondary);
    font-size: 0.85rem;
    font-weight: 600;
    border-radius: var(--radius-sm);
    margin-bottom: var(--space-sm);
    font-family: var(--font-mono);
  }

  .case-card h3 {
    font-size: 1.375rem;
    margin-bottom: var(--space-sm);
    color: var(--color-primary);
  }

  .case-problem {
    color: var(--color-text-light);
    line-height: 1.7;
    margin-bottom: var(--space-md);
  }

  .case-arrow {
    color: var(--color-secondary);
    font-weight: 600;
    font-size: 0.95rem;
  }

  @media (max-width: 768px) {
    .case-card {
      padding: var(--space-md);
    }

    .case-card h3 {
      font-size: 1.25rem;
    }
  }
</style>
