<script>
  import Navigation from '../lib/components/Navigation.svelte';
  import Hero from '../lib/components/Hero.svelte';
  import WhatWeDo from '../lib/components/WhatWeDo.svelte';
  import Architecture from '../lib/components/Architecture.svelte';
  import CTA from '../lib/components/CTA.svelte';
  import Footer from '../lib/components/Footer.svelte';
</script>

<Navigation />

<main class="home">
  <Hero />
  <div id="what-we-do">
    <WhatWeDo />
  </div>
  <div id="architecture">
    <Architecture />
  </div>
  <div id="contact">
    <CTA />
  </div>
  <Footer />
</main>

<style>
  main.home {
    width: 100%;
    overflow-x: hidden;
    padding-top: 0;
  }
</style>
