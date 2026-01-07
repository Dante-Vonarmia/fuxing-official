<section class="about bg-light">
  <div class="container-narrow">
    <h2 class="text-center">关于团队</h2>

    <div class="about-content">
      <p>
        团队背景主要来自系统集成、工程开发与长期自动化项目，对复杂业务系统的边界、失败模式与运维成本有长期经验。
      </p>
    </div>
  </div>
</section>

<style>
  .about {
    background: var(--color-bg-light);
  }

  .about h2 {
    margin-bottom: var(--space-lg);
  }

  .about-content {
    max-width: 700px;
    margin: 0 auto;
    padding: var(--space-lg);
    background: white;
    border-radius: var(--radius-lg);
    box-shadow: var(--shadow-sm);
  }

  .about-content p {
    font-size: 1.25rem;
    line-height: 2;
    color: var(--color-text);
    margin: 0;
    text-align: center;
  }

  @media (max-width: 768px) {
    .about-content {
      padding: var(--space-md);
    }

    .about-content p {
      font-size: 1.125rem;
      line-height: 1.8;
    }
  }
</style>
