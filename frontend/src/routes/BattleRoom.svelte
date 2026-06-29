<script lang="ts">
  import { onMount, onDestroy, createEventDispatcher } from 'svelte';
  import { GameSocket } from '../services/socket';
  import CodeEditor from '../components/CodeEditor.svelte';
  import Leaderboard from '../components/Leaderboard.svelte';
  import Timer from '../components/Timer.svelte';
  import Chat from '../components/Chat.svelte';
  import ProblemPanel from '../components/ProblemPanel.svelte';
  
  export let roomId: string;
  export let username: string;
  
  const dispatch = createEventDispatcher();
  const socket = new GameSocket();
  
  let problem: any = null;
  let leaderboard: any[] = [];
  let players: string[] = [];
  let gameStarted = false;
  let startTime: Date | null = null;
  let executionResult: any = null;
  let chatMessages: any[] = [];

  onMount(() => {
    socket.connect(username);
    
    socket.joinRoom(roomId, {
      onJoined: (response) => {
        console.log('Joined room:', response);
        if (response.room) {
          players = Object.keys(response.room.players || {});
        }
      },
      onPlayerJoined: (payload) => {
        players = [...players, payload.username];
        chatMessages = [...chatMessages, {
          type: 'system',
          message: `${payload.username} joined the room`,
          timestamp: payload.timestamp
        }];
      },
      onPlayerLeft: (payload) => {
        players = players.filter(p => p !== payload.username);
        chatMessages = [...chatMessages, {
          type: 'system',
          message: `${payload.username} left the room`,
          timestamp: payload.timestamp
        }];
      },
      onLeaderboardUpdate: (payload) => {
        leaderboard = payload.leaderboard;
      },
      onExecutionResult: (payload) => {
        executionResult = payload;
      },
      onGameStarted: (payload) => {
        problem = payload.problem;
        startTime = new Date(payload.start_time);
        gameStarted = true;
      },
      onChatMessage: (payload) => {
        chatMessages = [...chatMessages, {
          type: 'user',
          username: payload.username,
          message: payload.message,
          timestamp: payload.timestamp
        }];
      }
    });
  });

  onDestroy(() => {
    socket.disconnect();
  });

  function handleStartGame() {
    socket.startGame();
  }

  function handleSubmitCode(event: CustomEvent) {
    const { code, language } = event.detail;
    
    if (!problem) {
      alert('No problem loaded yet!');
      return;
    }
    
    socket.submitCode(code, language, problem.id);
  }

  function handleSendMessage(event: CustomEvent) {
    socket.sendChatMessage(event.detail.message);
  }

  function handleLeaveRoom() {
    socket.disconnect();
    dispatch('leaveRoom');
  }
</script>

<div class="h-screen flex flex-col bg-slate-900">
  <!-- Header -->
  <header class="bg-slate-800 border-b border-slate-700 px-6 py-4">
    <div class="flex items-center justify-between">
      <div class="flex items-center gap-4">
        <h1 class="text-2xl font-bold text-white">⚔️ Code Battle</h1>
        <div class="bg-purple-500/20 px-3 py-1 rounded-full">
          <span class="text-purple-300 text-sm font-mono">Room: {roomId}</span>
        </div>
        <div class="text-gray-400 text-sm">
          👤 {username}
        </div>
      </div>
      
      <div class="flex items-center gap-4">
        {#if !gameStarted}
          <button
            on:click={handleStartGame}
            class="bg-green-500 hover:bg-green-600 text-white font-bold py-2 px-6 rounded-lg transition-colors"
          >
            🎮 Start Game
          </button>
        {:else if startTime}
          <Timer {startTime} duration={300} />
        {/if}
        
        <button
          on:click={handleLeaveRoom}
          class="bg-red-500 hover:bg-red-600 text-white font-bold py-2 px-4 rounded-lg transition-colors"
        >
          🚪 Leave
        </button>
      </div>
    </div>
  </header>

  <!-- Main Content -->
  <div class="flex-1 flex overflow-hidden">
    <!-- Left Panel - Problem -->
    <div class="w-1/3 border-r border-slate-700 overflow-y-auto">
      <ProblemPanel {problem} {gameStarted} />
    </div>

    <!-- Center Panel - Code Editor -->
    <div class="flex-1 flex flex-col">
      <CodeEditor 
        on:submit={handleSubmitCode}
        {executionResult}
      />
    </div>

    <!-- Right Panel - Leaderboard & Chat -->
    <div class="w-80 border-l border-slate-700 flex flex-col">
      <div class="flex-1 overflow-y-auto">
        <Leaderboard {leaderboard} {players} currentUser={username} />
      </div>
      
      <div class="h-64 border-t border-slate-700">
        <Chat messages={chatMessages} on:sendMessage={handleSendMessage} />
      </div>
    </div>
  </div>
</div>
