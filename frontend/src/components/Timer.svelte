<script lang="ts">
  import { onMount, onDestroy } from 'svelte';
  
  export let startTime: Date;
  export let duration: number = 300; // 5 minutes in seconds
  
  let remainingSeconds = duration;
  let interval: number;

  onMount(() => {
    interval = setInterval(() => {
      const elapsed = Math.floor((Date.now() - startTime.getTime()) / 1000);
      remainingSeconds = Math.max(0, duration - elapsed);
      
      if (remainingSeconds === 0) {
        clearInterval(interval);
      }
    }, 1000);
  });

  onDestroy(() => {
    if (interval) {
      clearInterval(interval);
    }
  });

  $: minutes = Math.floor(remainingSeconds / 60);
  $: seconds = remainingSeconds % 60;
  $: isLowTime = remainingSeconds < 60;
</script>

<div class={`flex items-center gap-2 px-4 py-2 rounded-lg font-mono text-lg font-bold ${
  isLowTime ? 'bg-red-500/20 text-red-400 animate-pulse' : 'bg-blue-500/20 text-blue-400'
}`}>
  <span>⏱️</span>
  <span>{String(minutes).padStart(2, '0')}:{String(seconds).padStart(2, '0')}</span>
</div>
