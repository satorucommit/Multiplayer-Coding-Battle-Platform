<script lang="ts">
  export let leaderboard: any[] = [];
  export let players: string[] = [];
  export let currentUser: string;

  $: sortedLeaderboard = [...leaderboard].sort((a, b) => b.score - a.score);
</script>

<div class="bg-slate-800 h-full">
  <div class="p-4 border-b border-slate-700">
    <h2 class="text-xl font-bold text-white flex items-center gap-2">
      🏆 Leaderboard
    </h2>
  </div>

  <div class="p-4">
    {#if sortedLeaderboard.length === 0}
      <div class="text-center py-8">
        <div class="text-4xl mb-2">👥</div>
        <p class="text-gray-400 text-sm">
          {players.length} player{players.length !== 1 ? 's' : ''} in room
        </p>
        <div class="mt-4 space-y-2">
          {#each players as player}
            <div class="bg-slate-700/50 px-3 py-2 rounded text-gray-300 text-sm">
              {player} {player === currentUser ? '(You)' : ''}
            </div>
          {/each}
        </div>
      </div>
    {:else}
      <div class="space-y-2">
        {#each sortedLeaderboard as entry, index}
          <div class={`p-3 rounded-lg ${
            entry.username === currentUser 
              ? 'bg-purple-500/20 border border-purple-500/50' 
              : 'bg-slate-700/50'
          }`}>
            <div class="flex items-center justify-between">
              <div class="flex items-center gap-3">
                <div class={`text-2xl ${
                  index === 0 ? '' : 
                  index === 1 ? '' : 
                  index === 2 ? '' : 
                  'text-gray-400'
                }`}>
                  {index === 0 ? '🥇' : index === 1 ? '🥈' : index === 2 ? '🥉' : `#${index + 1}`}
                </div>
                <div>
                  <div class="text-white font-semibold">
                    {entry.username}
                    {#if entry.username === currentUser}
                      <span class="text-purple-400 text-xs">(You)</span>
                    {/if}
                  </div>
                </div>
              </div>
              <div class="text-right">
                <div class="text-xl font-bold text-white">{entry.score}</div>
                <div class="text-xs text-gray-400">points</div>
              </div>
            </div>
          </div>
        {/each}
      </div>
    {/if}
  </div>
</div>
