<footer class="footer">
  <div class="container">
    <div class="footer-content">
      <p>&copy; 2026 赋行 Engineering. 让业务复利.</p>
    </div>
  </div>
</footer>

<style>
  .footer {
    background: var(--color-bg-dark);
    color: rgba(255, 255, 255, 0.7);
    padding: var(--space-lg) 0;
    border-top: 1px solid rgba(255, 255, 255, 0.1);
  }

  .footer-content {
    text-align: center;
  }

  .footer-content p {
    margin: 0;
    font-size: 0.95rem;
  }

  @media (max-width: 768px) {
    .footer {
      padding: var(--space-md) 0;
    }

    .footer-content p {
      font-size: 0.875rem;
    }
  }
</style>
