<script>
  import Navigation from '../lib/components/Navigation.svelte';
  import CaseCard from '../lib/components/CaseCard.svelte';
  import Footer from '../lib/components/Footer.svelte';
</script>

<Navigation />

<main class="cases-page">
  <!-- Page Header -->
  <section class="cases-header">
    <div class="container">
      <h1>客户案例</h1>
      <p class="header-subtitle">
        工程型案例 - 只讲切入点、工程动作、运行状态
      </p>
    </div>
  </section>

  <!-- Cases Grid -->
  <section class="cases-section">
    <div class="container">
      <div class="cases-grid">
        <!-- 案例 1: 清洁设备行业 -->
        <CaseCard
          industry="清洁设备制造"
          title="清洁设备制造行业｜线索判断智能系统"
          problem="清洁设备制造商。痛点：线索从来不缺但不知道哪些值得跟、销售精力被低价值线索消耗、成交始终不稳定、判断标准因人而异。Agent在销售介入前完成判断、给出明确跟进建议（优先/培育/过滤）、持续修正判断、每一批线索让下一批更准。"
          href="/cases/cleaning-equipment-industry"
        />

        <!-- 案例 2: GLP 采购分析系统 -->
        <CaseCard
          industry="企业采购"
          title="企业采购｜GLP 采购决策支持系统"
          problem="大型企业采购部门。痛点：采购判断高度依赖个人经验、风险在合同执行或审计阶段才被发现、经验难以继承新人重复踩坑、管理层频繁介入事务。系统让风险前移至合同进入阶段、采购人员从判断对错转为执行规则、管理层从频繁介入转为关注异常。"
          href="/cases/procurement-analysis"
        />

        <!-- 案例 3: 政府工单信号巡检 -->
        <CaseCard
          industry="城市治理"
          title="城市治理｜政府工单信号巡检与治理闭环 Agent"
          problem="政府工单管理。痛点：风险隐藏在数量变化、空间聚集、反复回潮的'信号'中、发现滞后等舆情或问责、判断依赖经验换人断层、汇报材料临时拼凑。Agent 7×24小时后台巡检、异常触发生成风险卡、治理动作自动闭环、全流程可回放可审计。"
          href="/cases/work-order-analysis"
        />

        <!-- 案例占位 4 -->
        <div class="case-placeholder">
          <div class="placeholder-icon">📊</div>
          <p>更多案例即将上线</p>
        </div>
      </div>
    </div>
  </section>
</main>

<Footer />

<style>
  .cases-page {
    padding-top: 70px;
    min-height: 100vh;
  }

  .cases-header {
    padding: var(--space-xl) 0 var(--space-lg);
    background: var(--color-bg-light);
  }

  .cases-header h1 {
    font-size: clamp(2rem, 5vw, 3rem);
    margin-bottom: var(--space-sm);
    text-align: center;
  }

  .header-subtitle {
    text-align: center;
    font-size: 1.125rem;
    color: var(--color-text-light);
    max-width: 600px;
    margin: 0 auto;
  }

  .cases-section {
    padding: var(--space-xl) 0;
    background: white;
  }

  .cases-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
    gap: var(--space-lg);
  }

  .case-placeholder {
    padding: var(--space-xl);
    background: var(--color-bg-light);
    border-radius: var(--radius-lg);
    border: 2px dashed var(--color-border);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    text-align: center;
    min-height: 280px;
  }

  .placeholder-icon {
    font-size: 3rem;
    margin-bottom: var(--space-md);
    opacity: 0.5;
  }

  .case-placeholder p {
    color: var(--color-text-light);
    font-size: 1rem;
  }

  @media (max-width: 768px) {
    .cases-grid {
      grid-template-columns: 1fr;
      gap: var(--space-md);
    }

    .case-placeholder {
      min-height: 200px;
      padding: var(--space-lg);
    }
  }
</style>
