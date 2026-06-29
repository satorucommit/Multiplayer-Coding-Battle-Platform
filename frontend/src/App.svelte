<script lang="ts">
  import { onMount } from 'svelte';
  import Home from './routes/Home.svelte';
  import BattleRoom from './routes/BattleRoom.svelte';
  
  let currentRoute: 'home' | 'battle' = 'home';
  let roomId: string = '';
  let username: string = '';

  function handleJoinRoom(event: CustomEvent) {
    roomId = event.detail.roomId;
    username = event.detail.username;
    currentRoute = 'battle';
  }

  function handleLeaveRoom() {
    currentRoute = 'home';
    roomId = '';
    username = '';
  }
</script>

<main class="min-h-screen bg-gradient-to-br from-slate-900 via-purple-900 to-slate-900">
  {#if currentRoute === 'home'}
    <Home on:joinRoom={handleJoinRoom} />
  {:else if currentRoute === 'battle'}
    <BattleRoom {roomId} {username} on:leaveRoom={handleLeaveRoom} />
  {/if}
</main>

<style>
  :global(body) {
    margin: 0;
    padding: 0;
  }
</style>
