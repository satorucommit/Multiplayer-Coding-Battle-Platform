<script lang="ts">
  import { createEventDispatcher } from 'svelte';
  import { afterUpdate } from 'svelte';
  
  const dispatch = createEventDispatcher();
  
  export let messages: any[] = [];
  
  let messageInput = '';
  let chatContainer: HTMLDivElement;

  afterUpdate(() => {
    if (chatContainer) {
      chatContainer.scrollTop = chatContainer.scrollHeight;
    }
  });

  function handleSend() {
    if (!messageInput.trim()) return;
    
    dispatch('sendMessage', { message: messageInput });
    messageInput = '';
  }

  function handleKeyPress(event: KeyboardEvent) {
    if (event.key === 'Enter' && !event.shiftKey) {
      event.preventDefault();
      handleSend();
    }
  }
</script>

<div class="flex flex-col h-full bg-slate-800">
  <div class="p-3 border-b border-slate-700">
    <h3 class="text-white font-semibold text-sm">💬 Chat</h3>
  </div>

  <div bind:this={chatContainer} class="flex-1 overflow-y-auto p-3 space-y-2">
    {#each messages as msg}
      {#if msg.type === 'system'}
        <div class="text-center">
          <span class="text-gray-500 text-xs italic">{msg.message}</span>
        </div>
      {:else}
        <div class="bg-slate-700/50 rounded p-2">
          <div class="text-purple-400 text-xs font-semibold mb-1">{msg.username}</div>
          <div class="text-gray-200 text-sm">{msg.message}</div>
        </div>
      {/if}
    {/each}
  </div>

  <div class="p-3 border-t border-slate-700">
    <div class="flex gap-2">
      <input
        type="text"
        bind:value={messageInput}
        on:keypress={handleKeyPress}
        placeholder="Type a message..."
        class="flex-1 bg-slate-700 text-white px-3 py-2 rounded text-sm focus:outline-none focus:ring-2 focus:ring-purple-500"
      />
      <button
        on:click={handleSend}
        class="bg-purple-500 hover:bg-purple-600 text-white px-4 py-2 rounded font-semibold text-sm transition-colors"
      >
        Send
      </button>
    </div>
  </div>
</div>
