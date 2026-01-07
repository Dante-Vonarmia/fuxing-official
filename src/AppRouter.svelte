<script>
  import { Router, Route } from 'svelte-routing';
  import Home from './routes/Home.svelte';
  import Cases from './routes/Cases.svelte';
  import CleaningEquipmentIndustry from './routes/CleaningEquipmentIndustry.svelte';
  import ProcurementAnalysis from './routes/ProcurementAnalysis.svelte';
  import WorkOrderAnalysis from './routes/WorkOrderAnalysis.svelte';
  import OverseasB2BAcquisition from './routes/OverseasB2BAcquisition.svelte';
</script>

<Router>
  <Route path="/" component={Home} />
  <Route path="/cases" component={Cases} />
  <Route path="/cases/cleaning-equipment-industry" component={CleaningEquipmentIndustry} />
  <Route path="/cases/procurement-analysis" component={ProcurementAnalysis} />
  <Route path="/cases/work-order-analysis" component={WorkOrderAnalysis} />
  <Route path="/cases/overseas-b2b-acquisition" component={OverseasB2BAcquisition} />
</Router>
