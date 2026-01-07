<section class="cta">
  <div class="container">
    <div class="cta-content">
      <h2>联系我们</h2>
      <p class="cta-description">
        联系方式即将开放
      </p>
      <p class="cta-placeholder">
        （联系电话 · 微信二维码）
      </p>
    </div>
  </div>
</section>

<style>
  .cta {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    padding: var(--space-xl) 0;
  }

  .cta-content {
    text-align: center;
    max-width: 700px;
    margin: 0 auto;
  }

  .cta h2 {
    color: white;
    font-size: clamp(2rem, 4vw, 2.75rem);
    margin-bottom: var(--space-md);
  }

  .cta-description {
    font-size: 1.25rem;
    line-height: 1.8;
    margin-bottom: var(--space-sm);
    opacity: 0.95;
  }

  .cta-placeholder {
    font-size: 1rem;
    opacity: 0.7;
    font-family: var(--font-mono);
  }

  @media (max-width: 768px) {
    .cta-description {
      font-size: 1.125rem;
    }

    .cta .btn {
      padding: 1rem 2rem;
      font-size: 1rem;
    }
  }
</style>
