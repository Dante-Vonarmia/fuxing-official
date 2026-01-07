<script>
  let isMenuOpen = false;

  function toggleMenu() {
    isMenuOpen = !isMenuOpen;
  }

  function closeMenu() {
    isMenuOpen = false;
  }

  function scrollToSection(id) {
    if (window.location.pathname !== '/') {
      window.location.href = '/#' + id;
      return;
    }
    const element = document.getElementById(id);
    if (element) {
      element.scrollIntoView({ behavior: 'smooth' });
      closeMenu();
    }
  }
</script>

<nav class="navigation">
  <div class="container">
    <div class="nav-content">
      <!-- Logo -->
      <div class="nav-brand">
        <a href="/" class="brand-link">
          <span class="brand-name">赋行</span>
          <span class="brand-tagline">Engineering</span>
        </a>
      </div>

      <!-- Mobile Menu Toggle -->
      <button class="menu-toggle" on:click={toggleMenu} aria-label="Toggle menu">
        <span class:open={isMenuOpen}></span>
        <span class:open={isMenuOpen}></span>
        <span class:open={isMenuOpen}></span>
      </button>

      <!-- Navigation Menu -->
      <div class="nav-menu" class:open={isMenuOpen}>
        <a href="/" class="nav-link" on:click={closeMenu}>首页</a>
        <button class="nav-link" on:click={() => scrollToSection('what-we-do')}>服务</button>
        <button class="nav-link" on:click={() => scrollToSection('architecture')}>架构</button>
        <a href="/cases" class="nav-link" on:click={closeMenu}>客户案例</a>
        <a href="/#contact" class="nav-link nav-link-cta" on:click={closeMenu}>联系我们</a>
      </div>
    </div>
  </div>
</nav>

<style>
  .navigation {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    background: white;
    box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
    z-index: 1000;
  }

  .nav-content {
    display: flex;
    align-items: center;
    justify-content: space-between;
    height: 70px;
  }

  .nav-brand {
    display: flex;
    align-items: center;
  }

  .brand-link {
    display: flex;
    flex-direction: column;
    text-decoration: none;
    line-height: 1.2;
  }

  .brand-name {
    font-size: 1.5rem;
    font-weight: 700;
    color: var(--color-primary);
    letter-spacing: 0.02em;
  }

  .brand-tagline {
    font-size: 0.7rem;
    font-weight: 500;
    color: var(--color-text-light);
    text-transform: uppercase;
    letter-spacing: 0.1em;
    font-family: var(--font-mono);
  }

  .menu-toggle {
    display: none;
    flex-direction: column;
    gap: 5px;
    background: none;
    border: none;
    cursor: pointer;
    padding: 8px;
  }

  .menu-toggle span {
    width: 24px;
    height: 2px;
    background: var(--color-primary);
    transition: var(--transition);
  }

  .menu-toggle span.open:nth-child(1) {
    transform: rotate(45deg) translate(5px, 5px);
  }

  .menu-toggle span.open:nth-child(2) {
    opacity: 0;
  }

  .menu-toggle span.open:nth-child(3) {
    transform: rotate(-45deg) translate(7px, -7px);
  }

  .nav-menu {
    display: flex;
    align-items: center;
    gap: var(--space-md);
  }

  .nav-link {
    font-size: 0.95rem;
    font-weight: 500;
    color: var(--color-text);
    text-decoration: none;
    padding: 0.5rem 0.75rem;
    border-radius: var(--radius-sm);
    transition: var(--transition);
    background: none;
    border: none;
    cursor: pointer;
    font-family: var(--font-sans);
  }

  .nav-link:hover {
    color: var(--color-secondary);
    background: var(--color-bg-light);
  }

  .nav-link-cta {
    background: var(--color-secondary);
    color: white;
    padding: 0.5rem 1.25rem;
  }

  .nav-link-cta:hover {
    background: var(--color-accent);
    color: white;
  }

  @media (max-width: 768px) {
    .menu-toggle {
      display: flex;
    }

    .nav-menu {
      position: fixed;
      top: 70px;
      left: 0;
      right: 0;
      background: white;
      flex-direction: column;
      gap: 0;
      padding: var(--space-md) 0;
      box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
      transform: translateY(-100%);
      opacity: 0;
      visibility: hidden;
      transition: all 0.3s ease;
    }

    .nav-menu.open {
      transform: translateY(0);
      opacity: 1;
      visibility: visible;
    }

    .nav-link {
      width: 100%;
      text-align: left;
      padding: var(--space-sm) var(--space-md);
      border-radius: 0;
    }

    .nav-link-cta {
      margin: var(--space-sm) var(--space-md);
      width: calc(100% - var(--space-lg));
      text-align: center;
    }
  }
</style>
