<script lang="ts">
  import { createEventDispatcher } from 'svelte';
  
  const dispatch = createEventDispatcher();
  
  export let executionResult: any = null;
  
  let code = '';
  let language = 'python';
  let isSubmitting = false;

  const languageTemplates: Record<string, string> = {
    python: '# Write your solution here\ndef solution():\n    pass\n\nsolution()',
    javascript: '// Write your solution here\nfunction solution() {\n    \n}\n\nsolution();',
    cpp: '#include <iostream>\nusing namespace std;\n\nint main() {\n    // Write your solution here\n    return 0;\n}',
    java: 'public class Solution {\n    public static void main(String[] args) {\n        // Write your solution here\n    }\n}'
  };

  $: code = languageTemplates[language] || '';

  function handleSubmit() {
    if (!code.trim()) {
      alert('Please write some code first!');
      return;
    }
    
    isSubmitting = true;
    dispatch('submit', { code, language });
    
    setTimeout(() => {
      isSubmitting = false;
    }, 1000);
  }

  function handleLanguageChange(event: Event) {
    const target = event.target as HTMLSelectElement;
    language = target.value;
  }
</script>

<div class="flex flex-col h-full bg-slate-800">
  <!-- Editor Header -->
  <div class="flex items-center justify-between px-4 py-3 bg-slate-900 border-b border-slate-700">
    <div class="flex items-center gap-4">
      <label class="text-gray-300 text-sm font-semibold">Language:</label>
      <select
        value={language}
        on:change={handleLanguageChange}
        class="bg-slate-700 text-white px-3 py-1 rounded border border-slate-600 focus:outline-none focus:ring-2 focus:ring-purple-500"
      >
        <option value="python">Python</option>
        <option value="javascript">JavaScript</option>
        <option value="cpp">C++</option>
        <option value="java">Java</option>
      </select>
    </div>
    
    <button
      on:click={handleSubmit}
      disabled={isSubmitting}
      class="bg-purple-500 hover:bg-purple-600 disabled:bg-gray-600 text-white font-bold py-2 px-6 rounded-lg transition-colors flex items-center gap-2"
    >
      {#if isSubmitting}
        <span class="animate-spin">⏳</span>
        Submitting...
      {:else}
        ▶️ Submit Code
      {/if}
    </button>
  </div>

  <!-- Code Editor -->
  <div class="flex-1 overflow-hidden">
    <textarea
      bind:value={code}
      class="w-full h-full p-4 bg-slate-900 text-gray-100 font-mono text-sm resize-none focus:outline-none"
      placeholder="Write your code here..."
      spellcheck="false"
    ></textarea>
  </div>

  <!-- Output Panel -->
  {#if executionResult}
    <div class="border-t border-slate-700 bg-slate-900 p-4 max-h-48 overflow-y-auto">
      <div class="flex items-center justify-between mb-2">
        <h3 class="text-white font-semibold">Output</h3>
        <span class={`px-2 py-1 rounded text-xs font-bold ${
          executionResult.correct ? 'bg-green-500/20 text-green-400' :
          executionResult.status === 'error' ? 'bg-red-500/20 text-red-400' :
          'bg-yellow-500/20 text-yellow-400'
        }`}>
          {executionResult.correct ? '✓ Correct' : 
           executionResult.status === 'error' ? '✗ Error' : 
           '⚠ Wrong Answer'}
        </span>
      </div>
      
      {#if executionResult.output}
        <pre class="text-gray-300 text-sm mb-2 whitespace-pre-wrap">{executionResult.output}</pre>
      {/if}
      
      {#if executionResult.error}
        <pre class="text-red-400 text-sm mb-2 whitespace-pre-wrap">{executionResult.error}</pre>
      {/if}
      
      <div class="text-gray-400 text-xs">
        Execution time: {executionResult.execution_time?.toFixed(3)}s
      </div>
    </div>
  {/if}
</div>
