<script>
  function scrollToCases() {
    window.location.href = '/cases';
  }
</script>

<section class="hero">
  <div class="hero-overlay"></div>
  <div class="container">
    <div class="hero-content">
      <h2>深度挖掘行业需求，让业务复利</h2>
      <h1>Agent 赋能 ToB 业务系统</h1>
      <p class="hero-subtitle">
        以规则驱动流程，持续放大关键需求的复利效应。
      </p>
      <button class="btn btn-hero" on:click={scrollToCases}>
        查看案例
      </button>
    </div>
  </div>
</section>

<style>
  .hero {
    min-height: 100vh;
    display: flex;
    align-items: center;
    position: relative;
    overflow: hidden;
    background:
      linear-gradient(135deg, rgba(15, 23, 42, 0.95) 0%, rgba(30, 41, 59, 0.95) 100%),
      url('https://images.unsplash.com/photo-1639322537228-f710d846310a?q=80&w=2232&auto=format&fit=crop');
    background-size: cover;
    background-position: center;
    color: white;
  }

  .hero-overlay {
    position: absolute;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background:
      radial-gradient(circle at 20% 30%, rgba(59, 130, 246, 0.15) 0%, transparent 50%),
      radial-gradient(circle at 80% 70%, rgba(139, 92, 246, 0.12) 0%, transparent 50%);
    pointer-events: none;
    z-index: 1;
  }

  .hero-content {
    position: relative;
    z-index: 2;
    text-align: center;
    max-width: 900px;
    margin: 0 auto;
    padding: var(--space-xl) 0;
  }

  .hero h1 {
    color: white;
    font-size: clamp(3rem, 8vw, 5rem);
    line-height: 1.2;
    margin-bottom: var(--space-md);
    font-weight: 700;
    letter-spacing: -0.03em;
  }

  .hero h2 {
    color: rgba(255, 255, 255, 0.95);
    font-size: clamp(1.25rem, 3vw, 1.75rem);
    line-height: 1.5;
    margin-bottom: var(--space-md);
    font-weight: 500;
    max-width: 800px;
    margin-left: auto;
    margin-right: auto;
  }

  .hero-subtitle {
    font-size: clamp(1rem, 2vw, 1.125rem);
    line-height: 1.7;
    margin-bottom: var(--space-xl);
    opacity: 0.8;
    max-width: 650px;
    margin-left: auto;
    margin-right: auto;
    font-weight: 400;
  }

  .btn-hero {
    background: white;
    color: #1f2937;
    padding: 1rem 2.5rem;
    font-size: 1.125rem;
    font-weight: 600;
    border-radius: 8px;
    border: none;
    cursor: pointer;
    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
  }

  .btn-hero:hover {
    transform: translateY(-2px);
    box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
    background: rgba(255, 255, 255, 0.95);
  }

  @media (max-width: 768px) {
    .hero {
      min-height: 80vh;
    }

    .hero h1 {
      font-size: clamp(2.5rem, 10vw, 3.5rem);
    }

    .hero h2 {
      font-size: clamp(1.125rem, 4vw, 1.5rem);
    }
  }
</style>
