<script lang="ts">
  export let problem: any = null;
  export let gameStarted: boolean = false;
</script>

<div class="bg-slate-800 h-full overflow-y-auto">
  <div class="p-6">
    {#if !gameStarted}
      <div class="text-center py-12">
        <div class="text-6xl mb-4">🎮</div>
        <h2 class="text-2xl font-bold text-white mb-2">Waiting to Start</h2>
        <p class="text-gray-400">
          The host will start the game soon...
        </p>
      </div>
    {:else if problem}
      <div>
        <div class="flex items-center gap-2 mb-4">
          <span class={`px-3 py-1 rounded-full text-xs font-bold ${
            problem.difficulty === 'easy' ? 'bg-green-500/20 text-green-400' :
            problem.difficulty === 'medium' ? 'bg-yellow-500/20 text-yellow-400' :
            'bg-red-500/20 text-red-400'
          }`}>
            {problem.difficulty.toUpperCase()}
          </span>
        </div>

        <h2 class="text-2xl font-bold text-white mb-4">
          {problem.title}
        </h2>

        <div class="prose prose-invert max-w-none">
          <p class="text-gray-300 leading-relaxed mb-6">
            {problem.description}
          </p>
        </div>

        {#if problem.test_cases && problem.test_cases.length > 0}
          <div class="mt-6">
            <h3 class="text-lg font-semibold text-white mb-3">Examples</h3>
            <div class="space-y-4">
              {#each problem.test_cases as testCase, index}
                <div class="bg-slate-900 rounded-lg p-4">
                  <div class="text-gray-400 text-sm font-semibold mb-2">
                    Example {index + 1}
                  </div>
                  <div class="mb-2">
                    <div class="text-gray-500 text-xs mb-1">Input:</div>
                    <code class="text-green-400 text-sm">{testCase.input}</code>
                  </div>
                  <div>
                    <div class="text-gray-500 text-xs mb-1">Output:</div>
                    <code class="text-blue-400 text-sm">{testCase.output}</code>
                  </div>
                </div>
              {/each}
            </div>
          </div>
        {/if}

        <div class="mt-6 p-4 bg-blue-500/10 border border-blue-500/30 rounded-lg">
          <div class="text-blue-400 text-sm">
            💡 <strong>Tip:</strong> Write clean, efficient code. Faster submissions earn bonus points!
          </div>
        </div>
      </div>
    {:else}
      <div class="text-center py-12">
        <div class="text-6xl mb-4">⏳</div>
        <h2 class="text-2xl font-bold text-white mb-2">Loading Problem...</h2>
      </div>
    {/if}
  </div>
</div>
