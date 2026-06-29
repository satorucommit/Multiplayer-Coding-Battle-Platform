<script lang="ts">
  import { createEventDispatcher } from 'svelte';
  
  const dispatch = createEventDispatcher();
  
  let username = '';
  let roomId = '';
  let isCreatingRoom = false;

  function generateRoomId() {
    return Math.random().toString(36).substring(2, 8).toUpperCase();
  }

  function handleCreateRoom() {
    if (!username.trim()) {
      alert('Please enter a username');
      return;
    }
    
    const newRoomId = generateRoomId();
    dispatch('joinRoom', { roomId: newRoomId, username });
  }

  function handleJoinRoom() {
    if (!username.trim()) {
      alert('Please enter a username');
      return;
    }
    
    if (!roomId.trim()) {
      alert('Please enter a room ID');
      return;
    }
    
    dispatch('joinRoom', { roomId, username });
  }
</script>

<div class="min-h-screen flex items-center justify-center p-4">
  <div class="max-w-md w-full">
    <!-- Header -->
    <div class="text-center mb-8">
      <h1 class="text-5xl font-bold text-white mb-2">
        ⚔️ Code Battle
      </h1>
      <p class="text-gray-300 text-lg">
        Compete. Code. Conquer.
      </p>
    </div>

    <!-- Main Card -->
    <div class="bg-white/10 backdrop-blur-lg rounded-2xl p-8 shadow-2xl border border-white/20">
      <!-- Username Input -->
      <div class="mb-6">
        <label class="block text-white text-sm font-semibold mb-2">
          Username
        </label>
        <input
          type="text"
          bind:value={username}
          placeholder="Enter your username"
          class="w-full px-4 py-3 rounded-lg bg-white/10 border border-white/20 text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-purple-500"
        />
      </div>

      <!-- Create Room Button -->
      <button
        on:click={handleCreateRoom}
        class="w-full bg-gradient-to-r from-purple-500 to-pink-500 text-white font-bold py-3 px-6 rounded-lg hover:from-purple-600 hover:to-pink-600 transition-all transform hover:scale-105 mb-4"
      >
        🎮 Create New Room
      </button>

      <!-- Divider -->
      <div class="flex items-center my-6">
        <div class="flex-1 border-t border-white/20"></div>
        <span class="px-4 text-gray-400 text-sm">OR</span>
        <div class="flex-1 border-t border-white/20"></div>
      </div>

      <!-- Join Room -->
      <div class="mb-4">
        <label class="block text-white text-sm font-semibold mb-2">
          Room ID
        </label>
        <input
          type="text"
          bind:value={roomId}
          placeholder="Enter room ID"
          class="w-full px-4 py-3 rounded-lg bg-white/10 border border-white/20 text-white placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-blue-500"
        />
      </div>

      <button
        on:click={handleJoinRoom}
        class="w-full bg-gradient-to-r from-blue-500 to-cyan-500 text-white font-bold py-3 px-6 rounded-lg hover:from-blue-600 hover:to-cyan-600 transition-all transform hover:scale-105"
      >
        🚀 Join Room
      </button>
    </div>

    <!-- Features -->
    <div class="mt-8 grid grid-cols-3 gap-4 text-center">
      <div class="text-white">
        <div class="text-2xl mb-1">⚡</div>
        <div class="text-xs text-gray-300">Real-time</div>
      </div>
      <div class="text-white">
        <div class="text-2xl mb-1">🏆</div>
        <div class="text-xs text-gray-300">Leaderboard</div>
      </div>
      <div class="text-white">
        <div class="text-2xl mb-1">💻</div>
        <div class="text-xs text-gray-300">Multi-Lang</div>
      </div>
    </div>
  </div>
</div>
